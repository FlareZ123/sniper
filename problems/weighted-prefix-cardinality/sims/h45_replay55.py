#!/usr/bin/env python3
"""Rank-five high-tail exact finite replay. SciPy only proposes LP duals."""
from higher_tail_pair55 import Q,comb,g,score,typ,words,bound
from collections import Counter,defaultdict
from functools import lru_cache
from concurrent.futures import ProcessPoolExecutor
import numpy as np
from scipy.optimize import linprog
import argparse

def sp_add(C,R,w):
    seen=set(R);q=[]
    def push(u,v):
        if u.startswith(v):r=u[len(v):]
        elif v.startswith(u):r=v[len(u):]
        else:return True
        if not r:return False
        if r not in seen:seen.add(r);q.append(r)
        return True
    if any(not push(v,w) for v in C) or any(not push(r,w) for r in R):return None
    D=C+[w]
    for r in q:
        if any(not push(r,v) for v in D):return None
    return tuple(seen)
def sp(C):
    D=[];r=()
    for w in C:r=sp_add(D,r,w);assert r is not None;D.append(w)
    return r
def enc(w):return int('1'+w.translate(str.maketrans('ab','01')),2)
def bases(rs):
    V=[('a'*l+'b'+'a'*(a-l),a) for a in range(1,6) for l in range(a+1)]
    def dfs(i,C,R,used):
        if tuple(sorted(map(enc,C)))<=tuple(sorted(enc(w[::-1]) for w in C)):yield C.copy()
        for k in range(i,len(V)):
            w,a=V[k]
            if a<=rs and a in used:continue
            T=sp_add(C,R,w)
            if T is not None:yield from dfs(k+1,C+[w],T,used|{a})
    return list(dfs(0,[],(),set()))

# A4's exact one-b-separated dictionary automaton, with optional gap cap L.
def automaton(B1,d=5):
    prefixes={''}|{w[:i] for w in B1 for i in range(1,len(w)+1)}
    ends=set(B1);nexts={p:tuple(p+c if p+c in prefixes else None for c in 'ab') for p in prefixes}
    init=(((0,0),),('',))
    @lru_cache(None)
    def move(st,c):
        hi,lo=st;v=set();accept=False
        for a,b in hi:
            if c==0:
                if a==d:continue
                aa,bb=a+1,b
            else:aa,bb=a,min(2,b+1)
            v.add((aa,bb));accept|=bb==2
        w={nexts[p][c] for p in lo};w.discard(None)
        if accept or w&ends:v.add((0,0));w.add('')
        k=d+1;vv=[]
        for a,b in sorted(v,key=lambda p:(-p[1],p[0])):
            if a<k:vv.append((a,b));k=a
        ww=tuple(sorted(p for p in w if any(nexts[p])))
        return (tuple(vv),ww) if vv or ww else None
    states=[init];idx={init:0};edges=[]
    for st in states:
        row=[]
        for k in range(2*d+1):
            v=move(st,1)
            if v is not None:
                if v not in idx:idx[v]=len(states);states.append(v)
                row.append((k,idx[v]))
            st=move(st,0)
            if st is None:break
        else:assert st is None or move(st,1) is None
        edges.append(row)
    return edges

