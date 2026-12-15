#!/usr/bin/env python3
"""Exact SAT formulation of rank-d ternary line-good and mixed-good blockers.

A projective shift is selected iff we elect to impose its line constraint.
A blocker must meet the kernel of every possible functional nonzero on the
basis. With --mixed, lazy separation imposes every mixed rectangle for every
selected pair. A printed witness is checked from scratch, not by trusting
the SAT variables. UNSAT is a solver result, not a formal proof certificate.
"""
import argparse
import itertools as it
import time
from pysat.solvers import Solver

def run(d, kind, mixed, budget):
    points=list(it.product(range(3),repeat=d))
    ix={x:i+1 for i,x in enumerate(points)}
    dirs=[s for s in points if any(s) and next(v for v in s if v)==1]
    add=lambda x,s:tuple((a+b)%3 for a,b in zip(x,s))
    neg=lambda s:tuple((-a)%3 for a in s)
    axis=[tuple(int(i==j) for i in range(d)) for j in range(d)]
    var={s:len(points)+1+i for i,s in enumerate(dirs)}
    lines={s:[tuple(ix[tuple((a+k*b)%3 for a,b in zip(x,s))] for k in range(3))
              for x in points if x[next(j for j,v in enumerate(s) if v)]==0]
           for s in dirs}
    shift={s:{ix[x]:ix[add(x,s)] for x in points} for s in dirs}
    # Reversing either direction is a translation, so projective directions suffice.
    def rectangles(s,t):
        return sorted({tuple(sorted({i,shift[s][i],shift[t][i],
                       shift[t][shift[s][i]]})) for i in range(1,len(points)+1)})
    def proper(l,s):return sum(a*b for a,b in zip(l,s))%3!=0
    forms=[(1,)+l for l in it.product((1,2),repeat=d-1)]
    with Solver(name='cadical195') as sol:
        for s in dirs:
            for a,b,c in lines[s]:
                sol.add_clause([-var[s],a,b,c])
                sol.add_clause([-var[s],-a,-b,-c])
        for s in axis:sol.add_clause([var[s]])
        imposed=set()
        def impose(s,t):
            key=tuple(sorted((s,t)))
            if key in imposed:return
            imposed.add(key)
            gate=[-var[s],-var[t]]
            for q in rectangles(s,t):
                sol.add_clause(gate+list(q))
                sol.add_clause(gate+[-v for v in q])
        for s,t in it.combinations(axis,2):impose(s,t)
        for l in forms:
            sol.add_clause([var[s] for s in dirs if not proper(l,s)])
        # Every good coordinate plane is a permutation matrix, or a permutation
        # matrix plus one point, up to independent affine coordinate changes
        # and a global complement. Fix one of these two exhaustive cases.
        for a,b in it.product(range(3),repeat=2):
            z=(a,b)+(0,)*(d-2)
            v=(a==b) or (kind==1 and (a,b)==(0,1))
            sol.add_clause([ix[z] if v else -ix[z]])
        start=time.monotonic()
        for iteration in it.count(1):
            if budget:
                sol.conf_budget(budget)
                sat=sol.solve_limited()
            else:sat=sol.solve()
            print('rank',d,'plane',kind,'mixed',mixed,'iteration',iteration,
                  'variables',sol.nof_vars(),'clauses',sol.nof_clauses(),
                  'elapsed',round(time.monotonic()-start,2),'status',sat,flush=True)
            if sat is not True:
                print('FINAL',d,kind,mixed,'UNSAT' if sat is False else 'UNKNOWN',flush=True)
                return sat
            pos={v for v in sol.get_model() if v>0}
            f={i:i in pos for i in ix.values()}
            S=[s for s in dirs if var[s] in pos]
            assert all(s in S for s in axis)
            assert all(any(not proper(l,s) for s in S) for l in forms)
            assert all(len({f[i] for i in q})==2 for s in S for q in lines[s])
            assert all(len({f[i] for i in q})==2 for s,t in it.combinations(axis,2)
                       for q in rectangles(s,t))
            bad=[]
            if mixed:
                for s,t in it.combinations(S,2):
                    if any(len({f[i] for i in q})==1 for q in rectangles(s,t)):
                        bad.append((s,t))
            if bad:
                for s,t in bad:
                    assert tuple(sorted((s,t))) not in imposed
                    impose(s,t)
                continue
            print('WITNESS bits='+''.join(str(int(f[i])) for i in range(1,len(points)+1)))
            print('WITNESS shifts='+repr(S))
            print('FINAL',d,kind,mixed,'SAT',flush=True)
            return True

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--rank',type=int,required=True)
    p.add_argument('--plane',type=int,choices=(0,1),required=True)
    p.add_argument('--mixed',action='store_true')
    p.add_argument('--budget',type=int,default=2000000)
    a=p.parse_args()
    run(a.rank,a.plane,a.mixed,a.budget)
