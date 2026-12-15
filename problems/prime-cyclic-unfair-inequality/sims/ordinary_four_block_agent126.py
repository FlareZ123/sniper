"""Exact primal/dual checks for two binary lower blocks, arbitrary upper radices."""
from fractions import Fraction as F
from math import lcm
import argparse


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


def case(c,d):
    A=[4*r+u for r in range(c) for u in range(2)]
    B=[4*c*h+2*t for h in range(d) for t in range(2)]
    U={4*r+2+u:F(3*(r+1)*(c-1-r),c*(c*c-1))
       for r in range(c-1) for u in range(2)}
    mu=F(3,4*d*c*(c*c-1))
    q=F(64,3) if c==2 else F(c*c*(8*c-10),2*c-3)
    z=F(0) if c==2 else F(c*c*(2*c-5),2*c-3)
    T=lambda h: (h+1)*(d-1-h)
    w={4*c*h+1:4*c+q*(T(h-1)+T(h)) for h in range(d)}
    for h in range(d-1):
        for k in (3,4*c-1): w[4*c*h+k]=q*T(h)
        if c>=3:
            for k in (6,4*(c-1)): w[4*c*h+k]=z*T(h)
    W=4*c*d+(4*q+2*z)*F(d*(d*d-1),6)
    assert sum(w.values())==W
    V={i:v/W for i,v in w.items()}
    mv=1/W
    n=max(max(A),max(B))
    L2=64*c*c*d*d*mu*mv
    assert L2==F(48*c*d,(c*c-1)*W)
    assert n**3*L2>F(1024,3)
    return check(A,B,U,mu)+check(B,A,V,mv)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--cmax',type=int,default=10)
    parser.add_argument('--dmax',type=int,default=8)
    args=parser.parse_args()
    tests=0; shifts=0
    for c in range(2,args.cmax+1):
        for d in range(2,args.dmax+1):
            shifts+=case(c,d); tests+=1
    print(f'PASS {tests} four-block pairs, {shifts} exact shift dual inequalities')
