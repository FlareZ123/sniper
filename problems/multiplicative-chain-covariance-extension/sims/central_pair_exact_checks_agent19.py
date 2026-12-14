"""Finite exact checks supplementary to the generic central-pair proof.

The all-L proof is in central_pair_exact_thresholds_agent19.md. No finite
range computation is presented as proof of that infinite-family theorem.
"""
from fractions import Fraction as F
import json

def root_sum(L,k):
    return L*((-1)**k) if k%L==0 else 0
for L in range(2,31):
    for k in range(2*L-2):
        moment=F((-1)**L,L)*(root_sum(L,k+2)+root_sum(L,k+1))
        assert moment==int(k in (L-2,L-1)),(L,k,moment)
# Exact cubic 3-atom moments, represented by rational complex pairs.
def cmul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
weights=[(F(1,2),F(0)),(-F(1,4),F(1,4)),(-F(1,4),-F(1,4))]
nodes=[(F(1),F(0)),(F(0),F(1)),(F(0),-F(1))]
powers=[(F(1),F(0)) for _ in nodes]
for k in range(4):
    terms=[cmul(w,p) for w,p in zip(weights,powers)]
    total=(sum(x[0] for x in terms),sum(x[1] for x in terms))
    assert total==(int(k in (2,3)),0)
    powers=[cmul(p,v) for p,v in zip(powers,nodes)]
t=F(8,35)
sign=1-21*t*t+35*t**4-7*t**6
assert sign==-F(684769,262609375)<0
assert 3*6**5==23328 and 2*6**5==15552
print(json.dumps({'finite_root_moment_checks':'PASS L2..30','cubic_three_atom_moments':'PASS',
 'degree11_exact_sign':str(sign),'degree11_pair':[23328,15552],
 'scope':'Supplementary finite algebra. The generic norm and threshold proofs are in the manuscript.'},indent=2))
