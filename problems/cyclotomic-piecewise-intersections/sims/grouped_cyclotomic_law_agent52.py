#!/usr/bin/env python3
"""Finite diagnostics for the grouped cyclotomic polynomial law.

Exact limiting PGF via potential assignments and phase-sum convolution;
independent direct finite graph/line histogram, with exact exceptional
matching lines. Uses quadratic_two_piece_agent52.Field in repository.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial
from quadratic_two_piece_agent52 import Field


def mulpoly(a,b):
    z=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z


def evaluate(F, coeff, x):
    y=0
    for a in reversed(coeff): y=F.add[F.mul[y][x]][a]
    return y


def classes(F,m):
    q=F.q
    assert (q-1)%m==0
    for g in range(1,q):
        x=1; L=[]
        while True:
            L.append(x); x=F.mul[x][g]
            if x==1: break
        if len(L)==q-1:
            cl=[None]*q
            for i,x in enumerate(L): cl[x]=i%m
            return cl
    raise AssertionError('no primitive element')


def law(F,pieces):
    m=len(pieces); cl=classes(F,m)
    grouped=defaultdict(list)
    for i,P in enumerate(pieces): grouped[tuple(P)].append(i)
    groups=[]
    for P,I in grouped.items():
        s=len(P)-1; beta=P[0]; h=len(I)
        if s<=1:
            groups.append((P,I,beta,1,P[1] if s else 0,None,None)); continue
        assert any(P[k] and (k*(k-1))%F.p for k in range(2,len(P)))
        sign=F.neg[1] if s%2==0 else 1
        w=(cl[P[-1]]-cl[sign])%m
        cnt=[0]*m; cnt[0]=1
        for _ in range(s):
            cc=[0]*m
            for j,n in enumerate(cnt):
                for i in I: cc[(j+i)%m]+=n
            cnt=cc
        groups.append((P,I,beta,s,None,w,cnt))
    bs=sorted({g[2] for g in groups}); slopes=sorted({g[4] for g in groups if g[4] is not None})
    bidx={b:i for i,b in enumerate(bs)}; aidx={a:len(bs)+i for i,a in enumerate(slopes)}
    deg=sum(g[3] for g in groups); total=[Q(0)]*(deg+1); M=0
    for V in product(range(m),repeat=len(bs)+len(slopes)):
        pol=[Q(1)]; upper=0
        for P,I,beta,s,A,w,cnt in groups:
            t=V[bidx[beta]]
            if A is not None:
                hit=(t-V[aidx[A]])%m in I
                pol=mulpoly(pol,[Q(1),Q(hit)]); upper+=int(hit)
            else:
                n=cnt[(t-w)%m]
                L=[Q(len(I)**k,factorial(k)*m**k) for k in range(s)]
                L.append(Q(n,factorial(s)*m**(s-1)))
                pol=mulpoly(pol,L); upper+=s-1+(n>0)
        M=max(M,upper)
        for j,x in enumerate(pol): total[j]+=x
    nV=m**(len(bs)+len(slopes)); total=[x/nV for x in total]
    pgf=[sum(total[k]*comb(k,j)*(-1)**(k-j) for k in range(j,deg+1)) for j in range(deg+1)]
    assert sum(pgf)==1 and min(pgf)>=0
    assert max(i for i,v in enumerate(pgf) if v)==M
    return groups,cl,pgf,M


def check(F,pieces,label):
    q=F.q; M=F.mul; sub=F.sub
    groups,cl,pgf,cap=law(F,pieces)
    f=[0]+[evaluate(F,pieces[cl[x]],x) for x in range(1,q)]
    exceptional={(g[4],g[2]) for g in groups if g[4] not in (None,0) and g[2]!=0}
    hist=Counter(); ordinary=0; exc={}
    for a in range(1,q):
        fibers=[0]*q
        for x in range(1,q): fibers[sub[f[x]][M[a][x]]]+=1
        for b in range(1,q):
            n=fibers[b]; hist[n]+=1
            if (a,b) in exceptional: exc[(a,b)]=n
            else:
                assert n<=cap,(label,q,a,b,n,cap)
                ordinary=max(ordinary,n)
    assert set(exc)==exceptional
    for P,I,beta,s,A,w,cnt in groups:
        if A not in (None,0) and beta:
            direct=(q-1)//len(pieces)*len(I)
            for x in range(1,q):
                if cl[x] not in I and f[x]==F.add[M[A][x]][beta]: direct+=1
            assert exc[(A,beta)]==direct
    tv=sum(abs(Q(hist[j],(q-1)**2)-(pgf[j] if j<len(pgf) else 0))
           for j in range(max(max(hist)+1,len(pgf))))/2
    print(f'{label:24s} q={q:4d} groups={len(groups)} cap={cap:2d} ordinary={ordinary:2d} exceptional={max(exc.values(),default=0):3d} TV={float(tv):.5f}')
    return 1


def main():
    cnt=0
    for p,n in [(5,1),(13,1),(29,1),(101,1),(409,1),(3,2),(3,4)]:
        F=Field(p,n); q=F.q
        assert (q-1)%4==0
        cases=[
            ('repeated same leading',[(0,0,1),(0,1,1),(0,0,1),(1,0,1,1)]),
            ('affine 4-cycle yes',[(1,1),(1,2),(2,1),(2,2)]),
            ('affine 4-cycle no',[(1,1),(1,2),(2,2),(2,1)]),
            ('constant repeated',[(1,),(0,0,1),(1,),(2,1)]),
            ('one repeated poly',[(0,0,1,0,1)]*4),
        ]
        for name,P in cases: cnt+=check(F,P,name)
    for p,n in [(7,1),(13,1),(103,1),(409,1),(7,2)]:
        F=Field(p,n)
        P=[(0,0,1),(0,1,1),(0,0,1),(0,1),(1,1),(1,0,1)]
        cnt+=check(F,P,'mixed affine-ground cycle')
    for p,n in [(3,3),(3,5),(5,3),(7,2)]:
        F=Field(p,n)
        P=[(0,0,1,0,0,1),(0,0,2,0,0,1)]
        cnt+=check(F,P,'small-char degree 5')
    print('PASS',cnt,'full finite histogram caps and exceptional-line checks; asymptotic errors are diagnostics')

if __name__=='__main__': main()
