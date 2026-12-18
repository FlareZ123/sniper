const assert = require('node:assert/strict');
const {workflowYaml} = require('./connector_workflow_yaml.js');

// Model the intended distinct steps and complete filters, not a replay of either proof.
const dir = 'problems/ternary-box-double-cover/sims/';
const ternary = {
  name: 'Agent72: separate scalar checks',
  on: {push: {branches: ['ci/agent72'], paths: [
    '.github/workflows/agent72-ternary-primitive-cuts.yml',
    ...['ternary_core_trees72.py', 'ternary_core_cuts72.cpp', 'replay_core_cuts72.py', 'TernaryGluing72.lean', 'OddTrifference72.lean'].map(p => dir + p)
  ]}},
  permissions: {contents: 'read'},
  jobs: {replay: {'runs-on': 'ubuntu-latest', 'timeout-minutes': 30, steps: [
    {uses: 'actions/checkout@v4', with: {'sparse-checkout': dir + '\n', 'persist-credentials': false}},
    {name: 'Kernel-check arithmetic charge identities', run: 'lean --version\nlean --trust=0 --error=hasSorry -DwarningAsError=true ' + dir + 'TernaryGluing72.lean\n'},
    {name: 'Kernel-check scalar parity lemmas', run: 'lean --trust=0 --error=hasSorry -DwarningAsError=true ' + dir + 'OddTrifference72.lean'}
  ]}}
};
const capDir = 'problems/nonbacktracking-stationary-hitting/sims/cap22_agent109/';
const cap22 = {
  name: 'Agent 71: cap-22 audit',
  on: {push: {branches: ['ci/agent71'], paths: [
    '.github/workflows/agent71-cap22-audit.yml', capDir + 'test_twoport_identity_independent_agent71.py', capDir + 'order9_two_cut_witness_agent71.py'
  ]}},
  permissions: {contents: 'read'},
  jobs: {'exact-audit': {'runs-on': 'ubuntu-latest', steps: [
    {uses: 'actions/checkout@v4', with: {ref: '${{ github.sha }}', path: 'control', 'persist-credentials': false}},
    {uses: 'actions/checkout@v4', with: {ref: 'dcd5c6890da655660e0c3984af6f4dd100e1c547', path: 'research', 'persist-credentials': false}},
    {name: 'Independent two-port identity', env: {PYTHONPATH: '${{ github.workspace }}/research/' + capDir.slice(0, -1)}, run: 'python -B control/' + capDir + 'test_twoport_identity_independent_agent71.py'}
  ]}}
};
const body = {permissions: {contents: 'read'}, jobs: {audit: {
  uses: './.github/workflows/lean-replay.yml',
  with: {source: 'proof.lean', audit_kernel_replay: true, audit_expected_statements: '{"lemma":"∀ x, x = x"}', artifact_label: 'yes'}
}}};
const tricky = {on: {workflow_dispatch: {}, workflow_call: {inputs: {yes: {type: 'string', default: 'false'}}}}, jobs: {test: {
  'runs-on': 'ubuntu-latest', strategy: {matrix: {version: ['3.10', 'on', 'yes', 'null', '2026-12-15', '1e3', '0001', 42, true, false, null], empty: []}},
  steps: [{if: "${{ github.event.head_commit.message == 'Agent 61: Run exact audit' }}", run: '"$RUNNER_TEMP/ord7" 50\ncat <<\'EOF\'\n  indented: # literal\nEOF\n\n', env: {EMPTY: '', STRANGE: 'a\t\r\n\u0085\u2028\u2029\ufeff😀\\"', 'off': 'no'}}]
}}};
const fixtures = [
  {mapping: ternary}, {mapping: cap22}, {mapping: body, bodyOnly: true}, {mapping: tricky}
];
// Exercise many exact scalar and nested sequence values with a reproducible generator.
let seed = 16913;
function next(n) { seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0; return seed % n; }
const alphabet = [' ', '\n', '\r', '\t', '\\', '"', "'", '#', ':', '-', '0', 'a', 'é', '😀', '\u0085', '\u2028'];
for (let i = 0; i < 80; i++) {
  const s = Array.from({length: next(20)}, () => alphabet[next(alphabet.length)]).join('');
  fixtures.push({mapping: {jobs: {test: {env: {VALUE: s}, extra: [[], {}, [s, null, next(100), false], {['key:' + s]: s}]}}}});
}
const rows = fixtures.map(({mapping, bodyOnly}) => ({mapping, yaml: workflowYaml(mapping, {bodyOnly})}));
assert.match(rows[0].yaml, /"on":\n/);
assert.match(rows[2].yaml, /^permissions:\n/);
assert.equal(workflowYaml({jobs: {}}), 'jobs: {}\n');
const cyclic = {}; cyclic.x = cyclic;
const accessor = {}; Object.defineProperty(accessor, 'x', {enumerable: true, get() {throw Error('must not execute');}});
const symbol = {[Symbol('x')]: 'x'};
const hidden = {}; Object.defineProperty(hidden, 'x', {value: 1});
const extraArray = [1]; extraArray.x = 2;
for (const v of [undefined, NaN, Infinity, -0, 0.1, 2 ** 53, new Date(), new Map(), 1n, () => 1, [,1], extraArray, cyclic, accessor, symbol, hidden, '\ud800', '\udc00', '\uffff', 'x'.repeat(262145)]) {
  assert.throws(() => workflowYaml({jobs: {x: v}}));
}
assert.throws(() => workflowYaml({on: {}, jobs: {}}, {bodyOnly: true}), /unexpected workflow key/);
assert.throws(() => workflowYaml({unknown: {}}), /unexpected workflow key/);
assert.throws(() => workflowYaml({}), /nonempty/);
assert.throws(() => workflowYaml({jobs: {["x".repeat(1023)]: 1}}), /key length limit/);
assert.throws(() => workflowYaml({jobs: {["\n".repeat(600)]: 1}}), /key length limit/);
assert.throws(() => workflowYaml([]), /mapping required/);
let deep = 'end'; for (let i = 0; i < 33; i++) deep = [deep];
assert.throws(() => workflowYaml({jobs: deep}), /complexity limit/);
assert.throws(() => workflowYaml({jobs: Array(10001).fill(0)}), /dense ordinary arrays/);
// UTF-8 byte budget must reject multibyte payloads below the old code-unit limit.
for (const value of ['界'.repeat(100000), '😀'.repeat(70000)]) {
  assert.throws(() => workflowYaml({jobs: {x: value}}), /size limit/);
}
const near = workflowYaml({jobs: {x: '界'.repeat(87000)}});
assert.ok(Buffer.byteLength(near, 'utf8') <= 262144);
if (process.argv.includes('--fixtures')) process.stdout.write(JSON.stringify(rows));
else console.log(`serializer checks passed; ${rows.length} round-trip fixtures prepared`);
