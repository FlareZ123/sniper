#!/usr/bin/env python3
"""Literal integer matrices vs slice classification, and cactus certificate.
Requires Python 3 and SymPy. No floating point arithmetic.
"""
from collections import Counter,deque
from itertools import combinations_with_replacement
from math import gcd
from sympy import Matrix,ZZ
from sympy.matrices.normalforms import smith_normal_form
from multi_theta_tree13 import literal,vecs,mul,path,shift
import sys


def eliminate(cols,N):
    incidence=[set() for _ in range(N)]
    for i,c in enumerate(cols):
        for r in c:incidence[r].add(i)
    q=deque(range(len(cols)));piv=0
    while q:
        i=q.popleft();c=cols[i]
        if not c:continue
        units=[r for r,z in c.items() if abs(z)==1]
        if not units:continue
        r=min(units,key=lambda r:len(incidence[r]));a=c[r]
        for j in list(incidence[r]):
            if j==i:continue
            cj=cols[j];v=cj[r]*a
            for s,w in c.items():
                x=cj.get(s,0)-v*w
                if x:cj[s]=x;incidence[s].add(j)
                elif s in cj:del cj[s];incidence[s].discard(j)
            q.append(j)
        for s in c:incidence[s].remove(i)
        c.clear();piv+=1
    return piv,[c for c in cols if c]


def snf_sparse(cols,N):
    """Unit pivots; if residual entries share gcd, divide entire residual
    matrix by that gcd (multiply its eventual Smith invariants back).
    """
    fac=[];scale=1
    while cols:
        p,cols=eliminate(cols,N);fac.extend([scale]*p)
        if not cols:break
        g=gcd(*(x for c in cols for x in c.values()))
        if g>1:
            scale*=g
            for c in cols:
                for r in c:c[r]//=g
            continue
        rr=sorted(set().union(*(c.keys() for c in cols)))
        S=smith_normal_form(Matrix(len(rr),len(cols),lambda i,j:cols[j].get(rr[i],0)),domain=ZZ)
        fac.extend(scale*abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i])
        break
    return N-len(fac),[f for f in fac if f>1]


def triangle_slice(m,abc,k):
    """Literal line relations in truncated triangle ring, not using slope."""
    a,b,c=abc;d=m-1
    rows=[(i,j,k-i-j) for i in range(a) for j in range(b) if 0<=k-i-j<c]
    cols=[]
    for axis in range(3):
        for v in range(min(abc[axis]-1,k-d)+1):
            col={i:1 for i,r in enumerate(rows) if r[axis]==v}
            if col:cols.append(col)
    f,t=snf_sparse(cols,len(rows));return f,t


def slope_prediction(m,abc,k):
    d=m-1;A,B,C=[a-1 for a in abc];bounds=(A,B,C)
    rows=[(i,j,k-i-j) for i in range(A+1) for j in range(B+1) if 0<=k-i-j<=C]
    M=len(rows)
    if not M or k<d:return M,[]
    q=k-d;ls=[max(0,k-sum(bounds)+a) for a in bounds];us=[min(a,k) for a in bounds]
    N=sum(max(0,min(u,q)-l+1) for l,u in zip(ls,us))
    inactive=[max(0,u-max(l,q+1)+1) for l,u in zip(ls,us)]
    tors=[]
    if M==1:r=max(0,N-1)
    elif any(l==u for l,u in zip(ls,us)):
        ax=next(i for i in range(3) if ls[i]==us[i]);others=[i for i in range(3) if i!=ax]
        both=sum(all(row[i]<=q for i in others) for row in rows)
        neither=any(all(row[i]>q for i in others) for row in rows)
        r=both+int(us[ax]<=q and not neither)
    elif max(inactive)>=2:r=max(0,2-sum(x>0 for x in inactive))
    else:
        cnt=sum(inactive);r=3-cnt
        if cnt==3:
            order=sum(us)-k
            assert order>=1
            if order>1:tors=[order]
    return M-N+r,tors


