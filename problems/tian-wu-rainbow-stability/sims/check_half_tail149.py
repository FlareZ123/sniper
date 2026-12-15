"""Exact finite diagnostics for the A149 half-tail threshold theorem.

No solver, float comparisons, or external dependencies. The analytic manuscript
proves the all-order statement; these tests check binomial weights, the nested
rank transport, its literal-mask lift, and actual small intersecting families.
"""
from fractions import Fraction as F
from math import comb
from itertools import product


def rank_weights(t, r, a, d):
    h = t + 2*r
    return [comb(h,k)*a**k*(d-a)**(h-k) for k in range(h+1)]


def nested_transport(t, r, W, full=False):
    """Integer/rational row and column sums. Rows outside, columns inside."""
    h, m = t+2*r, t+r
    rows = list(range(m-1,-1,-1))
    cols = list(range(m,h+1))
    cap = {j:F(W[j]) for j in cols}
    need = {k:F(W[k]) for k in rows}
    pairs = [(k,j) for k in rows for j in cols if k+j < h+t]
    flow = {e:F(0) for e in pairs}
    if full:
        # Positive reserve of mass on every allowed edge. Require strict
        # prefix slack except, possibly, at the complete outside set.
        gaps = []
        for i,k in enumerate(rows):
            gap = sum(W[j] for j in cols if j+k<h+t) - sum(W[kk] for kk in rows[:i+1])
            if i+1<len(rows):
                assert gap>0
                gaps.append(F(gap))
            else:
                assert gap>=0
        reserve = min([F(W[k]) for k in rows+cols]+gaps) / (2*(len(pairs)+1))
        for k,j in pairs:
            flow[k,j] = reserve
            need[k] -= reserve
            cap[j] -= reserve
    for k in rows:
        for j in cols:
            if (k,j) not in flow:
                continue
            x = min(need[k],cap[j])
            flow[k,j] += x
            need[k] -= x
            cap[j] -= x
        assert need[k] == 0
    assert all(v>=0 for v in cap.values())
    assert all(sum(flow.get((k,j),0) for j in cols)==W[k] for k in rows)
    assert all(sum(flow.get((k,j),0) for k in rows)<=W[j] for j in cols)
    assert not full or all(v>0 for v in flow.values())
    return flow


def verify_literal_lift(t,r,W,rank_flow):
    h,m = t+2*r,t+r
    O = [x for x in range(1<<h) if x.bit_count()<m]
    I = [y for y in range(1<<h) if y.bit_count()>=m]
    degree = {}
    for x in O:
        for y in I:
            if (x&y).bit_count()<t:
                key=x.bit_count(),y.bit_count()
                degree[key]=degree.get(key,0)+1
    ro={x:F(0) for x in O}
    co={y:F(0) for y in I}
    for x in O:
        for y in I:
            if (x&y).bit_count()<t:
                key=x.bit_count(), y.bit_count()
                v=rank_flow[key]/degree[key]
                ro[x]+=v
                co[y]+=v
    for x in O:
        k=x.bit_count()
        assert ro[x]==F(W[k],comb(h,k))
    for y in I:
        k=y.bit_count()
        assert co[y]<=F(W[k],comb(h,k))


def verify_sharp_example(t,r,L,p,q):
    h,m=t+2*r,t+r
    full=(1<<L)-1
    fam=[]
    A=F(0); E=F(0); holes=F(0)
    for x,y in product(range(1<<h),range(1<<L)):
        k,l=x.bit_count(),y.bit_count()
        mass=p**k*(1-p)**(h-k)*q**l*(1-q)**(L-l)
        inside=k>=m
        ok=(inside and l>=1) or (k==m-1 and y==full)
        if ok:
            fam.append(x|(y<<h))
            A+=mass
            if not inside: E+=mass
        elif inside: holes+=mass
    assert all((u&v).bit_count()>=t for i,u in enumerate(fam) for v in fam[i:])
    M=sum(F(comb(h,k))*p**k*(1-p)**(h-k) for k in range(m,h+1))
    e=F(comb(h,m-1))*p**(m-1)*(1-p)**(h-m+1)*q**L
    assert E==e and holes==M*(1-q)**L
    assert M-A==holes-E

cases=qual=fullruns=lifts=ratios=counter=0
# A broad rational grid; every arithmetic result is exact.
for t in range(1,13):
    for r in range(0,13):
        h,m=t+2*r,t+r
        for d in (3,5,8,11,17,29):
            for a in range(1,d):
                W=rank_weights(t,r,a,d)
                assert sum(W)==d**h
                M=sum(W[m:])
                cases+=1
                rs=[F(W[m+s],W[m-1-s]) for s in range(r+1)]
                for s in range(r):
                    got=rs[s+1]/rs[s]
                    want=F(a*a*((r+1)**2-(s+1)**2),(d-a)**2*(m*m-(s+1)**2))
                    assert got==want
                    ratios+=1
                    if s:
                        assert rs[s+1]/rs[s]<=rs[s]/rs[s-1]
                if M*2<d**h:
                    counter+=1
                    continue
                qual+=1
                assert (a*2>=d if t==1 else a*(h+1)>d*m)
                pref=[sum(W[m:m+s+1])-sum(W[m-1-s:m]) for s in range(r+1)]
                assert min(pref)>=0
                use_full=t>=2 or a*2>d
                f=nested_transport(t,r,W,full=use_full)
                fullruns+=int(use_full)
                if h<=7 and d<=8:
                    verify_literal_lift(t,r,W,f)
                    lifts+=1

sharp=0
for t,r,L in [(1,0,3),(1,1,3),(2,0,3),(2,1,2),(2,1,3),(3,0,3),(3,1,3)]:
    for p,q in [(F(5,8),F(1,3)),(F(4,5),F(2,5))]:
        verify_sharp_example(t,r,L,p,q)
        sharp+=1

print(f"PASS: {cases} binomial grids, {ratios} ratio identities, {qual} half-tail cases,")
print(f"{fullruns} positive transports, {lifts} literal mask lifts, {counter} below-half cases, {sharp} sharp examples")
