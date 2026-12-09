"""Exact narrow-MAK boundary transformation census (Python 3, numpy, sympy, C++17).
Run from any directory: python boundary_rotation32.py [--chambers]
No LP/SAT/float decisions. Uses the existing all-order shell seed table.
"""
from pathlib import Path
from functools import lru_cache
from collections import Counter
from itertools import permutations, product
from math import factorial
import numpy as np
import sympy as sp
import subprocess, tempfile, sys
HERE = Path(__file__).resolve().parent
P = [0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]

def typ(a,b,c):
    return 0 if a<b<c else 1 if a<c<b else 2 if b<a<c else 3 if c<a<b else 4 if b<c<a else 5

def mak(w):
    return sum(1+sum(y<w[i+1] for y in w[:i])+sum(y<w[i] for y in w[i+2:])
               for i in range(len(w)-1) if w[i]>w[i+1])

def feature(w):
    n=len(w); v=np.zeros(51,dtype=np.int64)
    def add(o,i,j,k): v[o+typ(w[i],w[j],w[k])]+=1
    add(0,0,1,2); add(6,n-3,n-2,n-1)
    for j in range(1,n-3): add(12,j,j+1,j+2)
    for j in range(1,n-1): add(18,0,j,n-1)
    for j in range(2,n): add(24,0,1,j); add(30,0,j-1,j)
    for j in range(n-2): add(36,j,n-2,n-1); add(42,j,j+1,n-1)
    v[48+int(w[0]>w[-1])]=1; v[50]=mak(w); return v

@lru_cache(None)
def W(n):
    return np.array([feature(w) for w in permutations(range(n))])

@lru_cache(None)
def words(n):
    return np.array(list(permutations(range(n))),dtype=np.int8)

def ranks(a):
    n=a.shape[1];r=np.zeros(len(a),dtype=np.int64)
    for i in range(n-1):r+=factorial(n-1-i)*np.sum(a[:,i,None]>a[:,i+1:],axis=1)
    return r

def dot(a,b):
    # All int64 products here are checked against a conservative absolute bound.
    a=np.asarray(a,dtype=np.int64);b=np.asarray(b,dtype=np.int64)
    k=a.shape[-1]
    assert int(np.max(np.abs(a),initial=0))*int(np.max(np.abs(b),initial=0))*k < 2**62
    return a@b

def integer(a):
    assert all(v.q==1 and abs(v)<2**60 for v in a)
    return np.array(a,dtype=np.int64)

