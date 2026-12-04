// Agent7: literal three-label expression construction and heavy-core replay. No external dependencies.
function check(q) {
  let nv=0; const R=new Set(), expected=new Map(), sp=[];
  const vertex=(resource=true)=>{const v=nv++;if(resource)R.add(v);return v};
  const t=vertex(false);
  const leaf=(v,l)=>({op:"leaf",cs:[0,1,2].map(i=>i===l?[v]:[]),ch:[]});
  const union=(a,b)=>({op:"union",cs:a.cs.map((s,i)=>s.concat(b.cs[i])),ch:[a,b]});
  const rename=(a,i,j)=>{const cs=a.cs.map(s=>s.slice());cs[j].push(...cs[i]);cs[i]=[];return {op:"rename",cs,ch:[a],i,j}};
  const join=(a,i,j)=>({op:"join",cs:a.cs,ch:[a],i,j});
  const pack=(vs,l)=>vs.map(v=>leaf(v,l)).reduce((a,b)=>union(a,b));
  const split=(a,b)=>sp.push({op:"rename",i:b,j:a});
  const drop=(vs,l)=>{if(vs.length)sp.push({op:"union",side:pack(vs,l)})};
  const J=(i,j)=>sp.push({op:"join",i,j});
  let steps=0;
  for(let p=0;p<q-1;p++){
    const d=q-p,m=q-p-1;
    const B=Array.from({length:m},()=>vertex()), C=Array.from({length:m},()=>vertex());
    const groups=[];
    for(let n=q-1;n>0;n=Math.floor(n/2)){
      const x=vertex(), fillers=Array.from({length:Math.ceil(n/2)-1},()=>vertex());
      groups.push({x,fillers});expected.set(x,d);steps++;
    }
    const dummy=groups.slice(1).map(()=>vertex(false));
    split(0,1);split(0,2);J(1,2);drop(C,2);split(0,2);J(2,1);drop(B,1);
    for(let j=0;j<groups.length;j++){
      if(j){split(2,1);J(2,1);drop([dummy[j-1]],1)}
      split(2,1);for(const v of groups[j].fillers)drop([v],1);
      J(1,0);drop([groups[j].x],1);
    }
  }
  const sink=Array.from({length:q},()=>vertex());drop(sink,0);
  let root=leaf(t,0);
  for(const z of sp.slice().reverse())root=z.op==="rename"?rename(root,z.i,z.j):z.op==="join"?join(root,z.i,z.j):union(root,z.side);
  const cols=new Map(), neighbors=new Set(), joins=[];
  const visit=(z,anc)=>{z.depth=anc.length;if(z.op==="join"){
    joins.push([z,anc]);const i=z.cs[z.i].includes(t)?z.j:z.cs[z.j].includes(t)?z.i:-1;
    if(i>=0)for(const v of z.cs[i])if(R.has(v))neighbors.add(v);
  }for(const c of z.ch)visit(c,anc.concat(z))};
  visit(root,[]);
  function upper(z,anc,B){
    const u=new Set(), v=B[0];
    for(const a of anc.concat(z))if(a.op==="join"){
      const i=a.cs[a.i].includes(v)?a.j:a.cs[a.j].includes(v)?a.i:-1;
      if(i>=0)for(const w of a.cs[i])if(R.has(w))u.add(w);
    }return u;
  }
  function free(C){return C.filter(v=>R.has(v)&&!cols.has(v))}
  function heavy(z,C){
    while(z.ch.length){
      const allowed=new Set(C), choices=[];
      for(const c of z.ch)for(const s of c.cs)if(s.length&&allowed.has(s[0])){
        const f=free(s);if(f.length)choices.push({c,s,n:f.length,lo:Math.min(...f)});
      }
      choices.sort((a,b)=>b.n-a.n||a.lo-b.lo);
      if(!choices.length)throw Error("no heavy child");
      ({c:z,s:C}=choices[0]);
    }return C[0];
  }
  function core(z,A){
    let best=null, depth=-1;const allowed=new Set(A);
    const rec=c=>{for(const s of c.cs)if(s.length&&allowed.has(s[0])&&s.filter(v=>R.has(v)).length>=q&&c.depth>depth){best=s;depth=c.depth}for(const d of c.ch)rec(d)};rec(z);return best;
  }
  for(const [z,anc] of joins)for(const [a,b] of [[z.i,z.j],[z.j,z.i]]){
    const A=z.cs[a],B=z.cs[b];if(!A.length||!B.length)continue;
    const U=upper(z,anc,B),large=A.filter(v=>R.has(v)).length>=q,C=large?core(z,A):A;
    while(true){
      const used=new Set([...U].map(v=>cols.get(v)));
      let d=1;while(d<=q&&used.has(d))d++;
      const f=free(C);if(d>q||!f.length)break;
      const x=large?Math.min(...f):heavy(z,A);if(cols.has(x)||!R.has(x))throw Error("invalid choice");cols.set(x,d);
    }
  }
  for(const v of R)if(!cols.has(v))cols.set(v,1);
  if(neighbors.size!==expected.size||[...expected].some(([v,d])=>!neighbors.has(v)||cols.get(v)!==d))throw Error("witness mismatch q="+q);
  const palette=new Set([...neighbors].map(v=>cols.get(v)));
  if(palette.size!==q-1||palette.has(1)||steps!==(q-1)*Math.ceil(Math.log2(q)))throw Error("palette mismatch");
  return {q,vertices:nv,joins:joins.length,degree:neighbors.size,palette:palette.size};
}
for(let q=2;q<=16;q++)console.log(JSON.stringify(check(q)));
