"""Finite diagnostics of the Newton/divided-difference and leverage lemmas.

The complex monodromy step and the unbounded graph theorem are analytic,
not asserted to have been verified by this finite test.
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import prod
import random


def add(a,b):
    z=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    while len(z)>1 and z[-1]==0: z.pop()
    return z


def mul(a,b):
    z=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    while len(z)>1 and z[-1]==0: z.pop()
    return z


def scale(a,c): return mul(a,[F(c)])


def interp(xs,ys):
    p,b=[F(0)],[F(1)]
    for x,y in zip(xs,ys):
        ev=lambda p: sum(c*x**i for i,c in enumerate(p))
        p=add(p,scale(b,(y-ev(p))/ev(b)))
        b=mul(b,[-x,F(1)])
    return p


def elementary(xs,rows,k):
    ps=[None]+[interp(xs,[sum(xs[w]**j for w in row) for row in rows])
               for j in range(1,k+1)]
    if any(len(ps[j])>j+1 for j in range(1,k+1)): return None
    es=[[F(1)]]
    for j in range(1,k+1):
        v=[F(0)]
        for i in range(1,j+1): v=add(v,scale(mul(es[j-i],ps[i]),(-1)**(i-1)))
        es.append(scale(v,F(1,j)))
    return [scale(es[k-j],(-1)**(k-j)) for j in range(k+1)]


def ymul(a,b):
    z=[[F(0)] for _ in range(len(a)+len(b)-1)]
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]=add(z[i+j],mul(x,y))
    return z


def has_full_cycle(rows):
    n=len(rows)
    for order in permutations(range(1,n)):
        cyc=(0,)+order
        p={cyc[i]:cyc[(i+1)%n] for i in range(n)}
        if all({p[w] for w in rows[v]}==rows[p[v]] for v in range(n)):
            return True
    return False


def check(xs,rows):
    xs=list(map(F,xs)); n=len(xs); k=len(rows[0]); m=n-1-k
    comp=[set(range(n))-{v}-rows[v] for v in range(n)]
    assert len(set(xs))==n and all(len(row)==k for row in rows)
    if elementary(xs, rows if k<=m else comp, min(k,m)) is None: return False
    P,R=elementary(xs,rows,k),elementary(xs,comp,m)
    assert P is not None and R is not None
    H=ymul(ymul(P,R),[[F(0),F(-1)],[F(1)]])
    Q=[F(1)]
    for x in xs: Q=mul(Q,[-x,F(1)])
    expect=[add([Q[0]],scale(Q,-1))]+[[c] for c in Q[1:]]
    assert H==expect
    for j in range(n):
        assert len(interp(xs,[sum(xs[w]**j for w in row) for row in rows]))<=j+1
    assert has_full_cycle(rows)
    return True


def leverage(xs,s):
    n=len(xs); weights=[0]*n
    for inds in combinations(range(n),s+1):
        v=prod((xs[j]-xs[i])**2 for i,j in combinations(inds,2))
        for i in inds: weights[i]+=v
    assert weights[0]>weights[1]


def main():
    tested=accepted=0
    for n in range(1,7):
        edges=list(combinations(range(n),2))
        labels=[list(range(n)),[i*i for i in range(n)],
                [2**i for i in range(n)]]
        for bits in range(1<<len(edges)):
            rows=[set() for _ in range(n)]
            for i,(v,w) in enumerate(edges):
                if bits>>i&1: rows[v].add(w); rows[w].add(v)
            if len(set(map(len,rows)))!=1: continue
            for xs in labels:
                tested+=1; accepted+=check(xs,rows)
    # Genuine degree-two example, not merely complete/empty/matching.
    rows=[{(i-1)%6,(i+1)%6} for i in range(6)]
    assert check([2,7,5,-2,-7,-5],rows)
    rng=random.Random(27); lv=0
    for n in range(3,12):
        for _ in range(20):
            xs=sorted(rng.sample(range(-100,101),n))
            for s in range(1,n-1): leverage(xs,s); lv+=1
    print(f"PASS: {tested} graph/label cases, {accepted} scalar-flag cases, C6, {lv} leverage inequalities")


if __name__=='__main__': main()
