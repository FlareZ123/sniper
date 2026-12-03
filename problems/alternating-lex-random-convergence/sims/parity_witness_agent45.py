#!/usr/bin/env python3
"""Exact small-matrix checks of parity-sensitive upper bound and inversion witness.

Run beside prefix_peeling_agent45.py (the earlier exact diagnostic). The random
sample is reproducibly seeded. The checked implications are deterministic;
no probability or asymptotic claim is inferred from this computation.
"""
from itertools import product
import random
from collections import Counter
from prefix_peeling_agent45 import transpose,row_sort,time_to_sort,restrict,lockable


def trace_column_first(a):
    m,n=len(a),len(a[0])
    ro=list(range(m)); co=list(range(n))
    for t in range(1,2*min(m,n)+3):
        if t%2:
            old=co[:]
            co.sort(key=lambda j:tuple(a[i][j] for i in ro))
            ordered=all(tuple(a[i][j] for j in co)<=tuple(a[h][j] for j in co)
                        for i,h in zip(ro,ro[1:]))
            if ordered:return t,None,None
        else:
            old=ro[:]
            ro.sort(key=lambda i:tuple(a[i][j] for j in co))
            ordered=all(tuple(a[i][j] for i in ro)<=tuple(a[i][h] for i in ro)
                        for j,h in zip(co,co[1:]))
            if ordered:return t,old,ro
    raise AssertionError('termination failed')


def upper_potential(t):return t-(t%2==0)


def lower_potential(t):return t+(t%2==0)


def verify(a,counts):
    m,n=len(a),len(a[0]); t=time_to_sort(a); s0=row_sort(a)
    for k in range(n):
        s=lockable(s0,k)
        if s is None:continue
        b=restrict(s0,s,range(k,n)); bt=transpose(b)
        for r in range(1,len(b)):
            ordc=sorted(range(len(bt)),key=lambda j:bt[j][:r])
            u0=lockable(tuple(bt[j] for j in ordc),r)
            if u0 is None:continue
            u=sorted(ordc[j] for j in u0)
            c=restrict(b,range(r,len(b)),u)
            for p in range(len(u)):
                if u[:p]!=list(range(p)):continue
                v=lockable(c,p)
                if v is None:continue
                core=restrict(c,v,range(p,len(u)))
                tc,old,new=trace_column_first(core)
                counts['nested']+=1
                assert tc==time_to_sort(core,False)
                outside=[i for i in range(len(s),m)]
                keys=[s0[i][:k]+tuple(s0[i][k+j] for j in u[p:]) for i in outside]
                if len(keys)==len(set(keys)):
                    counts['A']+=1
                    assert upper_potential(t)<=upper_potential(tc)+2,(a,k,r,p,t,tc)
                if tc%2==0:
                    counts['even_child']+=1
                    assert old!=new
                    outside_u=[j for j in range(len(bt)) if j not in u]
                    groups={}
                    for j in outside_u:
                        groups.setdefault(bt[j][:r],[]).append(j)
                    witness=False
                    for js in groups.values():
                        for q,j in enumerate(js):
                            for h in js[q+1:]:
                                prev_j=tuple(b[r+v[z]][j] for z in old)
                                prev_h=tuple(b[r+v[z]][h] for z in old)
                                next_j=tuple(b[r+v[z]][j] for z in new)
                                next_h=tuple(b[r+v[z]][h] for z in new)
                                if (prev_j<prev_h and next_j>next_h) or (prev_j>prev_h and next_j<next_h):
                                    witness=True
                                    break
                            if witness:break
                        if witness:break
                    if witness:
                        counts['even_witness']+=1
                        assert t>=tc+2,(a,k,r,p,t,tc)
                        assert lower_potential(t)>=lower_potential(tc)+2
                elif t>=2:
                    counts['odd_lower']+=1
                    assert lower_potential(t)>=lower_potential(tc)+2,(a,k,r,p,t,tc)


def main():
    counts=Counter()
    for m,n in [(1,1),(2,2),(3,3),(3,4),(4,3),(4,4)]:
        for x in product((0,1),repeat=m*n):
            a=tuple(tuple(x[i*n:(i+1)*n]) for i in range(m))
            verify(a,counts)
    print('exhaustive small matrices:',dict(sorted(counts.items())),flush=True)
    rng=random.Random(451204)
    for j in range(1000):
        m,n=rng.randint(8,24),rng.randint(12,40)
        a=tuple(tuple(rng.randrange(2) for _ in range(n)) for _ in range(m))
        verify(a,counts)
    print('including 1000 seeded rectangles:',dict(sorted(counts.items())),flush=True)
    assert all(counts[k]>0 for k in ['nested','A','even_child','even_witness','odd_lower'])
    print('PASS parity upper, even inversion witness, odd lower',flush=True)

if __name__=='__main__':main()
