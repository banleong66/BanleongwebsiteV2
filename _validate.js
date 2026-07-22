const fs = require('fs');
const path = require('path');
const dir = "C:\\Users\\hlam6\\OneDrive\\Desktop\\Ban Leong Website\\ban-leong-redesign";
const files = ['index.html','about.html','services.html','renewal-dashboard.html','renewal-flow.html','privacy.html'];
const VOID = new Set(['area','base','br','col','embed','hr','img','input','link','meta','param','source','track','wbr']);
function check(file){
  const html = fs.readFileSync(path.join(dir,file),'utf8');
  const re = /<(\/?)([a-zA-Z][a-zA-Z0-9-]*)([^>]*?)(\/?)>/g;
  const stack = [];
  let m, errors = [];
  while((m = re.exec(html))){
    const closing = m[1] === '/';
    const tag = m[2].toLowerCase();
    const selfClose = m[4] === '/';
    if(VOID.has(tag)) continue;
    if(tag === '!doctype') continue;
    if(closing){
      if(stack.length === 0){ errors.push('Unexpected </'+tag+'>'); continue; }
      const top = stack.pop();
      if(top !== tag){ errors.push('Expected </'+top+'> got </'+tag+'>'); stack.push(top); }
    } else {
      if(selfClose) continue;
      stack.push(tag);
    }
  }
  return {file, unclosed: stack.slice(-8), errors};
}
files.forEach(f=>{
  const r = check(f);
  console.log('=== '+r.file+' ===');
  if(r.unclosed.length) console.log('  UNCLOSED:', r.unclosed.join(' > '));
  if(r.errors.length) console.log('  ERRORS:', r.errors.join(' | '));
  if(!r.unclosed.length && !r.errors.length) console.log('  OK balanced');
});
