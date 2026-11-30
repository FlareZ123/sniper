'use strict';
/** Standalone reference checks. Run with node rooted-extension-limit-test.cjs. */
const {decompose,canonicalRow,projectedNormalization,bridgeIntensity,sampleWindow,seededRng} =
  require('./rooted-extension-limit.cjs');
const assert=(condition,message)=>{if(!condition)throw Error(message)};
const near=(a,b,tol=1e-10)=>Math.abs(a-b)<=tol;

const critical=decompose(2,{2:1,3:1},1,4);
assert(critical.levels.length===1,'Fig.2 at p=1/4: one level');
assert(critical.components.length===1,'Fig.2: connected critical block');
assert(critical.components[0].critical.length===1&&critical.components[0].critical[0].mask===2,'correct critical subset');
assert(near(critical.components[0].critical[0].derivative,1),'critical density derivative');
assert(bridgeIntensity(critical.components[0]).value===0.5,'half intensity');
const supercritical=decompose(2,{2:1,3:1},1,2);
assert(supercritical.levels.length===2&&supercritical.levels[0].mask===2,'Fig.2 supercritical high root');
assert(near(supercritical.levels[0].beta,2)&&near(supercritical.levels[1].beta,Math.SQRT2),'correct scales');

const affine=decompose(2,{1:2,2:1},1,2);
const af=sampleWindow(affine,4,{pointFactory:()=>[3,2,1]});
assert(af.rows===1&&near(af.best,8),'two unequal independent roots share the degree row; best=2*3+2');
const equal=decompose(2,{1:1,2:1},1,2);
assert(equal.levels.length===1&&equal.components.length===2,'equal-density disconnected split');
const eq=sampleWindow(equal,4,{pointFactory:()=>[3,2,1]});
assert(eq.rows===1&&near(eq.best,5)&&eq.complete===6,'equal components use distinct points');

const partial=decompose(3,{3:4,5:1,2:1},1,2);
assert(partial.levels.length===2&&partial.levels[0].mask===3,'symmetric high block');
assert(partial.components[0].symmetry===2,'two high-root orientations');
let calls=0;
const par=sampleWindow(partial,4,{pointFactory:()=>{
  calls++;
  if(calls===1)return [0];
  if(calls===2)return [1];
  return [3];
}});
assert(par.rows===3&&near(par.best,3*Math.SQRT2),'both high-root orientations produce distinct anchored rows');

const one=decompose(1,{1:1},1,2);
const rng=seededRng(4530);
const trials=4000;
let below=0;
for(let i=0;i<trials;i++)if(sampleWindow(one,2,{rng}).best<=0)below++;
const empirical=below/trials,expected=Math.exp(-(1-Math.exp(-2)));
assert(Math.abs(empirical-expected)<0.03,'single-root PPP Monte Carlo check');
const norm=projectedNormalization(supercritical,10000);
assert(near(norm.leading,2+Math.SQRT2),'leading coefficient');
console.log(JSON.stringify({status:'pass',criticalDerivative:critical.components[0].critical[0].derivative,
  affine:af,equal:eq,partialSymmetry:par,oneRoot:{empirical,expected,trials},normalization:norm},null,2));
