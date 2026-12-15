#!/usr/bin/env python3
"""Emit one independently kernel-evaluated Lean theorem per rank."""
from pathlib import Path
import json,sys
p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('forest_band_rows115.json')
out=Path(sys.argv[2]) if len(sys.argv)>2 else p.parent
out.mkdir(parents=True,exist_ok=True)
data=json.loads(p.read_bytes())
assert set(data)=={'central','upper'}
assert sorted(set(r[0] for r in data['central']))==list(range(2,22))
assert [r[0] for r in data['upper']]==list(range(9,81))
header='import ForestBandCert115\nopen ForestBandCert115\nset_option maxRecDepth 1000000\nset_option maxHeartbeats 0\n\n'
for j in range(2,22):
    rows=[r for r in data['central'] if r[0]==j]
    body=',\n'.join('  ⟨'+', '.join(map(str,row))+'⟩' for row in rows)
    (out/f'ForestBandCentral{j}.lean').write_text(header+f'def centralRows{j} : List CentralRow := [\n{body}\n]\n\ntheorem centralOK{j} : cover {j} centralRows{j} = true := by decide +kernel\n#print axioms centralOK{j}\n',encoding='utf-8')
for row in data['upper']:
    j=row[0];body='⟨'+', '.join(map(str,row))+'⟩'
    (out/f'ForestBandUpper{j}.lean').write_text(header+f'def upperRow{j} : UpperRow := {body}\n\ntheorem upperOK{j} : upper upperRow{j} = true := by decide +kernel\n#print axioms upperOK{j}\n',encoding='utf-8')
