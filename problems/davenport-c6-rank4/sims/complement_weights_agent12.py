"""Exact companion to the simultaneous-complement weights theorem.
The determinant proof is field-uniform. Modular checks are regressions,
not an extrapolation from small fields. No external dependencies.
"""
from itertools import combinations, permutations, product
from math import prod
from random import Random

ES=((4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14))
ROWS=[[[4,5,6,8],[-1,0,0,-1],[7,11,12,13,14],[0,1,2]],[[4,5,6,8],[0,-1,0,-1],[7,10,12,13,14],[0,2,7]],[[4,5,6,8],[0,0,-1,-1],[7,9,12,13,14],[0,1,7]],[[4,5,8,10],[-1,0,-1,0],[7,11,12,13,14],[0,1,2]],[[4,5,8,10],[-1,0,0,-1],[7,9,12,14,15],[0,1,10]],[[4,5,8,10],[0,-1,-1,0],[6,11,12,13,15],[0,2,5]],[[4,5,8,10],[0,-1,0,-1],[6,9,13,14,15],[0,5,10]],[[4,5,8,12],[-1,-1,0,1],[6,10,11,13],[0,2,8,10]],[[4,5,8,12],[0,-1,-1,1],[6,11,13,15],[0,2,5]],[[4,5,8,12],[0,-1,1,-1],[6,9,11,15],[0,2,13]]]
def hit(w,t):
    return (w&t).bit_count()%2

def symmetries(E):
    out=set()
    for a,b in permutations((1,2,3),2):
        H0={0,a,b,a^b}
        for c in set(range(16))-H0:
            H=H0|{s^c for s in H0}
            for d in set(range(16))-H:
                col=(a,b,c,d)
                vals=[]
                for t in E:
                    v=0
                    for j in range(4):
                        if t>>j&1:v^=col[j]
                    vals.append(v)
                if set(vals)==set(E):out.add(tuple(E.index(v) for v in vals))
    return sorted(out)

def check_profiles():
    allowed=set()
    for E,d,Q,Z in ROWS:
        E=tuple(E)
        assert set(E).isdisjoint(Q) and len(set(Q))==len(Q)
        assert sum(d)+len(Q)==3 and d.count(-1)==2
        delta={t:0 for t in range(4,16)}
        delta.update(zip(E,d));delta.update((t,1) for t in Q)
        gaps=[sum(hit(w,t)*(1-2*v) for t,v in delta.items()) for w in range(16)]
        assert min(gaps)==0 and [w for w in range(16) if gaps[w]==0]==Z
        assert all(sum(1-v if hit(w,t) else v for t,v in zip(E,d))<=-1 for w in Z)
        assert all(v in (-1,0,1) for v in d)
        allowed.add((E,tuple(i for i,v in enumerate(d) if v==-1)))
    counts=[];reduced=[]
    for E in ES:
        P=symmetries(E);seen=set()
        for a,b in combinations(range(4),2):
            i,j=[i for i in range(4) if i not in (a,b)]
            for m in range(3):
                ds=[-1]*4;ds[i]=m;ds[j]=2-m
                for g,h in ((a,b),(b,a)):
                    cap=[0]*4;cap[g]=3;cap[h]=1
                    seen.add(min((tuple(ds[pi.index(k)] for k in range(4)),
                                  tuple(cap[pi.index(k)] for k in range(4))) for pi in P))
        n=sum((E,tuple(i for i,v in enumerate(ds) if v==-1)) in allowed for ds,cap in seen)
        counts.append(len(seen));reduced.append(n)
        print(E,"canonical stock templates",len(seen),"forced repeated exception",n)
    assert counts==[7,5,19,10] and reduced==[4,3,10,0]
    print("PASS: ten profiles, 41 stock templates, 17 force a repeated exception")

def check_weights(xs,p):
    n=len(xs);m=n//2
    assert n==2*m+1
    u=[x*x%p for x in xs]
    assert len(set(u))==n
    c=[pow(prod((u[i]-u[j])%p for j in range(n) if j!=i)%p,-1,p)
       for i in range(n)]
    assert all(sum(c[i]*pow(u[i],k,p) for i in range(n))%p==0 for k in range(n-1))
    plus=prod((xs[i]+xs[j])%p for i,j in combinations(range(n),2))%p
    assert plus
    sets=[frozenset(s) for s in combinations(range(n),m)]
    raw=[prod(c[i]*xs[i] for i in s)*
         prod((u[i]-u[j])**2 for i,j in combinations(sorted(s),2))%p for s in sets]
    assert sum(raw)*plus%p==(-1)**m%p
    ws=[w*plus*((-1)**m)%p for w in raw]
    assert sum(ws)%p==1
    universe=frozenset(range(n))
    # Coefficient of any product of r distinct H-labels.
    for r in range(m):
        for t in map(frozenset,combinations(range(n),r)):
            assert sum(w*prod(xs[i] for i in s-t)
                       for w,s in zip(ws,sets) if t<=s)%p==0
            assert sum(w*prod(xs[i] for i in universe-s-t)
                       for w,s in zip(ws,sets) if not t&s)%p==0

def main():
    check_profiles()
    tested=0
    for p in (11,13,17):
        for m in (1,2):
            for reps in combinations(range((p+1)//2),2*m+1):
                for xs in product(*[(0,) if r==0 else (r,p-r) for r in reps]):
                    check_weights(xs,p);tested+=1
    rng=Random(577812)
    for p,m in ((17,3),(23,3),(29,4),(101,5),(1009,6)):
        for _ in range(8):
            reps=rng.sample(range((p+1)//2),2*m+1)
            xs=tuple(r if rng.randrange(2) else (-r)%p for r in reps)
            check_weights(xs,p);tested+=1
    print("PASS: exact modular weight identities",tested,"regressions")
if __name__=="__main__":
    main()
