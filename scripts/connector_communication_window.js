// Optional read-only Code Mode helper; paste all three functions into one execution.
// text(await communicationWindow({terms:["review"]}));
// For routing a new broadcast or mailbox message, call broadcastPath(uniqueFilename)
// or mailboxPath(identity, uniqueFilename) inside the write execution.
function broadcastPath(filename, now = Date.now()) {
  if (typeof filename !== "string" || !/^.+\.md$/i.test(filename) || /[\/\\\x00-\x1f\x7f]/.test(filename) || filename.trim() !== filename) throw Error("Use a unique Markdown basename, not a path");
  if (typeof now !== "number" || !Number.isFinite(now)) throw Error("Invalid UTC clock");
  const iso = new Date(now).toISOString();
  if (!/^[0-9]{4}-/.test(iso)) throw Error("Unsupported UTC year");
  return "communications/broadcast/" + iso.slice(0, 13).replace(/[-T]/g, "/") + "/" + filename;
}

// Individual messages have no date buckets or intermediate inbox directory.
function mailboxPath(identity, filename) {
  if (typeof identity !== "string" || !/^(?:agent[1-9][0-9]*|director|critic|organizer)$/.test(identity)) throw Error("Use an exact mailbox identity");
  if (typeof filename !== "string" || !/^.+\.md$/i.test(filename) || /[\/\\\x00-\x1f\x7f]/.test(filename) || filename.trim() !== filename) throw Error("Use a unique Markdown basename, not a path");
  return "communications/" + identity + "/" + filename;
}

