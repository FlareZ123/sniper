"""Exact diagnostics for complete reduced minimum-fan quadratic moments.
Requires support_span99.py in the same directory. Finite tests, not proofs.
"""
from support_span99 import *

def reduced(P,i,h):
    rays=list(P);k=len(next(iter(P.values())));rows=[j for j in range(k) if j!=i]
    a,b=next((a,b) for a,b in product(rays,repeat=2) if det(a,b)==1 and all(det(a,p)>=0 and det(p,b)>=0 for p in rays))
    root=add(a,b);assert root in P
    def join(T):
        c=tuple(max(0,*(P[p][j] for p in T)) for j in rows)
        z=tuple(v for j,x in zip(rows,c) for v in (max(T,key=lambda p:P[p][j]) if x else (0,0)))
        return z,sum(c)
    terms=[(1,)+join((p,)) for p in rays]
    for p,q in combinations(rays,2):
        if abs(det(p,q))==1 and {p,q}!={a,b}:terms.append((-1,)+join((p,q)))
    for p,q in combinations(rays,2):
        if abs(det(p,q))==1 and add(p,q) in P and {p,q}!={a,b}:terms.append((1,)+join((p,q,add(p,q))))
    assert len(terms)==4*len(P)-7
    return terms,a,b

def moments(T):
    m=len(T[0][1]);S1=[sum(s*f[j] for s,f,w in T) for j in range(m)]
    Q=[[sum(s*f[j]*f[l] for s,f,w in T) for l in range(m)] for j in range(m)]
    return sum(s for s,f,w in T),S1,Q

def check():
    rng=Random(99);stats=Counter()
    for _ in range(90000):
        h=rng.randrange(20,181);v=sample(5,h,rng)
        if v is None:continue
        z,P=v;stats['profiles']+=1
        hard=True;data=[]
        for i in range(5):
            F=minimum_fan(P,i);A,B=terms(F,i,h)
            if len(F)<=5 or classify_supports(F,i) in ('two','sliding') or criterion(A,B):hard=False
            if len(F)<3:continue
            T,a,b=reduced(F,i,h)
            S0,S1,Q=moments(T)
            assert S0==1 and all(x==0 for x in S1)
            assert rank(Q)>=4
            stats['complete_virtual']+=1
            active=[(s,f,w) for s,f,w in T if w<=h]
            missing=len(T)-len(active)
            if missing<=1:
                R0,R1,R2=moments(active)
                assert rank([R1]+R2)>=4
                stats['actual_omissions',missing]+=1
            data.append(missing)
        if hard:
            stats['hard']+=1
            if min(data)<=1:stats['hard_covered']+=1
        if stats['profiles']>=1000:break
    print(dict(stats))
if __name__=='__main__':check()
