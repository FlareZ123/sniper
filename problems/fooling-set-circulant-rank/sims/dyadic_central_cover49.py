#!/usr/bin/env python3
"""Exact monotone support B&B; b=4 certificate and reusable higher-profile search."""
from itertools import product,combinations_with_replacement
from functools import lru_cache
from math import prod
def phi(p,a):return (p-1)*p**(a-1) if a else 1
def levels(p,a,b):
    if a!=b:return (max(a,b),)
    if not a:return (0,)
    return range(a+(p!=2))
def target(sizes):
    sizes=sorted(x for x in sizes if x>1)
    if len(sizes)==3:return sizes[0]*sizes[1]+sizes[2]-1
    if len(sizes)==2:return sum(sizes)-1
    if not sizes:return 1
    raise ValueError(sizes)
def search(b,p,a,q,known=lambda b,p,a,q:b<=3 or a<=1):
    primes=(2,p,q);exps=(b,a,1);T=target((2**b,p**a,q))
    allbl=list(product(*(range(e+1) for e in exps)))
    wt=lambda x:prod(phi(p,a) for p,a in zip(primes,x))
    bl=[x for x in allbl if wt(x)<T];w=list(map(wt,bl))
    N=len(bl);M=len(allbl);inds={x:i for i,x in enumerate(allbl)}
    bits=[1<<i for i in range(N)];opts=[set() for _ in range(M)]
    for i,j in combinations_with_replacement(range(N),2):
        if w[i]+(w[j] if j!=i else 0)>=T:continue
        for z in product(*(levels(p,u,v) for p,u,v in zip(primes,bl[i],bl[j]))):
            opts[inds[z]].add(bits[i]|bits[j])
    opts.append({bits[i] for i,x in enumerate(bl) if x[0]==b and (x[1] or x[2])})
    opts.append({bits[i] for i,x in enumerate(bl) if x[2] and (x[0] or x[1])})
    opts.append({bits[i] for i,x in enumerate(bl) if x[1] and x[2]})
    opts.append({bits[i] for i,x in enumerate(bl) if x[0] and x[1]})
    projs=[]
    for cuts in allbl:
        rem=tuple(a-b for a,b in zip(exps,cuts));axes=[i for i,r in enumerate(rem) if r]
        sz=[p**r for p,r in zip(primes,rem)]
        B=list(product(*(range(r+1) for r in rem)));index={t:i for i,t in enumerate(B)}
        images=[tuple(max(0,a-b) for a,b in zip(t,cuts)) for t in bl]
        pb=[1<<index[t] for t in images];pw=list(map(wt,B));lb=0
        if not axes:lb=1
        elif len(axes)==1:
            j=axes[0];lb=sz[j]//2+1 if j==0 else phi(primes[j],rem[j])
        elif len(axes)==2:lb=target(sz)
        elif any(cuts) and known(rem[0],p,rem[1],q):lb=target(sz)
        if lb:projs.append((lb,pb,pw))
        if len(axes)<2:continue
        for axis in axes:
            mix={bits[i] for i,t in enumerate(images) if t[axis] and any(t[k] for k in axes if k!=axis)}
            for z in B:
                if z[axis] and any(z[k] for k in axes if k!=axis):continue
                opts.append(mix|{bits[i] for i,t in enumerate(images) if t==z})
        if len(axes)==3:
            for k in axes:
                u,v=[x for x in axes if x!=k]
                mix={bits[i] for i,t in enumerate(images) if t[u] and t[v]}
                A={j:[] for j in range(1,rem[u]+1)};C={j:[] for j in range(1,rem[v]+1)}
                for i,t in enumerate(images):
                    if t[u] and not t[v]:A[t[u]].append(i)
                    elif t[v] and not t[u]:C[t[v]].append(i)
                for j,l in product(A,C):
                    opt=[set(mix) for _ in range(rem[k]+1)]
                    for i,h in product(A[j],C[l]):
                        if w[i]+w[h]>=T:continue
                        for r in levels(primes[k],images[i][k],images[h][k]):opt[r].add(bits[i]|bits[h])
                    opts.extend(opt)
    req=set()
    for l in opts:
        single=0
        for t in l:
            if t.bit_count()==1:single|=t
        l=frozenset(t for t in l if t.bit_count()==1 or not t&single)
        if not l:return T,0,[]
        req.add(l)
    req=sorted(req,key=lambda l:(len(l),tuple(sorted(l))));keep=[]
    for l in req:
        if not any(k<=l for k in keep):keep.append(l)
    req=tuple(keep)
    @lru_cache(None)
    def cost(s):
        r=0
        while s:
            v=s&-s;s-=v;r+=w[v.bit_length()-1]
        return r
    seen=set();minima=[]
    def dfs(s,c):
        if s in seen:return
        seen.add(s)
        if any(m&s==m for m in minima):return
        best=None
        for reqi in req:
            if any(m&s==m for m in reqi):continue
            choices={m&~s for m in reqi if c+cost(m&~s)<T}
            if not choices:return
            if best is None or len(choices)<len(best):best=choices
            if len(best)==1:break
        if best is None:
            for lb,mp,wt in projs:
                image=0;t=s
                while t:
                    v=t&-t;t-=v;image|=mp[v.bit_length()-1]
                cc=sum(w for i,w in enumerate(wt) if image>>i&1)
                if cc<lb:
                    choices={bits[i] for i in range(N) if not mp[i]&image and c+w[i]<T}
                    if not choices:return
                    if best is None or len(choices)<len(best):best=choices
                    if len(best)==1:break
        if best is None:
            minima[:]=[m for m in minima if m&s!=s];minima.append(s);return
        for add in sorted(best,key=lambda m:(cost(m),m)):dfs(s|add,c+cost(add))
    dfs(0,0)
    return T,len(seen),[(cost(m),frozenset(bl[i] for i in range(N) if m>>i&1)) for m in minima]
