#!/usr/bin/env python3
"""Exact quintic coefficient check of collinear-tangent profile formulas."""
from itertools import product
from math import comb,gcd
import sys
from generic_triple_count_agent33 import Field

def count(q):
    F=Field(q); a,m,n,iv=F.add,F.mul,F.neg,F.inv
    def add(*xs):
        r=0
        for x in xs:r=a[r][x]
        return r
    def div(x,y):return m[x][iv[y]]
    def powf(x,k):
        r=1
        while k:
            if k&1:r=m[r][x]
            x=m[x][x];k//=2
        return r
    quadratics=[]
    for b,c in product(range(q),repeat=2):
        if any(F.eval([c,b,1],x)==0 for x in range(q)):continue
        powers=[(1,0),(0,1)]
        for k in range(2,6):
            u,v=powers[-1];powers.append((m[n[c]][v],a[u][m[n[b]][v]]))
        quadratics.append(powers)
    def irr(f):
        if any(F.eval(f,x)==0 for x in range(q)):return False
        for powers in quadratics:
            if add(*(m[x][u] for x,(u,v) in zip(f,powers)))==0 and add(*(m[x][v] for x,(u,v) in zip(f,powers)))==0:return False
        return True
    hist={(2,0):0,(2,1):0,(2,2):0,(3,1):0,(4,0):0}
    nf=0
    for c in product(range(q),repeat=5):
        f=list(c)+[1]
        if not c[0] or not irr(f):continue
        nf+=1
        f0=f[0];f1=add(*f);df0=f[1];df1=add(*(m[k%F.p][f[k]] for k in range(1,6)))
        for t in range(1,q):
            j0=n[f0];j1=div(f1,t);jp=add(j1,n[j0]);u=add(1,t)
            r0=add(n[df0],m[u][j0],n[jp]);r1=add(df1,n[m[u][j1]],n[m[t][jp]])
            B0=add(div(r1,j1),n[div(r0,j0)]);B1=add(iv[f0],n[div(m[t][t],f1)])
            roots=sum(add(m[B1][m[h][h]],m[B0][h],n[1])==0 for h in range(1,q))
            degree=2 if B1 else (1 if B0 else 0)
            hist[4-degree,roots]+=5
    assert nf==(q**5-q)//5
    assert all(v%2==0 for v in hist.values())
    hist={k:v//2 for k,v in hist.items()}
    N=(q**5-1)//(q-1);h=int(F.p==5);i=int(q%5 in (1,4))
    if F.p==2:
        eps=(-1)**F.n;Dexc=q**4+eps*q*q-2;Rspecial=q**4+q*q-1-eps
    else:
        aq=-sum(0 if (z:=add(powf(x,3),n[x]))==0 else (1 if powf(z,(q-1)//2)==1 else -1) for x in range(q))
        Dexc=q**4-1+2*h+(aq**4-4*q*aq*aq+2*q*q-2 if q%4==1 else 0)
        Rspecial=q**4+q*q-2*i
    T=q**5-q*q-q-2+h+(gcd(5,q-1)+gcd(5,q+1))//2
    d1=q**4-1+h
    C4=Rspecial//2;C3=(q-1)*(N-1)//2-C4
    C2=3*(q-1)*(q*q+1)*comb(q+1,3)-C3-C4
    C21=(T-d1-Dexc)//2
    R=(q**6-2*q**5+q*q+2*q+2-4*i-2*h)//2
    C22=(R-C3-C21)//2;C20=C2-C21-C22
    expected={(2,0):C20,(2,1):C21,(2,2):C22,(3,1):C3,(4,0):C4}
    assert hist==expected,(q,hist,expected)
    print(f'q={q}: quintics={nf}, normalized profiles {hist}; PASS',flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:]):count(q)
