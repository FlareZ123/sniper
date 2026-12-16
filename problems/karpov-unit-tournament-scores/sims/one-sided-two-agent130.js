// Agent 130: deterministic constructive proof checker, no dependencies.
function realize(d) {
  const n=d.length, D=d.map((x,i)=>x-i);
  if(d.some((x,i)=>!Number.isInteger(x)||x<0||x>=n||(i&&x<d[i-1]))||D.some(x=>x<-2)) throw Error("not in theorem");
  let s=0; for(const x of D){s+=x;if(s<0)throw Error("negative prefix");}if(s!==0)throw Error("nonzero total");
  const pending=[], unmatched=[], neighbors=new Map(), sinks=new Map(), positive=[];
  const adj=Array.from({length:n},()=>new Map());
  function add(a,b){if(a===b)throw Error("loop");adj[a].set(b,(adj[a].get(b)||0)+1);adj[b].set(a,(adj[b].get(a)||0)+1);}
  function remove(a,b){for(const [u,v] of [[a,b],[b,a]]){let x=adj[u].get(v);if(!x)throw Error("missing edge");if(x===1)adj[u].delete(v);else adj[u].set(v,x-1);}}
  function pair(a,b){add(a,b);pending.push([a,b]);}
  function pathComponents(){let seen=new Set(), comp=new Map(), k=0;
    for(const a of positive)if(!seen.has(a)){let q=[a],vc=0,ec=0;seen.add(a);
      for(let j=0;j<q.length;j++){let v=q[j];comp.set(v,k);vc++;ec+=adj[v].size;if(adj[v].size>2)throw Error("branch");for(let u of adj[v].keys())if(!seen.has(u)){seen.add(u);q.push(u);}}
      if(ec!==2*(vc-1))throw Error("cycle");k++;
    }return comp;
  }
  function checkState(){let comp=pathComponents(), seen=new Set();for(let v of unmatched){if(adj[v].size>1||seen.has(comp.get(v)))throw Error("bad unmatched");seen.add(comp.get(v));}}
  for(let i=0;i<n;){
    if(D[i]>0){
      let run=[];while(i<n&&D[i]>0){run.push(i);positive.push(i);i++;}
      run.sort((a,b)=>D[a]-D[b]||a-b);let left=[];
      if(run.length%2){let v=run.shift();if(D[v]!==1)throw Error("odd run");left.push(v);}
      for(let j=0;j<run.length;j+=2){let a=run[j],b=run[j+1];if(D[b]-D[a]>1)throw Error("gap");for(let k=0;k<D[a];k++)pair(a,b);if(D[b]>D[a])left.push(b);}
      for(let j=1;j<left.length;j+=2)pair(left[j-1],left[j]);
      if(left.length%2)unmatched.push(left[left.length-1]);
    } else {
      if(D[i]===-1){
        if(!unmatched.length){if(!pending.length)throw Error("no stub");let [a,b]=pending.pop();remove(a,b);
          if(adj[a].size>1){[a,b]=[b,a];}if(adj[a].size>1)throw Error("internal split");unmatched.push(a);sinks.set(i,[b]);
        }else sinks.set(i,[unmatched.pop()]);
      }else if(D[i]===-2){
        if(pending.length)sinks.set(i,pending.pop());
        else {if(unmatched.length<2)throw Error("too few stubs");let a=unmatched.pop(),b=unmatched.pop();add(a,b);sinks.set(i,[a,b]);}
      }i++;
    }checkState();
  }
  if(pending.length||unmatched.length)throw Error("unused stubs");
  const order=[], seen=new Set();
  for(let a of positive)if(!seen.has(a)&&adj[a].size<=1){let u=a;while(u!==undefined){seen.add(u);order.push(u);u=[...adj[u].keys()].find(v=>!seen.has(v));}}
  if(order.length!==positive.length)throw Error("not paths");
  const rank=new Map(order.map((v,i)=>[v,i]));
  const intervals=[...sinks].map(([v,nb])=>{if(nb.some(u=>u>=v))throw Error("late source");let ii=nb.map(u=>rank.get(u)).sort((a,b)=>a-b);if(ii[ii.length-1]-ii[0]+1!==ii.length)throw Error("noninterval");return {v,l:ii[0],r:ii[ii.length-1]};}).sort((a,b)=>a.l-b.l||a.r-b.r||a.v-b.v);
  for(let i=1;i<intervals.length;i++)if(intervals[i].r<intervals[i-1].r)throw Error("nonmonotone");
  const A=[],B=[],Z=D.flatMap((x,i)=>x===0?[i]:[]);
  A.push(...Z);for(let i=0;i<order.length;i++){A.push(order[i]);for(let t of intervals)if(t.r===i)A.push(t.v);}
  for(let i=order.length-1;i>=0;i--){B.push(order[i]);for(let j=intervals.length-1;j>=0;j--)if(intervals[j].l===i)B.push(intervals[j].v);}
  B.push(...Z.slice().reverse());
  return [A,B,Array.from({length:n},(_,i)=>n-1-i)];
}
function validate(d, ballots){const n=d.length, ranks=ballots.map(b=>{if(b.length!==n||new Set(b).size!==n||b.some(v=>!Number.isInteger(v)||v<0||v>=n))throw Error("bad ballot");let r=[];b.forEach((v,i)=>r[v]=i);return r;});let score=Array(n).fill(0);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){let v=ranks.reduce((a,r)=>a+Number(r[i]<r[j]),0);if(v===0||v===3)throw Error("unanimity");score[v===2?i:j]++;}if(score.some((x,i)=>x!==d[i]))throw Error("wrong score");}
function* landau(n){const total=n*(n-1)/2;let d=[];function* rec(i,s,lo){if(i===n){if(s===total)yield d.slice();return;}for(let x=lo;x<n;x++){let t=s+x;if(t<i*(i+1)/2)continue;if(t+(n-i-1)*x>total)break;if(t+(n-i-1)*(n-1)<total)continue;d.push(x);yield*rec(i+1,t,x);d.pop();}}yield*rec(0,0,0);}
function main(N=12){let result=[];for(let n=1;n<=N;n++){let total=0,pass=0,strict=0;for(let d of landau(n)){total++;let D=d.map((x,i)=>x-i);if(D.every(x=>x>=-2)){validate(d,realize(d));pass++;if(Math.max(...D)>2)strict++;}}result.push({n,total,pass,strict});}return result;}
if(typeof module!=="undefined"){module.exports={realize,validate,landau,main};if(require.main===module)console.log(JSON.stringify(main(Number(process.argv[2]||12)),null,2));}