def cert(R,x,L=10):
    a,b=x.numerator,x.denominator;p=[a**k*b**(10-k) for k in range(11)];den=b**10
    R=[[(k,j) for k,j in r if k<=L] for r in R]
    q=[10**7]*len(R)
    for _ in range(35):
        v=[sum(p[k]*q[j] for k,j in r) for r in R];mx=max(v)
        q=[max(1,t*10**7//mx) for t in v]
    v=[sum(p[k]*q[j] for k,j in r) for r in R];Y=10**7;yi=min(qi*den*Y//vi for qi,vi in zip(q,v) if vi)
    assert yi>0 and all(yi*vi<=Y*den*qi for qi,vi in zip(q,v))
    return Q(yi,Y)

SCREEN=[Q(2,3),Q(67,100),Q(13,20),Q(7,10),Q(3,5),Q(5,8),Q(3,4),Q(11,20),Q(1,2),Q(4,5)]
XS=[Q(x) for x in ['0.62','0.64','0.65','0.66','0.67','0.675','0.68','0.69','0.70','0.72','0.75','0.80','0.84']]

def screen(B1,edges,j,S,target):
    fixed=[(w.count('a'),1) for w in B1];fixedscore=sum(score(a,b,j,S) for a,b in fixed)
    types=[(a,b,score(a,b,j,S),1 if a<j-1 else comb(a+b,a)) for a in range(1,6) for b in range(2,S+1) if score(a,b,j,S)]
    baseR=sp(B1);remaining=[0]+[m for m in range(2,S+1) if sp_add(B1,baseR,'b'*m) is not None]
    total=len(remaining)
    for x in SCREEN:
        y=cert(edges,x);base_mass=sum(x**a*y for a,b in fixed)
        opts=sorted([(x**a*y**b,c,u) for a,b,c,u in types],key=lambda t:Q(t[1],1)/t[0],reverse=True)
        keep=[]
        for m in remaining:
            mass=1-base_mass-(y**m if m else 0)
            if mass<0:continue
            val=Q(fixedscore+(score(0,m,j,S) if m else 0))
            for w,c,u in opts:
                take=min(Q(u),mass/w);val+=take*c;mass-=take*w
                if not mass:break
            if val>=target:keep.append(m)
        remaining=keep
        if not remaining:break
    return total,remaining

@lru_cache(None)
def pool(j,S):return tuple(w for a in range(1,6) for b in range(2,S+1) if score(a,b,j,S) for w in words(a,b))
def prepare(B1,m,j,S,E):
    F=list(B1)+(['b'*m] if m else [])+([] if E is None else list(E));R=sp(F)
    W=[w for w in pool(j,S) if (E is None or max(typ(w)[2:])<5) and sp_add(F,R,w) is not None]
    if m:
        caps=defaultdict(set)
        for w in W:
            core=w.strip('b');bl=len(w)-len(w.lstrip('b'));br=len(w)-len(w.rstrip('b'))
            caps[typ(w)].add((core,bl%m,br%m))
        ts={t:len(s) for t,s in caps.items()}
    else:ts=Counter(map(typ,W))
    return F,ts
def row(F,ts,x,y,L):
    fL=[Q(0)]*6;fR=fL.copy();uL=fL.copy();uR=fL.copy();fm=Q(0)
    for w in F:
        a,b,l,r=typ(w);u=x**a*y**b;fm+=u;fL[l]+=u;fR[r]+=u
    mass={t:x**t[0]*y**t[1] for t in ts}
    for (a,b,l,r),n in ts.items():u=mass[a,b,l,r]*n;uL[l]+=u;uR[r]+=u
    tail=lambda v,k:sum(v[max(0,L-k+1):])
    Dff=sum(fL[i]*tail(fR,i) for i in range(6))
    return {t:u*(1-tail(fR,t[2])-tail(fL,t[3])-(tail(uR,t[2])+tail(uL,t[3]))/2) for t,u in mass.items()},1-fm+Dff

def conditional(B1,m,j,S,target,pressure,E=None):
    F,ts=prepare(B1,m,j,S,E);fixed=sum(score(*typ(w)[:2],j,S) for w in F)
    if fixed+sum(score(*t[:2],j,S)*n for t,n in ts.items())<target:return True
    tsl=sorted(ts);caps=[ts[t] for t in tsl];cs=[score(*t[:2],j,S) for t in tsl]
    A=[];rhs=[];exact=[]
    def add(ar,br):
        exact.append((ar,br));A.append([float(ar.get(t,0)) for t in tsl]);rhs.append(float(br))
    for a in range(1,j-1):
        for b in range(2,S+1):
            if any(t[:2]==(a,b) for t in ts):add({t:int(t[:2]==(a,b)) for t in ts},Q(1))
    for x,y,L in pressure:add(*row(F,ts,x,y,L))
    res=linprog(-np.array(cs,dtype=float),A_ub=A,b_ub=rhs,bounds=list(zip([0]*len(caps),caps)),method='highs')
    if not res.success:return False
    rows=[]
    for (Ar,br),z in zip(exact,res.ineqlin.marginals):
        if z>=-1e-9:continue
        lam=Q(round(-z*10**5),10**5)
        rows.append((lam,Ar,br))
    return bound(j,S,ts,rows,fixed)<target

def ecases(B1,m,j,S):
    F=B1+(['b'*m] if m else []);R=sp(F)
    E=[w for b in range(2,S+1) if score(5,b,j,S) for w in ('a'*5+'b'*b,'b'*b+'a'*5)]
    def dfs(k,C,R,Es):
        if k==len(E):yield Es;return
        yield from dfs(k+1,C,R,Es)
        w=E[k];T=sp_add(C,R,w)
        if T is not None:yield from dfs(k+1,C+[w],T,Es+[w])
    yield from dfs(0,F,R,[])

def task(tup):
    i,B1,j,S,target=tup;edges=automaton(B1);total,openms=screen(B1,edges,j,S,target)
    if not openms:return (total,0,0,0,[])
    ps=[(x,cert(edges,x,L),L) for L in (7,8,9) for x in XS];hard=cases=0;bad=[]
    for m in openms:
        if conditional(B1,m,j,S,target,ps):continue
        hard+=1
        for E in ecases(B1,m,j,S):
            cases+=1
            if not conditional(B1,m,j,S,target,ps,E):bad.append((i,m,E))
    return total,len(openms),hard,cases,bad

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int,default=4500);p.add_argument('--workers',type=int,default=4);p.add_argument('--j',type=int,default=4);p.add_argument('--S',type=int,default=5);a=p.parse_args()
    bs=bases(a.j-2);print('one-b bases',len(bs),flush=True);assert len(bs)=={4:4500,5:3662}[a.j]
    target=g(a.j,a.S);T=[(i,B1,a.j,a.S,target) for i,B1 in enumerate(bs) if a.start<=i<a.end]
    totals=[0]*4;bad=[]
    with ProcessPoolExecutor(max_workers=a.workers) as e:
        for k,r in enumerate(e.map(task,T,chunksize=8)):
            for q in range(4):totals[q]+=r[q]
            bad.extend(r[4])
            if (k+1)%500==0:print(k+1,totals,'unclosed',len(bad),flush=True)
    print('base/marker cases, initial open, conditional open, extreme cases:',totals,'unclosed',len(bad),flush=True)
    if bad:print('unclosed keys',bad[:50],flush=True)
    assert not bad
