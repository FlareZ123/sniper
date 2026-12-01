function assert(x,s){if(!x)throw Error(s)}

function* tuples(dims){if(!dims.length){yield [];return}for(const y of tuples(dims.slice(1)))for(let x=0;x<dims[0];x++)yield [x,...y]}

function volume(dims){return dims.reduce((a,b)=>a*b,1)}

function pack(dims,h,a){
 assert(dims.length>=1&&h>=2&&a>=0&&a<h&&dims.every((n,i)=>n>=h&&(i===0||n<=dims[i-1])),"packing parameters");
 const n=dims[0],tail=dims.slice(1),b=Math.floor(n*a/h),r=n*a%h,groups=[],used=new Map(),holes=[];
 if(tail.length&&r){
  const rec=pack(tail,h,r);
  for(const g of rec.groups){
   assert(g.color<n-1,"reserved label");
   groups.push({color:b,points:g.points.map(y=>[g.color,...y])});
   for(const y of g.points){
    const k=y.join(",");
    if(!used.has(k))used.set(k,new Set());
    assert(!used.get(k).has(g.color),"lift collision");used.get(k).add(g.color);
   }
  }
 }
 for(const y of tuples(tail)){
  const occupied=new Set(used.get(y.join(","))||[]),deficits=new Set(occupied);
  if(tail.length){assert(r-occupied.size===0||r-occupied.size===1,"tail deficit");if(occupied.size<r){assert(!occupied.has(n-1),"reserved layer");deficits.add(n-1);holes.push([n-1,...y])}}
  else {for(let x=n-r;x<n;x++){deficits.add(x);holes.push([x])}}
  const order=[...Array(n).keys()].filter(x=>!deficits.has(x)).concat([...deficits]);
  assert(deficits.size===r,"deficit size");
  for(let j=0;j<b;j++)groups.push({color:j,points:Array.from({length:h},(_,k)=>[order[(j*h+k)%n],...y])});
 }
 return {groups,holes}
}

function checkPack(dims,h,a){
 const {groups,holes}=pack(dims,h,a),use=new Map(),labels=new Map(),hs=new Set(holes.map(v=>v.join(",")));
 assert(groups.length===Math.floor(volume(dims)*a/h),"group count");
 assert(holes.length===volume(dims)*a%h&&hs.size===holes.length,"hole count");
 if(holes.length>1)assert(dims.filter((_,i)=>holes.some(v=>v[i]!==holes[0][i])).length===1,"holes not collinear");
 for(const g of groups){
  assert(g.color>=0&&g.color<dims[0]-1,"label range");
  const gs=new Set(g.points.map(v=>v.join(",")));
  assert(gs.size===h&&dims.filter((_,i)=>g.points.some(v=>v[i]!==g.points[0][i])).length===1,"clique");
  for(const v of g.points){const k=v.join(",");use.set(k,(use.get(k)||0)+1);if(!labels.has(k))labels.set(k,new Set());assert(!labels.get(k).has(g.color),"proper color");labels.get(k).add(g.color)}
 }
 for(const v of tuples(dims)){const k=v.join(",");assert((use.get(k)||0)===a-(hs.has(k)?1:0),"point capacity")}
}

function parameters(dims,D){
 let q=0,r=D;while(q<dims.length&&r>=dims[q]-1){r-=dims[q]-1;q++}
 return {q,h:r+1,tail:dims.slice(q)}
}

function formula(dims,D){
 const {h,tail}=parameters(dims,D);
 if(h===1)return volume(tail);
 if(tail.every(n=>n>=h))return Math.floor(volume(tail)/h);
 const d=tail.at(-1),long=tail.slice(0,-1);assert(long.length&&long.every(n=>n>=h)&&d<h,"one short axis");
 const L=volume(long),p=Math.floor(L/h),r=L%h;
 return d*p+Math.max(Math.floor(r/(h-d+1)),Math.floor(d/(h-r+1)))
}

function tailPartition(tail,h){
 if(h===1)return [...tuples(tail)].map(v=>[v]);
 const short=tail.at(-1)<h,d=short?tail.at(-1):1,long=short?tail.slice(0,-1):tail;
 const {groups,holes}=pack(long,h,1),roots=new Map(),r=holes.length,g=h-d+1,u=h-r+1;
 groups.forEach((g,i)=>{if(g.color===0)roots.set(g.points[0].slice(1).join(","),i)});
 const lift=(v,z)=>short?[...v,z]:v.slice();
 const layers=Array.from({length:d},(_,z)=>groups.map(g=>g.points.map(v=>lift(v,z))));
 const used=Array.from({length:d},()=>new Set()),extra=[],a=Math.floor(r/g),b=Math.floor(d/u);
 if(a>=b){for(let j=0;j<a;j++){const v=[];for(let z=0;z<d;z++)for(let i=j*g;i<(j+1)*g;i++){v.push(lift(holes[i],z));used[z].add(i)}extra.push(v)}}
 else{for(let j=0;j<b;j++){const v=[];for(let z=j*u;z<(j+1)*u;z++)for(let i=0;i<r;i++){v.push(lift(holes[i],z));used[z].add(i)}extra.push(v)}}
 for(let z=0;z<d;z++)for(let i=0;i<r;i++)if(!used[z].has(i)){const v=holes[i],j=roots.get(v.slice(1).join(","));assert(j!==undefined,"root block");layers[z][j].push(lift(v,z))}
 return layers.flat().concat(extra)
}

function checkThreshold(dims,D){
 const {q,h,tail}=parameters(dims,D),groups=tailPartition(tail,h),full=[...tuples(dims.slice(0,q))],owners=new Map();
 assert(groups.length===formula(dims,D),"partition count");
 for(let i=0;i<groups.length;i++)for(const p of full)for(const y of groups[i]){
  const k=[...p,...y].join(",");assert(!owners.has(k),"overlap");owners.set(k,i)
 }
 assert(owners.size===volume(dims),"coverage");
 for(const v of tuples(dims)){let deg=0;const c=owners.get(v.join(","));for(let j=0;j<dims.length;j++)for(let x=0;x<dims[j];x++)if(x!==v[j]){const w=v.slice();w[j]=x;if(owners.get(w.join(","))===c)deg++}assert(deg>=D,"degree "+[dims,D,v,deg])}
}

function* dimLists(k,max,min=2){if(!k){yield [];return}for(let a=min;a<=max;a++)for(const tail of dimLists(k-1,a,min))yield [a,...tail]}

function run(){
 let packs=0,thresholds=0,short=0;
 for(let k=1;k<=4;k++)for(const dims of dimLists(k,7)){
  for(let h=2;h<=dims.at(-1);h++)for(let a=0;a<h;a++){checkPack(dims,h,a);packs++}
  for(let D=0;D<=dims.reduce((s,n)=>s+n-1,0);D++){const {h,tail}=parameters(dims,D);if(h>1&&tail.filter(n=>n<h).length>1)continue;checkThreshold(dims,D);thresholds++;if(tail.some(n=>n<h))short++}
 }
 for(const dims of [[7,6,6,5,4,3],[5,5,5,4,4,3],[6,6,6,6,2],[5,5,5,5,5],[9,9,8,7,3]]){let D=Math.ceil(dims.reduce((s,n)=>s+n-1,0)/2);const {h,tail}=parameters(dims,D);if(tail.filter(n=>n<h).length<=1){checkThreshold(dims,D);thresholds++;if(tail.some(n=>n<h))short++}}
 return {packs,thresholds,short}
}
console.log(JSON.stringify(run()));
