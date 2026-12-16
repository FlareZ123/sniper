import assert from "node:assert/strict";
const range=n=>Array.from({length:n},(_,i)=>i);
function blocks(arr){const ans=[];let i=0;while(arr.length-i>3){ans.push(arr.slice(i,i+2));i+=2}if(i<arr.length)ans.push(arr.slice(i));return ans}
function put(ys,xs,ans){for(const yy of blocks(ys))for(const xx of blocks(xs))ans.push(yy.flatMap(y=>xx.map(x=>[x,y])))}
function exact(m,n,ordinary){
  const a=Math.floor(m/2);
  if(n===1)return a;
  if(m===3)return ordinary&&n===2?3:n;
  if(!ordinary)return a*Math.floor(n/2)+(n%2);
  return n%2?a*(n+1)/2+1:a*(n/2+1)+(m%2);
}
function construct(m,n,ordinary){
  const ans=[],xs=range(m);
  if(n===1){for(const x of blocks(xs))ans.push(x.map(i=>[i,0]));return ans;}
  if(m===3){
    if(ordinary&&n===2)for(let x=0;x<m;x++)ans.push([[x,0],[x,1]]);
    else for(let y=0;y<n;y++)ans.push(xs.map(x=>[x,y]));
    return ans;
  }
  if(!ordinary){
    const paired=n-n%2;
    put(range(paired),xs,ans);
    if(n%2)ans.push(xs.map(x=>[x,n-1]));
    return ans;
  }
  const col=range(m-(n%2===0?m%2:0));
  if(col.length<m)ans.push(range(n).map(y=>[m-1,y]));
  for(const y of [0,n-1])for(const x of blocks(col))ans.push(x.map(i=>[i,y]));
  const interior=range(n-2).map(i=>i+1);
  if(n%2){const y=interior.pop();ans.push(col.map(x=>[x,y]));}
  if(interior.length)put(interior,col,ans);
  return ans;
}
function verify(m,n,ordinary,groups){
  assert.equal(groups.length,exact(m,n,ordinary));
  const owner=Array(m*n).fill(-1);
  groups.forEach((g,k)=>g.forEach(([x,y])=>{assert(x>=0&&x<m&&y>=0&&y<n);const i=y*m+x;assert.equal(owner[i],-1);owner[i]=k;}));
  assert(owner.every(x=>x>=0));
  for(let y=0;y<n;y++)for(let x=0;x<m;x++){
    const ns=[[(x+1)%m,y],[(x+m-1)%m,y]];
    if(y>0)ns.push([x,y-1]);if(y+1<n)ns.push([x,y+1]);
    const d=ns.filter(([i,j])=>owner[j*m+i]===owner[y*m+x]).length;
    assert(d>=Math.ceil((ns.length-(ordinary?1:0))/2));
  }
}
let cases=0;
for(let m=3;m<=101;m++)for(let n=1;n<=101;n++)for(const ordinary of [false,true]){
  verify(m,n,ordinary,construct(m,n,ordinary));cases++;
}
console.log(JSON.stringify({cases}));
