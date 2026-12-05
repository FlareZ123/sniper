#!/usr/bin/env python3
"""Exact coefficient census of the simple-triangle residual cubic."""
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
    three=3%F.p;two=2%F.p;four=4%F.p
    hist={'3':0,'12':0,'111':0,'21':0,'triple':0};outside=0;nf=0
    pars=[(al,be,add(1,iv[al],n[iv[be]])) for al,be in product(range(1,q),repeat=2)]
    pars=[(al,be,k) for al,be,k in pars if k]
    assert len(pars)==q*q-3*q+3
    for c in product(range(q),repeat=5):
        f=list(c)+[1]
        if not c[0] or not irr(f):continue
        nf+=1
        f0=f[0];f1=add(*f);df0=f[1];df1=add(*(m[k%F.p][f[k]] for k in range(1,6)))
        outside+=5*sum(add(div(f1,m[y][y]),n[div(f0,m[x][x])])==1 for x,y in product(range(1,q),repeat=2))
        for al,be,k in pars:
            A=m[m[al][al]][f0];B=m[m[be][be]][f1]
            d=add(f[4],n[m[al][df0]],n[m[be][df1]],three,n[iv[be]],m[m[al][f0]][add(div(al,be),n[three])],m[m[be][f1]][add(three,n[div(be,al)])])
            C=div(d,k);g=[n[A],add(C,n[A],B),add(1,C),1]
            roots=[x for x in range(q) if F.eval(g,x)==0]
            assert all(x not in (0,n[1]) for x in roots)
            if len(roots)==0:key='3'
            elif len(roots)==3:key='111'
            elif len(roots)==2:key='21'
            else:
                x=roots[0];key='triple' if add(m[three][m[x][x]],m[two][m[g[2]][x]],g[1])==0 else '12'
            hist[key]+=5
            if q<=5:
                P0=m[al][f0];P1=m[be][f1];u=add(P1,n[P0],n[1])
                for x in range(q):
                    q0=div(x,al);Q1=div(add(x,1),be);q1=add(Q1,n[q0],n[1])
                    H3=add(f[4],x,n[q1]);H0=add(n[f0],n[m[x][df0]],m[u][q0],m[P0][q1])
                    H1=add(f1,m[add(1,x)][df1],n[m[add(four,u)][Q1]],n[m[P1][add(q1,two)]])
                    det=add(m[m[q0][Q1]][H3],m[Q1][H0],n[m[q0][H1]])
                    assert det==m[div(k,m[al][be])][F.eval(g,x)]
    assert nf==(q**5-q)//5 and outside==(q-2)*(q**5-q)
    assert all(v%6==0 for v in hist.values());hist={k:v//6 for k,v in hist.items()}
    h=int(F.p==5);i=int(q%5 in (1,4))
    if F.p==2:Dexc=q**4+(-1)**F.n*q*q-2
    else:
        aq=-sum(0 if (z:=add(powf(x,3),n[x]))==0 else (1 if powf(z,(q-1)//2)==1 else -1) for x in range(q))
        Dexc=q**4-1+2*h+(aq**4-4*q*aq*aq+2*q*q-2 if q%4==1 else 0)
    T=q**5-q*q-q-2+h+(gcd(5,q-1)+gcd(5,q+1))//2
    C21=(T-(q**4-1+h)-Dexc)//2
    R=(q**6-2*q**5+q*q+2*q+2-4*i-2*h)//2
    J=(q*q+1)*comb(q+1,3)*(q-1)**2
    assert sum(hist.values())==(q*q+1)*comb(q+1,3)*(q*q-3*q+3)
    assert hist['12']+3*hist['111']+2*hist['21']+hist['triple']==J-R
    assert hist['21']+hist['triple']==outside//6-C21
    known={2:0,3:0,4:0,5:50,7:2830,11:176900,13:700610}
    if q in known:assert hist['111']==known[q]
    print(f'q={q}: quintics={nf}, normalized profiles {hist}, outside tangencies={outside//6}; PASS',flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:]):count(q)
