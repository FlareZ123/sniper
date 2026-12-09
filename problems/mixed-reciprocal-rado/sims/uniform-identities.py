#!/usr/bin/env python3
"""Check all uniform analytic identities at the threshold for both parities."""
from fractions import Fraction as F

def red_edge(k,x,other,y,n):
    assert len(other)==k-1 and x+sum(other)==y
    assert all(1<=z<=n for z in [x,y,*other])

def reciprocal(y,ell,n,terms):
    assert sum(c for d,c in terms)==ell
    assert all(1<=d<=n and c>=1 for d,c in terms)
    assert sum(F(c,d) for d,c in terms)==F(1,y)

def shift(k,ell,y,S):
    n=(k+1)*ell;s=sum(S)
    assert len(S)==k-1 and s%y==0
    t=s//y
    assert (ell-t)%2==0 and 0<t<ell
    x=y*ell
    red_edge(k,x-s,S,x,n)
    red_edge(k,x,S,x+s,n)
    reciprocal(y,ell,n,[(x-s,(ell-t)//2),(x+s,(ell+t)//2)])

for k in range(7,401):
    for ell in [k*(k-1)+2,k*(k-1)+3]:
        n=(k+1)*ell
        red_edge(k,ell,[ell]*(k-1),k*ell,n)
        red_edge(k,2*ell,[ell]*(k-1),(k+1)*ell,n)
        S=[k]*(k-1)
        if sum(S)%2!=ell%2:S[-1]=k+1
        shift(k,ell,1,S)
        if ell%2==0:shift(k,ell,1,[2]*(k-1))
        elif k%2:shift(k,ell,1,[2]*(k-2)+[k])
        else:
            for r in range(1,k+2,2):shift(k,ell,1,[2]*(k-2)+[r])
            d=ell-2;e=3*d;target=(k-1)*ell
            red_edge(k,d,[ell]*(k-2)+[2],target,n)
            red_edge(k,e,[ell]*(k-4)+[2]*3,target,n)
            reciprocal(1,ell,n,[(d,ell-3),(e,3)])
        if ell%2:shift(k,ell,k,[1]*(k-2)+[2])
        else:
            shift(k,ell,k,[2]*(k-3)+[3]*2)
            s=6*((k-1+5)//6);j=s-(k-1)
            assert 0<=j<=k-1
            shift(k,ell,3,[1]*(k-1-j)+[2]*j)
        for r in range(2,k+2,2):
            j=next(j for j in range(4) if (k-1+j*(r-1))%4==2*(ell%2))
            shift(k,ell,2,[1]*(k-1-j)+[r]*j)
        if k%2:
            q=(k+1)//2;s=q-1;d=2*ell-s;e=2*d
            red_edge(k,d,[2*ell]*(q-1)+[1]*s,2*q*ell,n)
            red_edge(k,e,[1]*(k-1),4*ell,n)
            reciprocal(2,ell,n,[(d,ell-s),(e,s)])
        else:
            q=k//2;d=2*ell-q;e=2*d
            red_edge(k,d,[2*ell]*(q-1)+[1]*q,2*q*ell,n)
            red_edge(k,e,[2*ell]+[3]+[1]*(k-3),6*ell,n)
            reciprocal(2,ell,n,[(d,ell-q),(e,q)])
            s=q+(q%2);t=3*s//2;m=k-s;mp=k-t
            assert s%2==0 and 1<=m<=q and q+1<=t<=k-1
            d=2*ell-s;e=3*ell-t
            red_edge(k,d,[2*ell]*(m-1)+[1]*s,2*m*ell,n)
            if mp==1:red_edge(k,e,[1]*t,3*ell,n)
            else:
                assert 2<=mp<=q-1
                red_edge(k,e,[3*ell]+[2*ell]*(mp-2)+[1]*t,2*(mp+1)*ell,n)
            reciprocal(2,ell,n,[(d,ell-t),(e,t)])
print('All analytic identities and threshold checks PASS for k=7..400 at both parities')
