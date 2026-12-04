"""Reproduce the exact 42207-element existential unrestricted certificate."""
from nci_two_rows_agent70 import run2
from nci_targeted_joint_agent70 import targeted
from nci_weighted_joint_agent70 import *
D=48
v=run2([D],[(916,-124),(893,-124),(870,-123)],7)[D]
sv=sum(map(min,v))
assert sv==15976519071805929266
new=targeted([D],JROWS[1:2])[D]
assert sum(new.values())==2315248550081426675 and len(new)==36
base=joints([D])[D]
pairs=[(s,t) for t in range(1,N) for s in range(max(1,H+1-t),t+1)]
assert set(new)=={(s,t) for s,t in pairs if s<=12}
rv=0
for (s,t),(a,k) in zip(pairs,base):
 if (s,t) in new:continue
 v=root_ceil(shceil(a*(factorial(s)*factorial(t))**m,k),m)
 rv+=ceildiv(v*simple(s,q,q)*simple(t,q,q),Q*Q)
assert rv==486348873684360
assert sv+sum(new.values())+rv==18292253970761040301<SCALE
assert q*q+14*(q*r-D)+2==42207
print('PASS: 42207, upper expectation',sv+sum(new.values()) ,'plus residual',rv,'over',SCALE)
