#!/usr/bin/env python3
"""Replay exact fixed-quartic lower bound. Python 3, SciPy, NumPy, g++/Boost.
Floating LP is only a certificate/split *proposer*. All closed leaves are
checked over the integers and all branches exhaust the integer possibilities.
Default excludes every 19-vertex graph, hence every smaller graph by padding.
"""
from functools import lru_cache
from math import comb, gcd, floor
from pathlib import Path
from subprocess import run as subrun
from tempfile import TemporaryDirectory
import argparse, json, time
import numpy as np
from scipy.optimize import linprog

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def mul(v,w):
    a=[0]*7
    for i,x in enumerate(v):
        for j,y in enumerate(w):a[i+j]+=x*y
    for i in range(6,3,-1):a[i-2]-=3*a[i];a[i-4]-=a[i]
    return tuple(a[:4])
@lru_cache(None)
def res(s,k):
    if s==0 and k==0:return (1,0,0,0)
    if s:return mul(res(s-1,k),(0,1,0,0))
    return mul(res(s,k-1),(1,1,0,0))

def system(n,r,vector=None,strong=True):
    """Integer profile x[s,k]: outside s-cliques with common core size k."""
    m=n-r
    sk=[(s,k)for s in range(1,min(m,r)+1)for k in range(r-s+1)]
    L=len(sk);A=[];B=[]
    def add(row,b):A.append(row);B.append(b)
    def eq(row,b):add(row,b);add([-x for x in row],-b)
    def cl(s,k=0):return [int(ss==s and j>=k)for ss,j in sk]
    def cc(j):return [C(k,j-s)for s,k in sk]
    # First row bounds all profile variables jointly; used for exact repair.
    add([1]*L,2**m-1)
    # Downward shadows of each outside intersection complex.
    for s in range(2,min(m,r)+1):
        for k in range(r-s+1):
            add([s*a-(m-s+1)*b for a,b in zip(cl(s,k),cl(s-1,k))],0)
    # Global balanced Turan caps.
    u=[1]+[0]*r
    for i in range(r):
        part=n//r+(i<n%r)
        for j in range(i+1,0,-1):u[j]+=part*u[j-1]
    for j in range(2,r+1):add(cc(j),u[j]-C(r,j))
    add(cc(2),C(n,2)-C(r,2))
    for j in range(2,r):
        add([(j+1)*a-(n-j)*b for a,b in zip(cc(j+1),cc(j))],
            (n-j)*C(r,j)-(j+1)*C(r,j+1))
    # Degree-square bound on triangles, no connectedness assumption.
    for q in range(n):
        a=2*(2*q+1)-n
        add([a*x-3*y for x,y in zip(cc(2),cc(3))],
            n*q*(q+1)-a*C(r,2)+3*C(r,3))
    # Linear consequence of Fisher-Ryan and the continuous Turan cap.
    for j in range(2,r):
        a=r*(j+1);b=n*(r-j)
        add([a*x-b*y for x,y in zip(cc(j+1),cc(j))],b*C(r,j)-a*C(r,j+1))
    if strong:
        Smax=min(m,r);e=cl(2)
        # Each absent outside edge destroys at most C(m-2,s-2) cliques.
        for s in range(3,Smax+1):
            z=C(m-2,s-2)
            add([z*x-y for x,y in zip(e,cl(s))],z*C(m,2)-C(m,s))
        if Smax>=3:
            t=cl(3)
            for q in range(m):
                z=2*(2*q+1)-m
                add([z*x-3*y for x,y in zip(e,t)],m*q*(q+1))
        # If every vertex of a clique has at least a core neighbors,
        # its common core size is >= s*a-(s-1)*r.
        for s in range(2,Smax+1):
            for k in range(1,r-s+1):
                a=(k+(s-1)*r+s-1)//s
                if a>r-1:continue
                z=C(m-1,s-1)
                add([u-v+z*w for u,v,w in zip(cl(s),cl(s,k),cl(1,a))],z*m)
        # Sum of intersections over (s-1)-subcliques <= r+(s-1)*k(S).
        for s in range(3,Smax+1):
            for k in range(1,r-s+1):
                a=((k-1)*(s-1)+r)//s+1
                if a>r-s+1:continue
                z=m-s+1
                add([u-v-z*w+z*t for u,v,w,t in zip(cl(s),cl(s,k),cl(s-1),cl(s-1,a))],0)
    # Four exact fixed-factor equations.
    for j in range(4):eq([res(s,k)[j]for s,k in sk],-res(0,r)[j])
    eq(cl(1),m)
    if vector is not None:
        for j in range(2,r+1):eq(cc(j),vector[j]-C(r,j))
    for i,(s,k) in enumerate(sk):
        row=[0]*L;row[i]=1;add(row,C(m,s))
    return sk,A,B

