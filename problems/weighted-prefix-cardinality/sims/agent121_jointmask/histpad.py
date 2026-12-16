#!/usr/bin/env python3
"""Histogram-only core capacity and padding. All LP bounds checked in integers."""
from h54_joint import *
from cliques import compatible,max_cliques
from masks import sym
from itertools import product
from functools import lru_cache
from collections import Counter,defaultdict
import numpy as np

@lru_cache(None)
def mcounts(f,r):
    G=[sum(1<<j for j,q in enumerate(PTS) if j!=i and compatible(p,q,f,r))for i,p in enumerate(PTS)]
    C=max_cliques(G)
    tmask=[sum(1<<i for i,(l,r) in enumerate(PTS) if l+r<=t) for t in range(11)]
    return tuple(max((c&m).bit_count() for c in C) for m in tmask)

def augmented_pairs(f,r,k):
    def enlarge(m):return m|sum(1<<j for j in range(1,6) if 1<=k-j<=5 and m>>(k-j)&1)
    f0,r0=enlarge(f),enlarge(r)
    for z in product(range(3),repeat=5):
        u=sum(1<<i for i,v in enumerate(z,1)if v==1);v=sum(1<<i for i,v in enumerate(z,1)if v==2)
        if f0&~u or r0&~v:continue
        if sym(f,k) and u!=f:continue
        if sym(r,k) and v!=r:continue
        yield u,v

@lru_cache(None)
def augcounts(f,r,k):
    C=[mcounts(u,v)for u,v in augmented_pairs(f,r,k)]
    assert C
    return tuple(map(max,zip(*C)))

def cores(n,h):return int(h==0) if n==1 else comb(h+n-2,n-2)

def acap(M,A,B):return sum(cores(B,h)*M[min(10,A-h)] for h in range(A+1))
def bcap(A,B,m=2):return sum(cores(A,h)*min(m,B-h+1)for h in range(B+1))

@lru_cache(None)
def pads(m,k):
    aug=m|sum(1<<(k-i)for i in range(1,6)if m>>i&1)
    G=[sum(1<<j for j in range(k) if j!=i and aug>>abs(i-j)&1)for i in range(k)]
    C=max_cliques(G)
    return tuple(sorted({tuple(i for i in range(k)if c>>i&1)for c in C if c&1}))

@lru_cache(None)
def polypads(f,r,k):
    out=set()
    for L in pads(f,k):
        for R in pads(r,k):
            c=Counter(i+j for i in L for j in R)
            out.add(tuple(c[i]for i in range(max(c)+1)))
    return tuple(sorted(out))

def conv(D,E,T,S):
    F=np.zeros_like(D)
    for b in range(S+1):
        for j in range(b+1):F[b]+=np.convolve(D[j],E[b-j])[:T+1]
    return F

def shift(D,a,b):
    S,T=np.array(D.shape)-1;F=np.zeros_like(D)
    if a<=T and b<=S:F[b:,a:]=D[:S-b+1,:T-a+1]
    return F

def series(F,T,S,k=0):
    # all original words have positive B. Pure-a marker, if any, has length k.
    D=np.zeros((S+1,T+1),np.int64);D[0,0]=1
    by=defaultdict(list)
    for (a,b),c in F.items():
        if c:by[b].append((a,c))
    for b in range(S+1):
        for j in range(1,b+1):
            for a,c in by[j]:
                if a<=T:D[b,a:]+=c*D[b-j,:T+1-a]
        if k:
            for a in range(k,T+1):D[b,a]+=D[b,a-k]
    return D

def norm_b(D,m):
    N=D-2*shift(D,0,m)+shift(D,0,2*m);N[0,0]-=1
    if m<N.shape[0]:N[m,0]+=1
    return N

def norm_a(D,k):
    N=D-2*shift(D,k,0)+shift(D,2*k,0);N[0,0]-=1
    if k<N.shape[1]:N[0,k]+=1
    return N

