// Agent 25: independent literal data replay. Run node carousel-review25.mjs in sims.
// This imports no author checker and parses only pinned literal data.
import {readFileSync} from "node:fs";
const names=["two-prime-power-certificates-agent50.py","carousel_five_base_cert50.py","carousel_repeated_both_certs50.py","CarouselOneSimple24.lean","CarouselFinite34.lean","CarouselFourHold2.lean"];
const source=Object.fromEntries(names.map(name=>[name,readFileSync(new URL(name,import.meta.url),"utf8")]));
function audit(src){
  const assert=(cond,msg)=>{if(!cond)throw Error(msg)};
  const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
  const rep=(x,n)=>{let y=x%n;return Math.min(y,n-y)};
  function verify(n,bs){
    const used=new Set();
    for(const block of bs){
      const k=block.length;
      assert(k>1&&n%k===0,`length ${n}/${k}`);
      let total=0;const pref=new Set();
      for(const d of block){
        assert(Number.isSafeInteger(d)&&d>0&&2*d<n&&!used.has(d),`difference ${n}/${d}`);
        assert(!pref.has(total%k),`prefix ${n}/${d}`);
        pref.add(total%k);used.add(d);total+=d;
      }
      assert(gcd(total,n)===k,`gcd ${n}/${k}`);
    }
    const free=new Set();
    for(let d=1;2*d<n;d++)if(!used.has(d)){assert(gcd(d,n)===1,`uncovered ${n}/${d}`);free.add(d)}
    return free;
  }
  function dict(s,tupleKeys=false){
    let a=s.indexOf("{",s.indexOf("CERT =")),b=s.indexOf("}",a);
    assert(a>=0&&b>a,"missing dictionary");
    let z=s.slice(a,b+1);
    z=tupleKeys?z.replace(/\((\d+),\s*(\d+)\)\s*:/g,'"'+ "$1,$2"+'":'):z.replace(/(\d+)\s*:/g,'"$1":');
    z=z.replace(/\(/g,"[").replace(/\)/g,"]").replace(/,\s*([}\]])/g,"$1");
    return JSON.parse(z);
  }
  function defs(s,prefix){
    let re=new RegExp("def "+prefix+"(\\d+) : List \\(List Nat\\) :=\\s*(\\[[\\s\\S]*?\\])(?=\\s*(?:\\n(?:def |theorem |set_option|#print|end )|$))","g");
    const result={};for(const m of s.matchAll(re))result[m[1]]=JSON.parse(m[2]);return result;
  }
  let exceptional=[];
  for(const [n,bs] of Object.entries(dict(src["two-prime-power-certificates-agent50.py"]))){verify(+n,bs);exceptional.push(+n)}
  const one=defs(src["CarouselOneSimple24.lean"],"B");assert(Object.keys(one).length===6,"six certificates");
  for(const [n,bs] of Object.entries(one)){verify(+n,bs);exceptional.push(+n)}
  const finite34=defs(src["CarouselFinite34.lean"],"blocks");assert(Object.keys(finite34).length===9,"nine A34 terminal certificates");
  for(const [n,bs] of Object.entries(finite34)){verify(+n,bs);exceptional.push(+n)}
  assert(exceptional.length===18&&new Set(exceptional).size===18,"exceptional 18");
  verify(33,[[15,10,9,16,3,4,8,6,13,12,14],[11,2,5]]);
  verify(39,[[18,11,12,17,6,10,5,3,7,9,14,15,16],[13,1,4]]);
  const five=dict(src["carousel_five_base_cert50.py"]);let fiveCount=0,requirements=0;
  function anyPair(n,frees,c,mode,spare){
    let inv=1;while(c*inv%n!==1&&inv<n)inv++;
    assert(inv<n,"invertibility");
    for(const free of frees){
      for(const a of free){let b=rep(2*a,n);if(a===b||!free.has(b))continue;
        let x=rep(a*inv,n);
        if(mode==="full"?25*x<7*n||50*x>21*n:mode==="nine"?25*x<7*n||18*x>=7*n:22*x<=7*n||22*x>=9*n)continue;
        if(!spare)return true;
        for(const z of free){let w=rep(2*z,n);if(free.has(w)&&new Set([a,b,z,w]).size===4)return true}
      }
    }
    return false;
  }
  for(const [q,partitions] of Object.entries(five)){
    const n=5*(+q),frees=partitions.map(bs=>verify(n,bs));fiveCount+=frees.length;
    for(let c=1;c<n;c++)if(gcd(c,n)===1){assert(anyPair(n,frees,c,"full",true),`five ${n}/${c}`);requirements++}
    assert(anyPair(n,frees,9,"nine",false),`five narrow ${n}`);requirements++;
    if(+q===7){assert(anyPair(n,frees,11,"eleven",true),"five eleven");requirements++}
  }
  assert(fiveCount===17&&requirements===722,"simple five count");
  let repeated=dict(src["carousel_repeated_both_certs50.py"],true),repeatedReq=0,repeatedCount=0;
  for(const [key,partitions] of Object.entries(repeated)){
    let [a,b]=key.split(",").map(Number),n=a*b,frees=partitions.map(bs=>verify(n,bs));repeatedCount+=frees.length;
    for(let c=1;c<n;c++)if(gcd(c,n)===1){assert(anyPair(n,frees,c,"full",false),`repeated ${n}/${c}`);repeatedReq++}
    assert(anyPair(n,frees,9,"nine",false),`repeated narrow ${n}`);repeatedReq++;
  }
  assert(repeatedCount===4&&repeatedReq===1164,"repeated five count");
  const hold2=defs(src["CarouselFourHold2.lean"],"b"), holdMatches=[...src["CarouselFourHold2.lean"].matchAll(/Cert (\d+) b\d+ (\d+) (\d+)/g)];
  assert(holdMatches.length===9,"nine A2 holds");
  for(const m of holdMatches){let n=+m[1],a=+m[2],z=+m[3],free=verify(n,hold2[n]);let holds=[a,rep(2*a,n),z,rep(2*z,n)];assert(4*a>n&&2*a<n&&a%3!==n%3&&z%3===0&&new Set(holds).size===4&&holds.every(x=>free.has(x)),`A2 hold ${n}`)}
  return {exceptional:exceptional.sort((a,b)=>a-b),A23Semiprimes:[33,39],fiveCount,requirements,repeatedCount,repeatedReq,A2Holds:holdMatches.length}
}
console.log(JSON.stringify(audit(source),null,2));