def check_leaf(A,B,w):
    assert all(type(i)==int and type(a)==int and 0<=i<len(B) and a>0 for i,a in w)
    assert sum(a*B[i]for i,a in w)<0
    assert all(sum(a*A[i][j]for i,a in w)>=0 for j in range(len(A[0])))

def farkas(A,B):
    M=np.array(A,dtype=float);b=np.array(B,dtype=float)
    # Phase I with one nonnegative slack. Its dual yields a candidate ray.
    p=linprog(np.r_[np.zeros(M.shape[1]),1.],A_ub=np.c_[M,-np.ones(len(B))],
              b_ub=b,bounds=(0,None),method='highs')
    if not p.success or p.fun<1e-10:raise RuntimeError(('phase1',p.message,p.fun))
    y=-p.ineqlin.marginals
    for scale in [10**6,10**9,10**12,10**15]:
        w=[max(0,int(round(a*scale)))for a in y]
        c=[sum(a*row[j]for a,row in zip(w,A))for j in range(len(A[0]))]
        # Correct rounding using the first (all-ones) row.
        w[0]+=max(0,-min(c))
        if sum(a*b for a,b in zip(w,B))<0:
            g=gcd(*w);ray=[[i,a//g]for i,a in enumerate(w)if a]
            check_leaf(A,B,ray)
            return ray
    raise RuntimeError('No exact Farkas ray recovered')

@lru_cache(None)
def kk(k,a):
    # Kruskal-Katona maximum number of (k+1)-sets from a k-sets.
    if a<=0:return 0
    if k==1:return C(a,2)
    v=0
    while k>0 and a>0:
        t=k
        while C(t+1,k)<=a:t+=1
        a-=C(t,k);v+=C(t,k+1);k-=1
    assert a==0
    return v

@lru_cache(None)
def colored_caps(n,r):
    hi=[1]+[0]*r
    for j in range(r):
        for k in range(j+1,0,-1):hi[k]+=(n//r+(j<n%r))*hi[k-1]
    masks=[[]for _ in range(r+1)]
    def gen(limit,k,mask,col):
        if k:masks[k].append(mask)
        for i in range(limit):
            c=1<<(i%r)
            if not col&c:gen(i,k+1,mask|(1<<i),col|c)
    gen(n,0,0,0)
    tabs=[]
    for k in range(1,r):
        a=masks[k];a.sort();ffk=[0]
        for z in a:
            t=z;col=0
            while t:
                b=t&-t;t-=b;col|=1<<((b.bit_length()-1)%r)
            least=(z&-z).bit_length()-1
            ffk.append(ffk[-1]+sum(not(col>>(i%r)&1)for i in range(least)))
        assert len(a)==hi[k] and ffk[-1]==hi[k+1]
        q=0;T=[];D=C(r,k+1)**k;U=C(r,k)**(k+1)
        for i,b in enumerate(ffk):
            rhs=i**(k+1)*D
            while q<b and (k+1)*(q+1)<=(n-k)*i and (q+1)**k*U<=rhs:q+=1
            T.append(q)
        tabs.append(T)
    return tabs

def rule_system(n,r,sk):
    m=n-r;rules=[]
    # rule: if u*x+u0<=a then v*x+v0<=cap(a)
    for s in range(1,min(m,r)):
        for k in range(r-s):
            u=[int(ss==s and j>=k)for ss,j in sk]
            v=[int(ss==s+1 and j>=k)for ss,j in sk]
            rules.append((u,0,v,0,lambda a,s=s:kk(s,a)))
    tabs=colored_caps(n,r)
    for k in range(2,r):
        u=[C(j,k-s)for s,j in sk];v=[C(j,k+1-s)for s,j in sk]
        T=tabs[k-1]
        rules.append((u,C(r,k),v,C(r,k+1),lambda a,T=T:T[min(max(0,a),len(T)-1)]))
    return rules

def branch_rows(A0,B0,rules,L,path):
    A=A0.copy();B=B0.copy()
    for i,up,a in path:
        assert type(i)==int and type(up)==bool and type(a)==int
        if i<0:
            assert -i<=L
            u=[0]*L;u[-i-1]=1;u0=0
        else:u,u0,v,v0,cap=rules[i]
        if up:
            A.append(u);B.append(a-u0)
            if i>=0:A.append(v);B.append(cap(a)-v0)
        else:A.append([-x for x in u]);B.append(u0-a-1)
    return A,B

def verify_tree(n,r,records):
    """Recheck a generated tree without trusting any solver verdict."""
    sk,A0,B0=system(n,r);L=len(sk);rules=rule_system(n,r,sk)
    # Every leaf path must be unique; every internal node has exactly two
    # complementary branches with identical rule index and threshold.
    tree={}
    for path,w in records:
        cur=tree
        for i,up,a in path:
            assert 'leaf' not in cur
            key=(i,a)
            if 'split' in cur:assert cur['split']==key
            else:cur['split']=key
            cur=cur.setdefault(up,{})
        assert not cur
        cur['leaf']=w
        A,B=branch_rows(A0,B0,rules,L,path);check_leaf(A,B,w)
    def complete(t):
        if 'leaf' in t:assert len(t)==1;return 1
        assert set(t)=={'split',True,False}
        return complete(t[True])+complete(t[False])
    assert complete(tree)==len(records)

def prove_case(n,r,certificate=None,time_limit=None):
    sk,A0,B0=system(n,r);L=len(sk);rules=rule_system(n,r,sk)
    U=np.asarray([u for u,u0,v,v0,cap in rules],float)
    V=np.asarray([v for u,u0,v,v0,cap in rules],float)
    U0=np.array([u0 for u,u0,v,v0,cap in rules]);V0=np.array([v0 for u,u0,v,v0,cap in rules])
    if certificate and Path(certificate).exists():
        data=json.load(open(certificate));assert (data['n'],data['r'])==(n,r)
        todo=data['todo'];records=data['records'];nodes=data['nodes']
    else:todo=[[]];records=[];nodes=0
    start=time.monotonic()
    while todo and (time_limit is None or time.monotonic()-start<time_limit):
        path=todo.pop();A,B=branch_rows(A0,B0,rules,L,path)
        p=linprog(np.zeros(L),A_ub=np.asarray(A,float),b_ub=B,bounds=(0,None),method='highs')
        nodes+=1
        if p.status==2:
            records.append([path,farkas(A,B)]);continue
        if not p.success:raise RuntimeError(p.message)
        x=p.x;q=[int(round(a))for a in x];uu=U@x+U0;vv=V@x+V0;best=None
        for i,(u,u0,v,v0,cap) in enumerate(rules):
            a=max(0,floor(uu[i]+1e-8));b=cap(a)
            if vv[i]>b+1e-7:
                score=(vv[i]-b)/max(1,vv[i])
                if best is None or score>best[0]:best=(score,i,a)
        if best is not None:_,i,a=best
        else:
            frac=max(abs(a-b)for a,b in zip(x,q))
            if frac<1e-7:
                if all(a>=0 for a in q) and all(sum(a*b for a,b in zip(row,q))<=c for row,c in zip(A,B)):
                    print('INTEGER SURVIVOR',n,r,[(s,k,a)for(s,k),a in zip(sk,q)if a])
                    raise RuntimeError('This relaxation does not exclude the case.')
                raise RuntimeError('Numerical ambiguity; no claim.')
            j=max(range(L),key=lambda j:abs(x[j]-q[j]));a=floor(x[j]);i=-j-1
        todo.append(path+[[i,False,a]]);todo.append(path+[[i,True,a]])
    if certificate:json.dump({'n':n,'r':r,'todo':todo,'records':records,'nodes':nodes},open(certificate,'w'))
    print(n,r,'nodes',nodes,'leaves',len(records),'todo',len(todo),flush=True)
    if todo:return False
    verify_tree(n,r,records)
    assert nodes==2*len(records)-1
    return True

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--n',type=int,default=19)
    parser.add_argument('--r',type=int)
    parser.add_argument('--certificate')
    parser.add_argument('--seconds',type=float)
    a=parser.parse_args()
    if a.r is not None:
        assert prove_case(a.n,a.r,a.certificate,a.seconds), 'Incomplete branch search'
        return
    here=Path(__file__).resolve().parent
    subrun(['python',str(here/'golden-ratio-cover-agent42.py')],check=True)
    subrun(['python',str(here/'golden-ratio-31-agent42.py')],check=True)
    n=a.n
    with TemporaryDirectory() as d:
        exe=Path(d)/'vectors'
        subrun(['g++','-O3','-std=c++17',str(here/'golden-ratio-vectors-agent42.cpp'),'-o',str(exe)],check=True)
        for r in range(6,11):
            out=subrun([str(exe),str(n),str(r)],check=True,capture_output=True,text=True)
            vecs=[list(map(int,l.split()))for l in out.stdout.splitlines()]
            assert len({tuple(v)for v in vecs})==len(vecs)
            if n==19:assert len(vecs)==(427 if r==10 else 0)
            for v in vecs:
                sk,A,B=system(n,r,v,strong=False)
                check_leaf(A,B,farkas(A,B))
            print(n,r,'vectors excluded',len(vecs),flush=True)
    # r<6 algebraically impossible; r>n-6 excluded by the cover functional.
    for r in range(11,n-5):
        assert prove_case(n,r)
    print('EXACT CERTIFICATE PASSED: no golden-ratio root at order',n,'or below')
if __name__=='__main__':main()
