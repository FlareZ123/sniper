const {compactThirdCellPipePlan,repairCompactThirdCellPipes,editPortfolioRow,portfolioRowFromCells,repairPortfolioRowsFromCells,repairPortfolioMissingFinalPipes,repairPortfolioDirectoryLinks,repairPortfolioBlankGaps,refreshCompactPortfolioCounts,portfolioRowWithEvidence,appendPortfolioEvidence,repairPortfolioAppendedEvidence} = require('./connector_portfolio_edit.js');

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
  // Legacy multi-question fixtures above remain valid. Compact tables instead
  // use the dossier slug, not the row label, as their unique identity.
  const compact="**1 open research dossiers · 0 complete candidates awaiting verification.**\n\n"+noFooter+"\n";
  equal(edit(compact,{oldRow:row,newRow:update}),compact.replace(row,update));
  rejects(()=>edit(compact,{newRow:next}),/Duplicate compact portfolio dossier a/);
  rejects(()=>edit(compact,{newRow:next.replace("a/README.md","b/other.md")}),/exact slug\/README\.md/);
  equal(edit(compact,{newRow:next.replace("a/README.md","b/README.md")}),compact+next.replace("a/README.md","b/README.md")+"\n");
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


// The real 2026-12-09 failure was a missing terminal delimiter, not a
// mathematical pipe. Multiple rows can be repaired in one exact operation.
const missingA="| [A](a/README.md) | Candidate | Proof uses d\\|M.";
const missingB="| [B](b/README.md) | Active | A bound \\|S\\|";
const missingC="| [D](d/README.md) | Active | Evidence already ends with spaces  ";
const broken=[h,"|---|---|---|",missingA,missingB,missingC,good,"","Footer"].join("\r\n");
const fixed=[h,"|---|---|---|",missingA+" |",missingB+" |",missingC+"|",good,"","Footer"].join("\r\n");
if(repairPortfolioMissingFinalPipes(broken,[missingA,missingB,missingC])!==fixed)throw Error("terminal delimiter repair changed unrelated bytes");
if(repairPortfolioMissingFinalPipes([h,"|---|---|---|",missingA].join("\n"),[missingA])!==[h,"|---|---|---|",missingA+" |"].join("\n"))throw Error("unterminated final line changed");
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken,[missingA]),/Portfolio line 4/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken,[missingA,missingA]),/Duplicate repair/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken,[missingA+" revised",missingB,missingC]),/found 0/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken.replace(missingA,missingA+"\r\n"+missingA),[missingA,missingB,missingC]),/found 2/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(fixed,[missingA]),/found 0/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken,[good]),/missing only its final/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken,["| [A](a/README.md) | Candidate |"]),/missing only its final/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken,["| [A](a/README.md) | | Proof"]),/missing only its final/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken,["| [A|B](a/README.md) | Proof"]),/missing only its final/);
rejectRepair(()=>repairPortfolioMissingFinalPipes([h,"|---|---|---|",good,"","Footer",missingA].join("\n"),[missingA]),/Detached/);
rejectRepair(()=>repairPortfolioMissingFinalPipes(broken,["| [A](a/README.md) | Candidate | d|M"]),/missing only its final/);
rejectRepair(()=>editPortfolioRow([h,"|---|---|---|",good].join("\n"),{newRow:"| [A|B](a/README.md) | Candidate |"}),/crosses a table delimiter/);
rejectRepair(()=>editPortfolioRow([h,"|---|---|---|",good].join("\n"),{newRow:"| [A](a/README.md) | Candidate | literal | escaped\\|"}),/closing delimiter/);
console.log("15 terminal-delimiter and misplaced-delimiter checks passed.");

