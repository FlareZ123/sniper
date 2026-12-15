#!/usr/bin/env python3
"""Exact higher-dyadic support certificate. All tests use integer/rational arithmetic."""
from itertools import product,combinations_with_replacement
from math import prod
from collections import Counter
import subprocess,sys,time,json
from pathlib import Path
from dyadic_central_cover49 import phi,levels,target,expand,classify
from dyadic_residual62 import analytic,profiles,sign_unique,check
from dyadic_exact5_62 import rigidity

def exactlb(b,p,a,q):
    t=target((2**b,p**a,q))
    if (b,p,a,q)==(5,3,3,31):return 866
    if b<=5 or analytic(b,p,a,q):return t
    return 0

def outerlb(b,p,a,q):
    if b<2 or a<2:return 0
    X,P=2**b,p**a;L,S=max(X,q),min(X,q)
    return L+P*S-(P//p**2 if L-S==1 else 1)

def prepare(b,p,a,q,T):
    primes=(2,p,q);exps=(b,a,1)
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
    if outerlb(b,p,a,q)>=T:opts.append({bits[i] for i,x in enumerate(bl) if x[0] and x[2]})
    projs=[];cond=[]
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
        elif any(cuts):lb=exactlb(rem[0],p,rem[1],q)
        if lb:projs.append((lb,pb,pw,0))
        if len(axes)==3 and any(cuts):
            clb=outerlb(rem[0],p,rem[1],q)
            if clb>lb:
                mix=sum(1<<index[t] for t in B if t[0] and t[2])
                cond.append((clb,pb,pw,mix))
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
        if not l:return T,[],[],[],[]
        req.add(l)
    req=sorted(req,key=lambda l:(len(l),tuple(sorted(l))));keep=[]
    for l in req:
        if not any(k<=l for k in keep):keep.append(l)
    return T,bl,w,tuple(keep),projs+cond

def search(b,p,a,q,T,exe):
    T,bl,w,req,pr=prepare(b,p,a,q,T)
    if not bl:return T,0,[]
    assert len(bl)<128 and all(len(x[2])<=128 for x in pr)
    lines=[f'{len(bl)} {T} {len(req)} {len(pr)}',' '.join(map(str,w))]
    lines += [' '.join(map(str,[len(r)]+sorted(r))) for r in req]
    for lb,mp,wt,mix in pr:lines += [' '.join(map(str,[lb,mix,len(wt)]+wt+mp))]
    out=subprocess.check_output([exe],input='\n'.join(lines).encode()).decode().splitlines()
    n,k=map(int,out[0].split());m=[]
    for line in out[1:]:
        c,s=map(int,line.split());m.append((c,frozenset(bl[i] for i in range(len(bl)) if s>>i&1)))
    assert len(m)==k
    return T,n,m

def missing_middle(S,b):
    # Section 1 of fermat-exact-agent49.md.
    Z=[(i,j) for i,j,k in S if k]
    if len(Z)!=2:return False
    A=[i for i,j in Z if j==0];B=[(i,j) for i,j in Z if j]
    if len(A)!=1 or len(B)!=1:return False
    i=A[0];k,j=B[0]
    return i!=k and max(i,k)<b and not any(l==j and not z for h,l,z in S)

def exclude(S,b,p,a,q):
    if classify(b,p,a,q,S):return 'A49'
    if sign_unique(S,b,p,a,q):return 'sign_unique'
    if rigidity(S,b,p,a,q):return 'rigidity'
    if check(S,b,p,a,q):return 'linear'
    if missing_middle(S,b):return 'missing_middle'
    return 'surviving'

def test_profile(b,p,a,q,T,exe):
    T,n,mins=search(b,p,a,q,T,exe);ct=Counter();left=[]
    ALL=expand(b,p,a,q,T,mins)
    for S in ALL:
        k=exclude(S,b,p,a,q);ct[k]+=1
        if k=='surviving':left.append(sorted(S))
    print('PROFILE',b,p,a,q,T,n,len(mins),len(ALL),dict(ct),flush=True)
    return (n,len(mins),len(ALL),ct,left)

def fermat(exe):
    a=test_profile(8,3,2,257,2560,exe)
    assert a[:4]==(4183,29,147,Counter(A49=147)) and not a[4],a[:4]
    b=test_profile(8,3,3,257,7166,exe)
    assert b[:4]==(606430,568,10114,Counter(A49=2976,linear=7136,missing_middle=2)) and not b[4],b[:4]
    c=test_profile(8,5,3,257,32252,exe)
    assert c[:4]==(596441,1172,52434,Counter(A49=10580,linear=41852,missing_middle=2)) and not c[4],c[:4]
    print('FERMAT EXACT LOWER PASS',flush=True)

def main():
    exe=sys.argv[1]
    if len(sys.argv)==2 or sys.argv[2]=='fermat':fermat(exe);return
    if sys.argv[2]=='six':
        start=int(sys.argv[3]) if len(sys.argv)>3 else 0
        stop=int(sys.argv[4]) if len(sys.argv)>4 else 1000
        tot=Counter();left=[]
        for i,(p,a,q) in enumerate(profiles(6)):
            if not start<=i<stop:continue
            T=target((64,p**a,q));n,m,k,ct,res=test_profile(6,p,a,q,T,exe)
            tot.update(profiles=1,nodes=n,minima=m,masks=k);tot.update(ct)
            if res:left.append([p,a,q,T,res])
        print('TOTAL',dict(tot),flush=True)
        if left:
            with open('six_residual.json','w') as f:json.dump(left,f)
        return
    b,p,a,q,T=map(int,sys.argv[2:7])
    test_profile(b,p,a,q,T,exe)

if __name__=='__main__':main()
