from pathlib import Path
import sys
from fractions import Fraction

def decode(v):return [] if v=='-' else [int(c,36) for c in v]
lines=Path(sys.argv[1]).read_text().splitlines();head=Path(sys.argv[2]).read_text();pairs=sorted(set(tuple(map(int,l.split('|')[:2])) for l in lines),key=lambda p:Fraction(*p))
expected={(1,6),(2,9),(3,11),(3,10),(4,13),(5,14),(4,11),(5,13),(5,12),(7,16),(5,11),(6,13),(7,15),(8,17),(9,17),(8,15),(7,13),(6,11),(9,16),(7,12),(10,17),(11,18),(8,13),(7,11),(9,14),(11,17),(11,16),(9,13),(7,10),(12,17),(13,18),(8,11),(11,15),(13,17),(10,13),(11,14),(13,16),(9,11),(14,17),(11,13),(13,15),(15,17),(9,10),(10,11),(11,12),(12,13),(13,14),(14,15),(15,16),(16,17),(17,18)}
assert len(lines)==51 and set(pairs)==expected
cs=[]
for l in lines:
 a,d,w,ms,z,W,Z=l.split('|');cs.append(f'  ⟨{a},{d},{decode(w)},{list(map(int,ms.split(",")))},{decode(z)},{list(map(decode,W.split(",")))},{list(map(decode,Z.split(",")))}⟩')
s=head+'\ndef data : List Cert := [\n'+',\n'.join(cs)+'\n]\n\ndef ratios : List (Nat × Nat) := ['+', '.join('(%s,%s)'%p for p in pairs)+']\n'
s+='\ntheorem certCount : data.length = 51 ∧ ratios.length = 51 := by decide\n'
s+='theorem allCertificates : data.all check = true := by decide\n'
s+='theorem allCoverage : ratios.all (fun p => coverage data p.1 p.2) = true := by decide\n'
s+='\n#print axioms certCount\n#print axioms allCertificates\n#print axioms allCoverage\nend CzechSpectrumQ1T645\n'
Path(sys.argv[3]).write_text(s)
