// Optional pure Code Mode helper; paste the function into an execution.
// Fetch the current portfolio at a fresh blob SHA, call editPortfolioRow,
// verify changed evidence links, then use a non-force ref or blob-SHA update.
// Omit oldRow for insertion. No network access, writes, status changes or locks.

function portfolioRowFromCells(cells) {
  // Input is three separate raw Markdown cells, never an already joined row.
  if(!Array.isArray(cells)||cells.length!==3||cells.some(cell=>typeof cell!=="string"||!cell.trim()||/[\r\n]/.test(cell)))throw Error("Provide exactly three nonempty single-line Markdown cells");
  const escape=cell=>cell.replace(/(\\*)\|/g,(match,slashes)=>slashes.length%2===0?slashes+"\\|":match);
  return "| "+cells.map(escape).join(" | ")+" |";
}

function editPortfolioRow(portfolio, {oldRow = null, newRow} = {}) {
  const HEADER = "| Problem | Status | Current result / next obligation |";
  const DIVIDER = /^\|(?:\s*:?-{3,}:?\s*\|){3}\s*$/;
  const FIRST_LINK = /^\|\s*\[[^\]]+\]\(([^()\s]+)\)/;
  const pipeOffsets = line => [...line.matchAll(/(\\*)\|/g)].filter(m => m[1].length % 2 === 0).map(m => m.index + m[1].length);
  function oneRow(value) {
    if (typeof value !== "string") throw Error("Row must be text");
    const line = value.replace(/(?:\r\n|\n|\r)$/, "");
    const delimiters = pipeOffsets(line);
    if (/\r|\n/.test(line) || !line.startsWith("|") || delimiters.length !== 4 || delimiters[3] !== line.length - 1)
      throw Error("Expected one complete three-column row with exactly four unescaped pipes including the closing delimiter");
    const link = FIRST_LINK.exec(line);
    if (!link) throw Error("Row must begin with a linked problem name");
    if (link[0].length > delimiters[1]) throw Error("First problem link crosses a table delimiter");
    const target = link[1].split(/[?#]/, 1)[0];
    let decoded;
    try { decoded = decodeURIComponent(target); } catch { throw Error("Malformed first problem link"); }
    const parts = decoded.split("/");
    if (!/^[a-z0-9][a-z0-9-]*\/[^\s]+$/.test(target) ||
        /^(\/|[A-Za-z][A-Za-z0-9+.-]*:)/.test(decoded) || parts.length < 2 ||
        parts.some(p => !p || p === "." || p === "..") || /\\/.test(decoded))
      throw Error("First link must be problem-relative");
    return {line, first: link[0], target: link[1]};
  }
  function parse(text) {
    if (typeof text !== "string") throw Error("Portfolio must be text");
    const pieces = text.split(/(\r\n|\n|\r)/), lines = [];
    for (let i = 0; i < pieces.length; i += 2)
      lines.push({line: pieces[i], ending: pieces[i + 1] || ""});
    const headers = lines.flatMap((x, i) => x.line === HEADER ? [i] : []);
    if (headers.length !== 1) throw Error("Expected exactly one canonical portfolio header");
    const h = headers[0], start = h + 2;
    if (!lines[h+1] || !DIVIDER.test(lines[h+1].line))
      throw Error("Missing canonical table separator");
    const compact=/^\*\*(?:0|[1-9][0-9]*) open research dossiers · (?:0|[1-9][0-9]*) complete candidates awaiting verification\.\*\*(?= |\r?$)/m.test(text);
    const dossierLines=new Map();
    let end = start;
    while (end < lines.length && lines[end].line.startsWith("|")) {
      try {
        const row=oneRow(lines[end].line);
        if(compact){
          const m=/^([a-z0-9][a-z0-9-]*)\/README\.md$/.exec(row.target);
          if(!m)throw Error("Compact portfolio must link exact slug/README.md");
          if(dossierLines.has(m[1]))throw Error("Duplicate compact portfolio dossier "+m[1]+"; first at line "+dossierLines.get(m[1]));
          dossierLines.set(m[1],end+1);
        }
      } catch (e) { throw Error("Portfolio line "+(end+1)+": "+e.message); }
      end++;
    }
    if (end === start) throw Error("Portfolio has no problem rows");
    if (lines.slice(end).some(x => x.line.startsWith("|")))
      throw Error("Detached table row below footer; repair existing table before editing");
    return {lines, start, end, ending: lines[h+1].ending || "\n"};
  }
  const next = oneRow(newRow);
  const {lines, start, end, ending} = parse(portfolio);
  const table = lines.slice(start, end);
  if (oldRow === null) {
    if (table.some(x => x.line === next.line)) throw Error("Exact row already present");
    const last = lines[end - 1];
    if (!last.ending) {
      last.ending = ending;
      lines.splice(end, 0, {line:next.line, ending:""});
    } else {
      lines.splice(end, 0, {line:next.line, ending});
    }
  } else {
    const old = oneRow(oldRow);
    if (old.first !== next.first) throw Error("Replacement must preserve the exact first problem link");
    const matches = table.flatMap((x, i) => x.line === old.line ? [start+i] : []);
    if (matches.length !== 1) throw Error(`Expected one exact current row, found ${matches.length}; refresh before retrying`);
    if (old.line !== next.line && table.some(x => x.line === next.line)) throw Error("Replacement would duplicate another row");
    lines[matches[0]].line = next.line;
  }
  const result = lines.map(x => x.line + x.ending).join("");
  parse(result);
  return result;
}

// Explicit, literal repair for standard-spaced malformed table rows. Supply the
// three intended *original* cells for each damaged row, not newly edited text.
// The exact unescaped row must occur once; the only edits are added backslashes
// before unescaped cell pipes. Validate the entire repaired table before return.
function repairPortfolioRowsFromCells(portfolio, cellLists) {
  if(typeof portfolio!=="string"||!Array.isArray(cellLists)||cellLists.length<1||cellLists.length>16)
    throw Error("Supply complete portfolio text and 1..16 explicit original cell lists");
  const parts=portfolio.split(/(\r\n|\n|\r)/), plans=[];
  const seen=new Set();
  for(const cells of cellLists){
    // Reuse the constructor's strict cell validation and backslash parity rule.
    const revised=portfolioRowFromCells(cells);
    const original="| "+cells.join(" | ")+" |";
    if(original===revised)throw Error("Selected original row has no unescaped cell pipes");
    if(seen.has(original))throw Error("Duplicate repair row");
    seen.add(original);
    const matches=[];
    for(let i=0;i<parts.length;i+=2)if(parts[i]===original)matches.push(i);
    if(matches.length!==1)throw Error("Expected one exact malformed original row, found "+matches.length);
    plans.push({index:matches[0],revised});
  }
  for(const {index,revised} of plans)parts[index]=revised;
  const repaired=parts.join("");
  // A no-op exact replacement checks canonical table membership, all other
  // rows, detached rows, and uniqueness; no malformed row is grandfathered.
  for(const {revised} of plans)
    if(editPortfolioRow(repaired,{oldRow:revised,newRow:revised})!==repaired)
      throw Error("Repair unexpectedly changed unrelated text");
  return repaired;
}

// Narrow, explicit repair for a different historical failure: a valid
// three-cell row whose final delimiter was omitted. Never infer a missing
// middle delimiter, join wrapped text, rewrite cells or publish anything.
function repairPortfolioMissingFinalPipes(portfolio, rows) {
  if(typeof portfolio!=="string"||!Array.isArray(rows)||rows.length<1||rows.length>16)
    throw Error("Supply complete portfolio text and 1..16 exact damaged row strings");
  const parts=portfolio.split(/(\r\n|\n|\r)/), plans=[], seen=new Set();
  for(const old of rows){
    if(typeof old!=="string"||/[\r\n]/.test(old)||!old.startsWith("|"))
      throw Error("Expected one exact physical row without its line ending");
    if(seen.has(old))throw Error("Duplicate repair row");
    seen.add(old);
    const offsets=[...old.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);
    const first=/^\|\s*\[[^\]]+\]\(([^()\s]+)\)/.exec(old);
    if(offsets.length!==3||!first||first[0].length>offsets[1]||
       !old.slice(offsets[1]+1,offsets[2]).trim()||!old.slice(offsets[2]+1).trim())
      throw Error("Not an unambiguous three-cell row missing only its final delimiter");
    const revised=old+(/[ \t]$/.test(old)?"|":" |");
    const matches=[];
    for(let i=0;i<parts.length;i+=2)if(parts[i]===old)matches.push(i);
    if(matches.length!==1)throw Error("Expected one exact damaged original row, found "+matches.length);
    plans.push({index:matches[0],revised});
  }
  for(const {index,revised} of plans)parts[index]=revised;
  const repaired=parts.join("");
  // No-op exact replacement checks canonical table membership, all other
  // rows and delimiter positions, uniqueness and detached rows.
  for(const {revised} of plans)
    if(editPortfolioRow(repaired,{oldRow:revised,newRow:revised})!==repaired)
      throw Error("Repair unexpectedly changed unrelated text");
  return repaired;
}


