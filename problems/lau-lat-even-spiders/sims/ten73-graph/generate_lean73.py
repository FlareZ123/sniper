#!/usr/bin/env python3
"""Expand all pinned input records to standalone kernel-decided witnesses."""
import json
from pathlib import Path
from check_spider73 import ROOT, decode_record, check_record, pinned_bytes

def main():
    out = ROOT / 'lean'
    out.mkdir(exist_ok=True)
    data = json.loads((ROOT / 'data/manifest.json').read_text())
    seen = []
    for item in data:
        raw = pinned_bytes(item)
        for line in raw.decode().splitlines():
            if not line.strip():
                continue
            check_record(line)
            k, H, O, h, edges = decode_record(line)
            seen.append(k)
            rows = []
            for leg in range(k):
                es = edges[10*leg:10*leg+10]
                vs = [(O if depth % 2 == 0 else H) - es[depth] - (es[depth+1] if depth < 9 else 0) for depth in range(10)]
                rows.append('[' + ','.join(map(str,es+vs)) + ']')
            rows_literal = '[\n  ' + ',\n  '.join(rows) + '\n]'
            (out / f'W{k}.lean').write_text(f'''import Core
namespace SpiderTen35
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def rows{k} : List (List Nat) := {rows_literal}
theorem witness{k} : LiteralTwo {k} {H} {O} {h} rows{k} := by
  apply check_sound
  decide
#print axioms witness{k}
end SpiderTen35
''')
    seen.sort()
    assert seen == list(range(3,70))
    imports = '\n'.join(f'import W{k}' for k in seen)
    cases = ' ∨ '.join(f'k = {k}' for k in seen)
    split = ' | '.join('rfl' for _ in seen)
    witnesses = '\n'.join(f'    · exact ⟨_, _, _, _, witness{k}⟩' for k in seen)
    (out / 'Aggregate.lean').write_text(f'''{imports}
import Bound
namespace SpiderTen35
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem exact_two10 (k : Nat) (hk : 3 ≤ k) :
    (∃ H O h rs, LiteralTwo k H O h rs) ↔ k ≤ 69 := by
  constructor
  · rintro ⟨H, O, h, rs, hw⟩
    by_cases hsmall : k ≤ 69
    · exact hsmall
    · exact False.elim (no_two10 (by omega) hw)
  · intro hle
    have hc : {cases} := by omega
    rcases hc with {split}
{witnesses}
#print axioms exact_two10
end SpiderTen35
''')
    print(f'Generated {len(seen)} witness modules and exact aggregate in {out}')

if __name__ == '__main__':
    main()
