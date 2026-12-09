// Exact rank-ten codim15 profile restrictions. Node >= 18, no dependencies.
'use strict';
function check(){
const assert=(b,m)=>{if(!b)throw Error(m||'assert')};
const range=(a,b,s=1)=>Array.from({length:Math.max(0,Math.floor((b-a)/s)+1)},(_,i)=>a+i*s);
function C(n,j){if(j<0||j>n)return 0;let x=1;for(let i=1;i<=j;i++)x=x*(n-i+1)/i;return Math.round(x)}
function kw(n,j,w){return range(Math.max(0,j-n+w),Math.min(j,w)).reduce((s,i)=>s+(-1)**i*C(w,i)*C(n-w,j-i),0)}
function build(a,K2,sup,K1,e=0,mode='normal'){
  const K=24-8*a,P=32+K,al=a===1?[1]:a===2?[0,2]:[-1,1,3],cat=[];
  for(const w of range(1,15))for(const A of al)for(const k of range(-K,K,8)){
    if(w>sup&&k)continue;let num=16*A+2*k;
    const ps=w===10?(num===0?range(-P,P,2):[]):num%(10-w)?[]:[num/(10-w)-8*A];
    for(const p of ps)if(!(p%2)&&Math.abs(p)<=P&&Math.abs(p-k)<=32){
      if(mode==='rank4'&&(k%16||p%4))continue;
      if((mode==='fat4'||mode==='parity0')&&p%4)continue;
      cat.push([w,A,k,p]);
    }
  }
  const eq=[],le=[],row=(f,b)=>eq.push([cat.map(f),b]),ineq=(f,b)=>le.push([cat.map(f),b]),z=c=>15-2*c[0],M=[0,a,K,P];
  row(c=>1,127);row(c=>c[0],960);row(c=>c[0]*(c[0]-1),6720);
  for(const i of [1,2,3]){
    row(c=>c[i],128*(i===1)-M[i]);row(c=>z(c)*c[i],-15*M[i]);
    row(c=>z(c)**2*c[i],128*15*(i===1)-225*M[i]);
  }
  for(const [i,j,v] of [[1,1,a],[1,2,0],[1,3,0],[2,2,K2],[2,3,K2],[3,3,K2+32]])row(c=>c[i]*c[j],128*v-M[i]*M[j]);
  for(const [i,j,v] of [[1,1,0],[1,2,0],[1,3,0],[2,3,8*K-K2],[3,3,96+8*K-K2]])row(c=>z(c)*c[i]*c[j],128*v-15*M[i]*M[j]);
  for(const [i,j,v] of [[1,1,15*a],[1,2,0],[1,3,0],[3,3,64*(128-16*a)-55*32-16*K+K2]])row(c=>z(c)**2*c[i]*c[j],128*v-225*M[i]*M[j]);
  row(c=>z(c)**2*c[2]*c[3]-4*z(c)*c[2]**2,128*(112*K+K2-4*(8*K-K2))-225*K*P+60*K*K);
  ineq(c=>z(c)*c[2]**2,128*(8*K-K2)-15*K*K);
  ineq(c=>-z(c)*c[2]**2,-128*(8*K-K2-3*K1)+15*K*K);
  for(const j of range(3,15))ineq(c=>-kw(15,j,c[0]),C(15,j));
  if(a===2){
    for(const A of al){
      const ix=+(A===2);row(c=>+(c[1]===A),64-ix);row(c=>c[0]*(c[1]===A),480);row(c=>c[0]*(c[0]-1)*(c[1]===A),3360);
      for(const i of [2,3])for(const j of [0,1,2])row(c=>z(c)**j*c[i]*(c[1]===A),-ix*15**j*M[i]);
    }
    row(c=>+(c[1]===0&&Math.abs(c[3]%4)===2),[0,64,32][e]);
    row(c=>+(c[1]===2&&Math.abs(c[3]%4)===2),[0,0,32][e]);
    row(c=>+(c[1]===2&&c[2]!==0),K2-1);
  }else if(a===1)row(c=>+(Math.abs(c[3]%4)===2),64*e);
  else {
    for(const A of al){
      const ix=+(A===3),sz=A===1?64:32,sgn=A===1?-2:1;
      row(c=>+(c[1]===A),sz-ix);row(c=>c[0]*(c[1]===A),15*sz/2);row(c=>c[0]*(c[0]-1)*(c[1]===A),15*14*sz/4);
      row(c=>c[3]*(c[1]===A),sgn*32*e-ix*32);
      row(c=>z(c)*c[3]*(c[1]===A),sgn*32*(8-5*e)-ix*15*32);
    }
  }
  if(mode==='fat4'){
    for(const A of [0,2])for(const active of [0,1]){
      const filter=c=>c[1]===A&&+(c[2]!==0)===active;
      row(c=>+filter(c),32-(A===2&&active===1));
      row(c=>c[0]*filter(c),224+(active?0:32));
      row(c=>+(c[2]===8&&filter(c)),active?16-(A===2):0);
    }
    for(const sel of [c=>true,c=>c[1]===2,c=>c[2]!==0,c=>c[1]===2&&c[2]!==0])for(const j of range(1,15))ineq(c=>-kw(15,j,c[0])*sel(c),C(15,j));
  }
  return {cat,eq,le};
}
const results=[];
function verify(sys,sparse,name){
  const {cat,eq,le}=sys,R=eq.concat(le),v=Array(R.length).fill(0n);
  for(const [i,x] of sparse){assert(i>=0&&i<R.length);v[i]=BigInt(x)}
  // Ax=b, Cx<=d, x>=0. For yC>=0 multipliers on upper bounds,
  // column products >=0 and combined RHS <0 are contradictory.
  assert(v.slice(eq.length).every(x=>x>=0n),name+' signs');
  let rhs=0n;for(let i=0;i<R.length;i++)rhs+=v[i]*BigInt(R[i][1]);
  let mn=null;
  for(let j=0;j<cat.length;j++){let s=0n;for(let i=0;i<R.length;i++)s+=v[i]*BigInt(R[i][0][j]);assert(s>=0n,name+' column '+j);if(mn===null||s<mn)mn=s}
  assert(rhs<0n,name+' rhs');results.push([name,cat.length,String(mn),String(rhs)]);
}
const commonE2=[[0,575],[13,81],[14,-75],[15,19],[16,-56],[17,41],[21,-4],[22,8],[25,-6],[47,-37007]];
const a2cases=[
[8,11,8,0,'parity0',[[16,21],[21,-4],[27,-1],[50,4]]],
[16,12,0,0,'parity0',[[15,36],[16,15],[21,-2],[27,-1],[50,16]]],
[32,14,0,0,'fat4',[[0,2981],[13,1079],[14,-1964],[16,-1698],[17,829],[22,187],[23,-1673],[24,747],[26,20],[27,70],[39,120],[53,-276],[62,186],[107,6893],[117,4287],[118,2267]]],
[8,11,8,1,'normal',[[0,319],[13,-18],[15,11],[19,5],[21,-2],[29,-167],[30,68],[46,-4548],[49,6],[62,11]]],
[16,12,0,1,'normal',[[0,1617],[1,-356],[2,54],[15,158],[16,-128],[19,26],[20,-25],[21,-29],[22,-2],[25,1],[29,-1337],[30,637],[46,-46166],[49,62],[55,3],[56,4],[62,110]]],
[32,14,0,1,'normal',[[0,207],[1,-77],[2,11],[15,-7],[16,-15],[17,2],[21,-3],[29,-32],[30,33],[46,-2976],[48,1520],[49,6],[62,7]]],
[8,11,8,2,'normal',commonE2],[16,12,0,2,'normal',commonE2],[32,14,0,2,'normal',commonE2]
];
for(const [K2,sup,K1,e,mode,v] of a2cases)verify(build(2,K2,sup,K1,e,mode),v,'two-parallel '+K2+' e'+e);
const pCases=[
 [16,11,16,[[0,1425],[2,-1],[5,83],[7,321],[8,-20],[10,-17],[15,12],[17,35],[22,11],[26,1],[28,-20700],[30,2]]],
 [24,12,8,[[0,13136],[2,-32],[5,1776],[6,-780],[7,2492],[8,-240],[15,343],[17,78],[26,1],[27,-4],[28,-222804],[30,38]]],
 [32,12,0,[[0,333],[2,-3],[5,187],[6,-60],[7,269],[8,-30],[15,33],[17,12],[27,-1],[28,-23022],[30,4]]],
 [40,14,8,[[0,61],[2,-1],[5,41],[6,-30],[7,6],[8,-2],[15,8],[17,-6],[22,-3],[28,-2424]]],
 [48,14,0,[[0,54],[2,-1],[5,42],[6,-31],[7,6],[8,-2],[15,9],[17,-6],[22,-3],[28,-2514]]],
 [64,14,0,[[0,278],[2,-1],[5,47],[6,-35],[7,6],[8,-3],[15,9],[17,-7],[22,-3],[28,-2795]]]
];
for(const [K2,sup,K1,v] of pCases)verify(build(1,K2,sup,K1,1),v,'xor obstruction '+K2);
const r4=[[0,431],[4,559],[5,-1573],[6,2330],[9,-2330],[15,357],[16,-729],[17,410],[21,75],[28,198373],[30,37],[33,150],[40,146]];
for(const [K2,sup,K1,v] of [
 [16,11,16,[[0,2594],[2,67],[5,-1280],[6,717],[9,-717],[15,164],[16,-198],[17,31],[22,-8],[26,2],[27,-1],[28,207870],[33,21],[40,417]]],
 [32,12,0,r4],[64,14,0,r4]
])verify(build(1,K2,sup,K1,0,'rank4'),v,'rank4 '+K2);
verify(build(3,0,0,0,0),[[1,-3938],[2,563],[17,127],[22,14],[26,-2],[31,1115],[32,-10],[36,-1115],[37,10]],'three-parallel q0');
verify(build(3,0,0,0,1),[[1,-188391168],[2,26913024],[14,-23922688],[17,4847616],[22,443878],[26,-105129],[31,31398528],[32,1495168],[36,-31398528],[37,-1495168]],'three-parallel q1');
return results;
}
console.log(JSON.stringify(check(),null,2));
