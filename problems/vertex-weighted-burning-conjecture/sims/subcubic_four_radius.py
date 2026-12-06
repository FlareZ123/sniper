#!/usr/bin/env python3
"""Exact certificate: subcubic connected graphs, four equal radius counts.
NumPy is used only for bounded integer min-plus allocation. No LP is used.
Requires subcubic_three_radius.py (rooted shape size function).
"""
import itertools as I, functools as F, numpy as np
from collections import Counter, defaultdict
from subcubic_three_radius import size
K=4; E=tuple(range(-1,K)); Z=(0,)*K;UNIT={r:tuple(int(i==r) for i in range(K)) for r in E}
def pareto(ps):
 ps=sorted(set(ps)); out=[]
 if not ps:return ()
 # 2D Fenwick prefix minima after sort in first coordinate, remaining dimensions 2,3,4.
 bs=sorted({p[1] for p in ps}); cs=sorted({p[2] for p in ps}); bi={b:i+1 for i,b in enumerate(bs)}; ci={c:i+1 for i,c in enumerate(cs)}
 B,C=len(bs),len(cs); inf=max(p[3] for p in ps)+1; t=[[inf]*(C+1) for _ in range(B+1)]
 for a,b,c,d in ps:
    i,j=bi[b],ci[c]; m=inf; x=i
    while x:
        y=j
        while y:
            m=min(m,t[x][y]);y-=y&-y
        x-=x&-x
    if m<=d:continue
    out.append((a,b,c,d));x=i
    while x<=B:
        y=j
        while y<=C:
            t[x][y]=min(t[x][y],d);y+=y&-y
        x+=x&-x
 return tuple(out)
@F.lru_cache(None)
def plus(A,B):return pareto(tuple(a+b for a,b in zip(p,q)) for p in A for q in B)
@F.lru_cache(None)
def local(t,p):
 out=[[] for _ in E]
 for r in E:
  for ee in I.product(E,repeat=len(t)):
   if p<0 and r<0 and not any(e>=1 for e in ee):continue
   P=(UNIT[r],)
   for i,ch in enumerate(t):
    pc=max(-1,p-1,r-1,max((e-2 for j,e in enumerate(ee) if i!=j),default=-1))
    P=plus(P,local(ch,pc)[ee[i]+1])
    if not P:break
   e=max(-1,r,max((e-1 for e in ee),default=-1));out[e+1].extend(P)
 return tuple(pareto(P) for P in out)
@F.lru_cache(None)
def whole(t):return pareto(p for P in local(t,-1) for p in P)

R = frozenset({
    (),
    ((),),
    ((), ()),
    (((),),),
    ((), ((),)),
    (((), ()),),
    ((((),),),),
    ((), ((), ())),
    ((), (((),),)),
    (((),), ((),)),
    (((), ((),)),),
    ((((), ()),),),
    (((((),),),),),
    ((), ((((),),),)),
    (((),), (((),),)),
    ((((((),),),),),),
    ((), (((((),),),),)),
    (((),), ((((),),),)),
    ((((),),), (((),),)),
    (((((((),),),),),),),
    ((), (((((((),),),),),),)),
    (((),), ((((((),),),),),)),
    ((((),),), (((((),),),),)),
    (((((),),),), ((((),),),)),
    ((((),),), (((((((),),),),),),)),
    (((((),),),), ((((((),),),),),)),
    ((((((),),),),), (((((),),),),)),
    ((((),),), (((((),),),), ((((),),),))),
})
G=set([()]+[(t,) for t in R]+[tuple(sorted((t,u)))
      for t,u in I.combinations_with_replacement(sorted(R),2)])-R
assert len(R)==28 and len(G)==407
assert max(map(size,R))==13 and max(map(size,G))==27
ZERO=((0,0,0,0),)

def le(p,q): return all(a<=b for a,b in zip(p,q))
def dom(P,Q): return all(any(le(p,q) for p in P) for q in Q)
def worst(ps):
    out=sorted(P for P in ps if not any(P!=Q and dom(P,Q) for Q in ps))
    assert all(any(dom(P,Q) for Q in out) for P in ps)
    return out

def common(ps):
    it=iter(sorted(ps)); P=next(it)
    for Q in it: P=pareto(tuple(max(a,b) for a,b in zip(p,q)) for p in P for q in Q)
    return P

def offset(t):
    q,r=divmod(size(t),16)
    return r,tuple(tuple(a-q for a in p) for p in whole(t))

