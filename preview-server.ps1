$root = "C:\Users\hlam6\OneDrive\Desktop\Ban Leong Website\ban-leong-redesign"
$port = 8080
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://127.0.0.1:$port/")
$listener.Start()
Write-Host "Serving $root (GitHub Pages style) on http://127.0.0.1:$port"
function Resolve-Path-GH ($rel) {
    $rel = $rel.TrimStart('/')
    if ($rel -eq '' -or $rel -eq '/') { return Join-Path $root 'index.html' }
    $base = Join-Path $root $rel
    # exact file
    if (Test-Path $base -PathType Leaf) { return $base }
    # directory index
    if (Test-Path (Join-Path $base 'index.html') -PathType Leaf) { return Join-Path $base 'index.html' }
    # GitHub Pages extensionless: /foo -> /foo.html
    if (Test-Path ($base + '.html') -PathType Leaf) { return $base + '.html' }
    # /foo/ -> /foo.html
    if (Test-Path (Join-Path $root ($rel.TrimEnd('/') + '.html')) -PathType Leaf) { return Join-Path $root ($rel.TrimEnd('/') + '.html') }
    return $null
}
while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $rel = $ctx.Request.Url.LocalPath
    # GitHub Pages behaviour: directories must end with /. Redirect /blog -> /blog/
    $dirBase = Join-Path $root $rel.TrimStart('/')
    if ($rel -ne '/' -and -not $rel.EndsWith('/') -and (Test-Path $dirBase -PathType Container) -and (Test-Path (Join-Path $dirBase 'index.html'))) {
        $ctx.Response.StatusCode = 301
        $ctx.Response.RedirectLocation = $rel + '/'
        $ctx.Response.Close()
        continue
    }
    $file = Resolve-Path-GH $rel
    if ($file) {
        $bytes = [IO.File]::ReadAllBytes($file)
        $ext = [IO.Path]::GetExtension($file)
        $map = @{'.html'='text/html'; '.css'='text/css'; '.js'='application/javascript'; '.svg'='image/svg+xml'; '.json'='application/json'; '.webp'='image/webp'; '.avif'='image/avif'; '.png'='image/png'; '.jpeg'='image/jpeg'; '.ico'='image/x-icon'}
        $ctx.Response.ContentType = if ($map.ContainsKey($ext)) { $map[$ext] } else { 'application/octet-stream' }
        $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
        $nf = Join-Path $root '404.html'
        if (Test-Path $nf) {
            $bytes = [IO.File]::ReadAllBytes($nf)
            $ctx.Response.StatusCode = 404
            $ctx.Response.ContentType = 'text/html'
            $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } else { $ctx.Response.StatusCode = 404 }
    }
    $ctx.Response.Close()
}
