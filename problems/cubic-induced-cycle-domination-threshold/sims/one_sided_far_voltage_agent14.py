"""Exact local C certificates for one-sided-far-multivoltage-agent14.md."""
from itertools import product, combinations
from functools import lru_cache

@lru_cache(None)
def local(P,E,st):
    R=sum((s>>1)<<i for i,s in enumerate(st))
    c=[s&1 for s in st]
    best=-99
    for Q in range(8):
        for a,b,d in product(range(2),repeat=3):
            if a and P.bit_count()!=2 or b and Q.bit_count()!=2 or d and R.bit_count()!=2:
                continue
            for i in range(3):
                p,q,r,e=(v>>i&1 for v in (P,Q,R,E))
                if p and q+a+e!=2 or q and p+b+r!=2 or r and q+c[i]+d!=2:
                    break
            else:
                best=max(best,P.bit_count()+Q.bit_count()+R.bit_count()+a+b+d)
    return best

# Local proper-colored permutation-cycle states; A,M,Z = 0,1,2.
# Left L=2*r_A(prev)+c, right R=2*r_A+c(next).
# Omitted r_M=0, so its exterior hub bit does not affect a selected vertex.
for p,e,l,r,w in [(3,1,0,3,9),(3,1,2,3,9),(3,1,3,0,8),
                    (0,0,0,2,6),(0,0,2,2,6),(3,0,0,0,6),(3,0,2,0,6)]:
    got=max(local(p,e,(r,0,2*z+(l&1)))+(l&1)
            for z in range(2) if not l&1 or z+(l>>1)==2)
    assert got>=w,(p,e,l,r,got,w)

# Complete J=K3,3. Enumerate c bits with their three r-neighbor bits.
fs=((0,1,2),(1,2,0),(2,0,1))
states=[(c,tuple(2*((m>>r)&1)+c for r in range(3)))
        for c in range(2) for m in range(8) if not c or m.bit_count()==2]
assert len(states)==11

@lru_cache(None)
def opt(ps,es):
    best=-99
    for ass in product(states,repeat=3):
        val=sum(x[0] for x in ass)
        for s in range(3):
            st=tuple(ass[fs[r][s]][1][r] for r in range(3))
            val+=local(ps[s],es[s],st)
        best=max(best,val)
    return best

U=0
for act in combinations(range(9),4):
    es=tuple(sum(1<<r for r in range(3) if 3*s+r in act) for s in range(3))
    v=opt(es,es)
    w=max(opt(ps,es) for ps in product(range(8),repeat=3)
          if all(p&e==e for p,e in zip(ps,es)))
    assert min(v,w)>=0
    U+=v+w
assert U==5832,U
print("PASS: seven proper-color cycle states; 126 four-of-nine masks, sum",U)
