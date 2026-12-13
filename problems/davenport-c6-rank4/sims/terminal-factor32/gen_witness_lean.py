#!/usr/bin/env python3
"""Generate small, independently kernel-reduced Lean witness modules from exact branch data."""
from pathlib import Path
import sys

source = Path(sys.argv[1])
out = Path(sys.argv[2])
out.mkdir(parents=True, exist_ok=True)
bs = []
for line in source.read_text().splitlines():
    z = line.split()
    assert z[0] == 'WITNESS'
    a = list(map(int, z[1:]))
    i, y, n = a[0], a[1:13], a[13]
    g = [a[14+4*j:18+4*j] for j in range(n)]
    p = 14+4*n
    m2, k = a[p:p+2]
    masks = a[p+2:]
    assert k == len(masks) and 1 <= n <= 6
    bs.append((i, y, g, m2, masks))
assert len(bs) == 65
assert {i:sum(b[0]==i for b in bs) for i in {b[0] for b in bs}} == {31:37,77:4,81:9,131:15}

def branch(b):
    i, y, g, m2, masks = b
    return '⟨'+str(i)+', '+str(y)+', ['+', '.join('⟨'+', '.join(map(str,z))+'⟩' for z in g)+'], '+str(m2)+', '+str(masks)+'⟩'

chunks = [bs[i:i+5] for i in range(0,len(bs),5)]
header = 'import QuadraticLiteral32\n\nnamespace Davenport32\n'
parts = [header]
for j, xs in enumerate(chunks):
    parts.append(f'def witnessChunk{j} : List Branch := [\n  '+',\n  '.join(map(branch,xs))+'\n]\n')
parts.append('def witnesses : List Branch := '+' ++ '.join(f'witnessChunk{j}' for j in range(len(chunks)))+'\n\nend Davenport32\n')
(out/'QuadraticWitnessData32.lean').write_text('\n'.join(parts))
for j in range(len(chunks)):
    (out/f'QuadraticWitness32_{j}.lean').write_text(f'''import QuadraticWitnessData32
namespace Davenport32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem checkedChunk{j} : witnessChunk{j}.all checkBranch = true := by decide +kernel
#print axioms checkedChunk{j}
end Davenport32
''')
(out/'QuadraticWitnesses32.lean').write_text(''.join(f'import QuadraticWitness32_{j}\n' for j in range(len(chunks)))+f'''
namespace Davenport32

theorem allWitnessesChecked : witnesses.all checkBranch = true := by
  simp only [witnesses, List.all_append, {', '.join(f'checkedChunk{j}' for j in range(len(chunks)))}, Bool.and_self]

theorem everyWitnessRejected (b : Branch) (hb : b ∈ witnesses) :
    ¬ ∃ xs : List F, xs.length = (highKeys b.groups).length ∧
      ∀ r ∈ literalRows b, Holds r xs :=
  rejectBranch b ((List.all_eq_true.mp allWitnessesChecked) b hb)

#print axioms allWitnessesChecked
#print axioms everyWitnessRejected
end Davenport32
''')
