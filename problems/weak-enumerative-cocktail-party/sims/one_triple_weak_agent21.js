// Exact exhaustive weak ECC of K(2,2,3); no dependencies.
function verifyTripleWeak() {
  const pc = x => { let n=0; for(;x;x&=x-1)n++; return n; };
  const expected=[[1,45,6,45],[65,2925,6,90],[1201,54045,6,54],[705,31725,18,27],[6,270,196,216]];
  const rows=[];
  for(let q=3;q<=7;q++){
    const full=(1<<q)-1, all=(1<<(q*(q-1)/2))-1;
    const masks=[], cover=[];
    for(let m=0;m<=full;m++)if(pc(m)===3){
      masks.push(m);let c=0,b=0;
      for(let i=0;i<q;i++)for(let j=i+1;j<q;j++,b++)if((m>>i&1)&&(m>>j&1))c|=1<<b;
      cover.push(c);
    }
    const choices=masks.map(a=>masks.map(b=>{
      const cnt=Array(1<<q).fill(0);
      for(let x=0;x<q;x++)if(a>>x&1)for(let y=0;y<q;y++)if(b>>y&1)cnt[(1<<x)|(1<<y)]++;
      return cnt.flatMap((n,m)=>n?[[m,n]]:[]);
    }));
    let leaves=0,covers=0,arrangements=0,best=Infinity,minMultiplicity=0,witness=null;
    const L=[0,0,0,0,0,0,0];
    const part=[0,0,0,1,1,2,2];
    function directCount(A){
      function f(i,used,partMask){
        if(i===7)return 1;
        if(i>0&&part[i]!==part[i-1]){used|=partMask;partMask=0;}
        let m=A[i]&~used,total=0;
        while(m){let b=m&-m;m-=b;total+=f(i+1,used,partMask|b);}
        return total;
      }
      return f(0,0,0);
    }
    function evaluate(){
      covers++;
      for(let i=1;i<7;i++)for(let j=i+1;j<7;j++){
        const rem=[];for(let t=1;t<7;t++)if(t!==i&&t!==j)rem.push(L[t]);
        for(let s=1;s<4;s++){
          const [a,b]=rem.slice(1).filter((_,t)=>t!==s-1);
          const A=[L[0],L[i],L[j],rem[0],rem[s],a,b].map(x=>masks[x]);
          let total=0;
          for(const [u,mu] of choices[rem[0]][rem[s]])for(const [v,mv] of choices[a][b])if(!(u&v)){
            const r=full^(u|v);total+=mu*mv*pc(A[0]&r)*pc(A[1]&r)*pc(A[2]&r);
          }
          if(total!==directCount(A))throw Error("count disagreement: "+A);
          arrangements++;
          if(total<best){best=total;minMultiplicity=0;witness=A;}
          if(total===best)minMultiplicity++;
        }
      }
    }
    function rec(d,lo,c){
      if(d===7){leaves++;if(c===all)evaluate();return;}
      if(pc(all^c)>3*(7-d))return;
      for(let t=lo;t<masks.length;t++){L[d]=t;rec(d+1,t,c|cover[t]);}
    }
    rec(1,0,cover[0]);
    const got=[covers,arrangements,best,minMultiplicity];
    if(got.some((v,i)=>v!==expected[q-3][i]))throw Error("unexpected census: "+q+" "+got);
    rows.push({q,leaves,covers,arrangements,min:best,minMultiplicity,witness});
  }
  return rows;
}
console.log(JSON.stringify(verifyTripleWeak(),null,2));
