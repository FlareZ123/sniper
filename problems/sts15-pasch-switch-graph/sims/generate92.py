#!/usr/bin/env python3
"""Generate bounded-size Lean certificate modules after running verify92.py."""
from pathlib import Path
import sys
from verify92 import decode,corners,pasch_sigs
root=Path(sys.argv[1] if len(sys.argv)>1 else 'certs')
out=Path(sys.argv[2] if len(sys.argv)>2 else '.');out.mkdir(exist_ok=True,parents=True)
rows=[(root/f'{i:02}.txt').read_text().splitlines() for i in range(80)]
assert all(len(r)==4 for r in rows)
def bits(s):return sum((ord(c)-97)<<(4*i) for i,c in enumerate(s))
def nums(s):return [ord(c)-97 for c in s]
def profile(s):
 a=nums(s);return [15*a[i]+a[i+1] for i in range(0,len(a),2)]
lines=['import STS15Core92','namespace STS15Data92','open STS15Core92']
for i,r in enumerate(rows):lines.append(f'def t{i} : Table := {bits(r[0])}')
lines.append('def tables : Array Table := #['+','.join('t'+str(i) for i in range(80))+']')
for i,r in enumerate(rows):
 c=len(r[1])//17; assert c*17==len(r[1]); w=[]
 for k in range(c):
  z=r[1][17*k:17*k+17];a=nums(z);w.append(f'⟨{15*a[0]+a[1]}, {bits(z[2:])}⟩')
 z=corners(decode(r[0])); assert len(z)==c
 trade=lambda x: '⟨'+','.join(map(str,x))+'⟩'
 lines+= [f'def w{i} : List Witness := ['+','.join(w)+']',f'def z{i} : List Trade := ['+','.join(map(trade,z))+']',f'def p{i} : List Nat := {profile(r[2])}',f'def n{i} : List Nat := [{r[3]}]']
lines+=['def profiles : List (List Nat) := ['+','.join('p'+str(i) for i in range(80))+']','end STS15Data92']
(out/'STS15Data92.lean').write_text('\n'.join(lines)+'\n')
for i,r in enumerate(rows):
 c=len(r[1])//17
 lines=['import STS15Data92','namespace STS15Checks92','open STS15Core92 STS15Data92','set_option maxRecDepth 10000','set_option maxHeartbeats 0']
 lines.append(f'theorem header{i} : verifyHeader t{i} w{i} {i} n{i} {c} = true := by decide')
 lines.append(f'theorem tradeList{i} : corners t{i} = z{i} := by decide')
 lines.append(f'theorem profile{i} : profileFrom z{i} = p{i} := by decide')
 for lo in range(0,c,8):lines.append(f'theorem switches{i}_{lo} : verifyRangeFrom t{i} tables z{i} w{i} {lo} {min(8,c-lo)} = true := by decide')
 if i==0:lines+=['theorem profileDistinct : profiles.Nodup := by decide','#print axioms profileDistinct']
 lines+=['#print axioms header'+str(i),'#print axioms profile'+str(i)]
 if c:lines+=['#print axioms switches'+str(i)+'_0']
 lines+=['end STS15Checks92']
 (out/f'STS15Check{i:02}.lean').write_text('\n'.join(lines)+'\n')
