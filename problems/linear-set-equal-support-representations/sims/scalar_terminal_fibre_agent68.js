// Agent68 independent exhaustive scalar-terminal fibre diagnostic; node scalar_terminal_fibre_agent68.js
function scalarTerminalCheck(){
  const cfgs=[[2,3,[1,1,0]],[2,4,[1,1,0,0]],[2,5,[1,0,1,0,0]],[3,3,[2,2,0]],[3,4,[2,1,0,0]]];
  const out=[];
  for(const [p,b,mod] of cfgs){
    const N=p**b,words=Math.ceil(N/32);
    const digits=Array.from({length:N},(_,x)=>{const a=[];for(let i=0;i<b;i++){a.push(x%p);x=Math.floor(x/p)}return a});
    const add=new Uint8Array(N*N),mul=new Uint8Array(N*N);
    const enc=a=>a.reduceRight((x,y)=>x*p+y,0);
    for(let i=0;i<N;i++)for(let j=0;j<N;j++){
      add[i*N+j]=enc(digits[i].map((x,k)=>(x+digits[j][k])%p));
      const a=Array(2*b-1).fill(0);
      for(let k=0;k<b;k++)for(let l=0;l<b;l++)a[k+l]=(a[k+l]+digits[i][k]*digits[j][l])%p;
      for(let k=2*b-2;k>=b;k--)for(let l=0;l<b;l++)a[k-b+l]=(a[k-b+l]+p*p-a[k]*mod[l])%p;
      mul[i*N+j]=enc(a.slice(0,b));
    }
    const pow=(x,e)=>{let r=1;while(e){if(e&1)r=mul[r*N+x];x=mul[x*N+x];e>>=1}return r};
    for(let x=1;x<N;x++)if(pow(x,N-1)!==1)throw Error(`not field ${p},${b}`);
    const contrib=Array.from({length:b-1},(_,j)=>Array.from({length:N},(_,a)=>Uint8Array.from({length:N-1},(_,i)=>mul[a*N+pow(i+1,p**(j+1)-1)])));
    const zero=new Uint8Array(N-1),work=Array.from({length:b},()=>new Uint8Array(N-1));
    const keyOf=arr=>{const mask=new Uint32Array(words);for(const y of arr)mask[y>>>5]|=1<<(y&31);return Array.from(mask).join(",")};
    const target=new Map();
    for(let w=0;w<N;w++)if(w!==1){
      let slopes=new Uint8Array(N-1);
      for(let j=0;j<b-1;j++){const v=contrib[j][j===0?w:1];for(let i=0;i<N-1;i++)slopes[i]=add[slopes[i]*N+v[i]]}
      const expect=b===3?(w!==0&&pow(w,(N-1)/(p-1))===1?1:2):b===4?(w!==0&&pow(w,p+1)===1?1:2):2;
      const key=keyOf(slopes);
      if(!target.has(key))target.set(key,{expect,seen:0});
      else if(target.get(key).expect!==expect)throw Error("inconsistent prediction");
    }
    let maps=0;
    function rec(j,prev){
      if(j===b-1){maps++;const k=keyOf(prev);if(target.has(k))target.get(k).seen++;return}
      const next=work[j];
      for(let a=0;a<N;a++){const v=contrib[j][a];for(let i=0;i<N-1;i++)next[i]=add[prev[i]*N+v[i]];rec(j+1,next)}
    }
    rec(0,zero);
    let one=0,two=0;
    for(const z of target.values()){
      if(z.seen!==z.expect*(N-1)/(p-1))throw Error(`count mismatch ${p},${b},${JSON.stringify(z)}`);
      if(z.expect===1)one++;else two++;
    }
    out.push({p,b,maps,distinctTargetSupports:target.size,one,two});
  }
  return out;
}
console.log(JSON.stringify(scalarTerminalCheck(),null,2));
