#!/usr/bin/env python3
"""Exact certificate check, standard library only. Run with the data path.
Uses rational arithmetic; floating output is only explanatory.
"""
import base64, gzip, json, math, sys
from fractions import Fraction as F
from collections import defaultdict
from itertools import pairwise
from bisect import bisect_left, bisect_right
from pathlib import Path


def dual(d):
    M,S=d['M'],d['scale']; W,F0,F1=d['W'],d['F0'],d['F1']
    a,m,b=M//10,M//9,M//3
    assert M%90==0 and S>0 and len(W)==M//2+1 and len(F0)==m-a+1 and len(F1)==b-m+1
    assert min(F0)>=0 and min(F1)>=0
    counts=[];excess=None
    for k in range(4,10):
        count=0
        for q in range(1,k+2):
            for p in range((M*q+k)//(k+1), M*q//(k-1)+1):
                if math.gcd(p,q)!=1: continue
                lo=max(0,M*q-k*p); hi=min(p,M*q-(k-1)*p)
                if lo>hi: continue
                us={lo,hi}
                for j in range(k): us.update(range(lo+(-j*p-lo)%q,hi+1,q))
                for u in us:
                    v=0
                    for j in range(k):
                        x=min(u+j*p,M*q-u-j*p);i,r=divmod(x,q)
                        v+=(q-r)*W[i]+(r*W[i+1] if r else 0)
                    sides=[0] if p<m*q else [1] if p>m*q or k!=9 else [0,1]
                    z,r=divmod(p,q)
                    for side in sides:
                        A=F0 if side==0 else F1;i=z-(a if side==0 else m)
                        E=v-(q-r)*A[i]-(r*A[i+1] if r else 0)-q*S*(k==9)
                        assert E<=0,(k,p,q,u,side,E)
                        excess=E if excess is None else max(excess,E);count+=1
        counts.append(count)
    trapezoid=lambda A:F(A[0]+A[-1]+2*sum(A[1:-1]),2*M*S)
    D=2*trapezoid(W)-trapezoid(F0)-trapezoid(F1)
    w=W+W[-2::-1]
    slopes=lambda A:[F(M*(y-x),S) for x,y in pairwise(A)]
    positive=lambda A:sum(max(0,y-x) for x,y in pairwise(A))
    P=positive(slopes(w))
    Q=positive([0]+slopes(F0)+slopes(F1)+[0])
    J=F(F0[0]+abs(F1[0]-F0[-1])+F1[-1],S)
    assert D>0
    print('dual', M, 'vertices',counts,'max excess numerator',excess)
    print('D =',D,'J/2 =',J/2,'(P+Q)/8 =',(P+Q)/8,'9D =',float(9*D))
    return D,J/2,(P+Q)/8


def area(poly):
    return sum(x*Y-y*X for (x,y),(X,Y) in zip(poly,poly[1:]+poly[:1]))/2


def polygon(M,k,a,b):
    assert 4<=k<=9 and 0<=b<=a and 0<=a<M
    poly=[(F(a),F(b)),(F(a+1),F(b)),(F(a+1),F(b+1)),(F(a),F(b+1))]
    for A,B,C in [(-1,1,0),(k-1,1,M),(-k,-1,-M)]:
        out=[]
        for p,q in zip(poly,poly[1:]+poly[:1]):
            fp=A*p[0]+B*p[1]-C;fq=A*q[0]+B*q[1]-C
            if fp<=0:out.append(p)
            if fp*fq<0:
                r=fp/(fp-fq);out.append((p[0]+r*(q[0]-p[0]),p[1]+r*(q[1]-p[1])))
        poly=out
    assert len(poly)>=3 and area(poly)>0
    return poly


def segments(poly,j=None):
    v=poly if j is None else [(u+j*t,t) for t,u in poly]
    for l,r in pairwise(sorted({x for x,y in v})):
        mid=(l+r)/2;edges=[]
        for (x,y),(X,Y) in zip(v,v[1:]+v[:1]):
            if min(x,X)<mid<max(x,X):
                s=(Y-y)/(X-x);edges.append((s,y-s*x))
        assert len(edges)==2
        edges.sort(key=lambda e:e[0]*mid+e[1])
        yield l,r,edges[1][0]-edges[0][0],edges[1][1]-edges[0][1]


def solve_unique(equations,n):
    # Sparse fraction-free elimination with exact integer row normalization.
    rows={};cols=defaultdict(set);keys={};seq=0;piv=[]
    def insert(d):
        nonlocal seq
        d={j:v for j,v in d.items() if v}
        if not any(j!=n for j in d): assert not d;return
        g=math.gcd(*d.values());g=-g if d[min(d)]<0 else g
        d={j:v//g for j,v in d.items()};key=tuple(sorted(d.items()))
        if key in keys:return
        i=seq;seq+=1;rows[i]=d;keys[key]=i
        for j in d:
            if j!=n:cols[j].add(i)
    def remove(i):
        d=rows.pop(i);keys.pop(tuple(sorted(d.items())))
        for j in d:
            if j!=n:cols[j].remove(i)
        return d
    for d in equations:
        den=math.lcm(*(v.denominator for v in d.values()))
        insert({j:int(v*den) for j,v in d.items()})
    while rows:
        i,j=min(((i,j) for i,d in rows.items() for j in d if j!=n),key=lambda p:((len(rows[p[0]])-1)*(len(cols[p[1]])-1),len(rows[p[0]]),len(cols[p[1]]),p[1],p[0]))
        p=remove(i);v=p[j];piv.append((j,p))
        for ii in list(cols[j]):
            r=remove(ii);w=r[j];g=math.gcd(v,w);a=v//g;b=w//g
            rr={k:a*z for k,z in r.items() if k!=j}
            for k,z in p.items():
                if k!=j:rr[k]=rr.get(k,0)-b*z
            insert(rr)
    assert len(piv)==n
    z={}
    for j,d in reversed(piv):z[j]=(F(d.get(n,0))-sum(v*z[k] for k,v in d.items() if k not in (j,n)))/d[j]
    return z


def primal(d):
    M=d['M'];support=[tuple(c) for c in d['support']];n=len(support)
    assert len(set(support))==n
    free={j:F(v) for j,v in d['free']};assert len(free)==len(d['free']) and all(0<=j<n for j in free)
    ev=defaultdict(lambda:defaultdict(F));ps=[];ms=[];cost=[]
    for c,(k,a,b) in enumerate(support):
        poly=polygon(M,k,a,b);cost.append(area(poly)/M if k==9 else F(0))
        pp=[s for j in range(k) for s in segments(poly,j)];ps.append(pp);ms.append(list(segments(poly)))
        for l,r,s,v in pp:
            ev[l,0][c]+=s*l+v;ev[r,0][c]-=s*r+v
            ev[l,1][c]+=s;ev[r,1][c]-=s
    eqs=[{**{j:v for j,v in row.items() if v},n:F(1) if key==(0,0) else F(-1) if key==(M,0) else F(0)} for key,row in sorted(ev.items())]
    eqs += [{j:F(1),n:v} for j,v in free.items()]
    z=solve_unique(eqs,n);assert min(z.values())>0 and all(z[j]==v for j,v in free.items())
    # Independent evaluation of point marginals at two interior points per
    # affine interval; modulus marginal at one-sided limits.
    xp=sorted({F(0),F(M)}|{x for p in ps for l,r,s,v in p for x in (l,r)})
    assert xp[0]==0 and xp[-1]==M
    kp=sorted([(2*l+r)/3 for l,r in pairwise(xp)]+[(l+2*r)/3 for l,r in pairwise(xp)])
    P=[F(0)]*len(kp)
    for c,pp in enumerate(ps):
        for l,r,s,v in pp:
            for i in range(bisect_right(kp,l),bisect_left(kp,r)):P[i]+=z[c]*(s*kp[i]+v)
    assert all(v==1 for v in P)
    xm=sorted({x for p in ms for l,r,s,v in p for x in (l,r)})
    qm=[(x,side) for i,x in enumerate(xm) for side in (-1,1) if not ((i==0 and side==-1) or (i==len(xm)-1 and side==1))]
    Q=[F(0)]*len(qm)
    for c,pp in enumerate(ms):
        for l,r,s,v in pp:
            for i in range(bisect_left(qm,(l,1)),bisect_right(qm,(r,-1))):Q[i]+=z[c]*(s*qm[i][0]+v)
    cap=max(Q);val=sum(z[j]*v for j,v in enumerate(cost))
    assert cap==F(d['cap'])<1 and val==F(d['val'])
    print('primal',M,'support',n,'point samples',len(P),'modulus limits',len(Q),'cap',float(cap),'nine-hit point fraction',float(9*val))
    return cap,val


if __name__=='__main__':
    data=json.loads(gzip.decompress(base64.b64decode(Path(sys.argv[1]).read_text())))
    D,J,E=dual(data['dual']);cap,U=primal(data['primal'])
    assert 0<D<=U
    assert 9*D>F(1324,100000) and 9*U<F(22067,1000000)
    for n in (2000,3000,10000):print('n',n,'R9 >=',math.ceil(D*n-J-E/n))