// Explicit repair for a canonical dossier link missing its README.md suffix.
// The caller must first check the corresponding tracked slug/README.md at
// the same revision. Never infer a different slug or rewrite any other cell.
function repairPortfolioDirectoryLinks(portfolio, rows) {
  if(typeof portfolio!=="string"||!Array.isArray(rows)||rows.length<1||rows.length>16)
    throw Error("Supply complete portfolio text and 1..16 exact damaged row strings");
  const parts=portfolio.split(/(\r\n|\n|\r)/), plans=[], seen=new Set();
  for(const old of rows){
    if(typeof old!=="string"||/[\r\n]/.test(old))throw Error("Expected one exact physical row without its line ending");
    if(seen.has(old))throw Error("Duplicate repair row");
    seen.add(old);
    const first=/^\|\s*\[[^\]]+\]\(([a-z0-9][a-z0-9-]*\/)\)/.exec(old);
    if(!first)throw Error("Expected first problem link ending in canonical slug/");
    const revised=first[0].slice(0,-1)+"README.md)"+old.slice(first[0].length);
    const matches=[];
    for(let i=0;i<parts.length;i+=2)if(parts[i]===old)matches.push(i);
    if(matches.length!==1)throw Error("Expected one exact damaged original row, found "+matches.length);
    plans.push({index:matches[0],revised});
  }
  for(const {index,revised} of plans)parts[index]=revised;
  const repaired=parts.join("");
  // Validate full table grammar, uniqueness and membership (including all
  // other rows). This does not resolve a link or check mathematical claims.
  for(const {revised} of plans)
    if(editPortfolioRow(repaired,{oldRow:revised,newRow:revised})!==repaired)
      throw Error("Repair unexpectedly changed unrelated text");
  return repaired;
}

