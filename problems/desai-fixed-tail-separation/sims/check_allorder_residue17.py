#!/usr/bin/env python3
"""Exact coefficient diagnostics for the weighted all-order lifting theorem.
No external libraries or floating-point arithmetic are needed for checks.
"""
from fractions import Fraction as F
from math import factorial, prod
from functools import lru_cache
from random import Random
from check_general_residue17 import Gates


def constants(J):
    H=2*J+6; Q=6*H**3; X=64*Q**2; U=X**J
    A=8*factorial(H)*2**H
    T=factorial(J+3)*6**(J+3)
    E=2*A*(4*X)**(J+1)+2*T
    B=7*(10**20*H**8+100*H**2*(E+U+H)*factorial(J))
    return H,Q,X,U,A,T,E,B


def conv(a,b,n):
    c=[F(0)]*(min(n,len(a)+len(b)-2)+1)
    for i,x in enumerate(a[:n+1]):
        if x:
            for j,y in enumerate(b[:n+1-i]):
                if y:c[i+j]+=x*y
    return c


@lru_cache(None)
def weight(h,k):
    # W_h / (h! z^h) = (1-2hz) prod_(0<=i<h) (1-iz)^(-1)
    c=[1]+[0]*k
    for i in range(1,h):
        for j in range(1,k+1):c[j]+=i*c[j-1]
    return tuple(c[j]-(2*h*c[j-1] if j else 0) for j in range(k+1))


def coefficients(params,J):
    """All coefficients of the full signed factorial-weight expansion to J.
    Counts are a_l/z+b_l. Enumerate multiplicities by minimum weighted order,
    including arbitrary multi-selection terms (not the singleton recurrence).
    """
    items=sorted((l,F(a),F(b)) for l,(a,b) in params.items() if a or b)
    out=[F(0)]*(J+1)
    def rec(i,h,v,sign,poly):
        t=h-v
        if i==len(items):
            c=conv(poly,weight(h,J-t),J-t)
            mul=sign*factorial(h)
            for k,x in enumerate(c):out[t+k]+=mul*x
            return
        l,a,b=items[i]
        pp=poly
        # All choices have t<=J. Constant slope zero is allowed.
        for n in range((J-t)//(l-1)+1):
            if n:
                pp=conv(pp,[a/F(n),(b-n+1)/F(n)],J-t-n*(l-1))
                if not any(pp):break
            rec(i+1,h+n*l,v+n,sign*((-1)**((l+1)*n)),pp)
    rec(0,0,0,1,[F(1)])
    return out


def profiles(d,tail,a,b,j):
    C=sum(tail);common={l:(F(0),F(tail.count(l))) for l in set(tail)}
    alpha={**common,d-1:(F(0),F(1)),d:(F(1,d),F(1-C-d,d))}
    beta=dict(common)
    for k in range(d+1,j+1):
        beta[k]=(a[k],b.get(k,F(0)))
    return alpha,beta


def K_full(d,tail,a,b,j):
    p,q=profiles(d,tail,a,b,j)
    f,g=coefficients(p,j),coefficients(q,j)
    assert all(f[k]==g[k] for k in range(j))
    return (f[j]-g[j])/(((-1)**(j+1))*factorial(j))


def tests():
    rng=Random(17041207);checks=pairchecks=0
    for _ in range(120):
        d=rng.randrange(5,13);J=rng.randrange(d+1,min(22,d+9)+1)
        H,Q,X,U,A,T,E,B=constants(J)
        C=rng.randrange(d-2);tail=[]
        while C>=2:
            l=rng.randrange(2,C+1);tail.append(l);C-=l
        C=sum(tail);a={d+1:F(C+2,d*(d+1))};b={}
        S=Gates(d,tail,min(J-d,d-3))
        sa=[None,S.a1];sb=[None]
        for j in range(d+1,J+1):
            D=prod(range(d,j+1));K=K_full(d,tail,a,b,j)
            assert (D*K).denominator==1 and abs(K)<=F(X**(j-1),8)
            R=1-sum(l*sl for l,sl in a.items());assert R>=0 and (D*R).denominator==1
            if j-d<=S.m:
                assert K==S.K(j-d,sa,sb)
            else:pairchecks+=1
            n=rng.randrange(int(D*R)+1);b[j]=K+F(n,D);a[j+1]=F(n,D*(j+1))
            assert abs(b[j])<=X**(j-1)
            if j-d<=S.m:sb.append(b[j]);sa.append(a[j+1])
            checks+=1
        # All previous exact coefficients must cancel, including the last gate.
        p,q=profiles(d,tail,a,b,J+1);p1,q1=coefficients(p,J),coefficients(q,J)
        assert p1==q1
    # Stress the coefficient bound with arbitrary large offsets, not just paths.
    for _ in range(80):
        j=rng.randrange(5,15);H,Q,X,*_=constants(j)
        p={l:(F(rng.randrange(5),5),rng.choice((-1,1))*X**(l-1)) for l in range(2,j) if rng.randrange(3)==0}
        q={l:(F(rng.randrange(5),5),rng.choice((-1,1))*X**(l-1)) for l in range(2,j) if rng.randrange(3)==0}
        p[j]=(F(rng.randrange(5),5),F(0));q[j]=(F(rng.randrange(5),5),F(0))
        v=(coefficients(p,j)[j]-coefficients(q,j)[j])/factorial(j)
        assert abs(v)<=F(X**(j-1),8)
    print('PASS',checks,'exact all-order gates, including',pairchecks,'beyond singleton regime; 80 adversarial offset cases')
    for J in (10,30,50,100):
        H,Q,X,U,A,T,E,B=constants(J)
        print('J',J,'new cutoff decimal digits',len(str(B)))

if __name__=='__main__':tests()
