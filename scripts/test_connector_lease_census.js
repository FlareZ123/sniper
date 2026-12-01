const assert = require('node:assert/strict');
const {leaseCensus} = require('./connector_lease_census.js');
const revision = 'a'.repeat(40), tree = 'b'.repeat(40), blob = 'c'.repeat(40);
const now = Date.parse('2026-12-01T10:00:00Z');
const dir = path => ({path, type: 'tree', sha: tree, mode: '040000'});
const file = (identity, mode = '100644') => ({path: identity + '/.lease.json', type: 'blob', sha: blob, mode});
const stamp = age => new Date(now - age).toISOString();
const lease = age => ({sha: blob, content: JSON.stringify({run_id:'test',claimed_at:stamp(age)})});
function fixture(entries, files, truncated = false) {
  let calls = [];
  return {calls, api: {
    async mcp__GitHub__fetch({url}) {
      calls.push(url);
      const payload = url.endsWith('/git/ref/heads/main') ? {object:{sha:revision}} :
        url.endsWith('/git/trees/' + revision) ? {tree:[dir('agents')],truncated:false} :
        url.endsWith('/git/trees/' + tree + '?recursive=1') ? {tree:entries,truncated} : null;
      if (!payload) throw Error('unexpected URL ' + url);
      return {result:{content:JSON.stringify(payload)}};
    },
    async mcp__GitHub__fetch_file({path,ref}) {
      calls.push(path);
      assert.equal(ref,revision);
      const result = files[path.split('/')[1]];
      if (!result) throw Error('unreadable');
      return {result};
    }
  }};
}
(async () => {
  const entries = ['agent10','agent2','agent3','agent1','agent4','agent5','agent6','agent7','organizer'].map(dir);
  entries.push(...['agent10','agent2','agent3','agent4','agent5','agent6','organizer'].map(x=>file(x)),file('agent7','120000'));
  const f = fixture(entries,{agent2:lease(6000000),agent3:lease(5999999),agent4:lease(-1),agent5:{sha:blob,content:'{}'},agent6:{...lease(0),sha:tree},agent10:lease(0)});
  const first = await leaseCensus({limit:3},f.api,()=>now);
  assert.deepEqual(first.absent,['agent1']);
  assert.equal(first.normalCount,8); assert.equal(first.nextSequentialName,'agent11');
  assert.deepEqual(first.page.leases.map(x=>[x.identity,x.status]),[['agent2','eligible-stale'],['agent3','unavailable'],['agent4','unknown']]);
  assert.equal(first.page.nextOffset,3); assert.equal(f.calls.length,6);
  const second = await leaseCensus({revision,offset:3,limit:12},f.api,()=>now);
  assert.deepEqual(second.page.leases.map(x=>[x.identity,x.status]),[['agent5','unknown'],['agent6','unknown'],['agent7','unknown'],['agent10','unavailable']]);
  assert.equal(second.page.nextOffset,null);
  const missing = fixture([dir('agent1'),file('agent1')],{});
  assert.equal((await leaseCensus({},missing.api,()=>now)).page.leases[0].status,'unknown');
  const truncated = fixture(entries,{},true);
  await assert.rejects(leaseCensus({},truncated.api,()=>now),/Incomplete Git tree/);
  await assert.rejects(leaseCensus({limit:13},f.api,()=>now),/limit/);
  await assert.rejects(leaseCensus({revision:'main'},f.api,()=>now),/immutable/);
  await assert.rejects(leaseCensus({offset:8},f.api,()=>now),/Offset/);
  const empty = fixture([],{});
  assert.equal((await leaseCensus({},empty.api,()=>now)).nextSequentialName,'agent1');
  console.log('PASS: lease age boundary, pagination, absent identities, role exclusion, malformed/future/unreadable leases, blob mismatch, symlink, truncation, invalid inputs, empty tree');
})().catch(e=>{console.error(e);process.exitCode=1;});
