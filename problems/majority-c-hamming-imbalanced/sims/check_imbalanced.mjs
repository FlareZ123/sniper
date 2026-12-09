function assert(v,msg){if(!v)throw Error(msg);}

function* tuples(dims){
  if(!dims.length){yield [];return;}
  for(const y of tuples(dims.slice(1)))for(let x=0;x<dims[0];x++)yield [x,...y];
}

function volume(dims){return dims.reduce((a,b)=>a*b,1);}

function packRect(dims,h,a){
  if(!dims.length||a===0)return [];
  const n=dims[0],tail=dims.slice(1),b=Math.floor(n*a/h),r=n*a%h;
  const rec=packRect(tail,h,r),groups=[],used=new Map();
  for(const g of rec){
    assert(g.color<n,"label range");
    groups.push({color:b,points:g.points.map(y=>[g.color,...y])});
    for(const y of g.points){
      const k=y.join(",");
      if(!used.has(k))used.set(k,new Set());
      assert(!used.get(k).has(g.color),"lift collision");used.get(k).add(g.color);
    }
  }
  for(const y of tuples(tail)){
    const deficits=new Set(used.get(y.join(","))||[]);
    assert(deficits.size<=r,"capacity");
    for(let x=0;deficits.size<r;x++)deficits.add(x);
    const order=[...Array(n).keys()].filter(x=>!deficits.has(x)).concat([...deficits]);
    for(let j=0;j<b;j++)groups.push({color:j,points:Array.from({length:h},(_,k)=>[order[(j*h+k)%n],...y])});
  }
  return groups;
}

function rectPartition(dims,h){
  if(h===1)return [...tuples(dims)].map(p=>[p]);
  assert(dims.length>0&&dims.every((n,i)=>n>=h&&(i===0||n<=dims[i-1])),"sorted dimensions");
  const groups=packRect(dims,h,1),owners=new Set(),roots=new Map();
  for(const g of groups){
    for(const v of g.points){assert(!owners.has(v.join(",")),"packing overlap");owners.add(v.join(","));}
    if(g.color===0)roots.set(g.points[0].slice(1).join(","),g.points);
  }
  for(const v of tuples(dims))if(!owners.has(v.join(",")))roots.get(v.slice(1).join(",")).push(v);
  return groups.map(g=>g.points);
}

function gridWithHoles(b,c,h){
  const q=Math.floor(b/h),s=b%h,t=Math.floor(c*s/h),r=c*s%h;
  assert(b>=c&&c>=h&&t<b,"grid hypotheses");
  const used=Array.from({length:c},()=>new Set()),groups=[],roots=[],holes=[];
  for(let x=0;x<t;x++){
    const points=[];
    for(let k=0;k<h;k++){
      const y=(x*h+k)%c;assert(!used[y].has(x),"column repeats");
      used[y].add(x);points.push([x,y]);
    }
    groups.push(points);
  }
  for(let y=0;y<c;y++){
    if(used[y].size<s){assert(used[y].size===s-1,"row deficit");holes.push([b-1,y]);used[y].add(b-1);}
    const avail=[...Array(b).keys()].filter(x=>!used[y].has(x));
    assert(avail.length===q*h,"row remainder");
    for(let j=0;j<q;j++){
      const points=avail.slice(j*h,(j+1)*h).map(x=>[x,y]);
      groups.push(points);if(j===0)roots[y]=groups.length-1;
    }
  }
  assert(holes.length===r&&groups.length===Math.floor(b*c/h),"hole count");
  return {groups,holes,roots};
}

function formula(dims){
  const [a,b,c,d]=dims,D=Math.ceil(dims.reduce((s,n)=>s+n-1,0)/2);
  if(a-1>=D)return volume(dims.slice(1));
  const h=D-a+2;
  if(dims.length===3||d>=h)return Math.floor(volume(dims.slice(1))/h);
  const p=Math.floor(b*c/h),r=b*c%h,g=h-d+1,u=h-r+1;
  return d*p+Math.max(Math.floor(r/g),Math.floor(d/u));
}

