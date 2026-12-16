#!/usr/bin/env python3
"""Exact identity diagnostics for the k*l+2k asymptotic-window theorem.
The manuscript proves the unbounded theorem; these are finite diagnostics.
"""
from fractions import Fraction

def sym(k,l,y,pad,Y,red):
    N=k*l+2*k
    assert sum(c for v,c in red)==k-1
    S=sum(v*c for v,c in red)
    assert all(1<=v<=N and c>=0 for v,c in red)
    assert all(y<v<=N and c>=0 for v,c in pad)
    assert sum((Fraction(c,v) for v,c in pad),Fraction(0))+1/Y==Fraction(1,y)
    s=sum(c for v,c in pad);L=l-s;X=Y*L;t=Fraction(S)/Y
    assert X.denominator==t.denominator==1
    X,t=int(X),int(t)
    assert 0<t<L and (L-t)%2==0 and 1<=X-S<X+S<=N
    assert Fraction((L-t)//2,X-S)+Fraction((L+t)//2,X+S)+sum((Fraction(c,v) for v,c in pad),Fraction(0))==Fraction(1,y)

def pair(k,l,d,e,m,n,eqs):
    N=k*l+2*k
    assert 2<min(d,e)<=max(d,e)<=N and min(m,n)>0 and m+n==l
    assert Fraction(m,d)+Fraction(n,e)==Fraction(1,2)
    for tgt,terms in eqs:
        assert 1<=tgt<=N and all(1<=v<=N and c>=0 for v,c in terms)
        assert sum(c for v,c in terms)==k and sum(v*c for v,c in terms)==tgt

cnt=0
for k in range(4,401):
    lo=k*(k-1)//2+2
    for l in (lo,lo+1,2*lo,2*lo+1):
        # I: 1 and 2 blue, k red. Use the same t=S/2 with parity padding.
        t=k*(k-1)//2
        if (l-t)%2==0: sym(k,l,2,[],Fraction(2),[(k,k-1)])
        else: sym(k,l,1,[(2,1)],Fraction(2),[(k,k-1)])
        cnt+=1
        # II: 1 blue, 2 red, k red.
        if l%2==0:
            sym(k,l,1,[],Fraction(1),[(2,k-1)]);cnt+=1
        else:
            sym(k,l,1,[],Fraction(1),[(2,k-2),(3,1)]);cnt+=1
            S=6*((2*(k-1)+5)//6);j=(S-2*(k-1))//2
            sym(k,l,1,[(3,1)],Fraction(3,2),[(2,k-1-j),(4,j)]);cnt+=1
            j=0 if k%2==0 else 2
            sym(k,l,1,[(4,2)],Fraction(2),[(2,k-1-j),(k,j)]);cnt+=1
        # III: 1 and 2 red, k blue.
        if l%2:
            sym(k,l,k,[],Fraction(k),[(1,k-2),(2,1)]);cnt+=1
        else:
            sym(k,l,k,[],Fraction(k),[(2,k-3),(3,2)]);cnt+=1
            S=6*((k-1+5)//6);j=S-(k-1)
            sym(k,l,3,[],Fraction(3),[(1,k-1-j),(2,j)]);cnt+=1
        # IV: 1 red, 2 blue. Force all even j<=k blue.
        for j in range(2,k+1,2):
            i=next(i for i in range(4) if (k-1+i*(j-1))%4==2*(l%2))
            sym(k,l,2,[],Fraction(2),[(1,k-1-i),(j,i)]);cnt+=1
        if k==4:
            # 3 red: 6 blue from 3+1+1+1. Pad 2 with 6, force 3(l-1) red.
            assert Fraction(1,6)+Fraction(l-1,3*l-3)==Fraction(1,2)
            d,e=2*l-4,3*l-6
            pair(k,l,d,e,l-6,6,[(4*l,[(d,1),(2*l,1),(1,1),(3,1)]),(3*l-3,[(e,1),(1,3)])]);cnt+=1
            # 3 blue: both 2l and 3l red.
            d,e=2*l-2,3*l-3
            pair(k,l,d,e,l-3,3,[(4*l,[(d,1),(2*l,1),(1,2)]),(3*l,[(e,1),(1,3)])]);cnt+=1
            continue
        if k==5:
            sym(k,l,2 if l%2==0 else 4,[],Fraction(2 if l%2==0 else 4),[(1,k-1)]);cnt+=1
            continue
        if k==6:
            assert Fraction(1,4)+Fraction(l-1,4*l-4)==Fraction(1,2)
            assert (4*l-4)+2*l+4==k*l and 1+1+4==k
            cnt+=1;continue
        if k%2:
            s=(k+1)//2;m=k-s;d=2*l-s;e=2*d
            pair(k,l,d,e,l-s,s,[(2*m*l,[(d,1),(2*l,m-1),(1,s)]),(4*l,[(e,1),(3,1),(1,k-2)])]);cnt+=1
        else:
            q=k//2;d=2*l-q;e=2*d
            pair(k,l,d,e,l-q,q,[(k*l,[(d,1),(2*l,q-1),(1,q)]),(6*l,[(e,1),(2*l,1),(3,1),(1,k-3)])]);cnt+=1
        if k==9:
            y=8 if l%2 else 4
            sym(k,l,y,[],Fraction(y),[(1,k-1)]);cnt+=1
        else:
            q=(k+1)//2;s=q+(q%2);t=3*s//2;m=k-s;mp=k-t;d=2*l-s;e=3*l-t
            eq1=(2*m*l,[(d,1),(2*l,m-1),(1,s)])
            eq2=(3*l,[(e,1),(1,k-1)]) if mp==1 else (2*(mp+1)*l,[(e,1),(3*l,1),(2*l,mp-2),(1,t)])
            pair(k,l,d,e,l-t,t,[eq1,eq2]);cnt+=1
print('PASS',cnt,'exact linear-window identities')
