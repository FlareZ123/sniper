import assert from "node:assert/strict";
export function exact(m,n) {
  if(Math.min(m,n)===3)return Math.max(m,n);
  const a=Math.floor(m/2),b=Math.floor(n/2);
  if(m%2===0&&n%2===0)return a*b;
  if(m%2!==n%2)return a*b+1;
  return a*b+Math.max(1,Math.floor((Math.min(m,n)-3)/12));
}
function blocks(n,k) {
  const arr=[];let pos=0;
  for(let i=0;i<k;i++){let size=i===0?n-3*(k-1):3;arr.push(Array.from({length:size},(_,j)=>pos+j));pos+=size;}
  return arr;
}
function segments(arr){
  const ans=[];let i=0;
  while(arr.length-i>3){ans.push(arr.slice(i,i+2));i+=2;}
  if(i<arr.length)ans.push(arr.slice(i));
  return ans;
}
function tile(row,col,result){
  for(const rr of segments(row))for(const cc of segments(col))result.push(rr.flatMap(x=>cc.map(y=>[x,y])));
}
function range(n){return Array.from({length:n},(_,i)=>i)}
export function staggered(m,n){
  const k=1+4*Math.floor((Math.min(m,n)-3)/12),t=(k-1)/4;
  const r=blocks(m,k),c=blocks(n,k),ans=[];
  if(k===1){tile(r[0],c[0],ans);return ans;}
  for(let i=0;i<k;i++)for(let j=0;j<t;j++){
    const x=(2*i+4*j)%k;
    tile([...r[i],...r[(i+1)%k]],[...c[x],...c[(x+1)%k]],ans);
  }
  for(let i=0;i<k;i++){const hole=(2*i-3+k)%k;tile(r[i],c[hole],ans);}
  return ans;
}
export function partition(m,n){
  const ans=[];
  if(m===3){for(let j=0;j<n;j++)ans.push(range(m).map(i=>[i,j]));return ans;}
  if(n===3){for(let i=0;i<m;i++)ans.push(range(n).map(j=>[i,j]));return ans;}
  if(m%2&&n%2&&Math.floor((Math.min(m,n)-3)/12)>1)return staggered(m,n);
  const r=range(m-m%2),c=range(n-n%2);
  tile(r,c,ans);
  if(m%2||n%2){
    const cross=[];
    if(m%2)for(let y=0;y<n;y++)cross.push([m-1,y]);
    if(n%2)for(let x=0;x<m-m%2;x++)cross.push([x,n-1]);
    ans.push(cross);
  }
  return ans;
}
export function check(m,n,classes,expected) {
  assert.equal(classes.length,expected);
  const owner=Array(m*n).fill(-1);
  classes.forEach((g,k)=>g.forEach(([i,j])=>{
    assert(i>=0&&i<m&&j>=0&&j<n);const id=i*n+j;
    assert.equal(owner[id],-1);owner[id]=k;
  }));
  assert(owner.every(x=>x>=0));
  for(let i=0;i<m;i++)for(let j=0;j<n;j++){
    const k=owner[i*n+j];
    const neighbors=[[(i+1)%m,j],[(i+m-1)%m,j],[i,(j+1)%n],[i,(j+n-1)%n]];
    assert(neighbors.filter(([x,y])=>owner[x*n+y]===k).length>=2);
  }
}
let cases=0,staggeredCases=0;
for(let m=3;m<=101;m++)for(let n=m;n<=101;n++){
  check(m,n,partition(m,n),exact(m,n));cases++;
  if(m>=5&&m%2&&n%2){
    check(m,n,staggered(m,n),Math.floor(m/2)*Math.floor(n/2)+Math.floor((m-3)/12));staggeredCases++;
  }
}
console.log(JSON.stringify({cases,staggeredCases,firstCounterexample:exact(27,27),formulaAt101:exact(101,101)}));