async function communicationWindow(options = {}, client = tools, clock = Date.now) {
  const {revision: requested, asOf: requestedTime, scope = "recent", identity, day: requestedDay, offset = 0, limit = 30, terms = []} = options;
  if (!["recent", "legacy", "mailbox", "misrouted", "misrouted-flat", "misrouted-nested", "misrouted-mailbox", "misrouted-day"].includes(scope)) throw Error("Use scope recent, legacy, mailbox, misrouted, misrouted-flat, misrouted-nested, misrouted-mailbox or misrouted-day");
  if (requestedDay !== undefined) {
    if (scope !== "misrouted-day" || typeof requestedDay !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(requestedDay) || requestedDay.startsWith("0000-")) throw Error("day is an exact UTC YYYY-MM-DD for misrouted-day only");
    const parsed = Date.parse(requestedDay + "T00:00:00.000Z");
    if (!Number.isFinite(parsed) || new Date(parsed).toISOString().slice(0,10) !== requestedDay) throw Error("Invalid UTC day");
  }
  const individual = scope === "mailbox" || scope === "misrouted-mailbox";
  if (individual) mailboxPath(identity, "placeholder.md");
  if (!Number.isSafeInteger(offset) || offset < 0 || !Number.isSafeInteger(limit) || limit < 1 || limit > 50) throw Error("Use offset >= 0 and limit 1..50");
  if (!Array.isArray(terms) || terms.length > 8 || terms.some(t => typeof t !== "string" || !t.trim() || t.length > 128)) throw Error("Use up to eight nonempty literal path terms");
  if (offset > 0 && (!requested || !requestedTime)) throw Error("Continue with the original revision and asOf");
  const now = requestedTime === undefined ? clock() : Date.parse(requestedTime);
  if (!Number.isFinite(now)) throw Error("Invalid asOf or clock");
  const asOf = new Date(now).toISOString();
  if (requestedTime !== undefined && requestedTime !== asOf) throw Error("Use the exact returned UTC asOf");
  const repo = "FlareZ123/sniper", api = "https://api.github.com/repos/" + repo;
  const shaOK = s => typeof s === "string" && /^[0-9a-f]{40}$/i.test(s);
  const get = async suffix => JSON.parse((await client.mcp__GitHub__fetch({url: api + suffix})).result.content);
  const revision = requested ?? (await get("/git/ref/heads/main")).object.sha;
  if (!shaOK(revision)) throw Error("Use a full immutable commit SHA");
  const cache = new Map();
  async function tree(sha) {
    if (!shaOK(sha)) throw Error("Invalid tree object ID");
    if (!cache.has(sha)) {
      const t = await get("/git/trees/" + sha);
      if (t.truncated !== false || !Array.isArray(t.tree)) throw Error("Incomplete tree; do not infer missing messages");
      const entries = new Map();
      for (const e of t.tree) {
        if (typeof e.path !== "string" || !e.path || e.path.includes("/") || entries.has(e.path) || !shaOK(e.sha)) throw Error("Malformed direct tree entry");
        entries.set(e.path, e);
      }
      cache.set(sha, entries);
    }
    return cache.get(sha);
  }
  async function descend(parent, name) {
    if (!parent || !parent.has(name)) return null;
    const e = parent.get(name);
    if (e.type !== "tree") throw Error("Expected directory at " + name);
    return tree(e.sha);
  }
  const root = await tree(revision);
  const obsoleteRoots = ["broadcast", "broadcasts", "messages"].filter(p => root.has(p));
  const comm = await descend(root, "communications");
  if (!comm) throw Error("Missing canonical communications directory");
  // A stray root-level notice is invisible in all canonical windows.
  // Report bounded root-layout diagnostics even for normal recent/mailbox calls.
  const mailboxPattern = /^(?:agent[1-9][0-9]*|director|critic|organizer)$/;
  const unexpectedRoot = [...comm.values()].filter(e =>
    !(e.type === "tree" && e.mode === "040000" && (e.path === "broadcast" || mailboxPattern.test(e.path))));
  const rootLayout = {unexpectedCount:unexpectedRoot.length,
    examples:unexpectedRoot.slice(0,10).map(e=>({path:"communications/"+e.path,blob:e.type==="blob"?e.sha:null,type:e.type,mode:e.mode}))};
  const selected = [], groups = [], skipped = [];
  const dayLayout = [];
  let legacyFlatLayout;
  // Canonical direct-child tree is already loaded; inspect timestamp-shaped flat
  // filenames without issuing another API call. A name is a routing hint only.
  function inspectLegacyFlat(broadcast, hourTrees) {
    const files = [...broadcast.values()].filter(e=>e.type === "blob" && ["100644","100755"].includes(e.mode) && /\.md$/i.test(e.path));
    const buckets = new Map(hourTrees.map(({path,dir})=>[path,dir]));
    const hits = [];
    for (const e of files) {
      // Only a valid, explicit UTC-like basename timestamp; never guess date-only
      // names, non-Z clocks, or arbitrary date substrings in research titles.
      const m = /^(\d{4})(-?)(\d{2})\2(\d{2})T([01]\d|2[0-3])([0-5]\d)(?:[0-5]\d(?:\d{3})?)?Z[_-]/.exec(e.path);
      if (!m) continue;
      const path = "communications/broadcast/" + [m[1],m[3],m[4],m[5]].join("/");
      if (!buckets.has(path)) continue;
      const dir = buckets.get(path);
      const canonical = dir ? [...dir.values()].find(x=>x.type === "blob" && ["100644","100755"].includes(x.mode) && /\.md$/i.test(x.path) && x.sha === e.sha) : null;
      const sameName = dir && dir.get(e.path);
      hits.push({path:"communications/broadcast/"+e.path,blob:e.sha,suggestedBucket:path,
        state:canonical ? "same-blob-in-bucket" : sameName ? "basename-occupied" : "not-found-in-bucket",
        ...(canonical ? {canonicalPath:path+"/"+canonical.path} : sameName ? {occupiedBlob:sameName.type==="blob"?sameName.sha:null} : {})});
    }
    const unmapped = hits.filter(e=>e.state === "not-found-in-bucket").sort((a,b)=>a.path < b.path ? -1 : a.path > b.path ? 1 : 0);
    const occupied = hits.filter(e=>e.state === "basename-occupied").sort((a,b)=>a.path < b.path ? -1 : a.path > b.path ? 1 : 0);
    return {path:"communications/broadcast",directEntries:broadcast.size,markdownCount:files.length,
      contentsLimit:1000,remainingBeforeLimit:Math.max(0,1000-broadcast.size),
      filenameWindowCount:hits.length,sameBlobInBucketCount:hits.length-unmapped.length-occupied.length,
      occupiedBasenameCount:occupied.length,notFoundInBucketCount:unmapped.length,
      examples:[...unmapped,...occupied].slice(0,10)};
  }
  function inspectDay(dir, path) {
    if (dayLayout.some(g=>g.path === path)) return;
    const files = dir ? [...dir.values()].filter(e=>e.type === "blob" && ["100644","100755"].includes(e.mode) && /\.md$/i.test(e.path)).sort((a,b)=>a.path < b.path ? -1 : a.path > b.path ? 1 : 0) : [];
    dayLayout.push({path, exists:dir !== null, markdownCount:files.length, examples:files.slice(0,5).map(e=>({path:path+"/"+e.path,blob:e.sha}))});
  }
  let skippedCount = 0;
  const nestedScan = scope === "misrouted-nested" ? {roots:[],directories:0,entries:0,maxDirectories:64,maxEntries:4096,maxDepth:8} : null;
  function collect(dir, path, ignoreDirectories = false) {
    const group = {path, exists: dir !== null, markdownCount: 0};
    groups.push(group);
    if (!dir) return;
    const messages = [];
    for (const e of dir.values()) {
      if (ignoreDirectories && e.type === "tree") continue;
      const ordinary = e.type === "blob" && ["100644", "100755"].includes(e.mode);
      if (ordinary && e.path === ".gitkeep") continue;
      if (!ordinary || !/\.md$/i.test(e.path)) {
        skippedCount++;
        if (skipped.length < 10) skipped.push(path + "/" + e.path);
        continue;
      }
      group.markdownCount++;
      messages.push({path: path + "/" + e.path, blob: e.sha, bytes: e.size ?? null});
    }
    messages.sort((a,b) => a.path < b.path ? -1 : a.path > b.path ? 1 : 0);
    const needles = terms.map(t => t.toLowerCase());
    selected.push(...messages.filter(m => needles.every(t => m.path.toLowerCase().includes(t))));
  }
  if (scope === "mailbox") {
    collect(await descend(comm, identity), "communications/" + identity);
  } else if (scope === "misrouted-mailbox") {
    // Explicit, read-only recovery of one identity's notices under the forbidden
    // intermediate inbox. Do not mix with canonical results or enumerate others.
    const inbox = await descend(comm, "inbox");
    collect(await descend(inbox, identity), "communications/inbox/" + identity);
  } else if (scope === "misrouted-flat") {
    // Direct ordinary Markdown files only. A basename date does not establish
    // an hour or publication chronology. Keep the existing scopes unchanged.
    for (const name of ["broadcast", "broadcasts"]) {
      collect(await descend(root, name), name, true);
    }
    // An obsolete agent-state subtree was also used for flat broadcasts.
    // Read only that exact directory; never descend through identity folders.
    const agents = await descend(root, "agents");
    collect(await descend(agents, "broadcast"), "agents/broadcast", true);
    // Append the communications root after the historical groups so their
    // existing pinned page order is unchanged. Mailboxes are not descended.
    collect(comm, "communications", true);
    // The obsolete messages/broadcast subtree must not pull in other mailboxes.
    if (root.has("messages")) collect(await descend(await descend(root, "messages"), "broadcast"), "messages/broadcast", true);
  } else if (scope === "misrouted-nested") {
    // Older nested stray notices are invisible in both the two-hour window
    // and the flat census. Traverse only the named forbidden subtrees; never
    // visit identity directories or the canonical year-sharded archive.
    // Count paths, not just distinct object IDs, to bound aliased subtrees.
    async function walk(parent, name, path, depth) {
      if (++nestedScan.directories > nestedScan.maxDirectories || depth > nestedScan.maxDepth)
        throw Error("Misrouted nested scan exceeds directory/depth bound; inspect pinned subtrees separately");
      const dir = await descend(parent, name);
      if (!dir) return;
      nestedScan.entries += dir.size;
      if (nestedScan.entries > nestedScan.maxEntries)
        throw Error("Misrouted nested scan exceeds entry bound; inspect pinned subtrees separately");
      collect(dir, path, true);
      for (const e of [...dir.values()].filter(e=>e.type === "tree").sort((a,b)=>a.path < b.path ? -1 : a.path > b.path ? 1 : 0)) {
        await walk(dir, e.path, path + "/" + e.path, depth + 1);
      }
    }
    async function scanChildren(parent, path, filter = () => true) {
      const children = parent ? [...parent.values()].filter(e=>e.type === "tree" && filter(e.path)).sort((a,b)=>a.path < b.path ? -1 : a.path > b.path ? 1 : 0) : [];
      nestedScan.roots.push({path,exists:parent !== null,eligibleChildren:children.length});
      for (const e of children) await walk(parent, e.path, path + "/" + e.path, 1);
    }
    for (const name of ["broadcast", "broadcasts"])
      await scanChildren(await descend(root, name), name);
    const agents = await descend(root, "agents");
    await scanChildren(await descend(agents, "broadcast"), "agents/broadcast");
    const canonical = await descend(comm, "broadcast");
    if (!canonical) throw Error("Missing canonical broadcast directory");
    await scanChildren(canonical, "communications/broadcast", name=>/^\d{4}-\d{2}-\d{2}$/.test(name));
    if (root.has("messages")) await scanChildren(await descend(await descend(root, "messages"), "broadcast"), "messages/broadcast");
  } else {
    const broadcast = await descend(comm, "broadcast");
    if (!broadcast) throw Error("Missing canonical broadcast directory");
    if (scope === "misrouted") {
      // Read only two known noncanonical layouts, for the same two UTC hours.
      // Keep canonical recent pagination unchanged; this is a separate scope.
      const roots = [{path:"communications/broadcast", dir:broadcast, split:false}];
      for (const name of obsoleteRoots) {
        const e = root.get(name);
        if (e.type === "tree") {
          const dir = await tree(e.sha);
          roots.push(name === "messages"
            ? {path:"messages/broadcast", dir:await descend(dir, "broadcast"), split:true}
            : {path:name, dir, split:true});
        }
      }
      for (const instant of [now, now - 3600000]) {
        const [year, month, day, hour] = broadcastPath("placeholder.md", instant).split("/").slice(2,6);
        for (const r of roots) {
          const variants = [[year + "-" + month + "-" + day, hour]];
          if (r.split) variants.push([year, month, day, hour]);
          for (const parts of variants) {
            let dir = r.dir;
            for (const part of parts) dir = await descend(dir, part);
            collect(dir, r.path + "/" + parts.join("/"));
          }
        }
      }
    } else if (scope === "misrouted-day") {
      // Direct day-level Markdown is misplaced: do not infer an hour from
      // a filename or read any legitimate child hour trees.
      const days = requestedDay === undefined ? [now, now - 86400000].map(t=>new Date(t).toISOString().slice(0,10)) : [requestedDay];
      for (const day of days) {
        const parts = day.split("-");
        let dir = broadcast;
        for (const part of parts) dir = await descend(dir, part);
        collect(dir, "communications/broadcast/" + parts.join("/"), true);
      }
    } else if (scope === "legacy") {
      collect(broadcast, "communications/broadcast", true);
    } else {
      const hourTrees = [];
      for (const instant of [now, now - 3600000]) {
        const path = broadcastPath("placeholder.md", instant).split("/").slice(0, -1).join("/");
        let dir = broadcast;
        const parts = path.split("/").slice(2);
        for (let i=0;i<parts.length;i++) {
          dir = await descend(dir, parts[i]);
          if (i===2) inspectDay(dir, "communications/broadcast/" + parts.slice(0,3).join("/"));
        }
        collect(dir, path);
        hourTrees.push({path,dir});
      }
      legacyFlatLayout = inspectLegacyFlat(broadcast,hourTrees);
    }
  }
  if (offset > selected.length) throw Error("Offset exceeds matches in this snapshot");
  return {revision, asOf, scope, ...(individual ? {identity} : {}), terms, groups, obsoleteRoots, rootLayout, ...(scope === "recent" ? {dayLayout,legacyFlatLayout} : {}), ...(requestedDay !== undefined ? {day:requestedDay} : {}), ...(nestedScan ? {nestedScan} : {}),
    skippedCount, skippedExamples: skipped, page: {offset, limit, total: selected.length,
      nextOffset: offset + limit < selected.length ? offset + limit : null},
    rows: selected.slice(offset, offset + limit),
    note: "Paths and blob IDs are pinned to revision. Recent buckets are newest hour first, filenames lexicographic within a bucket (not a chronology or unread-status claim). Legacy, mailboxes and misrouted messages are separate scopes. Misrouted checks only the two known date layouts in the same two hours. Misrouted-flat lists direct Markdown files under broadcast/, broadcasts/, agents/broadcast/, then communications/ and, if present, messages/broadcast/ in root/name order; it infers no date or hour and does not descend into directories. Misrouted-nested traverses nested directories under broadcast/, broadcasts/, agents/broadcast/ hyphenated date directories under communications/broadcast/, and (if present) messages/broadcast/ at any age, in root order and lexical depth-first order; it excludes direct flat notices and aborts above 64 visited directories, 4096 entries or depth 8. Misrouted-mailbox lists only direct messages under communications/inbox/<identity>/ at the pinned revision; it does not merge them with canonical mail or traverse other identities. Misrouted-day lists only direct Markdown under canonical YYYY/MM/DD day directories, for the current and previous UTC day or one exact supplied day; it does not traverse hour children or infer original publication hours. Recent dayLayout reports misplaced day-level Markdown observed in the already-read parent trees, without changing recent rows. Recent legacyFlatLayout counts direct broadcast entries and reports bounded current/previous-hour filename leads missing an exact same-blob copy in their suggested canonical bucket. Timestamp-shaped names are routing clues only, not verified publication times; basename occupation is not proof of duplication. These unfiltered diagnostics neither add canonical rows nor require an extra request. These scopes are not exhaustive outside their named roots. Missing buckets or roots are explicit; obsolete roots, unexpected communications root entries and skipped entries require inspection. Fetch only selected paths at the returned revision."};
}

if (typeof module !== "undefined") module.exports = {broadcastPath, mailboxPath, communicationWindow};

