#!/usr/bin/env python3
"""Exact bounded regressions for the a=c=1 five-matrix classification.
The unbounded result uses the proved interlacing and 2-isogeny descent;
this script does not purport to certify the Mordell-Weil theorem.
"""
from math import isqrt


def square(n):
    return n >= 0 and isqrt(n)**2 == n


def det3(a):
    (a0,b,c),(d,e,f),(g,h,i)=a
    return a0*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)


def char_at(a,t):
    return det3([[int(i==j)*t-a[i][j] for j in range(3)] for i in range(3)])


def weighted(k,d,ell):
    return (1,-(k+d+1),-ell*(ell+2)*k,ell*ell*k*d)


def evaluate(p,t):
    v=0
    for c in p:
        v=v*t+c
    return v


def integer_split_weighted(k,d,ell):
    # Rank-one interlacing bounds the unique negative root by |ell|sqrt(k).
    _,a,b,c=weighted(k,d,ell)
    for s in range(1,isqrt(ell*ell*k)+1):
        if evaluate((1,a,b,c),-s):
            continue
        # Synthetic division by t+s gives t^2+(a-s)t+b-s(a-s).
        q1=a-s
        q0=b-s*q1
        disc=q1*q1-4*q0
        if square(disc) and (isqrt(disc)-q1)%2==0:
            return True
    return False


def pell_members(n):
    x,y=5,9
    for _ in range(n):
        assert y*y-3*x*x==6
        k=x*(2*x+y)+1
        d=(x*(x+y)-4)//2
        r=(5*x*x+3*x*y+4)//2
        s,q=x+1,x-1
        assert (r+q-s,s*q+ (s-q)*r,s*q*r)==(k+d+1,3*k,k*d)
        assert all(evaluate(weighted(k,d,1),t)==0 for t in (-s,q,r))
        assert (3*x+y)**2==6*k and not square(k)
        assert not square(d*d+16*k) and d!=k
        if x==5:
            assert (d+18)**2<d*d+16*k<(d+20)**2
        else:
            assert (d+20)**2<d*d+16*k<(d+22)**2
        yield k,d
        x,y=2*x+y,3*x+2*y


def main():
    # Independent determinant of 3x3 equitable quotient, not interpolation.
    checked=0
    for k in range(2,26):
        for d in range(1,26):
            for ell in (-2,-1,1):
                mat=[[k,1+ell,d],[(1+ell)*k,1,d],[k,1,d]]
                for t in (-1,0,1,2):
                    assert char_at(mat,t)==evaluate(weighted(k,d,ell),t)
                checked+=1
            dq=[[k+1,2,d],[2*k,k+1,d],[k,1,d]]
            for t in (-1,0,1,2):
                assert char_at(dq,t)==evaluate((1,-(2*k+d+2),(k-1)**2+(k+1)*d,0),t)
    # 2-isogeny local obstruction: all primitive residue pairs modulo 16.
    sq={z*z%16 for z in range(16)}
    assert all((-u**4+12*u*u*v*v-4*v**4)%16 not in sq
               for u in range(16) for v in range(16) if (u|v)&1)
    # Torsion reduction point counts on E: y^2=x^3+12x^2+4x.
    assert [1+sum((y*y-x*(x*x+12*x+4))%p==0
                  for x in range(p) for y in range(p)) for p in (3,5)]==[4,4]
    pell=set(pell_members(12))
    hits={ell:[] for ell in (-2,-1,1)}
    for k in range(2,181):
        for d in range(1,101):
            expected={-2:k==d and square(8*k+1),-1:False,1:(k,d) in pell}
            for ell in expected:
                got=integer_split_weighted(k,d,ell)
                assert got==expected[ell],(k,d,ell,got,expected[ell])
                if got: hits[ell].append((k,d))
            # Exact factor pair criterion (integer splitting iff discriminant square).
            assert square(d*d+16*k)==any(4*k%u==0 and 4*k//u-u==d
                                          for u in range(1,isqrt(4*k)+1))
    print('PASS: weighted determinant checks',checked,'DQ determinants',600)
    print('PASS: primitive mod-16 obstruction; E(F3)=E(F5)=4; 12 Pell members')
    print('PASS: 17900 pairs, exact A/S/D splitting and DQ divisor condition')
    print('Integral weighted hits:',hits)

if __name__=='__main__':
    main()