def setup():
    w=np.concatenate([W(4),W(5)]);a=w[:,P];r=sp.Matrix(a).T.rref()[1]
    assert len(r)==34;Q=sp.Matrix(a[list(r)]);assert abs(Q.det())==1;inv=integer(Q.inv())
    # Full 50-column span, including the S6 base for the separated-deletion induction.
    R=dot(inv,w[list(r),:50])
    for n in (4,5,6):assert np.array_equal(dot(W(n)[:,P],R),W(n)[:,:50])
    m4=W(4)[:,P].sum(axis=0)*5;m5=W(5)[:,P].sum(axis=0)
    B=sp.Matrix(np.stack([m4,m5-m4]));rr,piv=B.rref();assert piv==(0,8)
    free=[j for j in range(34) if j not in piv];N=sp.zeros(34,32)
    for i,j in enumerate(free):
        N[j,i]=1
        for k,l in enumerate(piv):N[l,i]=-rr[k,j]
    N=integer(N);G=[];g=[]
    for n in (7,8,9):
        S=dot(W(n)[:,P],N);A=720*dot(S.T,S);b=720*dot(S.T,W(n)[:,50]);f=factorial(n)
        assert np.all(A%f==0) and np.all(b%f==0);G.append(A//f);g.append(b//f)
    G=G[2]-2*G[1]+G[0];g=g[2]-2*g[1]+g[0];pv=sp.Matrix(G).rref()[1];assert len(pv)==15
    return w,a,r,inv,free,N,G,g,pv

# A14's exact shell table uses this macro-null complement.
def h0():
    H=np.zeros((50,19),dtype=np.int64)
    for i,j in enumerate((2,4,3,5,9,7,6,11,10,8,49)):H[j,i]=1
    H[30,11]=1;H[31,11]=-1;H[42,12]=-1;H[44,12]=1
    for i in range(6):H[12+i,13+i]=1
    return H

def digit(v,x,side,s,l,h):
    m=len(v);p=v[0] if side==0 else v[-1];k=1+sum(y<p for y in v);t=sum(y<x for y in v)
    return s*(m+1-k)+(k-1-t if l else t) if t<k else (1-s)*k+(m-t if h else t-k)

def cond(w,which,side,s,l,h,rev):
    if rev:w=w[::-1]
    v=w[:-1];ans=mak(v)+digit(v,w[-1],side,s,l,h)
    if which:ans+=-sum(a>b for a,b in zip(v,v[1:]))+(len(v)-1)*(v[0]<v[1])
    return len(w)*(len(w)-1)//2-ans if rev else ans

# Thirteen literal A17 singly anchored table pairs (including MAK), plus reversal-complements.
AS=[(0,0,0,0,-1,-1),(0,0,0,0,0,0),(0,0,0,0,0,0),(0,0,1,0,-2,-1),(0,0,1,0,-1,-1),(0,0,0,0,-1,-1),(0,0,0,0,0,0),(0,1,0,0,0,0),(0,0,0,0,0,0),(0,0,0,0,-1,-1),(0,0,0,0,0,0),(0,1,1,0,-1,0),(0,0,0,0,1,1)]
SS=[(0,-1,0,1,0,0),(0,-1,0,1,0,0),(0,-1,1,0,0,0),(0,-1,1,1,-1,0),(0,-1,1,1,-1,0),(0,0,0,0,0,0),(0,0,0,0,0,0),(0,0,0,0,0,0),(0,0,0,1,-1,0),(0,0,0,2,-1,-1),(0,0,1,0,-1,0),(0,0,1,0,-1,0),(1,-1,1,-1,0,0)]

def seeds(data, shell=None):
    w,a,r,inv,free,N,G,g,pv=data;Y=np.zeros((50,15),dtype=np.int64);Y[P]=N[:,pv]
    def coeff(v):
        x=dot(inv,(v-w[:,50])[list(r)]);assert np.array_equal(dot(a,x)+w[:,50],v);return tuple(x)
    def norm(x):
        v=np.asarray(x)[free];return int(dot(dot(v,G),v))
    S={tuple(np.zeros(34,dtype=np.int64)):'MAK'}
    lines=(shell or HERE/'shell_positive14.txt').read_text().splitlines();i=0
    for line in lines:
        if not line or line.startswith('#'):continue
        q,z,_=line.split('|');z=list(map(int,z.split()));i+=1;assert len(z)==34
        raw=Y@z[:15]+h0()@z[15:];x=coeff(w[:,50]+w[:,:50]@raw);assert norm(x)==int(q) and x not in S;S[x]=f'shell{i}'
    assert len(S)==53
    C={}
    for bits in product(range(2),repeat=6):
        v=np.array([cond(t,*bits) for n in (4,5) for t in permutations(range(n))]);x=coeff(v)
        assert np.array_equal(W(6)[:,P]@x+W(6)[:,50],np.array([cond(t,*bits) for t in permutations(range(6))]))
        C[x]='cond'+''.join(map(str,bits))
    assert len(C)==56 and len(set(S)&set(C))==8;S.update(C)
    Wr=np.array([feature(t[::-1]) for n in (4,5) for t in permutations(range(n))]);U={}
    for i,(a0,s0) in enumerate(zip(AS,SS),1):
        h=np.zeros(50,dtype=np.int64);h[24:30]=a0;h[30:36]=np.array(s0)-a0
        for side,hv in [('L',w[:,:50]@h),('R',-Wr[:,:50]@h)]:U[coeff(w[:,50]+hv)]=side+str(i)
    assert len(U)==25 and len(set(U)-set(S))==2
    for x,label in U.items():S.setdefault(x,label)
    v=np.array([mak(t)-sum(x>y for x,y in zip(t,t[1:]))+(n-1)*(t[0]<t[-1]) for n in (4,5) for t in permutations(range(n))]);S.setdefault(coeff(v),'endpointmixed')
    assert len(S)==104;return S,norm

TRANS=[(k,p) for k in (1,2,3) for p in permutations(range(4))]
LEFT=(1,(1,2,3,0));RIGHT=(3,(3,0,1,2));IDENT=(2,(0,1,2,3))
def positions(n,t):
    k,p=t;a=(0,1,n-2,n-1);return tuple(a[i] for i in p[:k])+tuple(range(2,n-2))+tuple(a[i] for i in p[k:])

def defect_data(data):
    w,a,r,inv,*_=data;out={}
    for t in TRANS:
        Z={n:W(n)[ranks(words(n)[:,positions(n,t)])] for n in (4,5,6,7,8)}
        z=np.concatenate([Z[4],Z[5]]);T=dot(inv,z[list(r)][:,P]);v=dot(inv,z[list(r),50]-w[list(r),50]);B=[]
        for n in Z:
            A=W(n);V=Z[n];D=np.column_stack([V[:,P]-dot(A[:,P],T),V[:,50]-A[:,50]-dot(A[:,P],v)])
            while len(B)<35:
                if not B:bad=np.any(D,axis=1)
                else:
                    K=sp.Matrix(B).nullspace();K=integer(sp.Matrix.hstack(*[u*sp.ilcm(*[e.q for e in u]) for u in K]))
                    bad=np.any(dot(D,K),axis=1)
                if not np.any(bad):break
                B.append(D[int(np.flatnonzero(bad)[0])].tolist())
            if len(B)==35:break
        B=np.array(B,dtype=np.int64).reshape(-1,35);out[t]=(T,v,B)
    for t in (LEFT,RIGHT):assert len(out[t][2])==13 and not np.any(out[t][2][:,-1])
    return out

def close(S,norm,trans):
    paths={x:('',label) for x,label in S.items()};queue=list(S);success=Counter()
    for x in queue:
        for t,(T,v,B) in trans.items():
            if np.any(dot(B,np.r_[x,1])):continue
            y=tuple(dot(T,x)+v);success[t]+=1
            if y not in paths:paths[y]=(x,t);queue.append(y)
    assert len(paths)==140 and success=={IDENT:140,LEFT:52,RIGHT:52}
    assert Counter(norm(x) for x in paths if x not in S)=={192:4,216:2,264:12,336:2,360:2,432:4,480:4,504:2,552:4}
    print('104 -> 140; exact boundary transforms',dict(success),flush=True);return paths

# Positive certificates use the column convention documented in the manuscript.
def verify_certificates(S,norm,paths,trans):
    labels={v:k for k,v in S.items()};records={};pos3=set();seps=[]
    for line in (HERE/'BoundaryRotation32_seps.txt').read_text().splitlines():
        if line.strip():seps.append([tuple(map(int,t.split(':'))) for t in line.split()])
    for line in (HERE/'BoundaryRotation32_small.txt').read_text().splitlines():
        if not line or line.startswith('#'):continue
        a,b,c=line.split('|');label,direction,q=a.split();t=LEFT if direction=='L' else RIGHT
        x=labels[label];T,v,B=trans[t];assert not np.any(dot(B,np.r_[x,1]));y=tuple(dot(T,x)+v);assert y not in S and y not in records and norm(y)==int(q)
        terms=[tuple(map(int,k.split(':'))) for k in b.split()];z=c.split();m=None
        if z[0]=='P':m=[tuple(map(int,k.split(':'))) for k in z[1:]];pos3.add(y)
        else:assert z[0].startswith('S')
        records[y]=(terms,m,None if m is not None else int(z[0][1:]))
    assert set(records)==set(paths)-set(S) and len(pos3)==11
    X=np.array(list(records),dtype=np.int64).T;ix={x:i for i,x in enumerate(records)}
    with tempfile.TemporaryDirectory() as td:
        td=Path(td);exe=td/'pat';subprocess.run(['g++','-std=c++17','-O3',str(HERE/'boundary_patterns32.cpp'),'-o',str(exe)],check=True)
        subprocess.run([str(exe),str(td)],check=True)
        pats={n:np.memmap(td/f'pat{n}.bin',dtype=np.uint8,mode='r',shape=(factorial(n),884)) for n in range(4,10)}
        for n in pats:
            F=dot(W(n)[:,P],X)+W(n)[:,50,None];assert all(np.array_equal(np.sort(f),np.sort(W(n)[:,50])) for f in F.T)
            for i,(terms,m,sep) in enumerate(records.values()):
                for ts,lim in [(terms,884)]+([(m,116)] if m is not None else []):
                    j,v=zip(*ts);assert all(0<=k<lim for k in j) and min(v)>0
                    assert np.array_equal(dot(pats[n][:,j],v),F[:,i])
        for i,s in enumerate(seps):
            z=sum(v*pats[n][j,:116].astype(np.int64) for n,j,v in s);assert min(z)>=0
            for x,(terms,m,k) in records.items():
                if k==i:assert sum(v*(dot(W(n)[j,P],x)+W(n)[j,50]) for n,j,v in s)<0
    print('PASS 36 positive length-four certificates; 11 length-three, 25 separated by five literal integer functionals',flush=True)

if __name__=='__main__':
    data=setup();S,norm=seeds(data);trans=defect_data(data);paths=close(S,norm,trans);verify_certificates(S,norm,paths,trans)
    if '--chambers' in sys.argv:
        from boundary_chambers32 import verify_chambers
        verify_chambers(paths)
