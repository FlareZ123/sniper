#!/usr/bin/env python3
"""Exact local Hessian certificates and weighted-median/interval sweep diagnostics."""
from fractions import Fraction as F
from itertools import product
import random
import sympy as sp


def certify(kind, K, L, contacts, expected_grad, expected_D, expected_mu, expected_R, expected_det):
    k,l,t=sp.symbols('k l t',real=True)
    K,L=map(sp.Rational,(K,L))
    p,q,r,s=map(sp.Rational,contacts)
    points=[(p,K*(1-p)),(-q,K*(1-q)),(r,-L*(1-r)),(-s,-L*(1-s))]
    # Each designated point lies strictly in its own side interior and strictly
    # below the other three linear support bounds.
    forms=[lambda x,y:y+K*x,lambda x,y:y-K*x,lambda x,y:-y+L*x,lambda x,y:-y-L*x]
    for i,form in enumerate(forms):
        vals=[form(*P) for P in points]
        assert vals[i]==(K if i<2 else L) and all(vals[i]>v for j,v in enumerate(vals) if i!=j)
    uv=[]
    for i,(x,y) in enumerate(points):
        X=x*sp.cos(t)+y*sp.sin(t);Y=-x*sp.sin(t)+y*sp.cos(t)
        uv.append([Y+k*X,Y-k*X,-Y+l*X,-Y-l*X][i])
    up,um,vp,vm=uv
    H=(up+um+vp+vm)/2;D=l*(up-um)-k*(vp-vm)
    S=k+l;T=sp.sqrt(1+k*k)+sp.sqrt(1+l*l)
    f=H**2/S if kind=='area' else 2*H*T/S
    vv=[k,l,t];base={k:K,l:L,t:0}
    at=lambda z:sp.simplify(z.subs(base))
    g=at(sp.Matrix([sp.diff(f,v) for v in vv]));d=at(sp.Matrix([sp.diff(D,v) for v in vv]))
    mu=sp.Rational(expected_mu)
    assert g==sp.Matrix(expected_grad) and d==sp.Matrix(expected_D) and g==mu*d
    assert at(D)==0 and at(H)==K+L and d!=sp.zeros(3,1)
    M=sp.Matrix.hstack(*d.T.nullspace())
    R=at(M.T*sp.hessian(f-mu*D,vv)*M)
    assert R==sp.Matrix(expected_R) and R[0,0]>0 and R.det()==sp.Rational(expected_det)>0
    penalty=1/max(K,L) if kind=='area' else at(T)/(max(K,L)*(K+L))
    assert abs(mu)<penalty
    print(kind,'exact gradient, tangent Hessian and strict kink PASS',R.det())


def median_test(rng):
    pts=[(F(rng.randint(-9,9),rng.randint(1,9)),F(rng.randint(-9,9),rng.randint(1,9))) for _ in range(12)]
    k,l=[F(rng.randint(0,20),rng.randint(1,15)) for _ in range(2)]
    if max(k,l)==0:return
    u,v=max(y+k*x for x,y in pts),max(y-k*x for x,y in pts)
    w,z=max(-y+l*x for x,y in pts),max(-y-l*x for x,y in pts)
    H=(u+v+w+z)/2+abs(l*(u-v)-k*(w-z))/(2*max(k,l))
    c=(u-v)/(2*k) if k>=l else (w-z)/(2*l)
    val=lambda c:max(y+k*abs(x-c) for x,y in pts)+max(-y+l*abs(x-c) for x,y in pts)
    assert val(c)==H
    candidates=[c]+([(u-v)/(2*k)] if k else [])+([(w-z)/(2*l)] if l else [])
    assert min(map(val,candidates))==H
    assert all(val(c+F(i,3))>=H for i in range(-10,11))


def sweep(intervals_a,intervals_b):
    """Closed interval intersection pairs by start-before-end sweep."""
    ev=[]
    for fam,intervals in enumerate([intervals_a,intervals_b]):
        for i,(lo,hi) in enumerate(intervals):ev.extend([(lo,0,fam,i),(hi,1,fam,i)])
    active=[set(),set()];out=set()
    for x,is_end,fam,i in sorted(ev):
        if is_end:active[fam].remove(i)
        else:
            out.update((i,j) if fam==0 else (j,i) for j in active[1-fam])
            active[fam].add(i)
    return out


def main():
    R=sp.Rational
    certify('area',F(1,2),1,[F(1,2),F(1,2),F(31,56),F(11,24)],
            [0,R(1,84),R(4,21)],[0,R(-1,21),R(-16,21)],R(-1,4),
            [[R(1,3),R(-29,6)],[R(-29,6),R(244,3)]],R(15,4))
    certify('perimeter',F(3,4),F(5,12),[F(7,10),F(7,10),F(21,26),F(21,26)],
            [0,0,0],[0,0,R(-77,48)],0,
            [[R(308,125),R(84,65)],[R(84,65),R(5796,2197)]],R(1326528,274625))
    rng=random.Random(518410)
    for _ in range(1000):median_test(rng)
    for _ in range(300):
        a,b=[[tuple(sorted([rng.randrange(-9,10),rng.randrange(-9,10)])) for j in range(30)] for i in range(2)]
        assert sweep(a,b)=={(i,j) for i,j in product(range(len(a)),range(len(b))) if max(a[i][0],b[j][0])<=min(a[i][1],b[j][1])}
    print('PASS 1000 weighted-median trials, 300 closed interval sweeps')


if __name__=='__main__':main()
