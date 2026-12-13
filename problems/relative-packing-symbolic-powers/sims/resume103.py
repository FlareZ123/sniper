#!/usr/bin/env python3
"""Union completed A103 proof-engine ledgers; write one-based pending profiles.
Run from sims directory, or pass its path. No HOLD or missing run is a PASS.
"""
import argparse
import base64
import collections
from pathlib import Path
import tarfile

N = {(5, 3): 712, (5, 4): 639, (5, 5): 100,
     (6, 3): 14402, (6, 4): 15254, (6, 5): 4458, (6, 6): 348}

def collect(root):
    seen = collections.defaultdict(set)
    for name, member in [
        ('rank3-degree6-variants-agent103.tar.gz', 'variants103/ledger-bits.tsv'),
        ('rank3-degree6-extra-ledger-agent103.tar.gz', 'variants103-extra/ledger-bits.tsv'),
    ]:
        with tarfile.open(root / name, 'r:gz') as a:
            data = a.extractfile(member).read().decode('ascii')
        for line in data.splitlines():
            if not line or line.startswith('#'):
                continue
            t, m, variant, cap, env, n, bits = line.split('\t')
            key = int(t), int(m)
            n = int(n)
            assert N[key] == n, (key, n)
            x = int.from_bytes(base64.b64decode(bits, validate=True), 'little')
            assert x >> n == 0, (key, variant, 'out of range')
            seen[key].update(i + 1 for i in range(n) if (x >> i) & 1)
    for name in ('sat-cuts-passes-agent103.tsv', 'rank3-degree6-shared-cover-passes-agent103.tsv', 'rank3-degree6-pair-share-passes-agent103.tsv'):
        for line in (root / name).read_text().splitlines():
            if not line or line.startswith('#') or line.startswith('m\t'):
                continue
            m, ids = line.split('\t')
            key = 6, int(m)
            idx = set(map(int, ids.split(','))) if ids else set()
            assert all(1 <= i <= N[key] for i in idx), key
            seen[key].update(idx)
    return seen

if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('sims', type=Path, nargs='?', default=Path('.'))
    p.add_argument('--out', type=Path, default=Path('pending103'))
    args = p.parse_args()
    seen = collect(args.sims)
    args.out.mkdir(parents=True, exist_ok=True)
    for (t, m), n in sorted(N.items()):
        pending = sorted(set(range(1, n + 1)) - seen[t, m])
        (args.out / f'pending-t{t}-m{m}.txt').write_text(''.join(f'{i}\n' for i in pending))
        print(f't={t} m={m}: {n-len(pending)}/{n} PASS, {len(pending)} pending')
