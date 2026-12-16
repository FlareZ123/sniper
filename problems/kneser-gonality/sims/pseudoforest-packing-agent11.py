#!/usr/bin/env python3
"""Pseudoforest exclusion at KG(13,5); exact proof decisions."""
from math import comb,prod
from itertools import combinations,product
from fractions import Fraction as Q
from functools import lru_cache,reduce
from operator import or_
import numpy as np
from scipy.sparse import csr_matrix,eye
from scipy.sparse.linalg import spsolve
def C(n,k):return comb(n,k) if 0<=k<=n else 0
A0=31;B0=992
V=[sum(1<<j for j in c) for c in combinations(range(13),5)]
nb={a:[b for b in V if a&b==0] for a in V}
def cells(T):
    c={}
    for i in range(13):c.setdefault(sum((a>>i&1)<<j for j,a in enumerate(T)),[]).append(i)
    return list(c.values())
def extensions(T,disjoint=0):
    cs=[s for s in cells(T) if not disjoint>>s[0]&1]
    for sizes in product(*(range(len(s)+1) for s in cs)):
        if sum(sizes)==5:yield sum(1<<i for s,c in zip(cs,sizes) for i in s[:c])
def cyc(l):
    def rec(T):
        if len(T)==l:
            if T[-1]&T[0]==0:yield T
            return
        for x in extensions(T,T[-1]):
            if x in T or any(x&t==0 for t in T[1:-1]):continue
            if (x&T[0]==0)!=(len(T)==l-1):continue
            yield from rec(T+[x])
    return rec([A0,B0])
def path4():
    def rec(T):
        if len(T)==4:yield T;return
        for x in extensions(T,T[-1]):
            if x not in T and all(x&t for t in T[:-1]):yield from rec(T+[x])
    return rec([A0,B0])
colex=sorted(sum(1<<j for j in c) for c in combinations(range(8),3))
pair_masks={a:sum(1<<e for e,(i,j) in enumerate(combinations(range(8),2)) if a>>i&1 and a>>j&1) for a in colex}
def shadows(T):
    return reduce(or_,T,0),reduce(or_,(pair_masks[a] for a in T),0)
ss=[0]
for d in range(1,16):
    u,p=shadows(colex[:d]);ss.append(35*d+30*p.bit_count()+35*u.bit_count()+56)
S1=ss[1]
@lru_cache(None)
def local_cost(fixed,allowed):
    mx=min(14,len(fixed)+len(allowed));ans=[100000]*(mx+1)
    base_u,base_p=shadows(fixed)
    for d in range(2,mx+1):
        if d<=5:
            ans[d]=min(35*d+30*(base_p|p).bit_count()+35*(base_u|u).bit_count()+56
                       for u,p in map(shadows,combinations(allowed,d-2)))
        else:
            ans[d]=max(ss[d],35*d+30*base_p.bit_count()+35*base_u.bit_count()+56)
    return tuple(ans)
def costs(T):
    out=[];l=len(T)
    for i,a in enumerate(T):
        elems=[j for j in range(13) if not a>>j&1]
        def encode(b):return sum(1<<j for j,v in enumerate(elems) if not b>>v&1)
        f=tuple(sorted([encode(T[(i-1)%l]),encode(T[(i+1)%l])]))
        al=tuple(sorted(encode(b) for b in nb[a] if b not in T and all(b&t for t in T if t!=a)))
        out.append(local_cost(f,al))
    return out
@lru_cache(None)
def tail(n,ex):
    if n==0:return 0 if ex==0 else 100000
    if ex<n:return 100000
    return min(ss[x+1]-S1+tail(n-1,ex-x) for x in range(1,ex-n+2))
