"""Exact finite overapproximation for six-minimum fans at n=5,6.
Model adapted from top_fan119.py; every acceptance uses an exact witness.
"""
from itertools import combinations, permutations
from collections import Counter
from functools import lru_cache
from math import gcd, comb
from random import Random
import time
from private_binomial60 import certificate as private_certificate, search as private_search
from private_binomial60 import regroup, candidate_vectors

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def det(a,b):return a[0]*b[1]-a[1]*b[0]

@lru_cache(maxsize=500000)
def rank(fs):
    p={}
    for r in fs:
        a=list(r)
        for k,b in sorted(p.items()):
            c=a[k]
            if c:
                d=b[k];a=[d*x-c*y for x,y in zip(a,b)];g=gcd(*a)
                if g:a=[x//g for x in a]
        k=next((k for k,x in enumerate(a) if x),None)
        if k is not None:p[k]=a
    return len(p)

def fans(m):
    F={((1,0),(0,1))}
    for _ in range(m-2):
        F={f[:i+1]+(add(f[i],f[i+1]),)+f[i+1:] for f in F for i in range(len(f)-1)}
    return sorted(f for f in F if f<=tuple((y,x) for x,y in f[::-1]))

def geom(P):
    M=len(P)
    Z=[(1,1)]+[(-a[1]-b[1],a[0]+b[0]) for a,b in zip(P,P[1:])]
    Z += [mul(-1,z) for z in Z]
    B=[((1,0),(0,1))]+[((-a[1],a[0]),(-b[1],b[0]))for a,b in zip(P,P[1:])]
    B += [(mul(-1,a),mul(-1,b))for a,b in B]
    T=[(a,b,add(a,b)) for a,b in combinations(P,2) if det(a,b)==1 and add(a,b) in P]
    assert len(T)==M-2
    SP=P+tuple(mul(-1,p) for p in P)
    req=[]
    for p,q in permutations(SP,2):
        mask=0
        for i,z in enumerate(Z):
            if dot(p,z)>0 and (dot(q,z)<0 or any(dot(sub(p,q),b)>0 for b in B[i])):mask|=1<<i
        req.append(mask)
    return Z,B,T,SP,req

def model(P,ss,ge):
    M=len(P);Z,B,T,SP,req=ge;idx=[j for j in ss if j!=M]
    mask=sum(1<<j for j in ss)
    if any(not mask&r for r in req):return
    def form(rr):return tuple(v for j in idx for v in max([(0,0)]+list(rr),key=lambda r:dot(r,Z[j])))
    wf={p:form([p]) for p in P};pf={};tf={}
    for a,b,r in T:
        pf[a,r]=form([a,r]);pf[b,r]=form([b,r])
        if (a,b)!=(P[0],P[-1]):tf[a,b,r]=add(wf[a],wf[b])
    def weight(p):return wf[p] if p in wf else wf[mul(-1,p)]
    def dominates(f,g):
        d=sub(f,g);return all(dot(d[2*l:2*l+2],z)>=0 for l,j in enumerate(idx)for z in B[j])
    forbidden=set()
    for a,b in zip(SP,SP[1:]+SP[:1]):
        if any(dot(a,Z[j])>0>dot(b,Z[j]) for j in ss) and any(dot(b,Z[j])>0>dot(a,Z[j]) for j in ss):
            forbidden.add(add(weight(a),weight(b)))
    if any(dot(P[0],Z[j])>0 and dot(P[-1],Z[j])>0 for j in ss):forbidden.add(add(wf[P[0]],wf[P[-1]]))
    allf=set(wf.values())|set(pf.values())|set(tf.values());on0=set(wf.values())
    off0={f for f in allf if any(dominates(f,g)for g in forbidden)}
    if on0&off0:return
    implied={f:{g for g in allf if dominates(f,g)}for f in allf}
    for (a,b,r),f in tf.items():
        near=[t for t in T if a in t and b in t];assert len(near)==2
        for c,d,e in near:implied[f]|={pf[c,e],pf[d,e]}
    for f in allf:
        todo=list(implied[f]);seen=set(todo)
        while todo:
            g=todo.pop()
            for k in implied[g]-seen:seen.add(k);todo.append(k)
        implied[f]=seen
    on0|=set().union(*(implied[f]for f in on0))
    if on0&off0:return
    off0|={f for f in allf if implied[f]&off0}
    if on0&off0:return
    def rec(on,off):
        unk=allf-on-off
        if not unk:
            fs=Counter(wf.values())
            for f in pf.values():
                if f in on:fs[f]-=1
            for f in tf.values():
                if f in on:fs[f]+=1
            fs={f:c for f,c in fs.items() if c}
            if fs:yield fs,on,wf,pf,tf
            return
        f=min(unk,key=lambda f:(-len(implied[f]),f))
        on1=on|implied[f]
        if not on1&off:yield from rec(on1,off)
        off1=off|{g for g in allf if f in implied[g]}
        if not on&off1:yield from rec(on,off1)
    yield from rec(on0,off0)

def constant_jet(fs,n):
    d=len(next(iter(fs)));k=d//2+1
    for i,j in combinations(range(k),2):
        def proj(f):
            a=f[2*i:2*i+2] if i<k-1 else (0,0)
            b=f[2*j:2*j+2] if j<k-1 else (0,0)
            return sub(a,b)
        L=[(proj(f),c,f) for f,c in fs.items()]
        xs=regroup((v,c) for v,c,f in L)
        cand=[(a[1],-a[0]) for a in candidate_vectors(xs)] if xs else [(1,0),(0,1),(1,1)]
        for w in cand:
            ev=[(dot(v,w),c,f) for v,c,f in L]
            if regroup(((t,),c) for t,c,f in ev):continue
            if any(sum(c*t**(n-1)*f[i] for t,c,f in ev) for i in range(d)):return 'first'
            mat=tuple(tuple(sum(c*t**(n-2)*f[i]*f[j] for t,c,f in ev) for i in range(d)) for j in range(d))
            if rank(mat)>=3:return 'second'
    return None

def balanced(P,ss,ge,on,wf,pf,tf):
    M=len(P);Z,B,T,SP,req=ge;idx=[j for j in ss if j!=M]+[M];k=len(idx)
    for a,b in combinations(range(k),2):
        if sum(dot(r,Z[idx[a]])*dot(r,Z[idx[b]])<0 for r in P)!=1:continue
        def proj(f):
            x=f[2*a:2*a+2] if a<k-1 else (0,0)
            y=f[2*b:2*b+2] if b<k-1 else (0,0)
            return sub(x,y)
        s=sum(any(proj(f)) for f in wf.values())-sum(any(proj(f)) for f in pf.values() if f in on)+sum(any(proj(f)) for f in tf.values() if f in on)
        if s==0:return True
    return False

def trim(f):
    while f and f[-1]==0:f.pop()
    return f

def rem(a,b,p):
    a=a[:];inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        c=a[-1]*inv%p;s=len(a)-len(b)
        for j,v in enumerate(b):a[s+j]=(a[s+j]-c*v)%p
        trim(a)
    return a

def gcdpoly(a,b,p):
    while b:a,b=b,rem(a,b,p)
    return a

def pmul(a,b,f,p):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]=(out[i+j]+x*y)%p
    return rem(trim(out),f,p)

