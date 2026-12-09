// Deterministic finite checks of the exceptional-circular split theorem.
function check() {
  let seed=38137; function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  function ok(x,msg){if(!x)throw Error(msg)}
  function cross(a,b){return !!((a&b)&&(a&~b)&&(b&~a))}
  function components(rows){let todo=new Set(rows),out=[];while(todo.size){let c=[todo.values().next().value];todo.delete(c[0]);for(let i=0;i<c.length;i++)for(let b of [...todo])if(cross(c[i],b)){c.push(b);todo.delete(b)}out.push(c)}return out}
  function orders(a){if(a.length===0)return [[]];return a.flatMap((v,i)=>orders(a.filter((_,j)=>i!==j)).map(p=>[v,...p]))}
  function circ(s,order){let jumps=0;for(let i=0;i<order.length;i++)if(!!(s&order[i])!==!!(s&order[(i+1)%order.length]))jumps++;return jumps<=2}
  let systems=0,active=0,orients=0,near=0,exceptional=0,pairs=0;
  for(let n=5;n<=7;n++)for(let trial=0;trial<100;trial++){
    let all=(1<<n)-1,base=Array.from({length:n},(_,i)=>1<<i),rows=new Set();
    function rooted(s){return s&1?all^s:s}
    for(let i=0;i<8;i++){let start=rand(n),len=1+rand(n-1),s=0;for(let j=0;j<len;j++)s|=base[(start+j)%n];rows.add(rooted(s))}
    for(let i=0;i<2;i++)rows.add(2*(1+rand((1<<(n-1))-1)));
    rows=[...rows]; systems++; let cs=components(rows);
    let data=cs.map(c=>{
      let amap=new Map();for(let v of base){let sig=c.map(s=>+(!!(v&s))).join("");amap.set(sig,(amap.get(sig)||0)|v)}
      let atoms=[...amap.values()],best=null,del=Infinity;
      for(let rest of orders(atoms.slice(1))){let o=[atoms[0],...rest],bad=c.filter(s=>!circ(s,o));if(bad.length<del){del=bad.length;best={o,bad}}if(del===0)break}
      if(del<=2)near++;if(del>0&&del<=2)exceptional++;
      return {c,atoms,...best,del}
    });
    function walk(i,selected){if(i<rows.length){for(let s of [rows[i],all^rows[i]])if(selected.every(t=>s&t))walk(i+1,[...selected,s]);return}
      orients++;let chosen=rows.filter((s,j)=>s===selected[j]),mins=chosen.filter(s=>!chosen.some(t=>s!==t&&(s&t)===t));
      if(!mins.length)return;
      let d=data.find(x=>x.c.includes(mins[0]));ok(mins.every(s=>d.c.includes(s)),"minima dispersed");
      for(let j=0;j<rows.length;j++)if(!d.c.includes(rows[j])){let s=rows[j],t=all^s;let sa=d.atoms.some(a=>(s&a)===s),ta=d.atoms.some(a=>(t&a)===t);ok(sa!==ta,"unique atom shore");ok(selected[j]===(sa?t:s),"outside orientation")}
      if(d.c.length<2||d.del>2||d.bad.length===d.c.length)return;
      active++;let retained=d.c.filter(s=>!d.bad.includes(s)).map(s=>selected[rows.indexOf(s)]);
      let I=retained.find(s=>!retained.some(t=>s!==t&&(s&t)===t));
      let o=d.o;let a=o.find((v,i)=>!!(v&I)&&!(o[(i+o.length-1)%o.length]&I)),b=o.find((v,i)=>!!(v&I)&&!(o[(i+1)%o.length]&I));
      ok(a&&b&&a!==b,"two original atoms");let va=a&-a,vb=b&-b;
      for(let s of retained)ok(s&(va|vb),"retained shore misses anchors");
      let variable=[];
      for(let j=0;j<rows.length;j++){let s=rows[j],t=all^s;if(d.bad.includes(s))continue;
        if(!!(s&va)===!!(s&vb)){ok(selected[j]===(s&va?s:t),"same-side");continue}
        let A=s&va?s:t,B=all^A;
        if((A&a)===A){ok(selected[j]===B,"outside a");continue}
        if((B&b)===B){ok(selected[j]===A,"outside b");continue}
        ok(d.c.includes(s)&&circ(A,o),"variable membership");variable.push([A,selected[j]===A]);
      }
      for(let [S,pos] of variable)for(let [T,other] of variable){if((S&T)===S&&pos)ok(other,"monotonicity");pairs++}
    }
    walk(0,[]);
  }
  let family=0,cliques=0;
  for(let t of [1,2,3])for(let m=2;m<=20;m++){
    const L=2*m+1,n=4*L,centers=[m,L+m,2*L+m,3*L+m],weight=i=>centers.includes(i)?t:2*t;
    const anchors=[0,L,2*L,3*L];
    function shore(edges){let arr=[false];for(let i=0;i<n-1;i++)arr.push(arr[i]!==edges.includes(i));return arr}
    function cost(S){let c=0;for(let i=0;i<n;i++)if(S[i]!==S[(i+1)%n])c+=weight(i);if(S[0]!==S[2*L])c+=t;if(S[L]!==S[3*L])c+=t;return c}
    let ex=shore(centers);ok(cost(ex)===4*t,"exception capacity");
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){let s=shore([i,j]);if(cost(s)<4*t+1)family++}
    let ps=[shore([centers[1],centers[3]]),shore([centers[0],centers[2]])];
    for(let s of ps){ok(cost(s)===4*t,"other split capacity");ok(new Set(anchors.map(v=>2*(+s[v])+(+ex[v]))).size===4,"anchor crossings")}
    let sets=[];for(let i=1;i<=m;i++){let S=Array.from({length:n},(_,j)=>j>=i&&j<=i+m);ok(cost(S)===4*t,"clique capacity");ok(new Set(S.map((v,j)=>2*(+v)+(+ex[j]))).size===4,"exception cross");sets.push(S)}
    for(let S of sets)for(let T of sets)if(S!==T){ok(new Set(S.map((v,j)=>2*(+v)+(+T[j]))).size===4,"clique");cliques++}
  }
  return {systems,orients,near,exceptional,active,pairs,family,cliques};
}
console.log(JSON.stringify(check()));
