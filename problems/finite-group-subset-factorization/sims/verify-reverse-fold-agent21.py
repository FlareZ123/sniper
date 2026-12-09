"""Direct exact PSL2(64) reverse involution-transfer certificate."""
from pathlib import Path
import runpy
V=runpy.run_path(str(Path(__file__).with_name('verify-dual-fold-agent21.py')))
globals().update({k:V[k] for k in ['q','N','pack','mul','det','I','S','T']})
X=[262145,3932185,5505059,69447,69498]
Y=[112831,254198,99836,2067710,241374,135311,1709267,268124,1327710,558318,140999,164712,883467,384423,351148,112773,80383,164721,115452,977053,638835]
H=[mul(pack(1,u,0,1),v) for u in range(q) for v in T[::21]]
K=S[::5];t=266241
A={mul(h,x) for h in H for x in X}
B={mul(y,k) for y in Y for k in K}
assert len(A)==960 and len(B)==273
assert t!=I and mul(t,t)==I and {mul(a,t) for a in A}==A
C={min(a,mul(a,t)) for a in A}
D=B|{mul(t,b) for b in B}
assert len(C)==480 and len(D)==546 and len(C)*len(D)==N
seen=set()
for a in C:
    for b in D:
        z=mul(a,b)
        assert det(z)==1 and z not in seen
        seen.add(z)
assert len(seen)==N
print(len(C),len(D),len(seen),'exact products verified')
