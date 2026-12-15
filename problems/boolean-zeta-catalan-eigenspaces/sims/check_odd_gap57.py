#!/usr/bin/env python3
"""Independent exact regression for the both-reversal theorem.
Finite checks are diagnostics; the universal proof is the accompanying review.
Uses only the Python standard library, no floating point."""
from fractions import Fraction as Q
from math import comb, factorial as f
from argparse import ArgumentParser


def moments(n):
    s=[Q((-1)**j, 4**j*f(2*j+1)) for j in range(n+1)]
    c=[Q((-1)**j, 4**j*f(2*j)) for j in range(n+1)]
    t=[]
    for i in range(n+1):
        t.append(s[i]-sum(c[j]*t[i-j] for j in range(1,i+1)))
    return t


def literal(m,i,j):
    return (comb(j,i) if i<=j else 0)+(comb(m-j,i-j) if i>=j else 0)


def sector(m,eps,parity):
    d=(m+1)//2
    ex=[2*i+parity for i in range(d)]
    return [[Q(literal(m,i,j)+eps*literal(m,i,m-j)) for j in ex] for i in ex],ex


def inertia(A):
    A=[row[:] for row in A]
    p=q=z=0
    assert all(A[i][j]==A[j][i] for i in range(len(A)) for j in range(len(A)))
    while A:
        d=len(A)
        piv=next((i for i in range(d) if A[i][i]),None)
        if piv is None:
            pair=next(((i,j) for i in range(d) for j in range(i+1,d) if A[i][j]),None)
            if pair is None:
                z+=d
                break
            i,j=pair
            for k in range(d): A[i][k]+=A[j][k]
            for k in range(d): A[k][i]+=A[k][j]
            piv=i
        A[0],A[piv]=A[piv],A[0]
        for row in A: row[0],row[piv]=row[piv],row[0]
        x=A[0][0]
        p+=x>0; q+=x<0
        A=[[A[i][j]-A[i][0]*A[0][j]/x for j in range(1,d)] for i in range(1,d)]
    return p,q,z


def transform(m,eps,t):
    parity=1 if eps==1 else 0
    H,ex=sector(m,eps,parity)
    d=len(ex)
    V=[]
    for x in ex:
        row=[]
        for y in ex:
            a=y-(m-x)
            row.append(Q(0) if a<1 else (-1)**((a-1)//2)*t[(a-1)//2]*Q(f(y),f(m-x)))
        V.append(row)
    for i in range(d):
        for j in range(d):
            v=sum(V[i][l]*(H[l][j]+(l==j)) for l in range(d))
            assert v==2*eps*(H[i][j]-(i==j)),(m,eps,i,j)
    def shifted(x):
        return [[(H[i][j]-(x if i==j else 0))/comb(m,ex[i]) for j in range(d)] for i in range(d)]
    return inertia(shifted(1)),inertia(shifted(3))


def pd(j,shift):
    s=2*j+shift; c=Q(f(s),f(2*s))
    return [(-1)**(j-h)*c*Q(f(2*j+2*h+2*shift),f(2*h+shift)*f(2*j-2*h)) for h in range(j+1)]


def endpoint(d,a):
    return Q(f(d+a),f(d-a)*f(a)*2**a) if a<=d else Q(0)


def test_shift(k,t):
    n=2*k
    c=[Q(f(2*j+1),f(4*j+2)) for j in range(k)]
    p=[pd(j,1) for j in range(k)]
    conv=[[sum(t[h-l]*p[j][h] for h in range(l,j+1)) for l in range(k)] for j in range(k)]
    for j in range(k):
        assert p[j][-1]==1
        for l in range(k):
            expected=(-1)**(j+l)*c[j]*2**(2*l+1)*endpoint(2*j+1,2*l)
            assert conv[j][l]==expected,(k,j,l)
        for h in range(j+1):
            assert p[j][h]==(-1)**(j+h)*c[j]*2**(2*h+1)*endpoint(2*j+1,2*h+1)
    W=[Q(4**a*f(n-a),f(n+a+1)) for a in range(n+1)]
    G=[]
    for i in range(k):
        row=[]
        for j in range(k):
            moment=sum(t[h+l+1]*x*y for h,x in enumerate(p[i]) for l,y in enumerate(p[j]))
            assert moment==(c[i]**2/Q(4*i+3) if i==j else 0)
            plus=sum(Q(f(n-2*l),f(n+1+2*l))*conv[i][l]*conv[j][l] for l in range(k))
            minus=sum(Q(f(n-1-2*h),f(n+2+2*h))*p[i][h]*p[j][h] for h in range(min(i,j)+1))
            R=lambda j,a: (-1)**j*c[j]*endpoint(2*j+1,a)
            alt=moment+sum((4 if a%2==0 else -1)*W[a]*R(i,a)*R(j,a) for a in range(n+1))
            assert moment+plus-minus==alt,(k,i,j)
            row.append(alt)
        G.append(row)
    assert inertia(G)==(k,0,0)


def main():
    ap=ArgumentParser();ap.add_argument('--max-k',type=int,default=10);a=ap.parse_args()
    t=moments(4*a.max_k+1)
    for k in range(1,a.max_k+1):
        m=4*k+1
        test_shift(k,t)
        for eps in (1,-1):
            one,three=transform(m,eps,t)
            assert one[0]==three[0] and three[2]==0,(m,eps,one,three)
    for m in range(3,4*a.max_k+2,4):
        for eps in (1,-1):
            one,three=transform(m,eps,t)
            assert three[2]==0,(m,eps,one,three)
    # The stronger interval theorem cannot be extended to both odd residues.
    if a.max_k>=4:
        assert transform(15,1,t)[0][0]>transform(15,1,t)[1][0]
    print(f'PASS: exact literal transforms, shifted Pade/Legendre congruences, positive Schur forms and spectral inertias through m={4*a.max_k+1}')


if __name__=='__main__': main()