def test_small(lo,hi):
    cases=grades=decorated=dg=0
    for m in range(lo,hi+1):
        f0,t0,_=literal(m,3,[(0,1),(1,2),(2,0)],{})
        for abc in combinations_with_replacement(range(1,m+1),3):
            for k in range(sum(abc)-2):
                x=triangle_slice(m,abc,k);p=slope_prediction(m,abc,k)
                assert x==p,(m,abc,k,x,p)
                exc=([2*abc[0]-m] if abc[0]==abc[1]==abc[2] and k==m+abc[0]-3 and 2*abc[0]-m>1 else [])
                assert x[1]==exc,(m,abc,k,x,exc);grades+=1
            cases+=1
        for abc in combinations_with_replacement(range(m+1),3):
            f,t,_=literal(m,3,[(0,1),(1,2),(2,0)],dict(enumerate(abc)))
            for k in range(3*(m-1)+1):
                if abc==(m,m,m):pf=f0[k];pt=t0.get(k,[])
                elif abc[0]==0:pf=0;pt=[m]*(f0[k]+len(t0.get(k,[])))
                else:
                    pf,q=slope_prediction(m,abc,k)
                    cnt=f0[k]-pf+len(t0.get(k,[]));assert cnt>=len(q)
                    pt=[m]*(cnt-len(q))+[m*x for x in q]
                assert (f[k],t.get(k,[]))==(pf,pt),(m,abc,k,f[k],t.get(k,[]),pf,pt)
                dg+=1
            decorated+=1
        print('m',m,'PASS',cases,grades,decorated,dg,flush=True)
    print('TOTAL',cases,grades,decorated,dg)


def literal_grade(m,n,edges,k):
    d=m-1;b=list(vecs(n,d,k));N=len(b);ids={x:i for i,x in enumerate(b)};cols=[]
    for u,v in edges:
        for a in vecs(n-1,d,k-d):
            j=a[0];others=iter(a[1:]);z=[0 if i in (u,v) else next(others) for i in range(n)]
            c={}
            for i in range(j,d+1):
                z[u]=i;z[v]=d+j-i;c[ids[tuple(z)]]=1
            cols.append(c)
    print('literal rows/columns',N,len(cols),flush=True)
    f,t=snf_sparse(cols,N);return f,Counter(t)


def predict_petals(m,k):
    d=m-1;f=Counter();t=Counter();special=0
    T=Counter(range(d));F=Counter(range(d-1));p=mul(T,F)
    f0,t0,_=literal(m,3,[(0,1),(1,2),(2,0)],{})
    from math import comb
    for s in range(4):
        q=Counter({s*(d-1):comb(3,s)})
        for _ in range(3-s):q=mul(q,p)
        abc=tuple([d]*s+[m]*(3-s))
        for deg,c in q.items():
            j=k-deg
            if j<0 or j>3*d:continue
            if s==0:ff=f0[j];tt=t0.get(j,[])
            else:
                ff,ex=slope_prediction(m,abc,j)
                count=f0[j]-ff+len(t0.get(j,[]));tt=[m]*(count-len(ex))+[m*x for x in ex]
            f[k]+=ff*c
            for x in tt:t[x]+=c
    return f[k],+t


def check_petals(m):
    d=m-1;k=5*(d-1)
    edges=[(0,1),(1,2),(2,0)]
    for i in range(3):edges.extend([(i,3+2*i),(3+2*i,4+2*i),(4+2*i,i)])
    pred=predict_petals(m,k);print('predicted',m,k,pred,flush=True)
    x=literal_grade(m,9,edges,k);print('literal',x,flush=True)
    assert x==pred

if __name__=='__main__':
    if sys.argv[1]=='petals':check_petals(int(sys.argv[2]))
    else:test_small(int(sys.argv[1]),int(sys.argv[2]))
