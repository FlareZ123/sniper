#!/usr/bin/env python3
"""Exact overapproximation and finite-field geometric irreducibility certificates.
Based on five_minima7.py and five_fan7.py, with five-row support cap,
symmetric minimality, and orientation-neutral diagonal implications.
"""
from itertools import combinations, permutations, product
from collections import Counter
from functools import lru_cache
from math import gcd, comb
from random import Random
import json, sys, time

def dot(a,b): return sum(x*y for x,y in zip(a,b))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(k,a): return tuple(k*x for x in a)
def det(a,b): return a[0]*b[1]-a[1]*b[0]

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
def R(fs):return rank(tuple(sorted(fs)))

def fans(m):
    F={((1,0),(0,1))}
    for _ in range(m-2):
        F={f[:i+1]+(add(f[i],f[i+1]),)+f[i+1:] for f in F for i in range(len(f)-1)}
    return sorted(f for f in F if f<=tuple((y,x) for x,y in f[::-1]))

def geom(P):
    M=len(P)
    Z=[(1,1)]+[(-a[1]-b[1],a[0]+b[0]) for a,b in zip(P,P[1:])]
    Z+= [mul(-1,z) for z in Z]
    B=[((1,0),(0,1))]+[((-a[1],a[0]),(-b[1],b[0]))for a,b in zip(P,P[1:])]
    B+=[(mul(-1,a),mul(-1,b))for a,b in B]
    T=[(a,b,add(a,b)) for a,b in combinations(P,2) if det(a,b)==1 and add(a,b) in P]
    assert len(T)==M-2
    degrees=[sum(len(set(t)&set(u))==2 for u in T if t!=u) for t in T]
    if max(degrees,default=0)>2:return None
    SP=P+tuple(mul(-1,p) for p in P)
    req=[]
    for p,q in permutations(SP,2):
        mask=0
        for i,z in enumerate(Z):
            if dot(p,z)>0 and (dot(q,z)<0 or any(dot(sub(p,q),b)>0 for b in B[i])):
                mask|=1<<i
        req.append(mask)
    return Z,B,T,SP,req

def model(P,ss,ge):
    M=len(P);Z,B,T,SP,req=ge;idx=[j for j in ss if j!=M]
    mask=sum(1<<j for j in ss)
    if any(not mask&r for r in req):return
    def form(rr):return tuple(v for j in idx for v in max([(0,0)]+list(rr),key=lambda r:dot(r,Z[j])))
    wf={p:form([p]) for p in P}
    pf={};tf={}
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
    if any(dot(P[0],Z[j])>0 and dot(P[-1],Z[j])>0 for j in ss):
        forbidden.add(add(wf[P[0]],wf[P[-1]]))
    allf=set(wf.values())|set(pf.values())|set(tf.values());on0=set(wf.values())
    off0={f for f in allf if any(dominates(f,g)for g in forbidden)}
    if on0&off0:return
    implied={f:{g for g in allf if dominates(f,g)}for f in allf}
    for (a,b,r),f in tf.items():
        near=[t for t in T if a in t and b in t]
        assert len(near)==2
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

def irred4(f,p):
    if len(f)!=5 or not f[-1]:return False
    g=xp(p*p,f,p)+[0,0]
    g[1]=(g[1]-1)%p
    return len(gcdpoly(f,trim(g),p))==1

def moment_value(fs,z,p):
    return sum(c*pow(dot(f,z),4,p) for f,c in fs.items())%p

def nonsingular(fs,z,p):
    vals=[(f,c*pow(dot(f,z),3,p)%p) for f,c in fs.items()]
    return any(sum(c*f[j] for f,c in vals)%p for j in range(len(z)))

def certificate(fs,tries=80):
    d=len(next(iter(fs)))
    rng=Random(1195405)
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        pt=None
        for _ in range(tries):
            z=[rng.randrange(p) for _ in range(d)]
            if moment_value(fs,z,p)==0 and nonsingular(fs,z,p):pt=z;break
        if pt is None:continue
        for _ in range(tries):
            a=[rng.randrange(p) for _ in range(d)];b=[rng.randrange(p) for _ in range(d)]
            vals=[(dot(f,a)%p,dot(f,b)%p,c) for f,c in fs.items()]
            co=[comb(4,j)*sum(c*u**j*v**(4-j) for u,v,c in vals)%p for j in range(5)]
            if irred4(co,p):return p,pt,a,b,co
    return None

def criterion(fs):
    L=list(fs);r=R(L)
    for a,b in combinations(L,2):
        rest=[f for f in L if f not in (a,b)]
        if fs[a]==-fs[b] and R(rest+[sub(a,b)])==r-1:return 'collapse',a,b
        if fs[a]==fs[b] and R(rest)==r-2:return 'pair',a,b
    return None,None,None

def run(M,cap=5,fan_index=None):
    st=Counter();bad=[];seen=set();start=time.time();done=0
    for i,P in enumerate(fans(M)):
        if fan_index is not None and i!=fan_index:continue
        ge=geom(P)
        if ge is None:continue
        local=Counter()
        for m in range(3,min(cap,2*M)+1):
            for ss in combinations(range(2*M),m):
                if M not in ss or any(set(ss)<=set((a+j)%(2*M)for j in range(M))for a in range(2*M)):continue
                for fs,on,wf,pf,tf in model(P,ss,ge):
                    local['patterns']+=1
                    key=tuple(sorted(fs.items()))
                    if key in seen:local['duplicate']+=1;continue
                    seen.add(key)
                    cat,a,b=criterion(fs)
                    if cat=='collapse':local['collapse']+=1;continue
                    if cat=='pair':
                        rest={f:c for f,c in fs.items() if f not in (a,b)}
                        if rest and nonzero_moment(rest):local['pair']+=1;continue
                        local['pairzero']+=1
                    cert=certificate(fs)
                    if cert:
                        local['geometric']+=1;continue
                    local['unresolved']+=1
                    bad.append(dict(P=P,ss=ss,fs=list(fs.items()),on=list(on),cat=cat))
        st.update(local);done+=1
        print(M,P,dict(local),'elapsed',round(time.time()-start,1),flush=True)
    print('TOTAL',M,dict(st),'fans',done,'elapsed',round(time.time()-start,1),flush=True)
    if bad:
        print('UNRESOLVED',json.dumps(bad),flush=True)
        raise AssertionError('unresolved leading form')
    return st,bad

def nonzero_moment(fs):
    from itertools import combinations_with_replacement
    d=len(next(iter(fs)))
    for ix in combinations_with_replacement(range(d),4):
        if sum(c*f[ix[0]]*f[ix[1]]*f[ix[2]]*f[ix[3]] for f,c in fs.items()):return True
    return False

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('sizes',type=int,nargs='*',default=[4,5])
    ap.add_argument('--fan',type=int)
    ap.add_argument('--list',action='store_true')
    args=ap.parse_args()
    for M in args.sizes:
        if args.list:
            for i,P in enumerate(fans(M)):print(M,i,P,'path',geom(P) is not None)
        else:
            st,_=run(M,fan_index=args.fan)
            if args.fan is None and M in (4,5,6):
                assert st['patterns']=={4:476,5:7592,6:85408}[M],st
