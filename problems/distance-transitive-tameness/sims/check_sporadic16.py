"""Exact BVM sporadic rank-three witness computations. Python 3 + NumPy/SciPy."""
from itertools import combinations, product
from collections import Counter
from math import comb
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching

def golay():
    g=sum(1<<j for j in (0,1,5,6,7,9,11))
    code=[0]
    for i in range(12): code += [a^(g<<i) for a in code]
    code=[a|((a.bit_count()%2)<<23) for a in code]
    assert len(set(code))==4096
    assert Counter(a.bit_count() for a in code)=={0:1,8:759,12:2576,16:759,24:1}
    octads=[a for a in code if a.bit_count()==8]
    cnt=Counter(sum(1<<j for j in b) for a in octads for b in combinations([i for i in range(24) if a>>i&1],5))
    assert len(cnt)==comb(24,5) and set(cnt.values())=={1}
    return code,octads

def bit_adj(v, pred):
    n=len(v); A=np.zeros((n,n),dtype=bool)
    for i,a in enumerate(v):
        for j in range(i): A[i,j]=A[j,i]=pred(a,v[j])
    return A

def partition_graph(r):
    v=[1+sum(1<<i for i in x) for x in combinations(range(1,2*r),r-1)]
    return bit_adj(v,lambda a,b:(a&b).bit_count() in (1,r-1))

def witt_graphs(code, octads):
    hep=[a&((1<<23)-1) for a in octads if a>>23&1]
    assert len(hep)==253
    B=[a for a in hep if a&1];C=[a for a in hep if not a&1]
    assert (len(B),len(C))==(77,176)
    out=[('M22-176',bit_adj(C,lambda a,b:(a&b).bit_count()==1),(176,70,18,34)),('M23-253',bit_adj(hep,lambda a,b:(a&b).bit_count()==1),(253,112,36,60))]
    P=list(range(1,23));V=[(0,p) for p in P]+[(1,b) for b in B]+[(2,c) for c in C]
    def adjacent(u,v):
        if u[0]>v[0]:u,v=v,u
        a,x=u;b,y=v
        if a==0:
            if b==0:return False
            return bool(y>>x&1)==(b==2)
        z=(x&y).bit_count()
        return z== (3 if a!=b else 1)
    M=bit_adj(V,adjacent)
    out.append(('McLaughlin-275',M,(275,112,30,56)))
    idx=np.flatnonzero(~M[0]);idx=idx[idx!=0]
    out.append(('U4(3)-162',M[np.ix_(idx,idx)],(162,56,10,24)))
    dodecads=[a for a in code if a.bit_count()==12 and a&1]
    assert len(dodecads)==1288
    out.append(('M24-1288',bit_adj(dodecads,lambda a,b:(a&b).bit_count() in (4,8)),(1288,495,206,180)))
    return out

def field16():
    def mul(a,b):
        c=0
        while b:
            if b&1:c^=a
            a<<=1;b>>=1
            if a&16:a^=19
        return c
    M=[[mul(a,b) for b in range(16)] for a in range(16)]
    Q=[mul(mul(a,a),mul(a,a)) for a in range(16)]
    def herm(a,b):return M[a[0]][Q[b[0]]]^M[a[1]][Q[b[1]]]^M[a[2]][Q[b[2]]]
    P=[(1,a,b) for a in range(16) for b in range(16)]+[(0,1,a) for a in range(16)]+[(0,0,1)]
    N=[p for p in P if herm(p,p)]; I=[p for p in P if not herm(p,p)]
    assert (len(N),len(I))==(208,65)
    ortho=[set(j for j,b in enumerate(N) if herm(a,b)==0) for a in N]
    assert set(map(len,ortho))=={12}
    bases=[(a,b,c) for a in range(208) for b in ortho[a] if b>a for c in ortho[a]&ortho[b] if c>b]
    assert len(bases)==416
    rays=[]
    for a,b,c in bases:
        mask=0
        for i,p in enumerate(I):
            if any(herm(p,N[j])==0 for j in (a,b,c)):mask|=1<<i
        assert mask.bit_count()==15
        rays.append(mask)
    assert len(set(rays))==416
    G=bit_adj(rays,lambda a,b:(a&b).bit_count()==3)
    ids=np.flatnonzero(G[0]); H=G[np.ix_(ids,ids)]
    ids=np.flatnonzero(H[0]); U=H[np.ix_(ids,ids)]
    return [('G2(4)-416',G,(416,100,36,20)),('Hall-Janko-100',H,(100,36,14,12)),('G2(2)-36',U,(36,14,4,6))]