// Remove explicitly identified blank-only interruptions between two exact
// existing rows. Never discard nonblank text, merge rows, or publish.
// All other lines and their original line endings are preserved.
function repairPortfolioBlankGaps(portfolio, gaps) {
  if(typeof portfolio!=="string"||!Array.isArray(gaps)||gaps.length<1||gaps.length>16)
    throw Error("Supply complete portfolio text and 1..16 explicit blank-gap selections");
  const parts=portfolio.split(/(\r\n|\n|\r)/), lines=[];
  for(let i=0;i<parts.length;i+=2)lines.push({text:parts[i],ending:parts[i+1]??""});
  const remove=new Set();
  for(const gap of gaps){
    const {beforeRow,afterRow,blankLineCount}=gap??{};
    if([beforeRow,afterRow].some(row=>typeof row!=="string"||/[\r\n]/.test(row)||!row.startsWith("|"))||
       !Number.isSafeInteger(blankLineCount)||blankLineCount<1||blankLineCount>32)
      throw Error("Supply two exact physical rows and blankLineCount in 1..32");
    const hits=[];
    for(let i=0;i+blankLineCount+1<lines.length;i++){
      if(lines[i].text!==beforeRow||lines[i+blankLineCount+1].text!==afterRow)continue;
      if(lines.slice(i+1,i+blankLineCount+1).every(line=>/^[ \t]*$/.test(line.text)&&line.ending))
        hits.push(i);
    }
    if(hits.length!==1)throw Error("Expected one exact blank-only gap, found "+hits.length);
    for(let j=hits[0]+1;j<=hits[0]+blankLineCount;j++){
      if(remove.has(j))throw Error("Duplicate or overlapping gap selection");
      remove.add(j);
    }
  }
  const repaired=lines.filter((_,i)=>!remove.has(i)).map(line=>line.text+line.ending).join("");
  // Validate both anchors as unique actual problem rows inside the fully
  // repaired table, including all other rows and compact-dossier uniqueness.
  for(const gap of gaps)for(const row of [gap.beforeRow,gap.afterRow]){
    if(editPortfolioRow(repaired,{oldRow:row,newRow:row})!==repaired)
      throw Error("Repair unexpectedly changed unrelated text");
  }
  return repaired;
}

