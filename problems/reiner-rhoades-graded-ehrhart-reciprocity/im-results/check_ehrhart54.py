#!/usr/bin/env python3
"""Independent literal lattice/evaluation checks, not proof by finite sampling.

Uses integer arithmetic mod a prime for evaluation ranks, exact sympy rational
function identities, and brute lattice points to check both triangles' erosion
geometry. The analytic proofs in the reviews establish the all-order results.
"""
from itertools import product
import numpy as np
import sympy as sp


def points(m, inside, a, b, p, k, H):
    # vertices (0,0),(a,p),(-b,k). No column formula used here.
    out = []
    for x in range(-b*m, a*m+1):
        for y in range(max(p,k)*m+1):
            v = (b*y+k*x, a*y-p*x, H*m-(2*y-x))
            if min(v) >= int(inside):
                out.append((x,y))
    return out


def width(h, inside, big):
    if big:
        l = 3*(h//7) + (h%7 >= (1 if inside else 3)) + (h%7 >= (4 if inside else 6))
        return l+h//15+1
    return 6*(h//13)+(h%13+2*inside)//3+1


def erosion(h, inside, big):
    A,B,K = (8,3,2) if big else (7,5,4)
    W = 52 if big else 6
    # A bounded search contains all columns (and is independent of width formula).
    out = {}
    for x in range(-max(h,0)-2,max(h,0)+3):
        lo = A*x if x >= 0 else (-K*x+(0 if inside else B-1))//B
        hi = (h+x)//2
        if lo <= hi:
            out[x] = tuple(range(lo,hi+1))
    if h < 0: assert not out
    else:
        assert len(out) == width(h,inside,big)
        assert list(out) == list(range(min(out),max(out)+1))
    return out


def check_pair(m,s,inside,big):
    H,W = (105,52) if big else (13,6)
    d=W*m-s
    a=erosion(H*m-3*inside-2*s,inside,big)
    l,r=min(a),max(a)
    assert r-l==d and d>=2 and len(a[l])==len(a[l+1])==len(a[r])==1
    assert a[l]==a[l+1] and a[l]!=a[r]


def predicted(m,inside,big):
    D=(52 if big else 6)*m
    if big:
        ac=lambda r: 0 if r<0 else 1 if r==0 else 12 if r==1 else 52*r-56
        ai=lambda r: 0 if r<2 else 1 if r==2 else 16 if r==3 else 52*r-152
        correction=16 if m==1 else 52*m-48
    else:
        ac=lambda r: 0 if r<0 else 1 if r==0 else 2 if r==1 else 6*r-7
        ai=lambda r: 0 if r<2 else 1 if r==2 else 3 if r==3 else 6*r-17
        correction=3 if m==1 else 6*m-5
    if inside and m==0: return []
    v=list(range(1,D+1))
    if inside: v[-1]=correction
    for k in range(m//2+1): v.append((ai if inside else ac)(m-2*k))
    while v and v[-1]==0: v.pop()
    return v


def evaluation_hilbert(S, p=1000003):
    # Direct polynomial evaluation, independent of Laurent jets/erosion.
    # All int64 products are below 2^63 for this prime.
    n=len(S)
    if not n:return []
    x=np.array([i%p for i,j in S],dtype=np.int64)
    y=np.array([j%p for i,j in S],dtype=np.int64)
    xp=[np.ones(n,dtype=np.int64)]; yp=[xp[0].copy()]
    basis=[]; piv=[]; answer=[]; d=0
    while len(basis)<n:
        before=len(basis)
        if d:xp.append(xp[-1]*x%p);yp.append(yp[-1]*y%p)
        for i in range(d+1):
            v=xp[i]*yp[d-i]%p
            for u,j in zip(basis,piv):
                a=int(v[j])
                if a:v=(v-a*u)%p
            nz=np.flatnonzero(v)
            if len(nz):
                j=int(nz[0]); v=v*pow(int(v[j]),-1,p)%p
                basis.append(v);piv.append(j)
        answer.append(len(basis)-before);d+=1
        assert d <= n
    return answer


def symbolic(big):
    t,q,z,w=sp.symbols('t q z w')
    W=52 if big else 6
    C=1+10*z+25*z*z+16*z**3 if big else 1+2*z*z+3*z**3
    I=z*z*(1+z)**2*(1+12*z) if big else z*z*(1+z)*(1+2*z*z)
    # Independent formula: finite sum of (d+1)q^d, d < Wm.
    L=(1/(1-t)-1/(1-z)-W*(1-q)*z/(1-z)**2)/(1-q)**2
    sub={z:t*q**W,w:t*t*q**(2*W+1)}
    corr=(48*z/(1-z)-12*z if big else 5*z/(1-z)-2*z)/q
    E=L+C/((1-z)**2*(1-w)); J=L-corr+I/((1-z)**2*(1-w))
    E=sp.cancel(E.subs(sub)); J=sp.cancel(J.subs(sub))
    # Factoring in z,q is much faster than expanding powers of q^52.
    linv=L.subs({t:1/t,z:1/z,q:1/q},simultaneous=True)
    assert sp.cancel(q*q*L+linv-W*q*z/(1-z)**2)==0
    inv=C.subs(z,1/z)/((1-1/z)**2*(1-1/w))
    defect=W*q*z/(1-z)**2-q*q*corr+q*q*I/((1-z)**2*(1-w))+inv
    assert sp.cancel((defect-(q-1)*w/(1-w)).subs(w,q*z*z))==0
    if not big:
        D=(1-t)*(1-t*q**6)*(1-t*t*q**13)
        Nc=sp.Poly(sp.cancel(D*E),t,q); Ni=sp.Poly(sp.cancel(D*J),t,q)
        assert Nc.eval({t:1,q:1})==78 and Ni.eval({t:1,q:1})==78
        top=max(d-6*m for (m,d),v in Ni.terms())
        assert top==0 and dict((k,v) for k,v in Ni.terms() if k[1]-6*k[0]==top)=={(2,12):1,(3,18):-1}
        print('small numerator total coefficients:',Nc.eval({t:1,q:1}),Ni.eval({t:1,q:1}))


def main():
    for big in (False,True):
        H,W=(105,52) if big else (13,6)
        dc=[width(-2*s,False,big)+s for s in range(H)]
        di=[width(-3-2*s,True,big)+s for s in range(H)]
        assert min(dc+di)==-1 and max(dc+di)==1
        assert [s for s,x in enumerate(dc) if x==-1]==([1,8] if big else [1])
        assert [s for s,x in enumerate(di) if x==1]==([96,103] if big else [11])
        for h,ins in product(range(-10,3*H+1),(False,True)):
            erosion(h,ins,big)
        cases=0
        for m in range(1,21):
            for s in ([0,7] if big else [0]): check_pair(m,s,False,big);cases+=1
            for s in ([96,103] if big else [11]):
                if m >= (2 if big and s==96 else 3):check_pair(m,s,True,big);cases+=1
        abc=(7,45,56,30,105) if big else (1,5,7,4,13)
        max_m=2 if big else 6
        for m,ins in product(range(max_m+1),(False,True)):
            S=points(m,ins,*abc)
            expected=((2730*m*m +(-48 if ins else 48)*m+2) if big else (39*m*m+(-5 if ins else 5)*m+2))//2
            if ins and m==0:expected=0
            assert len(S)==expected==sum(predicted(m,ins,big)),(big,m,ins,len(S),expected)
            if not big:
                got=evaluation_hilbert(S)
                assert got==predicted(m,ins,big),(m,ins,got,predicted(m,ins,big))
        symbolic(big)
        print('big' if big else 'small', 'residues',2*H,'critical singleton checks',cases,'symbolic reciprocity PASS')
    print('14 literal evaluation-rank profiles over F_1000003 match the small triangle (including empty m=0 interior).')

if __name__=='__main__':main()
