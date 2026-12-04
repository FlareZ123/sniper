#!/usr/bin/env python3
"""Replay a bounded, explicit independent-review cohort on frozen sources.

The solver is an untrusted producer. Only the existing standalone RUP checker
can accept a refutation. Each even case runs in a fresh Python process.
"""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess as sp
import sys


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--proof-root', type=Path, required=True)
    ap.add_argument('--plan', type=Path, required=True)
    ap.add_argument('--out', type=Path, required=True)
    ap.add_argument('--task', required=True)
    ap.add_argument('--case', type=int)
    args = ap.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    plan = json.loads(args.plan.read_text())
    root = args.proof_root.resolve()
    sims = root / 'problems/wowii-384b-distinct-triangles-2domination/sims'
    observed = sp.check_output(['git', '-C', str(root), 'rev-parse', 'HEAD'], text=True).strip()
    assert observed == plan['proof_commit'], (observed, plan['proof_commit'])
    rows = plan['tasks'][args.task]
    if args.task.startswith('leaf-'):
        assert args.case is None
        manifest = args.out / 'manifest.txt'
        manifest.write_text(''.join(f"{r['h']} {r['m']}\n" + ','.join(map(str, r['profile'])) + f"{r['solver']}{r['learned']}\n" for r in rows))
        print('FROZEN COMMIT', observed, 'TASK', args.task, 'CASES', len(rows), flush=True)
        sp.run([sys.executable, '-u', str(sims / 'replay_leaf_agent36.py'), '--manifest', str(manifest), '--seconds', '240'], check=True)
        print('PASS REVIEW TASK', args.task, len(rows), flush=True)
        return
    assert args.task == 'even'
    source = sims / 'strict-cut-direct-agent18'
    rup = args.out / 'rup'
    if args.case is None:
        sp.run(['g++', '-O3', '-std=c++17', str(source / 'rup.cpp'), '-o', str(rup)], check=True)
        print('FROZEN COMMIT', observed, 'TASK even CASES', len(rows), flush=True)
        for i in range(len(rows)):
            sp.run([sys.executable, '-u', __file__, '--proof-root', str(root), '--plan', str(args.plan.resolve()), '--out', str(args.out.resolve()), '--task', 'even', '--case', str(i)], check=True)
        print('PASS REVIEW TASK even', len(rows), flush=True)
        return
    sys.path.insert(0, str(source))
    import replay_even as replay
    row = rows[args.case]
    k, p, mode, branch = row['k'], tuple(row['profile']), row['mode'], row['branch']
    replay.set_mode(mode)
    model = replay.Model(k, p, 2)
    if branch is not None:
        model.F.add(model.edge(k, k + 1) * (1 if branch else -1))
    prefix = args.out / f'case-{args.case}'
    cnf, proof = Path(str(prefix) + '.cnf'), Path(str(prefix) + '.drat')
    model.F.dimacs(cnf)
    result, _ = replay.solve(model.F, str(prefix), 240000)
    assert result == 'unsat', (row, result)
    checked = sp.run([str(rup), str(cnf), str(proof)], capture_output=True, text=True, timeout=600)
    receipt = dict(row, cnf_sha256=sha(cnf), proof_sha256=sha(proof), checker_exit=checked.returncode, checker_stdout=checked.stdout.strip(), checker_stderr=checked.stderr.strip())
    Path(str(prefix) + '.json').write_text(json.dumps(receipt, indent=2) + '\n')
    print(json.dumps(receipt), flush=True)
    assert checked.returncode == 0 and 'PASS RUP' in checked.stdout, receipt
    cnf.unlink()
    proof.unlink()


if __name__ == '__main__':
    main()
