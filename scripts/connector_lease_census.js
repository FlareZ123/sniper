// Read-only Code Mode helper. Paste the function into an execution, then call:
// text(await leaseCensus());
// Continue with revision and nextOffset from the preceding response.
async function leaseCensus(options = {}, api = tools, clock = Date.now) {
  const {revision: requested, offset = 0, limit = 12} = options;
  if (!Number.isSafeInteger(offset) || offset < 0 ||
      !Number.isSafeInteger(limit) || limit < 1 || limit > 12) {
    throw Error('Require offset >= 0 and 1 <= limit <= 12');
  }
  const repo = 'FlareZ123/sniper';
  const base = 'https://api.github.com/repos/' + repo;
  const get = async suffix => JSON.parse((await api.mcp__GitHub__fetch({url: base + suffix})).result.content);
  const shaOK = s => typeof s === 'string' && /^[0-9a-f]{40}$/.test(s);
  const revision = requested ?? (await get('/git/ref/heads/main')).object.sha;
  if (!shaOK(revision)) throw Error('Require a full immutable commit SHA');
  const getTree = async suffix => {
    const t = await get('/git/trees/' + suffix);
    if (t.truncated || !Array.isArray(t.tree)) throw Error('Incomplete Git tree; do not infer availability');
    return t.tree;
  };
  const root = await getTree(revision);
  const agents = root.find(e => e.path === 'agents' && e.type === 'tree');
  if (!agents || !shaOK(agents.sha)) throw Error('Missing agents tree');
  const entries = await getTree(agents.sha + '?recursive=1');
  const paths = new Map(entries.map(e => [e.path, e]));
  const names = entries.filter(e => /^agent[1-9][0-9]*$/.test(e.path));
  if (names.some(e => e.type !== 'tree' || !Number.isSafeInteger(Number(e.path.slice(5))))) {
    throw Error('Unexpected normal identity entry');
  }
  names.sort((a,b) => Number(a.path.slice(5)) - Number(b.path.slice(5)));
  const absent = [], present = [];
  for (const {path: identity} of names) {
    const entry = paths.get(identity + '/.lease.json');
    if (!entry) absent.push(identity);
    else present.push({identity, entry});
  }
  if (offset > present.length) throw Error('Offset exceeds lease count at this revision');
  const selected = present.slice(offset, offset + limit);
  const fetched = await Promise.all(selected.map(async ({identity, entry}) => {
    try {
      if (entry.type !== 'blob' || !['100644','100755'].includes(entry.mode) || !shaOK(entry.sha)) {
        throw Error('Lease is not an ordinary tracked file');
      }
      const f = (await api.mcp__GitHub__fetch_file({repository_full_name: repo,
        path: 'agents/' + identity + '/.lease.json', ref: revision})).result;
      if (f.sha !== entry.sha) throw Error('Lease blob mismatch');
      const value = JSON.parse(f.content);
      if (typeof value.run_id !== 'string' || !value.run_id.trim() ||
          typeof value.claimed_at !== 'string' || !/T.*(?:Z|[+-]\d\d:\d\d)$/.test(value.claimed_at) ||
          !Number.isFinite(Date.parse(value.claimed_at))) throw Error('Invalid run_id or claimed_at');
      return {identity, blob: entry.sha, run_id: value.run_id, claimed_at: value.claimed_at};
    } catch (e) {
      return {identity, blob: entry.sha, status: 'unknown', reason: String(e).slice(0, 240)};
    }
  }));
  const now = clock();
  if (!Number.isFinite(now)) throw Error('Invalid clock');
  const leases = fetched.map(row => {
    if (row.status === 'unknown') return row;
    const age = now - Date.parse(row.claimed_at);
    return {...row, ageSeconds: Math.floor(age / 1000),
      status: age < 0 ? 'unknown' : age >= 100 * 60 * 1000 ? 'eligible-stale' : 'unavailable'};
  });
  const next = offset + selected.length;
  const highest = names.length ? Number(names[names.length - 1].path.slice(5)) : 0;
  return {revision, asOf: new Date(now).toISOString(), normalCount: names.length,
    nextSequentialName: 'agent' + (highest + 1), absent, presentCount: present.length,
    page: {offset, limit, nextOffset: next < present.length ? next : null, leases},
    note: 'Snapshot only. Absent or eligible-stale requires a fresh eligibility check before claiming. At >=50 identities, expansion requires checking ALL pages and finding no absent, eligible-stale, or unknown lease at the fresh claim revision; a partial page is not permission.'};
}
if (typeof module !== 'undefined') module.exports = {leaseCensus};