def shifted(P):
    out=tuple(tuple(a+1 for a in p) for p in P)
    assert min(min(p) for p in out)>=0
    return out

def menus():
    by=defaultdict(set); residual=defaultdict(set)
    for t in G:
        r,P=offset(t); by[r].add(P)
    assert all(any(max(p)<=0 for p in P) for P in by.pop(0))
    # Ordinary remainder may be empty or in R, except the rooted P2.
    # If P2 and at least one block exist, join it to an adjacent block t,
    # yielding ((t,),), which is included here. The lone P2 is trivial.
    for t in R-{((),)}:
        r,P=offset(t); residual[r].add(P)
    residual[0].add(ZERO)
    for t in G:
        r,P=offset(((t,),)); residual[r].add(P)
    H={r:[shifted(P) for P in worst(ps)] for r,ps in by.items()}
    J={r:[shifted(P) for P in worst(ps)] for r,ps in residual.items()}
    C={r:common(ps) for r,ps in H.items()}
    D={r:common(ps) for r,ps in J.items()}
    assert sum(map(len,H.values()))==104 and sum(map(len,J.values()))==78
    return H,J,C,D

def append(dp,P):
    z=np.full_like(dp,999); cap=dp.shape[0]-1
    for a,b,c,d in P:
        if max(b,c,d)<=cap:
            np.minimum(z[b:,c:,d:],dp[:cap+1-b,:cap+1-c,:cap+1-d]+a,
                       out=z[b:,c:,d:])
    return z

def fit(dp,Q,w):
    assert w<dp.shape[0]
    return any(max(b,c,d)<=w and a+int(dp[w-b,w-c,w-d])<=w for a,b,c,d in Q)

def verify():
    H,J,C,D=menus(); counts=Counter(); bundles=Counter(); checks=0; exceptions=[]
    @F.lru_cache(None)
    def cm(r,k): return common(H[r][k:])
    def walk(i,M,s,ns,dp):
        nonlocal checks
        counts[len(ns)]+=1
        for n,Q in D.items():
            checks+=1
            if not fit(dp,Q,len(ns)+1+(s+n+15)//16): exceptions.append((ns,n))
        for r in range(i,16):
            rot=((M<<r)|(M>>(16-r)))&65535
            if rot&1:
                if (s+r)%16==0:
                    bundles[len(ns)+1]+=1
                    if not fit(dp,C[r],len(ns)+1+(s+r)//16): exceptions.append((ns+(r,),-1))
            else: walk(r,M|rot,s+r,ns+(r,),append(dp,C[r]))
    walk(1,1,0,(),np.zeros((32,32,32),dtype=np.int16))
    first=(sum(counts.values()),sum(bundles.values()),checks,len(exceptions))
    assert first==(7236,2134,115776,2126),first
    print('common: zero-free, bundles, checks, exceptions',first,flush=True)
    counts=Counter()
    for ns,n in sorted(exceptions,key=lambda t:(len(t[0]),sum(t[0]),t)):
        w=len(ns)+(0 if n==-1 else 1)+(sum(ns)+max(0,n)+15)//16
        Z=np.zeros((w+1,w+1,w+1),dtype=np.int16)
        rests=[ZERO] if n==-1 else J[n]
        final=None
        @F.lru_cache(None)
        def suffix(i,k):
            if i==len(ns): return final
            j=i+1
            while j<len(ns) and ns[j]==ns[i]: j+=1
            s=suffix(j,0); P=cm(ns[i],k)
            for _ in range(i,j): s=append(s,P)
            return s
        def refine(i,k,dp):
            counts['nodes']+=1
            # Min-plus budget split between exact prefix and universal suffix.
            if int(np.min(dp+suffix(i,k)[::-1,::-1,::-1]))<=w:
                counts['pruned']+=1; return
            assert i<len(ns),('actual allocation failure',ns,n)
            for j in range(k,len(H[ns[i]])):
                refine(i+1,j if i+1<len(ns) and ns[i+1]==ns[i] else 0,
                       append(dp,H[ns[i]][j]))
        for rest in rests:
            final=append(Z,rest); refine(0,0,Z); suffix.cache_clear()
    result=(counts['nodes'],counts['pruned'])
    assert result==(74536,63851),result
    print('refined: nodes, certified subtrees',result,flush=True)
    print('PASS: every connected subcubic graph n<=16q has (q,q,q,q) cover')

if __name__=='__main__': verify()
