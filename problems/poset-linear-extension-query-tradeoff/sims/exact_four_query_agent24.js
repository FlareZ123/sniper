"use strict";
function exactFourCertificate(){
  const cert="88ca4a92cb2084319b64b6c9541b6daaaaa81e6dbaaeaa3ffffce6532da6d456b3692f5f2db25505540eaa3f3b19b633f2b119495259b11949525964108cdcd919e96c8cf4a92ced8cfca92cd25942d12a0b4daaaaa0726f5595477fffd69b45546c97af95a254155032a8ffb1be5446c972d9a2364b96cb288e792dade4b6b50d9f6dbfaa6ed4dd2282a9143550b1affbd14971e5408a0858bf94961e64b0f2858b6bebe0a7ff55faaf10479c841ccc1cff832d96511c5a6d5555031372acaa3bffffa9d96f5f2c4cca2aa0ed79fa4b69aa6ed22b4d53752421189196a1b3cdb5f54dda9384952284aa1635ff796e3cca11434b97aad3ed569f44a9695c14dfeabf55c208f390c3dd439ff042c2162c8585842c2c4bdef87c7942c2c4b5afaaabfd555f8248485818d7d57ca98510e730c7fe071ee110710673067fe031e6152709ccddaf6bceffff4c64915502ea4fd223495271242139b6bca939527096ba5cd7fdc90aa0654fd469704a96bfd576ab859e6097887fe1a5cb6969725ef712b2a5b5bfaaa9e0490b5f55d2a61639a35f01fb861e19a1df80f984a5852d2d697bdc0aaa05d2fca8a581242979534a984ce605ec06ee0c6c6607ee02e606266603e602660";
  const cmp=(a,b)=>{for(let i=0;i<Math.min(a.length,b.length);i++)if(a[i]!==b[i])return a[i]-b[i];return a.length-b.length;};
  const keyCmp=(a,b)=>cmp(a[0],b[0])||cmp(a[1],b[1])||a[2]-b[2];
  function subsets(K,r){const res=[];function go(s,T){if(T.length===r){res.push(T);return;}for(let i=s;i<=K-(r-T.length);i++)go(i+1,T.concat(i));}go(0,[]);return res;}
  function labels(K){return [...subsets(K,3).map(S=>({S,a:-1})),...subsets(K,4).flatMap(S=>S.map(a=>({S,a})))];}
  function canonical(u,v,i){
    const U=[...new Set([...u.S,...v.S])].sort((a,b)=>a-b);
    const p=[...u.S.map(j=>U.indexOf(j)),u.a<0?-1:U.indexOf(u.a)];
    const q=[...v.S.map(j=>U.indexOf(j)),v.a<0?-1:U.indexOf(v.a)];
    const sign=cmp(p,q)<0?1:-1;
    return {key:sign===1?[p,q,U.indexOf(i)]:[q,p,U.indexOf(i)],sign};
  }
  const dict=new Map(),l7=labels(7);
  for(let u=0;u<l7.length;u++)for(let v=u+1;v<l7.length;v++)
    for(const i of l7[u].S)if(l7[v].S.includes(i)){const {key}=canonical(l7[u],l7[v],i);dict.set(JSON.stringify(key),key);}
  const keys=[...dict.values()].sort(keyCmp);
  if(keys.length!==3619||cert.length!==Math.ceil(keys.length/4))throw Error("bad certificate size");
  const bits=new Map(keys.map((k,j)=>[JSON.stringify(k),(parseInt(cert[Math.floor(j/4)],16)>>(3-j%4))&1]));
  function before(u,v,i){
    const {key,sign}=canonical(u,v,i),b=bits.get(JSON.stringify(key));
    if(b===undefined)throw Error("missing comparison");
    return sign===1?b===1:b===0;
  }
  // All potential comparison and transitivity configurations embed in ten indices.
  const l=labels(10);
  let orderedPairChecks=0,orderComparisons=0;
  for(let u=0;u<l.length;u++)for(let v=0;v<l.length;v++)if(u!==v){
    const A=l[u].S.filter(i=>l[v].S.includes(i)&&before(l[u],l[v],i));
    const a=l[u].a;
    if(a<0 ? A.length>1 : A.length>2||(A.includes(a)&&A.length>1))throw Error("bad after-set "+JSON.stringify([l[u],l[v],A]));
    orderedPairChecks++;
  }
  for(let i=0;i<10;i++){
    const L=l.filter(v=>v.S.includes(i));
    const ranks=L.map(v=>L.reduce((c,w)=>c+(w!==v&&before(w,v,i)?1:0),0));
    if(new Set(ranks).size!==L.length)throw Error("cyclic tournament "+i);
    for(let u=0;u<L.length;u++)for(let v=u+1;v<L.length;v++){
      if(before(L[u],L[v],i)!==(ranks[u]<ranks[v]))throw Error("order comparison mismatch");
      orderComparisons++;
    }
  }
  return {status:"PASS",patternBits:keys.length,labels:l.length,orderedPairChecks,orderComparisons,
    theorem:"F_4(K) = K + C(K,3) + 4 C(K,4) for all K>=1"};
}
console.log(JSON.stringify(exactFourCertificate(),null,2));
