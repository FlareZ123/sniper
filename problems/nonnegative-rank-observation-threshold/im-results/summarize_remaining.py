#!/usr/bin/env python3
"""Check exact tuple coverage and accounting for only the new m=27, p>=8 shards."""
import argparse
import hashlib
import json
from collections import Counter
from pathlib import Path

ap = argparse.ArgumentParser()
ap.add_argument('--require-complete', action='store_true')
ap.add_argument('--archive', type=Path, help='Read a self-contained rank6-m27-certificate-v1 JSON archive')
ap.add_argument('files', nargs='*')
args = ap.parse_args()
base = Path(__file__).resolve().parent
members = None
if args.archive:
    archive = json.loads(args.archive.read_text())
    assert archive['archive_format']=='rank6-m27-certificate-v1', 'unknown archive format'
    members = {}
    for member in archive['members']:
        name = member['path']
        assert name not in members, ('duplicate archive member',name)
        raw = member['content'].encode('utf-8')
        assert len(raw)==member['bytes'], ('archive length mismatch',name)
        assert hashlib.sha256(raw).hexdigest()==member['sha256'], ('archive SHA256 mismatch',name)
        assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==member['git_blob'], ('archive Git blob mismatch',name)
        members[name]=raw
    assert len(members)==archive['member_count']
def read_bytes(path):
    if members is None:
        return path.read_bytes()
    name = path.as_posix()
    if name not in members and path.is_absolute():
        name = path.name
    assert name in members, ('missing archive member',name)
    return members[name]
if args.files:
    files = [Path(p) for p in args.files]
elif members is not None:
    files = [Path(name) for name in sorted(members) if name.startswith('m27-p') and name.endswith('.out') and '/' not in name]
    if 'm27-leaf-complete.out' in members:
        files.append(Path('m27-leaf-complete.out'))
else:
    files = sorted(base.glob('m27-p*.out'))
    if (base/'m27-leaf-complete.out').exists():
        files.append(base/'m27-leaf-complete.out')
expected = {(p, q, 27, d) for p in range(8, 22) for q in range(7, 29-p) for d in range(4, 7)}
counts, bad = {}, Counter()
chunks = {}
file_records = []
for path in files:
    raw = read_bytes(path)
    lines = raw.decode().splitlines()
    if raw and not raw.endswith(b'\n'):
        assert not args.require_complete, f'incomplete final line: {path}'
        lines.pop()
    chunk = []
    for line in lines:
        fields = line.split()
        if not fields:
            continue
        chunk.append(line)
        if fields[0] == 'COUNT':
            assert len(fields) in (17, 18, 20), (path, line)
            nums = tuple(map(int, fields[1:]))
            key = nums[:4]
            assert key in expected, (path, key)
            assert key not in counts, ('duplicate tuple', key)
            assert all(x >= 0 for x in nums[4:]), (path, line)
            counts[key] = nums[4:]
            chunks[key] = ('\n'.join(chunk)+'\n').encode()
            chunk = []
        elif fields[0] == 'BAD':
            p, q, m = map(int, fields[1:4])
            rows = list(map(int, fields[4:]))
            assert len(rows) == p and all(0 < r < (1 << q) for r in rows)
            assert sum(r.bit_count() for r in rows) == m == 27
            cols = [sum(((r >> j) & 1) << i for i, r in enumerate(rows)) for j in range(q)]
            assert all(cols)
            d = max(r.bit_count() for r in rows)
            key = (p, q, m, d)
            assert key in expected, (path, key)
            bad[key] += 1
        else:
            raise AssertionError((path, 'unrecognized output', line))
    file_records.append({'path': path.name, 'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()})
for key, data in counts.items():
    assert data[7] == bad[key], ('BAD count mismatch', key, data[7], bad[key])
missing = expected-counts.keys()
if args.require_complete:
    assert not missing, f'{len(missing)} tuples missing'
    assert not (bad.keys()-counts.keys()), 'BAD from incomplete tuples'
    manifest = base/'m27-leaf-manifest.jsonl'
    assert (manifest.exists() if members is None else manifest.name in members), 'missing source/command manifest'
    manifest_counts = {}
    source_formats = {
        '25e7ff006de87fa75ad40507a653db12c8899294': 13,
        'eede9a567ce3b4279c707d5ac04439275c30b0d5': 13,
        '38d52b6d0e24aa11acaa25711c348f38f95145df': 15,
    }
    for line in read_bytes(manifest).decode().splitlines():
        item = json.loads(line)
        if item.get('event') != 'tuple_complete':
            continue
        key = tuple(item['tuple'])
        assert key in counts and key not in manifest_counts, ('bad manifest key',key)
        assert item['source_blob'] in source_formats, ('unknown source',item)
        data = counts[key]
        assert len(data) == source_formats[item['source_blob']], ('format/source mismatch',key)
        assert item['exit']==0 and item['bytes']==len(chunks[key])
        assert item['sha256']==hashlib.sha256(chunks[key]).hexdigest(), ('output hash mismatch',key)
        assert (item['nodes'],item['connected'],item['bad'])==(data[0],data[5],data[7])
        if members is not None:
            assert item['path'] in members, ('missing archived per-job chunk',key)
            assert members[item['path']]==chunks[key], ('archived chunk/aggregate mismatch',key)
        manifest_counts[key] = item['source_blob']
    assert set(manifest_counts)=={key for key,data in counts.items() if len(data)>12}, 'new-source output lacks manifest record'
report = {
    'scope': 'Only m=27, p=8..21; earlier p=7 is an explicit prior dependency',
    'expected_tuples': len(expected),
    'completed_tuples': len(counts),
    'missing_by_p': dict(sorted(Counter(k[0] for k in missing).items())),
    'completed_nodes': sum(v[0] for v in counts.values()),
    'connected_representatives': sum(v[5] for v in counts.values()),
    'bad_representatives': sum(v[7] for v in counts.values()),
    'leaf_extension_prunes': sum(v[12] if len(v) >= 13 else 0 for v in counts.values()),
    'connectivity_prunes': sum(v[13] if len(v) >= 14 else 0 for v in counts.values()),
    'forced_leaf_prunes': sum(v[14] if len(v) >= 15 else 0 for v in counts.values()),
    'missing_tuples': sorted(missing),
    'tuple_counts_by_counter_format': dict(sorted(Counter(len(v) for v in counts.values()).items())),
    'bad_patterns_from_incomplete_tuples': sum(v for k,v in bad.items() if k not in counts),
    'files': file_records,
}
if args.require_complete and members is not None:
    assert len(manifest_counts)==archive['new_tuple_chunks']
    assert json.loads(json.dumps(report))==json.loads(members['m27-coverage-final.json']), 'packaged coverage report mismatch'
print(json.dumps(report, indent=2))