def expand(b,p,a,q,T,minima):
    A=list(product(range(b+1),range(a+1),range(2)))
    wt=lambda x:phi(2,x[0])*phi(p,x[1])*phi(q,x[2])
    ALL=set()
    for cost,S in minima:
        R=[t for t in A if t not in S and wt(t)<T-cost]
        def dfs(i,c,s):
            if i==len(R):ALL.add(frozenset(s));return
            dfs(i+1,c,s)
            if c+wt(R[i])<T:dfs(i+1,c+wt(R[i]),s|{R[i]})
        dfs(0,cost,S)
    return ALL
def classify(b,p,a,q,S):
    Z=[t for t in S if t[2]]
    if len(Z)==1:
        i,j,k=Z[0]
        if p!=3 or j!=1 or i>1:return None
        if i==1:S={(1-x if x<2 else x,y,z) for x,y,z in S}
        if (0,1,0) not in S and any((x,1,0) in S and (x,0,0) not in S for x in range(1,b+1)):
            return 'III'
        return None
    if len(Z)!=2:return None
    A=[x for x,y,z in Z if y==0];B=[x for x,y,z in Z if y==1]
    if len(A)!=1 or len(B)!=1 or A==B:return None
    c=max(A+B)
    if c>=b:return None
    if not any((i,0,0) in S and (i,1,0) not in S for i in range(c+1,b+1)):return None
    for j in range(2,a+1):
        signs={i==c for i in range(c+1) if (i,j,0) in S}
        if len(signs)==1:return 'I'
    signs={i==c for i,j,k in S if i<=c and j<=1 and k==0}
    H=2**(b-c)*p**(a-1)
    if len(signs)==1 and H*(q-1)>p*q:return 'II'
    return None
def check16():
    count=nodes=0
    expected={(9,17):(30,148,{'I':144,'II':2,'III':2}),(9,19):(12,28,{'I':28}),(27,29):(8,8,{'I':8})}
    for p,a in [(3,2),(5,2),(3,3)]:
        for q in (3,5,7,11,13,17,19,23,29,31):
            if p==q:continue
            T,n,mins=search(4,p,a,q);count+=1;nodes+=n
            ALL=expand(4,p,a,q,T,mins);types={}
            for S in ALL:
                t=classify(4,p,a,q,S)
                assert t is not None,(p,a,q,sorted(S))
                types[t]=types.get(t,0)+1
            assert (len(mins),len(ALL),types)==expected.get((p**a,q),(0,0,{})),(p,a,q,T,n,types)
            print('PASS',16,p**a,q,'target',T,'nodes',n,'minima',len(mins),'full',len(ALL),'types',types)
    assert count==27
    print('PASS all',count,'central profiles;',nodes,'visited masks')
if __name__=='__main__':check16()
