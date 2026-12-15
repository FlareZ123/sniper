"""Exact finite structural diagnostics for the dense-fringe functional theorem.

Exhaust nested samples, hit witnesses, weighted pair-overlap budgets,
and dyadic prefix decompositions. The asymptotic probability argument
and Brownian functional convergence are analytic, not simulation claims.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def graphs(n):
    rows = defaultdict(list)
    for x in range(n):
        rows[('S', 2*x)].append((x,))
    for x,y in combinations(range(n), 2):
        rows[('S', x+y)].append((x,y))
        rows[('D', y-x)].append((x,y))
    return dict(rows)

def check_witnesses():
    cases = 0
    pairs = 0
    for n in range(2,8):
        rows=graphs(n)
        masks={l:[sum(1<<x for x in u) for u in reps] for l,reps in rows.items()}
        for color in product(range(3),repeat=n):
            # 0 unused, 1 old, 2 added
            old=sum(1<<i for i,c in enumerate(color) if c==1)
            new=sum(1<<i for i,c in enumerate(color) if c==2)
            union=old|new
            before={l for l,reps in masks.items() if any(u&old==u for u in reps)}
            after={l for l,reps in masks.items() if any(u&union==u for u in reps)}
            lost=after-before
            witnesses=[(l,u) for l,reps in masks.items() if l not in before
                       for u in reps if u&union==u and u&new]
            assert {l for l,u in witnesses}==lost
            assert len(lost)<=len(witnesses)
            # All exact prefix families are bounded by the full decrement.
            for kind in ('S','D'):
                by=sorted(l for l in rows if l[0]==kind)
                for i in range(len(by)+1):
                    assert len(lost.intersection(by[:i]))<=len(witnesses)
            for i,(l,u) in enumerate(witnesses):
                for j,(k,v) in enumerate(witnesses):
                    a,b=u.bit_count(),v.bit_count()
                    overlap=(u&v).bit_count()
                    z=u|v
                    no=(z&old).bit_count()
                    nn=(z&new).bit_count()
                    assert no+nn==z.bit_count()
                    if overlap==0:
                        assert nn>=2
                        assert no+nn==a+b
                    elif a==b==2 and overlap==1:
                        assert nn>=1
                        if not ((u&v)&new):
                            assert nn==2 and no==1
                    else:
                        assert nn>=1
                        if a==b==2:
                            assert u==v
                        elif a==b==1:
                            assert u==v
                        else:
                            assert (u&v).bit_count()==1
                    pairs+=1
            cases+=1
    return cases,pairs

def check_weighted_budgets():
    checks=0
    for n in range(2,15):
        rows=graphs(n)
        # Exact positive rational weights, including asymmetric families.
        for method in range(3):
            weights={l:F(1,1+sum(len(u)==2 for u in reps))**(method+1)
                     for l,reps in rows.items()}
            M0=sum(weights.values())
            M1=sum(weights[l]*sum(len(u)==2 for u in reps)
                   for l,reps in rows.items())
            D=[F(0) for _ in range(n)]
            L=[F(0) for _ in range(n)]
            E=defaultdict(F)
            for l,reps in rows.items():
                for u in reps:
                    if len(u)==1:
                        L[u[0]]+=weights[l]
                    else:
                        for x in u:
                            D[x]+=weights[l]
                        E[u]+=weights[l]
            assert sum(D)==2*M1
            assert max(D)<=2*M0
            assert sum(L)<=M0
            assert max(L)<=1
            assert sum(x*x for x in D)<=4*M0*M1
            assert sum(L[i]*D[i] for i in range(n))<=2*M0*M0
            assert sum(x*x for x in E.values())<=2*M1
            pairs=[(l,u) for l,reps in rows.items() for u in reps]
            shared=coincident=loopedge=F(0)
            for l,u in pairs:
                for k,v in pairs:
                    w=weights[l]*weights[k]
                    if len(u)==len(v)==2 and len(set(u)&set(v))==1:
                        shared+=w
                    if len(u)==len(v)==2 and u==v:
                        coincident+=w
                    if len(u)==1 and len(v)==2 and u[0] in v:
                        loopedge+=w
            assert shared<=sum(x*x for x in D)
            assert coincident==sum(x*x for x in E.values())
            assert loopedge==sum(L[i]*D[i] for i in range(n))
            checks+=10
    return checks

def check_dyadic():
    checks=0
    for n in range(1,10):
        H=1<<(n-1).bit_length()
        for vals in product((-1,0,1),repeat=n):
            a=vals+(0,)*(H-n)
            bound=0
            size=1
            while size<=H:
                bound+=max(abs(sum(a[i:i+size])) for i in range(0,H,size))
                size*=2
            assert max(abs(sum(a[:k])) for k in range(H+1))<=bound
            checks+=1
    return checks

def check_fringe_degrees():
    checks=0
    for M in range(1,12):
        # two independent arrays 0..M; exact rational depth weights
        q=F(4,5)
        for t in range(M+1):
            for x in range(M+1):
                gs=gc=F(0)
                for u in range(t+1):
                    # left matching pair x+y=u; cross pair x+y=u.
                    gs+=q**u*int(0<=u-x<=M and u-x!=x)
                    gc+=q**u*int(0<=u-x<=M)
                want=sum((q**u for u in range(x,t+1)),F(0))
                assert gc==want
                assert gs==want-(q**(2*x) if 2*x<=t else 0)
                checks+=2
    return checks

if __name__=="__main__":
    a,b=check_witnesses()
    c=check_weighted_budgets()
    d=check_dyadic()
    e=check_fringe_degrees()
    print(f"PASS: {a} nested sample configurations, {b} witness pairs, {c} weighted graph budgets, {d} dyadic prefix inequalities, {e} fringe degree identities.")
