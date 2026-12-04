// Exact integer replay of the terminal-cap construction. Run: node terminal-cap-lower-agent35.js
function verify(K,even){
const word=[],tail=[],path=[];
const add=(...s)=>word.push(...s);
for(let i=1;i<=6;i++)path.push("e"+i,"o"+i);
path.push("y0");for(let j=1;j<=K;j++)path.push("z"+j,"y"+j);
path.push("u","w");if(even)path.push("v");
add("o1","e1");for(let i=1;i<=5;i++)add("o"+(i+1),"e"+(i+1),"o"+i,"e"+i);
add("y0","o6","e6","y1","z1","y0","o6","y2","z2","y1","z1","y0");
for(let j=1;j<=K-2;j++)add("y"+(j+2),"z"+(j+2),"y"+(j+1),"z"+(j+1),"y"+j,"z"+j);
add("u","y"+K,"z"+K,"y"+(K-1),"z"+(K-1));
if(even)add("v","w","u","y"+K,"z"+K,"v","w","u","y"+K,"v","w","u","v","w");
else add("w","u","y"+K,"z"+K,"w","u","y"+K,"w","u","w");
tail.push("e1","e2","e1","e3","e4","e2","o1","e3","o2","e5","e4","o3","e5","o4","e6","e6","o5");
for(let j=1;j<=K;j++)tail.push("z"+j,"z"+j,"y"+(j-1));
tail.push("w","w","u");if(even)tail.push("v");add(...tail.reverse());
const m=word.length,n=path.length;
function ok(x,msg){if(!x)throw Error(K+" "+even+" "+msg);}
ok(m===Math.floor(9*n/2)-10,"length");
const times=Object.fromEntries(path.map(v=>[v,[]]));word.forEach((v,i)=>times[v].push(i+1));
for(const v of path){const k=v[0]==="e"||v[0]==="y"?4:v[0]==="o"?3:v==="w"?6:5;ok(times[v].length===k,"count "+v);}
for(let i=0;i<n-1;i++){
let a=times[path[i]],b=times[path[i+1]];if(a.length>b.length)[a,b]=[b,a];
ok(b.length===a.length+1,"adjacent counts");
for(let j=0;j<a.length;j++){ok(a[j]<b[j],"interlace a<b");if(j+1<a.length)ok(b[j]<a[j+1],"interlace b<a");}
const p=a.length,D=b[p-2]-(m+1-b[p-1])-(m+1-b[p])-(p-1);
ok(D<=0,"slack "+path[i]+" "+path[i+1]+" "+D);
}
return n-1;
}
let tests=0;for(let k=2;k<=100;k++)for(const e of [false,true])tests+=verify(k,e);for(const e of [false,true])tests+=verify(1000,e);console.log('PASS '+tests+' edges');