function shortPartition(b,c,d,h){
  const grid=gridWithHoles(b,c,h),r=grid.holes.length,g=h-d+1,u=h-r+1;
  const all=Math.floor(r/g),disjoint=Math.floor(d/u);
  const layers=Array.from({length:d},(_,z)=>grid.groups.map(points=>points.map(([x,y])=>[x,y,z])));
  const cross=[],used=Array.from({length:d},()=>new Set());
  if(all>=disjoint){
    for(let j=0;j<all;j++){
      const points=[];
      for(let z=0;z<d;z++)for(let i=j*g;i<(j+1)*g;i++){points.push([...grid.holes[i],z]);used[z].add(i);}
      cross.push(points);
    }
  }else{
    for(let j=0;j<disjoint;j++){
      const points=[];
      for(let z=j*u;z<(j+1)*u;z++)for(let i=0;i<r;i++){points.push([...grid.holes[i],z]);used[z].add(i);}
      cross.push(points);
    }
  }
  for(let z=0;z<d;z++)for(let i=0;i<r;i++)if(!used[z].has(i)){
    const p=grid.holes[i];layers[z][grid.roots[p[1]]].push([...p,z]);
  }
  return layers.flat().concat(cross);
}

function construct(dims){
  const [a,b,c,d]=dims,D=Math.ceil(dims.reduce((s,n)=>s+n-1,0)/2);
  let tail;
  if(a-1>=D)tail=[...tuples(dims.slice(1))].map(y=>[y]);
  else{
    const h=D-a+2;
    if(dims.length===3||d>=h)tail=rectPartition(dims.slice(1),h);
    else tail=shortPartition(b,c,d,h);
  }
  return tail.map(points=>points.flatMap(y=>Array.from({length:a},(_,x)=>[x,...y])));
}

function check(dims){
  const groups=construct(dims),owners=new Map(),D=Math.ceil(dims.reduce((s,n)=>s+n-1,0)/2);
  assert(groups.length===formula(dims),"formula count "+dims);
  for(let i=0;i<groups.length;i++){
    assert(groups[i].length>0,"empty group");
    for(const v of groups[i]){
      const key=v.join(",");
      assert(v.length===dims.length&&v.every((x,j)=>x>=0&&x<dims[j]&&Number.isInteger(x)),"domain");
      assert(!owners.has(key),"partition overlap");
      owners.set(key,i);
    }
  }
  assert(owners.size===volume(dims),"coverage");
  for(const v of tuples(dims)){
    let deg=0;const color=owners.get(v.join(","));
    for(let j=0;j<dims.length;j++)for(let x=0;x<dims[j];x++)if(x!==v[j]){
      const w=v.slice();w[j]=x;if(owners.get(w.join(","))===color)deg++;
    }
    assert(deg>=D,"majority failure "+dims+" "+v+" "+deg);
  }
}

function checks(){
  let three=0,four=0,short=0;
  for(let a=1;a<=9;a++)for(let b=1;b<=a;b++)for(let c=1;c<=b;c++){
    check([a,b,c]);three++;
    for(let d=1;d<=c;d++){
      if(a<=7){
        check([a,b,c,d]);four++;
        const D=Math.ceil((a+b+c+d-4)/2);
        if(D>a-1&&D-a+2>d)short++;
      }
    }
  }
  for(const dims of [[10,10,9,3],[10,10,9,7],[11,11,10,4],[12,12,11,7],[15,15,12,8],[20,20,11,2],[9,9,8,2],[10,10,7,3]]){check(dims);four++;const [a,b,c,d]=dims,D=Math.ceil((a+b+c+d-4)/2);if(D>a-1&&D-a+2>d)short++;}
  return {three,four,short};
}

console.log(JSON.stringify(checks()));