def one_optional(D,types,T,S):
    # D/(1-uD)-D, count all lists using at least one occurrence of one specific optional word.
    powers={1:D,2:conv(D,D,T,S)}
    for n in range(3,S//2+2):powers[n]=conv(powers[n-1],D,T,S)
    return [sum((shift(powers[n+1],n*a,n*b)for n in range(1,min(T//a,S//b)+1)),np.zeros_like(D)) for a,b in types]

def rows_for(H,f,r,k,S=5,T=30,usepad=True):
    F={(a,1):v for a,v in enumerate(H,1)if v};F[0,2]=1
    types=[(a,b)for a in range(1,6)for b in range(2,S+1)]
    W=[g(5-a,S-b)for a,b in types];target=g(5,S)+1-sum(v*g(5-a,S-b)for (a,b),v in F.items())
    caps=[1 if a<=3 else comb(a+b,a)for a,b in types]
    rows=[]
    # Kraft plus safe marker; exact nonnegative coefficients rounded down.
    for x in XS:
        y=1-x;rhs=1-x**k-sum((v*x**a*y**b for (a,b),v in F.items()),Q(0))
        rows.append(({i:int(SCALE*x**a*y**b)for i,(a,b)in enumerate(types)},-(-SCALE*rhs//1)))
    # Literal and aggregate a-core capacities; unaugmented lists and augmented normalized lists.
    D0=series(F,T,S);Ds0=one_optional(D0,types,T,S)
    D=series(F,T,S,k);Ds=one_optional(D,types,T,S)
    M=mcounts(f,r);MA=augcounts(f,r,k)
    def add_acore(N,arr,M):
        A=N.cumsum(axis=1);arr=np.array(arr).cumsum(axis=2)
        for b in range(1,S+1):
            for a in range(0,T+1):
                row=arr[:,b,a];rhs=acap(M,a,b)-int(A[b,a]);
                if rhs<0 or int(row@np.array(caps))>rhs:rows.append(({i:int(v)for i,v in enumerate(row)if v},rhs))
    add_acore(D0,Ds0,M)
    # Differences of normalized-list series: constant correction cancels.
    N=norm_a(D,k);arr=[U-2*shift(U,k,0)+shift(U,2*k,0)for U in Ds]
    add_acore(N,arr,MA)
    # b-trimmed cores, after adjoining the safe a-marker. All normalized lists start/end positive-a.
    N=norm_b(D,2).cumsum(axis=0);arr=np.array([U-2*shift(U,0,2)+shift(U,0,4)for U in Ds]).cumsum(axis=1)
    for a in range(1,T+1):
        for b in range(S+1):
            row=arr[:,b,a];rhs=bcap(a,b)-int(N[b,a]);
            if rhs<0 or int(row@np.array(caps))>rhs:rows.append(({i:int(v)for i,v in enumerate(row)if v},rhs))
    if usepad:
        for p in polypads(f,r,k):
            E=np.array([np.convolve(v,p)[:T+1]for v in D]);arr=np.array([[np.convolve(v,p)[:T+1]for v in U]for U in Ds]);
            for b in range(S+1):
                for a in range(T+1):
                    row=arr[:,b,a];rhs=comb(a+b,a)-int(E[b,a]);
                    if rhs<0 or int(row@np.array(caps))>rhs:rows.append(({i:int(v)for i,v in enumerate(row)if v},rhs))
    assert all(all(v>=0 for v in row.values())for row,b in rows)
    return rows,W,target,caps,types,F,D,Ds

def scalar(H,k,S):
    R=Q(3**S)*Q(3,2)**5
    fixed={(0,2):1,**{(a,1):v for a,v in enumerate(H,1)if v}}
    low=g(5,S)-R*(1-Q(2,3)**k)
    low+=sum(v*(R*Q(2,3)**a*Q(1,3)**b-g(5-a,S-b))for (a,b),v in fixed.items())
    return low>-1

def task(t):
    H,f,r,k,S=t
    if scalar(H,k,S):return t,True,'scalar',None
    rows,W,target,caps,*_=rows_for(H,f,r,k,S)
    ok,U,sol=row_bound(rows,W,target,caps)
    return t,ok,'dual' if ok else 'open',U

if __name__=='__main__':
    S=int(sys.argv[1])if len(sys.argv)>1 else 5;ks=set(map(int,sys.argv[2].split(',')))if len(sys.argv)>2 else {10}
    bs=bases();H=[tuple(sum(w.count('a')==a for w in b)for a in range(1,6))for b in bs]
    data=sorted({(H[i],f,r,k,S)for i,f,r,k in json.load(open('maskrows.json'))if k in ks});N=len(data)
    lo=int(sys.argv[3])if len(sys.argv)>3 else 0;hi=int(sys.argv[4])if len(sys.argv)>4 else N;data=data[lo:hi]
    start=time.time();counts=Counter();opened=[];workers=int(os.environ.get('WORKERS','1'))
    with ProcessPoolExecutor(max_workers=workers)as e:
        for j,(t,ok,st,U) in enumerate(e.map(task,data,chunksize=4),1):
            counts[st]+=1
            if not ok:opened.append((t,U))
            if j%100==0 or j==len(data):print(j,len(data),counts,'elapsed',round(time.time()-start,1),flush=True)
    json.dump(opened,open(f'histopen_{S}_{"-".join(map(str,sorted(ks)))}_{lo}_{hi}.json','w'))
