"""Exact primal/dual checks for arbitrary four alternating radices."""
from fractions import Fraction as F
from math import lcm
import argparse
from collections import defaultdict
from itertools import product


def dot(x, y):
    return sum(a*b for a,b in zip(x,y))


def columns(A, B):
    """For a fillable shift i of A, return b^2 * P0(M_i/b)."""
    a,b=len(A),len(B)
    cells={u+v:(r,s) for r,u in enumerate(A) for s,v in enumerate(B)}
    assert len(cells)==a*b and set(cells)==set(range(a*b))
    for i in sorted(set(range(min(A),max(A)+1))-set(A)):
        hit=[cells[i+v] for v in B]
        assert len({s for r,s in hit})==b
        rc=[0]*a
        for r,s in hit: rc[r]+=1
        hit=set(hit)
        yield i, [b*((r,s) in hit)-rc[r] for r in range(a) for s in range(b)]


def check(A,B,weights,expected):
    M=dict(columns(A,B)); b=len(B)
    assert set(weights)<=set(M) and all(v>=0 for v in weights.values())
    assert sum(weights.values())==1
    den=lcm(*(p.denominator for p in weights.values()))
    agg=[0]*(len(A)*b)
    for i,p in weights.items():
        k=int(p*den)
        for j,v in enumerate(M[i]): agg[j]+=k*v
    assert F(dot(agg,agg),den**2*b**4)==expected
    for i,v in M.items():
        g=F(dot(agg,v),den*b**4)
        assert g>=expected, (A,B,i,g,expected)
        if weights.get(i,0)>0: assert g==expected
    return len(M)


def case(a,b,c,d):
    A=[a*b*r+u for r in range(c) for u in range(a)]
    B=[a*b*c*h+a*t for h in range(d) for t in range(b)]
    U=defaultdict(F)
    for r,u,s in product(range(c-1),range(a),(1,b-1)):
        U[a*b*r+a*s+u]+=F(3*(r+1)*(c-1-r),a*c*(c*c-1))
    mu=F(6,a*d*b*b*c*(c*c-1))
    if c<=b:
        lam=F(b*c,2)/(c-1+F(1,b)); beta=F(0)
    else:
        s=F(1,a*(c-1))
        lam=c*(b-s)/(2*(c-1+F(1,b)-s))
        beta=(F(c,2)-lam)/(a*(c-1))
    E=F(b-2,2*a)+beta+b*lam
    gamma=defaultdict(F)
    for t,r in product(range(1,b-1),(1,c-1)):
        gamma[r,t,0]+=F(1,2*a)
    gamma[c-1,0,0]+=beta
    gamma[1,b-1,0]+=beta
    gamma[0,b-1,1]+=lam
    gamma[c-1,b-1,a-1]+=lam
    plus=defaultdict(F); minus=defaultdict(F); local=defaultdict(F)
    for (r,t,u),v in gamma.items():
        if u:
            assert t==b-1
            for k in range(b-1):
                theta=(r+F(b-1-k,b))/c
                plus[k,u]+=v*theta
                minus[k,u]+=v*(1-theta)
    for t,u in product(range(b-1),(1,a-1)):
        local[t,u]+=F((t+1)*(b-1-t),2*c)
    T=lambda h: (h+1)*(d-1-h)
    w=defaultdict(F)
    for h in range(d-1):
        for (r,t,u),v in gamma.items():
            w[a*b*c*h+a*b*r+a*t+u]+=T(h)*v
    for h in range(d):
        for (t,u),v in local.items():
            w[a*b*c*h+a*t+u]+=v
        for t,u in plus.keys()|minus.keys():
            w[a*b*c*h+a*t+u]+=T(h)*minus[t,u]+T(h-1)*plus[t,u]
    W=F(d*b*(b*b-1),6*c)+F(d*(d*d-1),3)*E
    assert sum(w.values())==W,(a,b,c,d,sum(w.values()),W)
    V={i:v/W for i,v in w.items() if v}
    mv=1/(a*a*c*c*W)
    n=max(max(A),max(B))
    L2=4*(a*b*c*d)**2*mu*mv
    assert L2==F(144,a*(c*c-1)*(b*(b*b-1)+2*c*(d*d-1)*E))
    assert n**3*L2>F(1024,3)
    return check(A,B,U,mu)+check(B,A,V,mv)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    for ch,k in zip('abcd',(4,4,5,5)):
        parser.add_argument('--'+ch+'max',type=int,default=k)
    args=parser.parse_args()
    tests=0; shifts=0
    for a,b,c,d in product(*(range(2,getattr(args,ch+'max')+1) for ch in 'abcd')):
        shifts+=case(a,b,c,d);tests+=1
    print(f'PASS {tests} four-block pairs, {shifts} exact shift dual inequalities')