def xp(k,f,p):
    a=[1];b=[0,1]
    while k:
        if k&1:a=pmul(a,b,f,p)
        k>>=1
        if k:b=pmul(b,b,f,p)
    return a

def irred(f,p,n):
    if len(f)!=n+1 or not f[-1]:return False
    for j in range(1,n//2+1):
        g=xp(p**j,f,p)+[0,0];g[1]=(g[1]-1)%p
        if len(gcdpoly(f,trim(g),p))!=1:return False
    return True

def ff_certificate(fs,n,tries=80):
    d=len(next(iter(fs)));rng=Random(601215+n)
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        if n%p==0:continue
        pt=None
        for _ in range(tries):
            z=[rng.randrange(p) for _ in range(d)]
            vals=[(f,c*pow(dot(f,z),n-1,p)%p) for f,c in fs.items()]
            if not sum(c*dot(f,z) for f,c in vals)%p and any(sum(c*f[j] for f,c in vals)%p for j in range(d)):
                pt=z;break
        if pt is None:continue
        for _ in range(tries):
            a=[rng.randrange(p) for _ in range(d)];b=[rng.randrange(p) for _ in range(d)]
            vals=[(dot(f,a)%p,dot(f,b)%p,c) for f,c in fs.items()]
            co=[comb(n,j)*sum(c*u**j*v**(n-j) for u,v,c in vals)%p for j in range(n+1)]
            if irred(co,p,n):return True
    return False

def run(n,fan_index=None,M=6):
    st=Counter();bad=[];start=time.time();k=n+1
    for fi,P in enumerate(fans(M)):
        if fan_index is not None and fi!=fan_index:continue
        ge=geom(P);local=Counter()
        print('fan',fi,P,flush=True)
        for m in range(3,min(k,2*M)+1):
            for ss in combinations(range(2*M),m):
                if M not in ss or any(set(ss)<=set((a+j)%(2*M)for j in range(M))for a in range(2*M)):continue
                for fs,on,wf,pf,tf in model(P,ss,ge):
                    local['patterns']+=1
                    key=tuple(sorted(fs.items()))
                    if balanced(P,ss,ge,on,wf,pf,tf):local['star']+=1;continue
                    c=constant_jet(fs,n)
                    if c:local[c+'_jet']+=1;continue
                    c=private_certificate(key,n)
                    if c:local['private_'+c]+=1;continue
                    if ff_certificate(fs,n):local['finite_field']+=1;continue
                    c=private_search(key,n)
                    if c:local['projected_'+c[1]]+=1;continue
                    local['unresolved']+=1
                    if len(bad)<5:bad.append((P,ss,fs))
        print('FAN TOTAL',n,fi,dict(local),'elapsed',round(time.time()-start,1),flush=True)
        st.update(local)
        if M==6 and n in (5,6):
            expected={5:[64684,64684,10144,64684,64684,30144,30144],6:[137218,137218,45648,137218,137218,82896,82896]}[n]
            assert local['patterns']==expected[fi],local
        assert not local['unresolved'],bad
    print('TOTAL',n,dict(st),'elapsed',round(time.time()-start,1),flush=True)
    return st,bad

if __name__=='__main__':
    import sys
    n=int(sys.argv[1]);fan=int(sys.argv[2]) if len(sys.argv)>2 else None
    M=int(sys.argv[3]) if len(sys.argv)>3 else 6
    st,_=run(n,fan,M)
    if M==6 and fan is None and n in (5,6):
        assert st['patterns']=={5:329168,6:760312}[n]