// A directory-only first link blocked three concurrent research publications
// on 2026-12-10. Preserve the full row including unrelated directory links.
const dirA="| [A](a/) | Candidate | Proof uses [other](a/) and \\|S\\|. |";
const dirB="| [B](b/) | Open for research | Evidence. |";
const dirGoodA=dirA.replace("(a/)","(a/README.md)");
const dirGoodB=dirB.replace("(b/)","(b/README.md)");
const dirHeader="**1 open research dossiers · 1 complete candidates awaiting verification.**";
const dirBase=[dirHeader,"",h,"|---|---|---|",dirA,dirB,"","Footer"].join("\r\n");
const dirFixed=[dirHeader,"",h,"|---|---|---|",dirGoodA,dirGoodB,"","Footer"].join("\r\n");
if(repairPortfolioDirectoryLinks(dirBase,[dirA,dirB])!==dirFixed)throw Error("directory repair changed unrelated bytes");
const single=[h,"|---|---|---|",dirA].join("\n");
if(repairPortfolioDirectoryLinks(single,[dirA])!==single.replace(dirA,dirGoodA))throw Error("unterminated final row changed");
rejectRepair(()=>repairPortfolioDirectoryLinks(dirBase,[dirA]),/Portfolio line 6/);
rejectRepair(()=>repairPortfolioDirectoryLinks(dirBase,[dirA,dirA]),/Duplicate repair/);
rejectRepair(()=>repairPortfolioDirectoryLinks(dirBase,[dirA.replace("Evidence","E").replace("Proof","Changed"),dirB]),/found 0/);
rejectRepair(()=>repairPortfolioDirectoryLinks(dirBase.replace(dirA,dirA+"\r\n"+dirA),[dirA,dirB]),/found 2/);
rejectRepair(()=>repairPortfolioDirectoryLinks(dirBase,[dirGoodA,dirB]),/ending in canonical slug/);
for(const invalid of ["../a/","a","a/#anchor","a/subdir/","a/?x","A/","a%2f"]){
  const row=dirA.replace("(a/)","("+invalid+")");
  rejectRepair(()=>repairPortfolioDirectoryLinks(single.replace(dirA,row),[row]),/ending in canonical slug/);
}
rejectRepair(()=>repairPortfolioDirectoryLinks(dirBase.replace(dirA,dirA+"\r\n"+dirGoodA),[dirA,dirB]),/Duplicate compact portfolio dossier a/);
rejectRepair(()=>repairPortfolioDirectoryLinks([h,"|---|---|---|",good,"","Footer",dirA].join("\n"),[dirA]),/Detached/);
const malformedDir=dirA.replace("Proof uses","Proof | uses");
rejectRepair(()=>repairPortfolioDirectoryLinks(single.replace(dirA,malformedDir),[malformedDir]),/unescaped pipes/);
console.log("17 exact directory-link repair checks passed.");


// Exact derived-count refresh after a candidate promotion. The open-dossier
// count can change independently of the result-record count.
{
  const header="| Problem | Status | Current result / next obligation |";
  const rowA="| [A](a/README.md) | Open for research | Companion remains. |";
  const rowB="| [B](b/README.md) | Open for research | literal \\|V\\| and Awaiting verification in prose. |";
  const marker="**1 open research dossiers · 2 complete candidates awaiting verification.**";
  const target="**2 open research dossiers · 1 complete candidates awaiting verification.**";
  const board="**4 internally verified complete original-problem solutions**\n| Complete candidates awaiting verification | 1 |\n| Internally verified solutions | 4 |\n";
  const base=[marker+" Retain prose.","",header,"|---|---|---|",rowA,rowB,"","Footer.",""].join("\n");
  const expected=base.replace(marker,target);
  let count=0;
  function eq(a,b){if(a!==b)throw Error("Count refresh mismatch: "+a);count++;}
  const result=refreshCompactPortfolioCounts(base,board);
  eq(result.content,expected);eq(result.previous.openDossiers,"1");eq(result.previous.completeCandidates,"2");
  eq(result.current.openDossiers,"2");eq(result.current.completeCandidates,"1");eq(result.changed,true);
  eq(refreshCompactPortfolioCounts(expected,board).changed,false);
  eq(refreshCompactPortfolioCounts(base.replaceAll("\n","\r\n"),board.replaceAll("\n","\r\n")).content,expected.replaceAll("\n","\r\n"));
  eq(refreshCompactPortfolioCounts(base.replace(rowB,rowB.replace(" | Open for research | "," | Awaiting verification | ")),board).current.openDossiers,"1");
  for(const [p,b,pattern] of [
    [base.replace(marker,""),board,/count line/],
    [base+marker+"\n",board,/count line/],
    [base.replace(rowB,rowB.replace("b/README.md","a/README.md")),board,/Duplicate compact/],
    [base.replace(rowB,rowB.replaceAll("\\|","|")),board,/unescaped pipes/],
    [base,board.replace("| 4 |","| 5 |"),/consistent verified/],
    [base,board+"| Complete candidates awaiting verification | 1 |\n",/consistent verified/],
    [base.slice(0,base.indexOf("\n\nFooter.")),board,/end in LF/]
  ]){rejectRepair(()=>refreshCompactPortfolioCounts(p,b),pattern);count++;}
  console.log(count+" derived compact-portfolio counter checks passed.");
}


