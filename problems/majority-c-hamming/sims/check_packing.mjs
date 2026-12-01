function* tuples(n,d) {
  if(d===0){yield [];return;}
  for(const tail of tuples(n,d-1))for(let x=0;x<n;x++)yield [x,...tail];
}

function pack(n,h,d,a) {
  if(a===0||d===0)return [];
  const b=Math.floor(n*a/h), r=(n*a)%h;
  const lower=pack(n,h,d-1,r);
  const out=[], used=new Map();
  for(const g of lower){
    out.push({color:b,points:g.points.map(y=>[g.color,...y])});
    for(const y of g.points){
      const key=y.join(",");
      if(!used.has(key))used.set(key,new Set());
      const set=used.get(key);
      if(set.has(g.color))throw Error("inductive coloring collision");
      set.add(g.color);
    }
  }
  for(const y of tuples(n,d-1)){
    const deficits=new Set(used.get(y.join(","))||[]);
    for(let x=0;deficits.size<r;x++)deficits.add(x);
    const order=[...Array(n).keys()].filter(x=>!deficits.has(x)).concat([...deficits]);
    for(let j=0;j<b;j++){
      out.push({color:j,points:Array.from({length:h},(_,k)=>[order[(j*h+k)%n],...y])});
    }
  }
  return out;
}

function partition(n,h,d){
  if(h===1)return [...tuples(n,d)].map(p=>[p]);
  const groups=pack(n,h,d,1);
  const owners=new Set(), roots=new Map();
  for(const g of groups){
    for(const p of g.points)owners.add(p.join(","));
    if(g.color===0)roots.set(g.points[0].slice(1).join(","),g.points);
  }
  for(const p of tuples(n,d))if(!owners.has(p.join(",")))roots.get(p.slice(1).join(",")).push(p);
  return groups.map(g=>g.points);
}

function assert(v,msg){if(!v)throw Error(msg);}

function line(points,d){
  const axes=Array.from({length:d},(_,j)=>new Set(points.map(p=>p[j])).size>1);
  return axes.filter(Boolean).length<=1;
}

function checkPack(n,h,d,a){
  const groups=pack(n,h,d,a), counts=new Map(), colored=new Set();
  assert(groups.length===Math.floor(a*n**d/h),"packing count");
  for(const g of groups){
    assert(g.color>=0&&g.color<n,"palette");
    assert(g.points.length===h&&line(g.points,d),"clique");
    for(const p of g.points){
      assert(p.length===d&&p.every(x=>Number.isInteger(x)&&x>=0&&x<n),"point domain");
      const key=p.join(","), ck=g.color+":"+key;
      assert(!colored.has(ck),"color overlap");colored.add(ck);
      counts.set(key,(counts.get(key)||0)+1);
      assert(counts.get(key)<=a,"capacity");
    }
  }
}

function checkPartition(n,h,d){
  const groups=partition(n,h,d), seen=new Set();
  assert(groups.length===Math.floor(n**d/h),"partition count");
  for(const points of groups){
    assert(points.length>=h&&line(points,d),"partition clique");
    for(const p of points){
      assert(p.length===d&&p.every(x=>Number.isInteger(x)&&x>=0&&x<n),"point domain");
      const key=p.join(",");
      assert(!seen.has(key),"partition overlap");seen.add(key);
    }
  }
  assert(seen.size===n**d,"partition cover");
}

function checkMajority(n,q){
  const h=1+Math.ceil((n-1)/2), d=2*q+1;
  const parts=partition(n,h,q+1), owner=new Map();
  for(let i=0;i<parts.length;i++)for(const p of parts[i])for(const x of tuples(n,q)){
    const v=[...x,...p], key=v.join(",");
    assert(!owner.has(key),"majority overlap");owner.set(key,i);
  }
  assert(owner.size===n**d,"majority cover");
  for(const v of tuples(n,d)){
    const label=owner.get(v.join(","));let degree=0;
    for(let j=0;j<d;j++)for(let x=0;x<n;x++)if(x!==v[j]){
      const w=v.slice();w[j]=x;
      if(owner.get(w.join(","))===label)degree++;
    }
    assert(degree>=Math.ceil(d*(n-1)/2),"majority degree");
  }
  assert(parts.length===Math.floor(n**(q+1)/h),"majority count");
}

function runChecks(){
  let p=0,t=0,m=0;
  for(let n=2;n<=9;n++)for(let h=2;h<=n;h++)for(let d=0;d<=3;d++){
    for(let a=0;a<h;a++){checkPack(n,h,d,a);p++;}
    if(d>0){checkPartition(n,h,d);t++;}
  }
  for(let n=2;n<=12;n++){checkMajority(n,1);m++;}
  for(let n=2;n<=5;n++){checkMajority(n,2);m++;}
  for(const [n,h,d] of [[8,5,4],[10,6,4],[3,2,6],[4,3,5],[5,3,4],[14,8,3]]){checkPartition(n,h,d);t++;}
  return {packings:p,partitions:t,majorityColorings:m};
}

console.log(JSON.stringify(runChecks()));
