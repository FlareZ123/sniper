// Direct checks of all constructive lower-bound colorings (no solver).
function block(i,m){return Math.min(Math.floor(i/2),Math.floor(m/2)-1)}
function label(i,j,m,n,torus){
  if(torus && (m%2||n%2)){
    if((m%2&&i===m-1)||(n%2&&j===n-1))return "cross";
    return Math.floor(i/2)+","+Math.floor(j/2);
  }
  if(j===n-1&&n%2)return "row";
  return block(i,m)+","+Math.floor(j/2);
}
let total=0;
for(let m=5;m<=25;m++)for(let n=2;n<=24;n++)for(const torus of [false,true]){
  if(torus&&n<5)continue;
  const labels=new Set();
  for(let i=0;i<m;i++)for(let j=0;j<n;j++){
    const c=label(i,j,m,n,torus);labels.add(c);
    let ngh=[[(i+m-1)%m,j],[(i+1)%m,j]];
    if(torus||j>0)ngh.push([i,(j+n-1)%n]);
    if(torus||j+1<n)ngh.push([i,(j+1)%n]);
    if(ngh.filter(([x,y])=>label(x,y,m,n,torus)===c).length<Math.ceil(ngh.length/2))throw Error("majority "+[m,n,torus,i,j]);
  }
  const expected=Math.floor(m/2)*Math.floor(n/2)+(torus?(m%2||n%2?1:0):n%2);
  if(labels.size!==expected)throw Error("count "+[m,n,torus,labels.size,expected]);
  total++;
}
console.log("Passed "+total+" constructive coloring tests.");
