#!/usr/bin/env python3
"""Recreate all three CNFs and check fresh LRAT proofs using Lean 4.36.0-rc2."""
import argparse
import base64
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile
import zlib
from four_boundary37 import encode

EXPECTED = {
    '4447': '8f232c096d759356176e3cc1893b7d4bb47a3a95973c72c19512b8cd4686e1f9',
    '4456': '4106fd3d18308511e2baf514ea94c426a6ea302538e327c956eaf9f793d87684',
    '4555': '4bf8b1c8820bdd88e338eb0cc0fe74db86a107f09b6f70a98b2bb9ab8fe8ae7e',
}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cadical', default='cadical')
    p.add_argument('--lean', default='lean')
    a = p.parse_args()
    root = Path(__file__).resolve().parent
    records = json.loads((root / 'four_boundary37_witnesses.json').read_text())
    assert set(records) == set(EXPECTED)
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        for key, sha in EXPECTED.items():
            record = records[key]
            raw = zlib.decompress(base64.b64decode(record['zlib_base64'], validate=True))
            assert hashlib.sha256(raw).hexdigest() == record['sha256']
            assert len(raw.splitlines()) == record['count']
            assert all(line.startswith(b'C ') for line in raw.splitlines())
            witness = d / (key + '.txt')
            witness.write_bytes(raw)
            cnf = d / (key + '.cnf')
            proof = d / (key + '.lrat')
            encode(list(map(int, key)), witness, True).write(cnf)
            assert hashlib.sha256(cnf.read_bytes()).hexdigest() == sha
            result = subprocess.run([a.cadical, '--lrat', '--no-binary', str(cnf), str(proof)],
                                    stdout=subprocess.DEVNULL)
            assert result.returncode == 20, (key, result.returncode)
            subprocess.run([a.lean, '--run', str(root / 'CheckFourLRAT37.lean'),
                            str(cnf), str(proof)], check=True)
    print('ALL THREE FOUR-BOUNDARY CERTIFICATES PASS')


if __name__ == '__main__':
    main()
