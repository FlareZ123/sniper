from pathlib import Path
import sys
from fractions import Fraction

def decode(v):return [] if v=='-' else [int(c,36) for c in v]
lines=Path(sys.argv[1]).read_text().splitlines();head=Path(sys.argv[2]).read_text();pairs=sorted(set(tuple(map(int,l.split('|')[:2])) for l in lines),key=lambda p:Fraction(*p))
expected={(1,16),(1,15),(1,14),(1,13),(1,12),(1,11),(1,10),(1,9),(1,8),(2,15),(1,7),(2,13),(1,6),(2,11),(1,5),(3,14),(2,9),(3,13),(1,4),(3,11),(2,7),(3,10),(4,13),(1,3),(4,11),(3,8),(5,13),(2,5),(5,12),(3,7),(4,9),(5,11),(1,2),(6,11),(5,9),(4,7),(3,5),(5,8),(7,11),(2,3),(7,10),(5,7),(3,4),(7,9),(4,5),(5,6),(6,7),(7,8),(8,9)}
assert len(lines)==50 and set(pairs)==expected
cs=[]
for l in lines:
 a,d,w,ms,z,W,Z=l.split('|');cs.append(f'  ⟨{a},{d},{decode(w)},{list(map(int,ms.split(",")))},{decode(z)},{list(map(decode,W.split(",")))},{list(map(decode,Z.split(",")))}⟩')
s=head+'\ndef data : List Cert := [\n'+',\n'.join(cs)+'\n]\n\ndef ratios : List (Nat × Nat) := ['+', '.join('(%s,%s)'%p for p in pairs)+']\n'
s+='\ntheorem certCount : data.length = 50 ∧ ratios.length = 49 := by decide\n'
s+='theorem allCertificates : data.all check = true := by decide\n'
s+='theorem allCoverage : ratios.all (fun p => coverage data p.1 p.2) = true := by decide\n'
s+='\n#print axioms certCount\n#print axioms allCertificates\n#print axioms allCoverage\nend CzechSpectrum45\n'
Path(sys.argv[3]).write_text(s)
