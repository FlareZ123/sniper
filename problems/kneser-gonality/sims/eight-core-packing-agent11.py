#!/usr/bin/env python3
"""Exact eight-core extension of KG(13,5) permutation packing."""
from itertools import combinations, product, permutations
from functools import lru_cache, reduce
from operator import or_
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location('pseudo',Path(__file__).with_name('pseudoforest-packing-agent11.py'))
P=importlib.util.module_from_spec(spec);spec.loader.exec_module(P)
V,nb,cyc,extensions,ss,S1=P.V,P.nb,P.cyc,P.extensions,P.ss,P.S1
FULL=(1<<13)-1;N=1287
def canonical(T):
    m=len(T)
    pats=[sum((a>>i&1)<<j for j,a in enumerate(T)) for i in range(13)]
    c=[0]*m
    dist=[[5-(a&b).bit_count() for b in T] for a in T]
    while True:
        keys=[(c[i],tuple(sorted((c[j],dist[i][j]) for j in range(m)))) for i in range(m)]
        uniq={x:i for i,x in enumerate(sorted(set(keys)))}
        cc=[uniq[x] for x in keys]
        if cc==c:break
        c=cc
    groups=[[j for j in range(m) if c[j]==i] for i in range(max(c)+1)]
    return min(tuple(sorted(sum((a>>j&1)<<i for i,j in enumerate(p)) for a in pats))
               for p in (sum(p,()) for p in product(*(permutations(g) for g in groups))))
def fromkey(key,m):
    return tuple(sum(1<<j for j,a in enumerate(key) if a>>i&1) for i in range(m))
def degrees(T):return [sum(not a&b for b in T) for a in T]
def core_census():
    seen=set()
    for m in range(4,9):
        nxt=set()
        if m<8:
            nxt.update(canonical(T) for T in cyc(m))
        for key in seen:
            T=fromkey(key,m-1)
            req=reduce(or_,(a for a,d in zip(T,degrees(T)) if d==1),0) if m==8 else 0
            if req.bit_count()>8:continue
            for a in extensions(T,req):
                if a in T or all(a&t for t in T):continue
                U=T+(a,)
                if m==8 and (min(degrees(U))<2 or sum(degrees(U))<=2*m):continue
                nxt.add(canonical(U))
        seen=nxt
        if m>=5:
            cores=[]
            for key in sorted(seen):
                T=fromkey(key,m);D=degrees(T)
                if min(D)>=2 and sum(D)>2*m:cores.append(T)
            assert len(cores)=={5:6,6:40,7:622,8:13048}[m]
            print('multicyclic cores',m,len(cores),flush=True)
            yield from cores
def mask(S):return sum(1<<i for i in S)
prefixes={v:[v|mask(S) for p in range(4) for S in combinations([i for i in range(13) if not v>>i&1],p)] for v in V}
coef={p:840*N//(p*comb(13,p)) for p in range(5,9)}
assert all(coef[p]*p*comb(13,p)==840*N for p in coef)
def core_cost(T):
    D={}
    for v in T:
        for s in prefixes[v]:D[s]=D.get(s,s)&v
    c=sum(coef[s.bit_count()]*v.bit_count() for s,v in D.items() if FULL^s in D)
    assert c%30==0
    return c//30
def tau(T):
    a=[sum(1<<j for j,b in enumerate(T) if not v&b) for v in T]
    @lru_cache(None)
    def f(m):
        while m:
            v=(m&-m).bit_length()-1;nei=a[v]&m
            if nei:return min(1+f(m^(1<<v)),nei.bit_count()+f(m&~(nei|(1<<v))))
            m^=1<<v
        return 0
    return f((1<<len(T))-1)
def bipartite(T,rm):
    color={}
    for i in range(len(T)):
        if i in rm or i in color:continue
        color[i]=0;todo=[i]
        while todo:
            j=todo.pop()
            for k in range(len(T)):
                if k in rm or T[j]&T[k]:continue
                if k in color:
                    if color[k]==color[j]:return False
                else:color[k]=1-color[j];todo.append(k)
    return True
def ob(T):
    for j in range(len(T)):
        if any(bipartite(T,set(r)) for r in combinations(range(len(T)),j)):return j
    raise AssertionError
@lru_cache(None)
def local_inc(fixed,allowed):
    u,p=P.shadows(fixed);base=35*len(fixed)+30*p.bit_count()+35*u.bit_count()+56
    res=[0];opts=[(a,P.pair_masks[a]) for a in allowed]
    for r in range(1,min(14-len(fixed),len(opts))+1):
        if r<=3:
            sh=min(30*((p|reduce(or_,(z for a,z in s),0)).bit_count()-p.bit_count())
                   +35*((u|reduce(or_,(a for a,z in s),0)).bit_count()-u.bit_count())
                   for s in combinations(opts,r))
        else:sh=res[3]-105
        res.append(max(35*r+sh,ss[len(fixed)+r]-base))
    return res
def local_core(T):
    for a in T:
        elems=[j for j in range(13) if not a>>j&1]
        def encode(b):return sum(1<<j for j,v in enumerate(elems) if not b>>v&1)
        f=tuple(sorted(encode(b) for b in T if not a&b))
        al=tuple(sorted(encode(b) for b in nb[a] if b not in T and all(b&t for t in T if t!=a)))
        yield local_inc(f,al)
def profiles(T):
    m0=len(T);q=sum(degrees(T))//2-m0+1
    t0=tau(T);b=ob(T);c0=core_cost(T);dp={0:0}
    for opts in local_core(T):
        nd={}
        for a,c in dp.items():
            for j,w in enumerate(opts):
                if a+j<=14-m0:nd[a+j]=min(nd.get(a+j,100000),c+w)
        dp=nd
    for m in range(m0,15):
        t=m-m0
        for p in range(t+1):
            c=c0+min((v+P.tail(p,t-a) for a,v in dp.items() if a<=t and (a>0 or t==0)),default=100000)
            u=min(m0+p,(m+b)//2,t0+t)
            if c<100000:yield m,u,c,q
def check_profile(m,u,c,q):
    assert Q(c,28)>=Q(1065,392)*m+Q(23,28)*u
    assert c>=30*(m+q-1)+51*m
if __name__=='__main__':
    ps=P.profiles_check()
    for l,m,u,c in ps:check_profile(m,u,c,int(l!=0))
    ct=0;worst=100000
    for T in core_census():
        ct+=1
        for m,u,c,q in profiles(T):
            check_profile(m,u,c,q)
            worst=min(worst,c-30*(m+q-1)-51*m)
    assert ct==13716 and worst==0
    H=Q(7023,500)
    P.residual_check()
    assert max(P.bound(T) for T in cyc(5))<Q(13027,1000)<H
    mx=max(Q(28,30)*(1287-2*I-Q(1287*I,150150)*max(Q(0),Q(7*(I-165),33)))-Q(17,10)*(496-I) for I in range(165,496))
    assert mx==Q(661,2)
    lo=(Q(482**2)/H-33*482)/2+15
    assert lo>332 and Q(482)/H-Q(35,2)>0
    print('PASS: core count',ct,'edge profile slack',worst,'global upper',mx,'residual lower',lo)