// Refresh only the two derived counters in the compact unfinished-work index.
// Use the exact intended scoreboard (including any same-checkpoint record
// transitions). This does not publish, repair rows, or assess proof status.
function refreshCompactPortfolioCounts(portfolio, scoreboard) {
  if(typeof portfolio!=="string"||typeof scoreboard!=="string")throw Error("Provide complete portfolio and intended scoreboard text");
  const lines=portfolio.split("\n");
  const clean=lines.map(line=>line.replace(/\r$/,""));
  const header="| Problem | Status | Current result / next obligation |";
  const heads=clean.flatMap((line,i)=>line===header?[i]:[]);
  const marker=/^(\*\*)(0|[1-9][0-9]*)( open research dossiers · )(0|[1-9][0-9]*)( complete candidates awaiting verification\.\*\*)(?= |(?![\s\S]))/;
  const markers=lines.flatMap((line,i)=>{const m=marker.exec(line);return m?[{i,m}]:[];});
  if(heads.length!==1||markers.length!==1||markers[0].i>=heads[0])
    throw Error("Expected one compact portfolio count line before the canonical table");
  const start=heads[0]+2;
  // Reuse full editor validation, including delimiters, contiguous table
  // membership and unique compact slugs. The exact no-op must not edit.
  if(editPortfolioRow(portfolio,{oldRow:clean[start],newRow:clean[start]})!==portfolio)
    throw Error("Portfolio validation unexpectedly changed text");
  let open=0;
  for(let i=start;i<clean.length&&clean[i].startsWith("|");i++){
    if(i===lines.length-1||clean[i].includes("\r"))throw Error("Compact portfolio rows must end in LF");
    const row=clean[i],pipes=[...row.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);
    if(row.slice(pipes[1]+1,pipes[2]).replace(/^[ \t\r\n\v\f]+|[ \t\r\n\v\f]+$/g,"")==="Open for research")open++;
  }
  // Match the publisher's scoreboard fields and reject disagreement. Counts
  // remain decimal strings so even a malformed huge input cannot round.
  const patterns=[
    /^\*\*(0|[1-9][0-9]*) internally verified complete original-problem solutions\*\*[ \t]*\r?(?![\s\S])/,
    /^\| Complete candidates awaiting verification \| (0|[1-9][0-9]*) \|[ \t]*\r?(?![\s\S])/,
    /^\| Internally verified solutions \| (0|[1-9][0-9]*) \|[ \t]*\r?(?![\s\S])/
  ];
  const scoreLines=scoreboard.split("\n"),hits=patterns.map(p=>scoreLines.map(line=>p.exec(line)).filter(Boolean));
  if(hits.some(m=>m.length!==1)||hits[0][0][1]!==hits[2][0][1])
    throw Error("Expected one consistent verified headline and two results count rows");
  const candidates=hits[1][0][1],{i,m}=markers[0];
  const revised=m[1]+open+m[3]+candidates+m[5];
  lines[i]=revised+lines[i].slice(m[0].length);
  return {content:lines.join("\n"),previous:{openDossiers:m[2],completeCandidates:m[4]},
    current:{openDossiers:String(open),completeCandidates:candidates},changed:revised!==m[0]};
}


// Move a row's closing delimiter after a concise, explicitly supplied evidence
// addition. The existing row is validated before any construction. The leading
// whitespace of trailingText is the exact separator from the prior evidence.
function portfolioRowWithEvidence(closedRow, trailingText) {
  if(typeof closedRow!=="string"||/[\r\n]/.test(closedRow))
    throw Error("Supply one complete physical row without its line ending");
  if(typeof trailingText!=="string"||/[\r\n]/.test(trailingText)||
     !/^[ \t]+\S/.test(trailingText)||!trailingText.trim())
    throw Error("Supply a nonempty single-line evidence addition separated by space or tab");
  const miniature="| Problem | Status | Current result / next obligation |\n|---|---|---|\n"+closedRow;
  // Do not infer the closing delimiter of an already malformed row.
  editPortfolioRow(miniature,{oldRow:closedRow,newRow:closedRow});
  const closing=/[ \t]*\|$/.exec(closedRow)[0];
  const escaped=trailingText.replace(/(\\*)\|/g,(match,slashes)=>slashes.length%2===0?slashes+"\\|":match);
  const revised=closedRow.slice(0,-closing.length)+escaped+(closing==="|"?" |":closing);
  editPortfolioRow(miniature,{oldRow:closedRow,newRow:revised});
  return revised;
}

// For a substantive change to the current obligation, not an activity log.
// Return the exact old/new rows for the existing literal checkpoint and the
// validated complete replacement. No publication or status changes.
function appendPortfolioEvidence(portfolio,{oldRow,addition}={}) {
  if(typeof addition!=="string"||!addition.trim()||/[\r\n]/.test(addition)||addition!==addition.trim())
    throw Error("Supply concise nonempty single-line evidence text without outer whitespace");
  const newRow=portfolioRowWithEvidence(oldRow," "+addition);
  return {oldRow,newRow,content:editPortfolioRow(portfolio,{oldRow,newRow})};
}

