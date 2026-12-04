#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the sharp T(k)=2k companion.
The manuscript proves the unbounded theorem; this tests all constructive
identity templates at the two smallest ell of either parity and two larger ones.
"""
from fractions import Fraction

def check(k,l, y, small, Y, S, reds):
    # reds is iterable of (value,multiplicity), small likewise.
    N=(k+1)*l
    assert 1 <= y <= N and all(y<x<=N and n>=0 for x,n in small)
    s=sum(n for x,n in small); L=l-s
    assert sum((Fraction(n,x) for x,n in small),Fraction(0))+1/Y==Fraction(1,y)
    assert sum(n for x,n in reds)==k-1
    assert sum(x*n for x,n in reds)==S and all(1<=x<=N and n>=0 for x,n in reds)
    X=Y*L; t=Fraction(S)/Y
    assert X.denominator==t.denominator==1
    X,t=int(X),int(t)
    assert 0<t<L and (L-t)%2==0 and 1<=X-S<X+S<=N
    m=(L-t)//2; n=(L+t)//2
    assert m+n+s==l
    assert sum((Fraction(c,x) for x,c in small),Fraction(0))+Fraction(m,X-S)+Fraction(n,X+S)==Fraction(1,y)

def check2(k,l,y,d,e,m,n,eqs):
    N=(k+1)*l
    assert 1<=y<d<=N and y<e<=N and min(m,n)>0 and m+n==l
    assert Fraction(m,d)+Fraction(n,e)==Fraction(1,y)
    for target, terms in eqs:
        assert 1<=target<=N and all(1<=x<=N and n>=0 for x,n in terms)
        assert sum(n for x,n in terms)==k
        assert sum(x*n for x,n in terms)==target

ncheck=0
for k in range(7,401):
 for l in (2*k,2*k+1,3*k,3*k+1):
    # 1 blue, 2 blue, minimum red b.
    for b in range(3,k+1):
        if b>(k+1)//2:
            y=(k+1)//2
            t=(2*k-2 if l%2==0 else 2*k-1 if k%2==0 else 2*k-3)
            S=y*t; j=S-k*(k-1)
            check(k,l,y,[],Fraction(y),S,[(k,k-1-j),(k+1,j)])
        elif b%2==l%2:
            Y=b-1; S=Y*(2*k-b)
            check(k,l,Y,[],Fraction(Y),S,[(k,b-2),(b,k-b+1)])
        elif b%2:
            Y=b-1; S=Y*(2*k-b)
            check(k,l,1,[(Y,Y-1)],Fraction(Y),S,[(k,b-2),(b,k-b+1)])
        else:
            Y=b-2; S=Y*(2*k-Y)
            check(k,l,1,[(Y,Y-1)],Fraction(Y),S,[(k+1,Y-2),(b,k-Y+1)])
        ncheck+=1
    # 1 blue, 2 red.
    if l%2==0:
        check(k,l,1,[],Fraction(1),2*(k-1),[(2,k-1)]); ncheck+=1
    else:
        # 3 red.
        check(k,l,1,[],Fraction(1),2*k-1,[(2,k-2),(3,1)]); ncheck+=1
        # 3 blue, 4 red.
        S=6*((2*(k-1)+5)//6); j=(S-2*(k-1))//2
        check(k,l,1,[(3,1)],Fraction(3,2),S,[(2,k-1-j),(4,j)]); ncheck+=1
        # 3 and 4 blue.
        j=0 if k%2==0 else 2; S=2*(k-1)+j*(k-2)
        check(k,l,1,[(4,2)],Fraction(2),S,[(2,k-1-j),(k,j)]); ncheck+=1
    # 1,2 red.
    if l%2:
        check(k,l,k,[],Fraction(k),k,[(1,k-2),(2,1)]); ncheck+=1
    else:
        check(k,l,k,[],Fraction(k),2*k,[(2,k-3),(3,2)]); ncheck+=1
        S=6*((k-1+5)//6); j=S-(k-1)
        check(k,l,3,[],Fraction(3),S,[(1,k-1-j),(2,j)]); ncheck+=1
    # 1 red, 2 blue: force every small even j blue.
    for j in range(2,k+2,2):
        i=next(i for i in range(4) if (k-1+i*(j-1))%4==2*(l%2))
        S=k-1+i*(j-1)
        check(k,l,2,[],Fraction(2),S,[(1,k-1-i),(j,i)]); ncheck+=1
    if k%2:
        q=(k+1)//2;s=q-1;d=2*l-s;e=2*d
        check2(k,l,2,d,e,l-s,s,[(2*q*l,[(d,1),(2*l,q-1),(1,s)]),(4*l,[(e,1),(1,k-1)])]);ncheck+=1
    else:
        q=k//2;d=2*l-q;e=2*d
        check2(k,l,2,d,e,l-q,q,[(2*q*l,[(d,1),(2*l,q-1),(1,q)]),(6*l,[(e,1),(2*l,1),(3,1),(1,k-3)])]);ncheck+=1
        s=q+(q%2);t=3*s//2;m=k-s;mp=k-t;d=2*l-s;e=3*l-t
        terms1=(2*m*l,[(d,1),(2*l,m-1),(1,s)])
        terms2=(3*l,[(e,1),(1,k-1)]) if mp==1 else (2*(mp+1)*l,[(e,1),(3*l,1),(2*l,mp-2),(1,t)])
        check2(k,l,2,d,e,l-t,t,[terms1,terms2]);ncheck+=1
print('PASS',ncheck,'exact padded/symmetric/paired identities')
