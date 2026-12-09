from pathlib import Path
import sys
from fractions import Fraction

def decode(v):return [] if v=='-' else [int(c,36) for c in v]
lines=Path(sys.argv[1]).read_text().splitlines();head=Path(sys.argv[2]).read_text();pairs=sorted(set(tuple(map(int,l.split('|')[:2])) for l in lines),key=lambda p:Fraction(*p))
expected={(1,5),(1,4),(2,7),(1,3),(3,8),(2,5),(3,7),(4,9),(1,2),(5,9),(4,7),(3,5),(5,8),(2,3),(5,7),(3,4),(7,9),(4,5),(5,6),(6,7),(7,8),(8,9)}
assert len(lines)==22 and set(pairs)==expected
cs=[]
for l in lines:
 a,d,w,ms,z,W,Z=l.split('|');cs.append(f'  ⟨{a},{d},{decode(w)},{list(map(int,ms.split(",")))},{decode(z)},{list(map(decode,W.split(",")))},{list(map(decode,Z.split(",")))}⟩')
s=head+'\ndef data : List Cert := [\n'+',\n'.join(cs)+'\n]\n\ndef ratios : List (Nat × Nat) := ['+', '.join('(%s,%s)'%p for p in pairs)+']\n'
s+='\ntheorem certCount : data.length = 22 ∧ ratios.length = 22 := by decide\n'
s+='theorem allCertificates : data.all check = true := by decide\n'
s+='theorem allCoverage : ratios.all (fun p => coverage data p.1 p.2) = true := by decide\n'
s+='\n#print axioms certCount\n#print axioms allCertificates\n#print axioms allCoverage\nend CzechSpectrumQ145\n'
Path(sys.argv[3]).write_text(s)
