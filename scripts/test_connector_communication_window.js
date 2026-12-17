// Offline regression tests; no GitHub connection or external dependencies.
const {broadcastPath, mailboxPath, communicationWindow} = require('./connector_communication_window.js');
async function runTests(broadcastPath, communicationWindow, mailboxPath) {
  let assertions = 0;
  const eq = (a,b) => { assertions++; if (JSON.stringify(a) !== JSON.stringify(b)) throw Error("Expected " + JSON.stringify(b) + ", got " + JSON.stringify(a)); };
  const rejects = async (fn, fragment) => { assertions++; let err; try { await fn(); } catch(e) { err=String(e); } if (!err || !err.includes(fragment)) throw Error("Expected rejection " + fragment + ", got " + err); };
  const now = Date.parse("2026-12-01T00:02:00.000Z");
  const h = n => n.toString(16).padStart(40, "0");
  const dir = (path,n) => ({path,sha:h(n),type:"tree",mode:"040000"});
  const msg = (path,n,mode="100644") => ({path,sha:h(n),type:"blob",mode,size:10});
  const entries = {
    [h(1)]: [dir("communications",2), dir("broadcasts",99), dir("broadcast",30), dir("agents",40)],
    [h(2)]: [dir("broadcast",3), dir("agent8",11), msg("stray-c5-review.md",120), msg("not-message.txt",121), dir("unexpected",15)],
    [h(3)]: [dir("2026",4), msg("legacy-review.md",101), dir("2026-12-01",20)],
    [h(4)]: [dir("11",5), dir("12",8)],
    [h(5)]: [dir("30",6)], [h(6)]: [dir("23",7),msg("previous-day-review.md",132)],
    [h(7)]: [msg("old-review.md",102)],
    [h(8)]: [dir("01",9)], [h(9)]: [dir("00",10),msg("day-z-review.md",133),msg("day-a-review.md",134),msg("fake.md",135,"120000"),msg(".gitkeep",136)],
    [h(10)]: [msg("b-review.md",103), msg("a-review.md",104), msg(".gitkeep",105), msg("fake.md",106,"120000"), dir("nested",15)],
    [h(11)]: [msg("mail.md",107)],
    [h(20)]: [dir("00",21)], [h(21)]: [msg("wrong-canonical-date.md",108)],
    [h(99)]: [dir("2026-12-01",22), dir("2026-11-30",24),msg("no-date-review.md",113),msg("fake.md",114,"120000"),msg(".gitkeep",115)],
    [h(22)]: [dir("00",23)], [h(23)]: [msg("wrong-root-review.md",109)],
    [h(24)]: [dir("23",25)], [h(25)]: [msg("previous-hour-review.md",110)],
    [h(30)]: [dir("2026",31),msg("2026-12-01-agent102-z.md",116),msg("2026-12-01-agent102-a.md",117),msg("not-a-message.txt",118)],
    [h(31)]: [dir("12",32)],
    [h(32)]: [dir("01",33)], [h(33)]: [dir("00",34)],
    [h(34)]: [msg("wrong-root-split.md",111), msg("ignore.md",112,"120000")],
    [h(40)]: [dir("broadcast",41)],
    [h(41)]: [msg("old-agent49.md",122), msg("old-agent8.md",123), msg("new-agent36.md",124), dir("2026-11-25",42)],
    [h(42)]: [dir("03",43)], [h(43)]: [msg("old-nested-agent120.md",125),msg("symlink.md",126,"120000")]
  };
  const calls = [];
  const client = {mcp__GitHub__fetch: async ({url}) => {
    calls.push(url);
    if (url.endsWith("/git/ref/heads/main")) return {result:{content:JSON.stringify({object:{sha:h(1)}})}};
    const sha = url.split("/").pop();
    if (!entries[sha]) throw Error("Unexpected tree request " + url);
    return {result:{content:JSON.stringify({truncated:false,tree:entries[sha]})}};
  }};
  eq(broadcastPath("example.md", now), "communications/broadcast/2026/12/01/00/example.md");
  eq(broadcastPath("example.md", Date.parse("2028-02-29T23:59:59Z")), "communications/broadcast/2028/02/29/23/example.md");
  await rejects(()=>broadcastPath("../escape.md",now),"basename");
  await rejects(()=>broadcastPath("foo.txt",now),"basename");
  await rejects(()=>broadcastPath("a\\b.md",now),"basename");
  const r = await communicationWindow({limit:2}, client, ()=>now);
  eq(r.groups.map(g=>[g.path,g.exists,g.markdownCount]), [
    ["communications/broadcast/2026/12/01/00",true,2],
    ["communications/broadcast/2026/11/30/23",true,1]]);
  eq(r.rows.map(x=>x.path.split("/").pop()),["a-review.md","b-review.md"]);
  eq(r.page.nextOffset,2); eq(r.skippedCount,2); eq(r.obsoleteRoots,["broadcast","broadcasts"]);
  eq(r.dayLayout.map(g=>[g.path,g.exists,g.markdownCount,g.examples.map(e=>e.blob)]),[["communications/broadcast/2026/12/01",true,2,[h(134),h(133)]],["communications/broadcast/2026/11/30",true,1,[h(132)]]]);
  eq(r.legacyFlatLayout,{path:"communications/broadcast",directEntries:3,markdownCount:1,
    contentsLimit:1000,remainingBeforeLimit:997,filenameWindowCount:0,sameBlobInBucketCount:0,
    occupiedBasenameCount:0,notFoundInBucketCount:0,examples:[]});
  eq(r.rootLayout.unexpectedCount,3); eq(r.rootLayout.examples.map(e=>e.path),["communications/stray-c5-review.md","communications/not-message.txt","communications/unexpected"]);
  eq(calls.filter(u=>u.endsWith("/git/trees/"+h(4))).length,1);
  eq(calls.some(u=>u.includes("recursive")),false);
  const p = await communicationWindow({revision:r.revision,asOf:r.asOf,offset:r.page.nextOffset,limit:2},client,()=>now+7200000);
  eq(p.rows.map(x=>x.path.split("/").pop()),["old-review.md"]); eq(p.page.nextOffset,null);
  await rejects(()=>communicationWindow({offset:1},client,()=>now),"original revision");
  const f = await communicationWindow({terms:["OLD","review"]},client,()=>now);
  eq(f.rows.map(x=>x.path.split("/").pop()),["old-review.md"]);
  const l = await communicationWindow({scope:"legacy"},client,()=>now);
  eq(l.rows.map(x=>x.path.split("/").pop()),["legacy-review.md"]); eq(l.skippedCount,0);
  const m = await communicationWindow({scope:"mailbox",identity:"agent8"},client,()=>now);
  eq(m.rows[0].blob,h(107));
  const empty = await communicationWindow({scope:"mailbox",identity:"agent9"},client,()=>now);
  eq(empty.groups[0].exists,false); eq(empty.page.total,0);
  const wrong = await communicationWindow({scope:"misrouted",limit:2},client,()=>now);
  eq(wrong.rows.map(x=>x.path),["communications/broadcast/2026-12-01/00/wrong-canonical-date.md","broadcast/2026/12/01/00/wrong-root-split.md"]);
  eq(wrong.page.total,4); eq(wrong.page.nextOffset,2); eq(wrong.skippedCount,1);
  const wp = await communicationWindow({scope:"misrouted",revision:wrong.revision,asOf:wrong.asOf,offset:2},client,()=>now+7200000);
  eq(wp.rows.map(x=>x.path),["broadcasts/2026-12-01/00/wrong-root-review.md","broadcasts/2026-11-30/23/previous-hour-review.md"]);
  eq(wp.page.nextOffset,null);
  const wf = await communicationWindow({scope:"misrouted",terms:["PREVIOUS","review"]},client,()=>now);
  eq(wf.rows.map(x=>x.blob),[h(110)]);
  eq(wf.groups.some(g=>!g.exists),true);
  eq(calls.some(u=>u.includes("recursive")),false);
  const dayStart = calls.length;
  const day = await communicationWindow({scope:"misrouted-day",limit:2},client,()=>now);
  eq(day.groups.map(g=>[g.path,g.exists,g.markdownCount]),[["communications/broadcast/2026/12/01",true,2],["communications/broadcast/2026/11/30",true,1]]);
  eq(day.rows.map(x=>x.blob),[h(134),h(133)]); eq(day.page.nextOffset,2); eq(day.skippedCount,1);
  eq(calls.slice(dayStart).some(u=>u.endsWith("/"+h(10)) || u.endsWith("/"+h(7))),false);
  const dayPage = await communicationWindow({scope:"misrouted-day",revision:day.revision,asOf:day.asOf,offset:2},client,()=>now+86400000);
  eq(dayPage.rows.map(x=>x.blob),[h(132)]); eq(dayPage.page.nextOffset,null);
  const specificDay = await communicationWindow({scope:"misrouted-day",day:"2026-11-30",terms:["REVIEW"]},client,()=>now);
  eq(specificDay.day,"2026-11-30"); eq(specificDay.rows.map(x=>x.blob),[h(132)]);
  const absentDay = await communicationWindow({scope:"misrouted-day",day:"2026-11-29"},client,()=>now);
  eq(absentDay.groups[0].exists,false); eq(absentDay.page.total,0);
  await rejects(()=>communicationWindow({scope:"misrouted-day",day:"2026-02-30"},client,()=>now),"Invalid UTC day");
  await rejects(()=>communicationWindow({scope:"misrouted-day",day:"../bad"},client,()=>now),"exact UTC");
  await rejects(()=>communicationWindow({day:"2026-11-30"},client,()=>now),"misrouted-day only");
  const before = calls.length;
  const flat = await communicationWindow({scope:"misrouted-flat",limit:2},client,()=>now);
  eq(flat.groups.map(g=>[g.path,g.exists,g.markdownCount]),[["broadcast",true,2],["broadcasts",true,1],["agents/broadcast",true,3],["communications",true,1]]);
  eq(flat.rows.map(x=>x.path),["broadcast/2026-12-01-agent102-a.md","broadcast/2026-12-01-agent102-z.md"]);
  eq(flat.rows.map(x=>x.blob),[h(117),h(116)]);
  eq(flat.skippedCount,3);
  eq(flat.page.total,7); eq(flat.page.nextOffset,2);
  eq(calls.slice(before).map(u=>u.split("/").pop()),["main",h(1),h(2),h(30),h(99),h(40),h(41)]);
  const flatPage = await communicationWindow({scope:"misrouted-flat",revision:flat.revision,asOf:flat.asOf,offset:flat.page.nextOffset},client,()=>now+86400000);
  eq(flatPage.rows.map(x=>x.path),["broadcasts/no-date-review.md","agents/broadcast/new-agent36.md","agents/broadcast/old-agent49.md","agents/broadcast/old-agent8.md","communications/stray-c5-review.md"]); eq(flatPage.page.nextOffset,null);
  const flatFilter = await communicationWindow({scope:"misrouted-flat",terms:["AGENT102","2026-12-01"]},client,()=>now);
  eq(flatFilter.rows.map(x=>x.blob),[h(117),h(116)]);
  const rootFilter = await communicationWindow({scope:"misrouted-flat",terms:["C5","review"]},client,()=>now);
  eq(rootFilter.rows.map(x=>[x.path,x.blob]),[["communications/stray-c5-review.md",h(120)]]);
  eq(rootFilter.rootLayout.unexpectedCount,3);
  const beforeNested = calls.length;
  const nested = await communicationWindow({scope:"misrouted-nested",limit:3},client,()=>now);
  eq(nested.rows.map(x=>x.path),["broadcast/2026/12/01/00/wrong-root-split.md","broadcasts/2026-11-30/23/previous-hour-review.md","broadcasts/2026-12-01/00/wrong-root-review.md"]);
  eq(nested.page.total,5); eq(nested.page.nextOffset,3); eq(nested.skippedCount,2);
  eq(nested.nestedScan.roots.map(r=>[r.path,r.exists,r.eligibleChildren]),[["broadcast",true,1],["broadcasts",true,2],["agents/broadcast",true,1],["communications/broadcast",true,1]]);
  const nestedPage = await communicationWindow({scope:"misrouted-nested",revision:nested.revision,asOf:nested.asOf,offset:3},client,()=>now+86400000);
  eq(nestedPage.rows.map(x=>[x.path,x.blob]),[["agents/broadcast/2026-11-25/03/old-nested-agent120.md",h(125)],["communications/broadcast/2026-12-01/00/wrong-canonical-date.md",h(108)]]);
  eq(nestedPage.page.nextOffset,null);
  eq(calls.slice(beforeNested).some(u=>u.endsWith("/"+h(4)) || u.endsWith("/"+h(11))),false);
  eq(calls.slice(beforeNested).some(u=>u.includes("recursive")),false);
  const nestedFilter = await communicationWindow({scope:"misrouted-nested",terms:["OLD","agent120"]},client,()=>now);
  eq(nestedFilter.rows.map(x=>x.blob),[h(125)]);
  // Aliased empty subtrees still count as visited paths; never return a
  // plausible-looking incomplete page on overflow.
  const original = entries[h(41)];
  entries[h(41)] = Array.from({length:65},(_,i)=>dir("bucket-"+i,50));
  entries[h(50)] = [];
  await rejects(()=>communicationWindow({scope:"misrouted-nested"},client,()=>now),"directory/depth bound");
  entries[h(41)] = [dir("large",50)];
  entries[h(50)] = Array.from({length:4097},(_,i)=>msg("m"+i+".md",200+i));
  await rejects(()=>communicationWindow({scope:"misrouted-nested"},client,()=>now),"entry bound");
  entries[h(41)] = [dir("deep",50)];
  for(let i=50;i<58;i++) entries[h(i)] = [dir("next",i+1)];
  entries[h(58)] = [];
  await rejects(()=>communicationWindow({scope:"misrouted-nested"},client,()=>now),"directory/depth bound");
  entries[h(41)] = original;
  entries[h(1)] = [dir("communications",2),dir("broadcast",30)];
  const missingNestedRoot = await communicationWindow({scope:"misrouted-nested"},client,()=>now);
  eq(missingNestedRoot.nestedScan.roots.map(r=>[r.path,r.exists]),[["broadcast",true],["broadcasts",false],["agents/broadcast",false],["communications/broadcast",true]]);
  const missingRoot = await communicationWindow({scope:"misrouted-flat"},client,()=>now);
  eq(missingRoot.groups.map(g=>[g.path,g.exists]),[["broadcast",true],["broadcasts",false],["agents/broadcast",false],["communications",true]]);
  entries[h(1)] = [dir("communications",2),msg("broadcast",119)];
  await rejects(()=>communicationWindow({scope:"misrouted-flat"},client,()=>now),"Expected directory at broadcast");
  entries[h(1)] = [dir("communications",2),dir("broadcasts",99),dir("broadcast",30)];
  // Legacy flat-growth diagnostics detect recent routing clues across UTC
  // midnight without changing selected rows, terms or request count.
  const savedFlat = entries[h(3)], savedCurrent = entries[h(10)];
  const currentName = "2026-12-01T000200Z_current-review.md";
  const previousName = "20261130T235959123Z_previous-review.md";
  const duplicateName = "20261201T0000Z_duplicate-review.md";
  const occupiedName = "20261201T0001Z_occupied-review.md";
  entries[h(3)] = [...savedFlat,msg(currentName,201),msg(previousName,202),msg(duplicateName,203),msg(occupiedName,204),
    msg("20261201T0005_no-Z.md",205),msg("20261201_date-only.md",206),msg("2026-1201T0000Z_mixed-date.md",207),
    msg("2026-12-01T0002Z_symlink.md",208,"120000"),msg("20261201T2400Z_bad-clock.md",209),
    msg("20261129T2300Z_old.md",210)];
  entries[h(10)] = [...savedCurrent,msg("different-basename.md",203),msg(occupiedName,211)];
  const routing = await communicationWindow({terms:["never-match"]},client,()=>now);
  eq(routing.rows,[]);
  eq(routing.legacyFlatLayout,{path:"communications/broadcast",directEntries:13,markdownCount:10,
    contentsLimit:1000,remainingBeforeLimit:987,filenameWindowCount:4,sameBlobInBucketCount:1,
    occupiedBasenameCount:1,notFoundInBucketCount:2,
    examples:[{path:"communications/broadcast/"+currentName,blob:h(201),suggestedBucket:"communications/broadcast/2026/12/01/00",state:"not-found-in-bucket"},
    {path:"communications/broadcast/"+previousName,blob:h(202),suggestedBucket:"communications/broadcast/2026/11/30/23",state:"not-found-in-bucket"},
    {path:"communications/broadcast/"+occupiedName,blob:h(204),suggestedBucket:"communications/broadcast/2026/12/01/00",state:"basename-occupied",occupiedBlob:h(211)}]});
  entries[h(10)] = savedCurrent;
  entries[h(3)] = [...savedFlat,...Array.from({length:1100},(_,i)=>msg("historic"+i+".md",3000+i))];
  const overLimit = await communicationWindow({},client,()=>now);
  eq(overLimit.legacyFlatLayout.directEntries,1103);
  eq(overLimit.legacyFlatLayout.remainingBeforeLimit,0);
  eq(overLimit.rows.map(e=>e.blob),[h(104),h(103),h(102)]);
  entries[h(3)] = savedFlat; entries[h(10)] = savedCurrent;
  const later = await communicationWindow({},client,()=>now+3600000);
  eq(later.groups.map(g=>g.exists),[false,true]);
  await rejects(()=>communicationWindow({scope:"mailbox",identity:"../bad"},client,()=>now),"exact mailbox");
  await rejects(()=>communicationWindow({revision:"main"},client,()=>now),"immutable commit");
  const bad = {mcp__GitHub__fetch:async()=>({result:{content:JSON.stringify({truncated:true,tree:[]})}})};
  await rejects(()=>communicationWindow({revision:h(1)},bad,()=>now),"Incomplete tree");
  // Targeted inbox diagnostics do not read another identity or change canonical paging.
  entries[h(2)].push(dir("inbox",60));
  entries[h(60)] = [dir("agent8",61), dir("agent9",62)];
  entries[h(61)] = [msg("a-review.md",127),msg("b-review.md",128),msg("fake.md",129,"120000"),dir("unexpected",15)];
  entries[h(62)] = [msg("private-review.md",130)];
  eq(mailboxPath("agent8","unique.md"),"communications/agent8/unique.md");
  eq(mailboxPath("director","notice.MD"),"communications/director/notice.MD");
  await rejects(()=>mailboxPath("agent0","x.md"),"exact mailbox");
  await rejects(()=>mailboxPath("inbox/agent8","x.md"),"exact mailbox");
  await rejects(()=>mailboxPath("agent8","../x.md"),"basename");
  await rejects(()=>mailboxPath("agent8","x\\y.md"),"basename");
  await rejects(()=>mailboxPath("agent8","x.txt"),"basename");
  await rejects(()=>mailboxPath("agent8"," x.md"),"basename");
  const inboxStart = calls.length;
  const misplaced = await communicationWindow({scope:"misrouted-mailbox",identity:"agent8",limit:1},client,()=>now);
  eq(misplaced.identity,"agent8"); eq(misplaced.groups[0].path,"communications/inbox/agent8");
  eq(misplaced.rows.map(x=>[x.path,x.blob]),[["communications/inbox/agent8/a-review.md",h(127)]]);
  eq(misplaced.page.total,2); eq(misplaced.page.nextOffset,1); eq(misplaced.skippedCount,2);
  eq(calls.slice(inboxStart).some(u=>u.endsWith("/"+h(11)) || u.endsWith("/"+h(62))),false);
  const displacedNext = await communicationWindow({scope:"misrouted-mailbox",identity:"agent8",revision:misplaced.revision,asOf:misplaced.asOf,offset:1},client,()=>now+86400000);
  eq(displacedNext.rows.map(x=>x.blob),[h(128)]); eq(displacedNext.page.nextOffset,null);
  const filteredInbox = await communicationWindow({scope:"misrouted-mailbox",identity:"agent8",terms:["B-REVIEW"]},client,()=>now);
  eq(filteredInbox.rows.map(x=>x.blob),[h(128)]);
  const canonicalMail = await communicationWindow({scope:"mailbox",identity:"agent8"},client,()=>now);
  eq(canonicalMail.rows.map(x=>x.blob),[h(107)]);
  eq(canonicalMail.rootLayout.examples.some(x=>x.path==="communications/inbox"),true);
  const missingInboxRecipient=await communicationWindow({scope:"misrouted-mailbox",identity:"agent10"},client,()=>now);
  eq(missingInboxRecipient.groups[0].exists,false); eq(missingInboxRecipient.page.total,0);
  await rejects(()=>communicationWindow({scope:"misrouted-mailbox",identity:"../bad"},client,()=>now),"exact mailbox");
  await rejects(()=>communicationWindow({scope:"misrouted-mailbox"},client,()=>now),"exact mailbox");
  entries[h(2)].pop();
  const missingInbox=await communicationWindow({scope:"misrouted-mailbox",identity:"agent8"},client,()=>now);
  eq(missingInbox.groups[0].exists,false); eq(missingInbox.page.total,0);
  entries[h(2)].push(msg("inbox",131));
  await rejects(()=>communicationWindow({scope:"misrouted-mailbox",identity:"agent8"},client,()=>now),"Expected directory at inbox");
  entries[h(2)].pop();
  // A new forbidden top-level messages/ root must be visible to existing
  // scopes without changing canonical results or reading other mailboxes.
  entries[h(1)].push(dir("messages",70));
  entries[h(70)] = [dir("broadcast",71),dir("agent8",72)];
  entries[h(71)] = [msg("a-flat-review.md",140),msg("z-flat-review.md",141),dir("2026-12-01",73)];
  entries[h(72)] = [msg("unrelated-mail.md",142)];
  entries[h(73)] = [dir("00",74)];
  entries[h(74)] = [msg("nested-review.md",143)];
  const strayStart = calls.length;
  const recentStray = await communicationWindow({},client,()=>now);
  eq(recentStray.obsoleteRoots,["broadcast","broadcasts","messages"]);
  eq(recentStray.rows.map(x=>x.blob),[h(104),h(103),h(102)]);
  eq(calls.slice(strayStart).some(u=>u.endsWith("/"+h(70))),false);
  const flatStray = await communicationWindow({scope:"misrouted-flat",terms:["messages/broadcast"],limit:1},client,()=>now);
  eq(flatStray.rows.map(x=>[x.path,x.blob]),[["messages/broadcast/a-flat-review.md",h(140)]]);
  eq(flatStray.page.total,2); eq(flatStray.page.nextOffset,1);
  const flatNext = await communicationWindow({scope:"misrouted-flat",terms:["messages/broadcast"],revision:flatStray.revision,asOf:flatStray.asOf,offset:1},client,()=>now+86400000);
  eq(flatNext.rows.map(x=>x.blob),[h(141)]);
  const nestedStray = await communicationWindow({scope:"misrouted-nested",terms:["messages/broadcast"]},client,()=>now);
  eq(nestedStray.rows.map(x=>[x.path,x.blob]),[["messages/broadcast/2026-12-01/00/nested-review.md",h(143)]]);
  const hourStray = await communicationWindow({scope:"misrouted",terms:["messages/broadcast"]},client,()=>now);
  eq(hourStray.rows.map(x=>x.blob),[h(143)]);
  eq(calls.slice(strayStart).some(u=>u.endsWith("/"+h(72))),false);
  eq(calls.slice(strayStart).some(u=>u.includes("recursive")),false);
  entries[h(70)] = [dir("agent8",72)];
  const missingStray = await communicationWindow({scope:"misrouted-flat",terms:["messages/broadcast"]},client,()=>now);
  eq(missingStray.groups.at(-1),{path:"messages/broadcast",exists:false,markdownCount:0});
  return assertions;
}
runTests(broadcastPath, communicationWindow, mailboxPath).then(n => console.log(n + ' assertions passed')).catch(e => { console.error(e); process.exitCode = 1; });