def cycle_profiles(l,costs):
    dp={0:0}
    for cs in costs:
        nd={}
        for x,v in dp.items():
            for d in range(2,min(len(cs),17-l)):
                if x+d-1>14:continue
                y=x+d-1;nd[y]=min(nd.get(y,100000),v+cs[d]-S1)
        dp=nd
    for m in range(l,15):
        for p in range(l,m+1):
            tau=min(p,(m+1)//2 if l%2 else m//2)
            c=min((v+tail(p-l,m-x) for x,v in dp.items() if x<=m),default=100000)+(42 if l==4 else 0)
            yield (l,m,tau,c)
@lru_cache(None)
def parts(total,mx=None):
    if total==0:return [()]
    return [(x,)+rest for x in range(min(total,mx or total),0,-1) for rest in parts(total-x,x)]
def profiles_check():
    profiles=[]
    for m in range(2,15):
        for p in parts(m-2):
            L=m-len(p);tau=1 if m==2 else min(m//2,m-L)
            c=L*S1+sum(ss[x+1] for x in p)-(m-1)*S1
            profiles.append((0,m,tau,c))
    for l in (4,5,6):
        T=list(cyc(l));assert len(T)=={4:3,5:5,6:108}[l]
        for t in T:profiles.extend(cycle_profiles(l,costs(t)))
    local={}
    for delta in (1,2,3):
        f=(7,sum(1<<j for j in list(range(3-delta))+list(range(3,3+delta))))
        local[delta]=local_cost(f,tuple(x for x in colex if x not in f))
    patterns={tuple(sorted(ds)) for ds in product(range(1,4),repeat=7)
              if all(sum(ds[(i+j)%7] for j in range(3))>=5 for i in range(7))}
    assert len(patterns)==25
    for ds in patterns:profiles.extend(cycle_profiles(7,[local[d] for d in ds]))
    for l in range(8,15):
        for m in range(l,15):
            for p in parts(m):
                if not l<=len(p)<=m:continue
                tau=min(len(p),(m+1)//2 if l%2 else m//2)
                profiles.append((l,m,tau,sum(ss[x+1]-S1 for x in p)))
    A1,B1=Q(1065,392),Q(23,28);A2,B2=Q(5097,1960),Q(229,140)
    assert len(profiles)==6676
    assert all(Q(c,28)>=A1*m+B1*tau for l,m,tau,c in profiles)
    assert all(Q(c,28)>=A2*m+B2*tau for l,m,tau,c in profiles if l not in (4,6))
    print('exact profile count',len(profiles),flush=True)
    H=Q(7023,500);assert (35-Q(330,482))*H<482 and 2*482>35*H
    for aa,bb,lo,hi,expected in [(A1,B1,0,164,Q(257,196)),(A2,B2,165,495,Q(403587,53900))]:
        margins=[aa*(496-I)+bb*71+2*I+Q(1287*I,150150)*max(Q(0),Q(7*(I-165),33))-1287 for I in range(lo,hi+1)]
        assert min(margins)==expected>0
        print('margin',min(margins),'at',lo+margins.index(min(margins)),flush=True)
    return profiles
def pd(A):
    a=[list(r) for r in A];m=len(a);prev=1
    assert all(a[i][j]==a[j][i] for i in range(m) for j in range(m))
    for i in range(m):
        p=a[i][i];assert p>0
        for j in range(i+1,m):
            for h in range(j,m):
                z,r=divmod(p*a[j][h]-a[j][i]*a[i][h],prev);assert not r
                a[j][h]=a[h][j]=z
        prev=p
def anchor_cells(T):
    D={}
    for i in range(13):
        b=sum((a>>i&1)<<j for j,a in enumerate(T));D[b]=D.get(b,0)+1
    msks,ms=zip(*sorted(D.items()));need=(1<<len(T))-1
    def rec(i,left,seen,P):
        if i==len(ms):
            if left==0 and seen==need:yield tuple(P)
            return
        for p in range(max(0,left-sum(ms[i+1:])),min(ms[i],left)+1):
            yield from rec(i+1,left-p,seen|(msks[i] if p else 0),P+[p])
    return ms,list(rec(0,5,0,[]))
def anchor_pd(T):
    ms,ps=anchor_cells(T);count=0
    for js in product(*(range(m//2+1) for m in ms)):
        pp=[p for p in ps if all(j<=x<=m-j for m,j,x in zip(ms,js,p))]
        if not pp:continue
        w=[prod(C(m-2*j,x-j) for m,j,x in zip(ms,js,p)) for p in pp]
        mat=[[w[i]*(2*prod((-1)**j*C(m-x-j,y-j) for m,j,x,y in zip(ms,js,p,q))+65*(i==h))
              for h,q in enumerate(pp)] for i,p in enumerate(pp)]
        pd(mat);count+=1
    return count
Vs=np.array(V,dtype=np.int32);Adj=csr_matrix((Vs[:,None]&Vs[None,:])==0,dtype=np.int64)
def bound(T):
    idx=np.flatnonzero(np.logical_and.reduce([(Vs&t)!=0 for t in T]))
    P=Adj[idx][:,idx]+33*eye(len(idx),dtype=np.int64,format='csr')
    y=spsolve(P.astype(float),np.ones(len(idx)));scale=10**12
    zz=[round(float(x)*scale) for x in y];assert max(map(abs,zz))*89<2**63
    z=np.array(zz,dtype=np.int64);az=P@z
    return Q(2*scale*sum(zz)-sum(x*int(v) for x,v in zip(zz,az))+2*sum((scale-int(v))**2 for v in az),scale**2)
def residual_check():
    T4=list(cyc(4));P4=list(path4());T6=list(cyc(6));assert (len(T4),len(P4),len(T6))==(3,10,108)
    ct=sum(anchor_pd(T) for T in T4+P4);assert ct==291
    H=max(bound(T) for T in T4+T6);assert H<Q(7023,500)
    print('PD blocks',ct,'inverse upper (diagnostic)',float(H),flush=True)
if __name__=='__main__':
    profiles_check();residual_check()
