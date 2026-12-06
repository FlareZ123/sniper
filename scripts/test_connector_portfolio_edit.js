const {editPortfolioRow,portfolioRowFromCells,repairPortfolioRowsFromCells} = require('./connector_portfolio_edit.js');

function testConnectorPortfolioEdit(edit) {
  const header = "| Problem | Status | Current result / next obligation |";
  const divider = "|---|---|---|";
  const row = String.raw`| [A](a/README.md) | Active | \(\eta\), sqrt(\|G\|) |`;
  const other = "| [A companion](a/README.md) | Candidate | Distinct question |";
  const next = String.raw`| [New question](a/README.md) | Proposed | \|D(-1)\| |`;
  const base = [header, divider, row, other, "", "Notes", ""].join("\n");
  let passes = 0;
  function equal(a,b) { if(a!==b) throw Error(`Unexpected result: ${a}`); passes++; }
  function rejects(fn,pattern) { try{fn()}catch(e){if(!pattern.test(e.message))throw e;passes++;return}throw Error("Expected rejection: "+pattern); }
  const update=row.replace("Active","Candidate").replace(String.raw`\eta`,String.raw`\theta`);
  equal(edit(base,{oldRow:row,newRow:update}),base.replace(row,update));
  equal(edit(base,{newRow:next}),base.replace(other,other+"\n"+next));
  const crlf=base.replaceAll("\n","\r\n");
  equal(edit(crlf,{newRow:next}),crlf.replace(other,other+"\r\n"+next));
  equal(edit(crlf,{oldRow:row,newRow:update}),crlf.replace(row,update));
  const noFooter=[header,divider,row].join("\n");
  equal(edit(noFooter,{newRow:next}),noFooter+"\n"+next);
  equal(edit(noFooter+"\n",{newRow:next}),noFooter+"\n"+next+"\n");
  equal(edit(base,{newRow:next+"\n"}),base.replace(other,other+"\n"+next));
  rejects(()=>edit(base,{oldRow:row.replace("Active","Dormant"),newRow:update}),/found 0/);
  rejects(()=>edit(base.replace(row,row+"\n"+row),{oldRow:row,newRow:update}),/found 2/);
  rejects(()=>edit(base,{newRow:row}),/already present/);
  rejects(()=>edit(base,{oldRow:row,newRow:row.replace("[A]","[B]")}),/first problem link/);
  rejects(()=>edit(base,{oldRow:row,newRow:row+" trailing"}),/complete three-column/);
  rejects(()=>edit(base,{newRow:next.replaceAll(String.raw`\|`,"|")}),/unescaped pipes/);
  rejects(()=>edit(base.replace(other,other.replace("Distinct question","10|Z|+40")),{newRow:next}),/Portfolio line 4/);
  rejects(()=>edit(base+next+"\n",{newRow:next}),/Detached table row/);
  rejects(()=>edit(base,{newRow:next.replace("a/README.md","../a/README.md")}),/problem-relative/);
  rejects(()=>edit(base.replace(divider,"Not a divider"),{newRow:next}),/separator/);
  rejects(()=>edit(base,{newRow:next+"\n"+other}),/complete three-column/);
  rejects(()=>edit(base+header+"\n",{newRow:next}),/exactly one canonical/);
  return passes;
}

console.log(`${testConnectorPortfolioEdit(editPortfolioRow)} connector portfolio edit checks passed.`);

const cellRow=portfolioRowFromCells(["[New](new/README.md)","Candidate","d|M, |S|, \\|T\\|"]);
const expectedCellRow="| [New](new/README.md) | Candidate | d\\|M, \\|S\\|, \\|T\\| |";
if(cellRow!==expectedCellRow)throw Error("row constructor failed: "+cellRow);
if(portfolioRowFromCells(["[A](a/README.md)","Active","x\\\\|y"])!=="| [A](a/README.md) | Active | x\\\\\\|y |")throw Error("even backslash parity failed");
for(const cells of [[],["a","b",""],["a","b","x\ny"]]){
  let rejected=false;try{portfolioRowFromCells(cells);}catch(e){rejected=true;}
  if(!rejected)throw Error("invalid cell list accepted");
}
console.log("5 cell-constructor checks passed.");

// Explicit repair must escape only selected original cell contents, not infer
// the three separators or alter mathematical wording, neighboring rows or EOLs.
const h="| Problem | Status | Current result / next obligation |";
const cellsA=["[A](a/README.md)","Active","||v||²ΔP(v) and d|M"];
const cellsB=["[B](b/README.md)","Candidate","x|y and \\|z\\|"];
const raw=c=>"| "+c.join(" | ")+" |";
const good="| [C](c/README.md) | Proposed | Unchanged |";
const damaged=[h,"|---|---|---|",raw(cellsA),raw(cellsB),good,"","Footer"].join("\r\n");
const corrected=[h,"|---|---|---|",portfolioRowFromCells(cellsA),portfolioRowFromCells(cellsB),good,"","Footer"].join("\r\n");
if(repairPortfolioRowsFromCells(damaged,[cellsA,cellsB])!==corrected)throw Error("exact batch pipe repair failed");
const rejectRepair=(f,re)=>{try{f()}catch(e){if(re.test(e.message))return;throw e;}throw Error("Expected repair rejection: "+re);};
rejectRepair(()=>repairPortfolioRowsFromCells(damaged,[cellsA]),/Portfolio line 4/);
rejectRepair(()=>repairPortfolioRowsFromCells(damaged,[cellsA,cellsA]),/Duplicate repair/);
rejectRepair(()=>repairPortfolioRowsFromCells(damaged,[["[A](a/README.md)","Active","changed | formula"]]),/found 0/);
rejectRepair(()=>repairPortfolioRowsFromCells(damaged.replace(raw(cellsA),raw(cellsA)+"\r\n"+raw(cellsA)),[cellsA,cellsB]),/found 2/);
rejectRepair(()=>repairPortfolioRowsFromCells(corrected,[cellsA]),/found 0/);
rejectRepair(()=>repairPortfolioRowsFromCells(damaged,[["[C](c/README.md)","Proposed","Unchanged"]]),/no unescaped/);
rejectRepair(()=>repairPortfolioRowsFromCells(damaged+"\r\n"+raw(cellsA),[cellsA,cellsB]),/found 2/);
console.log("8 exact portfolio pipe-repair checks passed.");
