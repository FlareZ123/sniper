// Node.js, no dependencies. Exact arithmetic certificate for mixed-prime obstruction.
function verify() {
  const rows=[
    [2,[1,1,0,0,0,1,0,0,1,0],1,[3,11,31]],
    [3,[-1,1,1,-1,0,0,-1,0,-1,0],1,[2,11,61]],
    [5,[1,2,-1,-2,1,1,2,2,-2,2],24,[11,71,521]],
    [7,[3,1,1,-3,-1,-2,-2,-2,-2,1],1,[2,3,11,191,2801]],
    [67,[30,-22,32,-28,-16,-30,4,-18,-22,31],11,[2,3,17,421,761,26881,47161]],
    [101,[14,32,-28,20,34,39,-48,-13,27,40],10,[2,3,5,11,17,31,491,1381,9367291]],
    [127,[45,-17,-61,-24,-22,-50,53,38,-51,53],1,[2,3,7,11,41,262209281,572311]],
    [211,[-103,-30,-99,-83,-80,58,24,7,46,11],1,[2,3,5,7,11,53,1361,2441,73471,292661]],
    [229,[-45,-40,-103,-56,37,78,23,-31,-111,49],4,[2,3,5,11,19,23,251101831,547620341]],
    [241,[64,-7,59,18,77,-6,-39,-8,79,33],300,[2,11,61,811,11106421,4142371]],
    [331,[152,128,77,-153,-20,-78,-47,70,-134,33],1,[2,3,5,11,83,48571,63601,37861,246391]],
    [373,[-63,-164,59,-60,-137,-157,162,-18,177,26],8,[3,11,17,31,41,461,1021381,19408913261]],
    [419,[-107,-132,66,129,139,-201,166,124,-54,80],33,[2,5,7,19,31,4861,996625831,1265101]],
    [503,[110,-75,-203,166,159,125,-143,-161,76,114],1,[2,3,7,11,251,5807867551,64141071121]],
    [523,[14,-64,202,140,5,49,189,245,163,153],3,[2,3,11,29,31,41,131,1471,3491,3631,21472771]],
    [599,[287,-9,-61,56,-126,-123,78,-90,236,166],3,[2,5,11,13,23,41,181,811,2221,4271,5278271]],
    [601,[-52,288,-18,-14,243,39,-134,21,-40,97],6,[2,5,7,11,43,61,491,6481,26136721201]],
    [863,[305,352,-65,-224,-119,171,391,187,-100,377],1,[2,3,11,61,181,431,911,3360031,827607071]],
    [907,[-256,-83,-26,105,-441,426,171,129,-356,314],1,[2,3,11,31,151,227,12641,1986798661,53477261]],
    [997,[284,16,-30,-175,363,4,438,-195,185,350],4,[2,3,11,83,499,2141,8641,461955121,10384571]]
  ];
  const f=[1,-1,1,-1,0,0,-1,1,-1,1,-1,1,-1,1,-1,0,0,-1,1,-1,1];
  function ok(x,msg){if(!x)throw Error(msg)}
  function mod(a,m){return ((a%m)+m)%m}
  function same(a,b){return a.length===b.length&&a.every((x,i)=>x===b[i])}
  function prime(p){if(p<2n)return false;for(let i=2n;i*i<=p;i++)if(p%i===0n)return false;return true}
  function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
  function lcm(a,b){return a/gcd(a,b)*b}
  function conv(a,b,m){let c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=mod(c[i+j]+a[i]*b[j],m);return c}
  function mul(a,b,g,m){let d=g.length-1,c=conv(a,b,m);for(let i=c.length-1;i>=d;i--){let t=c[i];for(let j=0;j<d;j++)c[i-d+j]=mod(c[i-d+j]-t*g[j],m)}while(c.length<d)c.push(0);return c.slice(0,d)}
  function power(n,g,m){let d=g.length-1,r=Array(d).fill(0),a=r.slice();r[0]=1;a[1]=1;while(n){if(n&1n)r=mul(r,a,g,m);n>>=1n;if(n)a=mul(a,a,g,m)}return r}
  function trim(a){while(a.length&&a.at(-1)===0)a.pop();return a}
  function inv(a,p){for(let i=1;i<p;i++)if(mod(i*a,p)===1)return i;throw Error("inverse")}
  function rem(a,b,p){a=trim(a.map(x=>mod(x,p)));b=trim(b.map(x=>mod(x,p)));let v=inv(b.at(-1),p);while(a.length>=b.length){let k=a.length-b.length,t=mod(a.at(-1)*v,p);for(let j=0;j<b.length;j++)a[k+j]=mod(a[k+j]-t*b[j],p);trim(a)}return a}
  function pgcd(a,b,p){a=trim(a.map(x=>mod(x,p)));b=trim(b.map(x=>mod(x,p)));while(b.length){[a,b]=[b,rem(a,b,p)]}return a}
  function valuation(a,p){let n=0;while(a%p===0n){a/=p;n++}return n}
  let previous=[],L=1n,result=[];
  for(const [p,coeff,index,primes] of rows){
    const P=BigInt(p),g=[...coeff,1].map(x=>mod(x,p)),rec=g.slice().reverse().map(x=>mod(x*inv(g[0],p),p));
    ok(prime(P)&&!same(g,rec)&&same(conv(g,rec,p),f.map(x=>mod(x,p))),`factor ${p}`);
    const x=Array(10).fill(0);x[1]=1;const one=Array(10).fill(0);one[0]=1;
    ok(same(power(P**10n,g,p),x),`Frobenius ${p}`);
    for(const j of [2n,5n]){let b=power(P**j,g,p);b[1]=mod(b[1]-1,p);ok(pgcd(g,b,p).length===1,`irreducible ${p} ${j}`)}
    const h=(P**10n-1n)/BigInt(index);ok(h*BigInt(index)===P**10n-1n,`index ${p}`);
    let unfactored=h;
    ok(same(power(h,g,p),one),`order upper ${p}`);
    for(const l of primes){const q=BigInt(l);ok(prime(q)&&unfactored%q===0n,`prime factor ${p} ${l}`);while(unfactored%q===0n)unfactored/=q;ok(!same(power(h/q,g,p),one),`order lower ${p} ${l}`)}
    ok(unfactored===1n,`complete factorization ${p}`);
    const lift=power(h,f,p*p);ok(lift.every((z,i)=>mod(z-Number(i===0),p)===0),`lift ${p}`);
    const b=lift.map((z,i)=>mod((z-Number(i===0))/p,p));
    ok(pgcd(f,b,p).length===1,`unit b ${p}`);
    if(p===2){let c=mul(b,b,f,2).map((z,i)=>mod(z+b[i],2));ok(pgcd(f,c,p).length===1,"unit c 2");ok(3n*(1023n+64n+256n)<4n*1023n,"dyadic bound");}
    else {
      const v=valuation(L,P);ok(v===Number(p===3),`shared principal exponent ${p}`);
      let D=L;for(const q of previous)D*=q**BigInt(valuation(h,q));const d=gcd(h,D);
      const k=p===3?3n:1n, M=2n*P**(k+4n);
      ok(324n*(d+M)<25n*h,`coset second moment ${p}`);
      const hiN=p===3?h+2n*486n+6n*1458n:h+(P-1n)*2n*P**5n;
      const hiD=(p===3?9n:P)*h;
      ok(18n*hiN<5n*hiD,`principal subgroup ${p}`);
      result.push({p,h:h.toString(),d:d.toString(),v,boundSquared:`${d+M}/${h}`,high:`${hiN}/${hiD}`});
    }
    previous.push(P);L=lcm(L,h);
  }
  return result;
}
console.log(JSON.stringify(verify(),null,2));
