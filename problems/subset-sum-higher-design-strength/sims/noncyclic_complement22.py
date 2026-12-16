#!/usr/bin/env python3
"""Exact diagnostics and finite scalar margins for the noncyclic extension."""
from fractions import Fraction
from itertools import product
from math import comb
from random import Random
from zero_complement22 import C, numerator, lead, layer_A, prefix_eps

def highest(d,p,N,v,k,X,y):
    g=p**v; e=p*g; L=N//e; m=d*L; J=k//(d*e)
    U=(-1)**J*C(L-1,J); out=[]
    for s in range(1,p):
        i=g*s; q,r=divmod(k-i,e)
        A=(-1)**q*((r+1)*C(m-2,q)-e*C(m-3,q-1))
        B=U*sum((-X+(i+e*h)*y-1)%d-(k-X+(i+e*h)*(y-1))%d
                for h in range((q+1)%d))
        out.append(A+B)
    return out

def zero(d,p,exps,a,j,k,X,y):
    N=p**sum(exps);e=p**j;L=N//e;m=d*L;ans=0
    for b in range(a-j+1):
        g=p**b;K=p**sum(min(b,t) for t in exps);J=k//(d*e*g)
        ans+=K*(layer_A(e,p,m,k,g)//g+(-1)**J*C(L//g-1,J)*(prefix_eps(d,g,k,X,y)-prefix_eps(d,p*g,k,X,y)))
    return ans

def margin_generic(d,p,L0,S,cB):
    L=S*L0;m=d*L;c=L0-L0//p-1
    U=C(d*(L-L//p)-1,c);W=C((d-1)*L-2,cB)
    return Fraction(m*m*p*p*L*L0,4*U)+Fraction(7*m**3,4*W)

def margin_primitive(d,L,cB):
    m=d*L;W=C((d-1)*L-2,cB)
    return Fraction(m*m*(d-1)**2,(d-2)*W)

def margin_homo(d,L,K,cA,cB,small):
    m=d*L;U=C(d*(L-L//5)-1,cA);W=C((d-1)*L-2,cB)
    f=Fraction(100*K,U)+Fraction(16*d*(1+K),3*W)
    return f if small else f*Fraction(m*m,4)

def margins():
    for d,p,S,cB in [(3,11,11,5),(5,7,7,5),(3,7,49,4)]:
        assert margin_generic(d,p,p,S,cB)<1
    for d,L,cB in [(3,49,4),(3,125,3),(7,25,4),(3,25,4)]:
        assert margin_primitive(d,L,cB)<1
    assert margin_homo(3,125,25,3,3,True)<1
    assert margin_homo(3,125,25,6,5,False)<1
    count=0
    for k in range(25,(375-3)//2+1):
        l,r=divmod(k,5);a=lead(5,5,75,l,r)
        assert abs(a)>16*C(24,l//3),(k,a)
        count+=1
    print('base margins',9,'finite size profiles',count)

def sample():
    rng=Random(2225);n=0;z=0
    for p,d,exps in [(5,3,[1,1]),(5,7,[1,1]),(7,3,[1,1]),(7,5,[1,1]),
                    (5,3,[2,1]),(5,3,[2,2]),(5,7,[2,1]),(7,3,[2,1]),
                    (5,3,[3,1]),(7,5,[3,2])]:
        N=p**sum(exps);E=p**max(exps);a=max(exps);cap=(d*N-3)//2
        for k in sorted({E,min(E+1,cap),cap,*[rng.randint(E,cap) for _ in range(75)]}):
            for v in range(a):
                for X in range(min(d,3)):
                    assert any(len(set(highest(d,p,N,v,k,X,y)))>1 for y in range(2,d))
                    n+=1
            if a>=2:
                for X in range(min(d,3)):
                    assert any(zero(d,p,exps,a,j,k,X,y) for j in (1,2) for y in range(2,d))
                    z+=1
    print('highest vector diagnostics',n,'zero moment diagnostics',z)

def literal(d,p,exps,ks):
    mod=[d]+[p**a for a in exps];pts=list(product(*(range(t) for t in mod)));idx={x:i for i,x in enumerate(pts)};n=len(pts);K=max(ks)
    sub=[[idx[tuple((a-b)%m for a,b,m in zip(t,x,mod))] for t in pts] for x in pts]
    deleted={idx[(0,)+(0,)*len(exps)],idx[(1,)+(0,)*len(exps)]}
    dp=[[0]*n for _ in range(K+1)];dp[0][0]=1
    for num,x in enumerate(i for i in range(n) if i not in deleted):
        for k in range(min(num+1,K),0,-1):
            row=dp[k];prev=dp[k-1]
            for t,tx in enumerate(sub[x]): row[t]+=prev[tx]
    a=exps[0];N=n//d;count=0
    for k in ks:
        for X in range(d):
            for v in range(-1,a):
                z=[0]*len(exps)
                if v>=0:z[0]=p**v
                t=idx[(X,*z)]
                for y in range(2,d):
                    for j in ((1,2) if v<0 and a>=2 else (1,)):
                        e=p**j;h=e//p;coeff=[0]*e
                        for x in range(n):
                            if pts[x][0]!=y:continue
                            tx=t;val=0
                            for i in range(1,k+1):
                                tx=sub[x][tx];val+=(-1)**(i-1)*dp[k-i][tx]
                            coeff[-pts[x][1]%e]+=d*(-1)**(k-1)*val
                        if v<0:
                            coeff[0]-=zero(d,p,exps,a,j,k,X,y)
                            assert all(len({coeff[r+b*h] for b in range(p)})==1 for r in range(h))
                        else:
                            Kg=p**sum(min(v,b) for b in exps)
                            for s,F in enumerate(highest(d,p,N,v,k,X,y),1):
                                coeff[-pow(s,-1,p)%p]-=Kg*F
                            assert len(set(coeff[1:]))==1
                        count+=1
    return count

if __name__=='__main__':
    margins();sample()
    print('literal contrasts',literal(3,5,[1,1],[5,6,10,20])+literal(3,5,[2,1],[25,29,39]))