def conway(code,octads):
    V=[]
    for i in range(2,24):
        for s in (-4,4):
            x=[0]*24;x[0]=4;x[i]=s;V.append(x)
    for a in code:
        if a&3!=1:continue
        x=[3,1]+[-1 if a>>i&1 else 1 for i in range(2,24)]
        assert sum(x)%8==4
        V.append(x)
    assert len(V)==44+1024
    for a in octads:
        if a&3!=3:continue
        pos=[i for i in range(2,24) if a>>i&1];assert len(pos)==6
        for s in product((-2,2),repeat=5):
            if s.count(-2)%2:continue
            x=[2,2]+[0]*22;x[pos[0]]=2
            for i,t in zip(pos[1:],s):x[i]=t
            V.append(x)
    assert len(V)==2300 and len(set(map(tuple,V)))==2300
    W=np.array(V,dtype=np.int16)
    ip=W@W.T; assert np.all(ip%8==0)
    A=ip%16==0;np.fill_diagonal(A,False)
    idx=np.flatnonzero(~A[0]);idx=idx[idx!=0]
    return [('Co2-2300',A,(2300,891,378,324)),('U6(2)-1408',A[np.ix_(idx,idx)],(1408,567,246,216))]

def check(A,par,name,allpairs=False):
    n,k,l,mu=par
    assert A.shape==(n,n) and np.array_equal(A,A.T) and not A.diagonal().any()
    assert (A.sum(axis=1)==k).all(),(name,Counter(A.sum(axis=1)))
    rows=[int.from_bytes(np.packbits(row,bitorder='little').tobytes(),'little') for row in A]
    for i in range(n):
        for j in range(i):assert (rows[i]&rows[j]).bit_count()==(l if A[i,j] else mu),(name,i,j)
    pairs=[(0,int(np.flatnonzero(A[0])[0])),(0,int(np.flatnonzero(~A[0] & (np.arange(n)!=0))[0]))]
    if allpairs:pairs=combinations(range(n),2)
    extrema={};count=0
    for i,j in pairs:
        e=int(A[i,j]);x=np.flatnonzero(A[i]&~A[j]&(np.arange(n)!=j));y=np.flatnonzero(A[j]&~A[i]&(np.arange(n)!=i))
        m=k-l-1 if e else k-mu;assert len(x)==len(y)==m
        B=A[np.ix_(x,y)]
        for comp in [False,True]:
            R=~B if comp else B
            if not R.any():continue
            q=maximum_bipartite_matching(csr_matrix(R),perm_type='column')
            assert len(q)==m and (q>=0).all() and len(set(q))==m and R[np.arange(m),q].all(),(name,i,j,comp,q)
            count+=len(q)
            d=int(min(R.sum(axis=0).min(),R.sum(axis=1).min()))
            D=int(max(R.sum(axis=0).max(),R.sum(axis=1).max()))
            old=extrema.get((e,comp),(m,0));extrema[(e,comp)]=(min(old[0],d),max(old[1],D))
    print(name,par,'matching edges',count,'degrees',extrema,flush=True)

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--allpairs',action='store_true');p.add_argument('--skip-conway',action='store_true');a=p.parse_args()
    code,octads=golay()
    graphs=[('J8',partition_graph(4),(35,16,6,8)),('J10',partition_graph(5),(126,25,8,4))]+witt_graphs(code,octads)+field16()
    if not a.skip_conway:graphs+=conway(code,octads)
    for name,A,par in graphs:check(A,par,name,a.allpairs and par[0]<=416)
