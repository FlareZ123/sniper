// Agent 41: ordinary adjacency-matrix interface for the complete B/L bijection.
const {checkedAdjacency,graphFromAdjacency}=require('../../unlabeled-graph-sibling-tuft-bijection/sims/adjacency-involution-agent41.js');
const {accessibility}=require('../../unlabeled-graph-sibling-tuft-bijection/sims/split-tree-engine-agent41.js');
const {transform,graphProperties}=require('./bipoint-unrooted-agent41.js');
function bijectionAdjacency(input,forward=true) {
  const a=checkedAdjacency(input),g=graphFromAdjacency(a),p=graphProperties(g);
  if(forward&&!p.B)throw Error('input must be bi-point determining');
  if(!forward&&!p.L)throw Error('inverse input must be leafless and point distinguishing');
  return accessibility(transform(g,forward));
}
const bipointToLeafless=a=>bijectionAdjacency(a,true);
const leaflessToBipoint=a=>bijectionAdjacency(a,false);
module.exports={bijectionAdjacency,bipointToLeafless,leaflessToBipoint};
if(require.main===module) {
  const fs=require('node:fs'),a=JSON.parse(fs.readFileSync(0,'utf8'));
  console.log(JSON.stringify(bijectionAdjacency(a,!process.argv.includes('--inverse')).map(r=>r.map(Number))));
}