// Narrow recovery of the historical accidental "closed row | added text"
// pattern. Caller supplies the exact valid prefix and exact trailing text,
// including its leading whitespace. Never guess which pipe is a separator.
// Refuse unescaped extra pipes in the suffix: those need explicit cell repair.
function repairPortfolioAppendedEvidence(portfolio,selections) {
  if(typeof portfolio!=="string"||!Array.isArray(selections)||selections.length<1||selections.length>16)
    throw Error("Supply complete portfolio text and 1..16 explicit appended-evidence selections");
  const parts=portfolio.split(/(\r\n|\n|\r)/), plans=[], seen=new Set();
  for(const selection of selections){
    const {closedRow,trailingText}=selection??{};
    const revised=portfolioRowWithEvidence(closedRow,trailingText);
    if([...trailingText.matchAll(/(\\*)\|/g)].some(m=>m[1].length%2===0))
      throw Error("Ambiguous unescaped pipe in appended text; use explicit cell repair");
    const original=closedRow+trailingText;
    if(seen.has(original))throw Error("Duplicate repair row");
    seen.add(original);
    const matches=[];
    for(let i=0;i<parts.length;i+=2)if(parts[i]===original)matches.push(i);
    if(matches.length!==1)throw Error("Expected one exact damaged original row, found "+matches.length);
    plans.push({index:matches[0],revised});
  }
  for(const {index,revised} of plans)parts[index]=revised;
  const repaired=parts.join("");
  for(const {revised} of plans)
    if(editPortfolioRow(repaired,{oldRow:revised,newRow:revised})!==repaired)
      throw Error("Repair unexpectedly changed unrelated text");
  return repaired;
}

// Exact compact third-cell repair. Plan the raw cells from the known compact
// prefix, then require explicit confirmation of every extra pipe offset.
// This helper does not publish or infer mathematical intent.
function compactThirdCellPipePlan(row) {
  if(typeof row!=="string"||/[\r\n]/.test(row)||!row.endsWith(" |"))
    throw Error("Supply one exact standard-spaced compact row");
  const prefix=/^\| (\[[^\]\r\n]+\]\([a-z0-9][a-z0-9-]*\/README\.md\)) \| (Open for research|Awaiting verification) \| /.exec(row);
  if(!prefix)throw Error("Expected exact canonical dossier link and compact status");
  const offsets=[...row.matchAll(/(\\*)\|/g)].filter(m=>m[1].length%2===0).map(m=>m.index+m[1].length);
  if(offsets.filter(i=>i<prefix[0].length).length!==3||offsets.at(-1)!==row.length-1)
    throw Error("Unexpected pipe in first two cells or closing delimiter");
  const cells=[prefix[1],prefix[2],row.slice(prefix[0].length,-2)];
  const extra=offsets.slice(3,-1);
  if(!cells[2].trim()||extra.length<1||extra.length>16)
    throw Error("Require 1..16 unescaped third-cell pipes and nonempty evidence");
  return {cells,offsets:extra};
}

function repairCompactThirdCellPipes(portfolio,selections) {
  if(typeof portfolio!=="string"||!/^\*\*(?:0|[1-9][0-9]*) open research dossiers · (?:0|[1-9][0-9]*) complete candidates awaiting verification\.\*\*(?= |\r?$)/m.test(portfolio))
    throw Error("Require the compact unfinished-work portfolio");
  if(!Array.isArray(selections)||selections.length<1||selections.length>16)
    throw Error("Supply 1..16 exact row and offset selections");
  const cells=selections.map(selection=>{
    const {row,expectedOffsets}=selection??{};
    const plan=compactThirdCellPipePlan(row);
    if(!Array.isArray(expectedOffsets)||expectedOffsets.length!==plan.offsets.length||expectedOffsets.some((x,i)=>x!==plan.offsets[i]))
      throw Error("Confirm every exact third-cell pipe offset; no delimiter intent inferred");
    return plan.cells;
  });
  return repairPortfolioRowsFromCells(portfolio,cells);
}

if (typeof module !== 'undefined') module.exports = {compactThirdCellPipePlan,repairCompactThirdCellPipes,editPortfolioRow,portfolioRowFromCells,repairPortfolioRowsFromCells,repairPortfolioMissingFinalPipes,repairPortfolioDirectoryLinks,repairPortfolioBlankGaps,refreshCompactPortfolioCounts,portfolioRowWithEvidence,appendPortfolioEvidence,repairPortfolioAppendedEvidence};