// Exact blank-gap repair: detached rows blocked unrelated publications.
{
  const header="| Problem | Status | Current result / next obligation |";
  const divider="|---|---|---|";
  const marker="**2 open research dossiers · 1 complete candidates awaiting verification.**";
  const a="| [A](a/README.md) | Open for research | \\|M\\| remains. |";
  const b="| [B](b/README.md) | Awaiting verification | Preserve proof link. |";
  const c="| [C](c/README.md) | Open for research | Other obligation. |";
  const lines=[marker,"",header,divider,a,""," \t",b,"",c,"","## Footer","","Keep this blank line."];
  const base=lines.join("\n");
  const expected=[marker,"",header,divider,a,b,c,"","## Footer","","Keep this blank line."].join("\n");
  const g1={beforeRow:a,afterRow:b,blankLineCount:2};
  const g2={beforeRow:b,afterRow:c,blankLineCount:1};
  let checks=0;
  function eq(actual,want){if(actual!==want)throw Error("Gap repair changed unrelated bytes");checks++;}
  eq(repairPortfolioBlankGaps(base,[g1,g2]),expected);
  eq(repairPortfolioBlankGaps(base.replaceAll("\n","\r\n"),[g1,g2]),expected.replaceAll("\n","\r\n"));
  eq(repairPortfolioBlankGaps([header,divider,a,"",b].join("\n"),[{...g1,blankLineCount:1}]),[header,divider,a,b].join("\n"));
  eq(repairPortfolioBlankGaps(base,[g2,g1]),expected);
  for(const [text,plan,pattern] of [
    [base,[g1],/Detached/],
    [base,[g1,g1,g2],/Duplicate or overlapping/],
    [base,[{...g1,blankLineCount:1},g2],/found 0/],
    [base,[{...g1,blankLineCount:0},g2],/blankLineCount/],
    [base,[{...g1,afterRow:b+" changed"},g2],/found 0/],
    [expected,[g1,g2],/found 0/],
    [base.replace(" \t","  - A unique mathematical observation"),[g1,g2],/found 0/],
    [base.replace(" \t","\u00a0"),[g1,g2],/found 0/],
    [base.replace(a,a.replace("\\|M\\|","|M|")),[{...g1,beforeRow:a.replace("\\|M\\|","|M|")},g2],/unescaped pipes|three-column row/],
    [base.replace(c,c.replace("c/README.md","a/README.md")),[g1,{...g2,afterRow:c.replace("c/README.md","a/README.md")}],/Duplicate compact portfolio dossier/],
    [[header,divider,"",a].join("\n"),[{beforeRow:divider,afterRow:a,blankLineCount:1}],/three-column row|linked problem/],
    [[header,divider,a,"","## Footer","",b].join("\n"),[{...g1,blankLineCount:3}],/found 0/]
  ]){rejectRepair(()=>repairPortfolioBlankGaps(text,plan),pattern);checks++;}
  console.log(checks+" exact blank-gap repair checks passed.");
}

// 2026-12-12: a substantive suffix was written after the fourth delimiter.
// Exercise both safe construction and exact evidence-preserving repair.
{
  const header="| Problem | Status | Current result / next obligation |";
  const divider="|---|---|---|";
  const a="| [A](a/README.md) | Open for research | Prior proof. |";
  const b="| [B](b/README.md) | Awaiting verification | Other \\|S\\|. |";
  const marker="**1 open research dossiers · 1 complete candidates awaiting verification.**";
  const compact=[marker,"",header,divider,a,b,""].join("\r\n");
  let checks=0;
  function eq(actual,want){if(actual!==want)throw Error("Appended evidence mismatch: "+actual);checks++;}
  const suffix="New d|M and \\|T\\| [proof](a/results/proof.md).";
  const expected=a.slice(0,-2)+" New d\\|M and \\|T\\| [proof](a/results/proof.md). |";
  const plan=appendPortfolioEvidence(compact,{oldRow:a,addition:suffix});
  eq(plan.oldRow,a);eq(plan.newRow,expected);eq(plan.content,compact.replace(a,expected));
  eq(portfolioRowWithEvidence(a,"\tExact text."),a.slice(0,-2)+"\tExact text. |");
  const tight=a.slice(0,-2)+"|";
  eq(portfolioRowWithEvidence(tight," New evidence."),tight.slice(0,-1)+" New evidence. |");
  const trailingA=" A86 now gives rigorous 2-regular literal branches at gaps 4, 6, 8 (author-level; larger even gaps open).";
  const trailingB="\tIndependent \\|T\\| check.";
  const broken=compact.replace(a,a+trailingA).replace(b,b+trailingB);
  const fixed=compact.replace(a,a.slice(0,-2)+trailingA+" |").replace(b,b.slice(0,-2)+trailingB+" |");
  const selA={closedRow:a,trailingText:trailingA},selB={closedRow:b,trailingText:trailingB};
  eq(repairPortfolioAppendedEvidence(broken,[selA,selB]),fixed);
  eq(repairPortfolioAppendedEvidence(broken,[selB,selA]),fixed);
  eq(repairPortfolioAppendedEvidence([header,divider,a+trailingA].join("\n"),[selA]),
     [header,divider,a.slice(0,-2)+trailingA+" |"].join("\n"));
  for(const [fn,re] of [
    [()=>appendPortfolioEvidence(compact,{oldRow:a,addition:""}),/nonempty/],
    [()=>appendPortfolioEvidence(compact,{oldRow:a,addition:"a\nb"}),/single-line/],
    [()=>appendPortfolioEvidence(compact,{oldRow:a,addition:" padded "}),/outer whitespace/],
    [()=>appendPortfolioEvidence(compact,{oldRow:a+" stale",addition:"Evidence."}),/three-column row/],
    [()=>appendPortfolioEvidence(compact,{oldRow:a.replace("Prior","Stale"),addition:"Evidence."}),/found 0/],
    [()=>appendPortfolioEvidence(broken,{oldRow:a,addition:"Evidence."}),/Portfolio line/],
    [()=>repairPortfolioAppendedEvidence(broken,[selA]),/Portfolio line/],
    [()=>repairPortfolioAppendedEvidence(broken,[selA,selA]),/Duplicate repair/],
    [()=>repairPortfolioAppendedEvidence(fixed,[selA,selB]),/found 0/],
    [()=>repairPortfolioAppendedEvidence(broken.replace(a+trailingA,a+trailingA+"\r\n"+a+trailingA),[selA,selB]),/found 2/],
    [()=>repairPortfolioAppendedEvidence(broken,[{...selA,trailingText:" unescaped | formula"}]),/Ambiguous unescaped pipe/],
    [()=>repairPortfolioAppendedEvidence(broken,[{...selA,trailingText:""}]),/nonempty/],
    [()=>repairPortfolioAppendedEvidence([header,divider,b,"","Notes",a+trailingA].join("\n"),[selA]),/Detached/],
    [()=>repairPortfolioAppendedEvidence(broken,[{closedRow:a+" extra",trailingText:trailingA},selB]),/three-column row/]
  ]){rejectRepair(fn,re);checks++;}
  console.log(checks+" appended-evidence construction and exact repair checks passed.");
}


// Compact rows rejected in two 13 Dec research-checkpoint runs contained
// mathematical bars in the third cell, not a changed statement or status.
{
  const header="| Problem | Status | Current result / next obligation |";
  const marker="**1 open research dossiers · 1 complete candidates awaiting verification.**";
  const a="| [A](a/README.md) | Open for research | rank-one 3|M; prior \\\\|G. |";
  const b="| [B](b/README.md) | Awaiting verification | stable core |T|<=R; existing \\|S\\|. |";
  const raw=[marker,"",header,"|---|---|---|",a,b,""].join("\n");
  const p=compactThirdCellPipePlan(a),q=compactThirdCellPipePlan(b);
  const x={row:a,expectedOffsets:p.offsets},y={row:b,expectedOffsets:q.offsets};
  // Derive the exact expected edits from the selected positions, not a rewrite.
  const escapeAt=(row,offsets)=>offsets.slice().reverse().reduce((s,i)=>s.slice(0,i)+"\\"+s.slice(i),row);
  const wanted=raw.replace(a,escapeAt(a,p.offsets)).replace(b,escapeAt(b,q.offsets));
  if(p.offsets.length!==2||q.offsets.length!==2||repairCompactThirdCellPipes(raw,[x,y])!==wanted||
     repairCompactThirdCellPipes(raw.replaceAll("\n","\r\n"),[y,x])!==wanted.replaceAll("\n","\r\n"))
    throw Error("Exact compact repair changed unselected bytes or parity");
  for(const [fn,re] of [
    [()=>repairCompactThirdCellPipes(raw,[x]),/Portfolio line/],
    [()=>repairCompactThirdCellPipes(raw,[x,{...y,expectedOffsets:q.offsets.slice(1)}]),/Confirm every/],
    [()=>repairCompactThirdCellPipes(raw,[x,{...y,expectedOffsets:[...q.offsets].reverse()}]),/Confirm every/],
    [()=>repairCompactThirdCellPipes(raw,[x,x,y]),/Duplicate repair/],
    [()=>repairCompactThirdCellPipes(raw.replace(marker,""),[x,y]),/compact unfinished-work/],
    [()=>repairCompactThirdCellPipes(raw.replace(a,a+" changed"),[x,y]),/found 0/],
    [()=>compactThirdCellPipePlan(b.replace("[B]","[B|C]")),/Unexpected pipe/],
    [()=>compactThirdCellPipePlan(b.replace("Awaiting verification","Other")),/canonical dossier link/],
    [()=>compactThirdCellPipePlan(b.slice(0,-2)),/standard-spaced/],
    [()=>compactThirdCellPipePlan(escapeAt(b,q.offsets)),/1..16/]
  ]) rejectRepair(fn,re);
  console.log("Compact third-cell literal repair and refusal checks passed.");
}
