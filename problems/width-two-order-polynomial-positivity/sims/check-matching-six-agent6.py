#!/usr/bin/env python3
"""Exact positivity certificate for width-two posets of matching number <=6.
See ../im-results/matching-six-and-padding-agent6.md.
Uses only Python stdlib and integer arithmetic. Run as a standalone script.
"""
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, product
from math import factorial
from functools import lru_cache

def mulsum(p,units,h):
    z=defaultdict(int)
    for key,c in p.items():
        if c:
            if h: z[key]+=h*c
            for u in units: z[key+u]+=c
    return {k:v for k,v in z.items() if v}

def falling_coeffs(d):
    z=[1]
    for i in range(d):
        z=[-i*z[0]]+[z[j-1]-i*z[j] for j in range(1,len(z))]+[z[-1]]
    return z

def matchable(rows,d):
    assert len(rows)==d
    rows=sorted(rows,key=int.bit_count)
    if not rows:return True
    masks={0}
    for r in rows:
        nxt=set()
        for used in masks:
            z=r&~used
            while z:
                x=z&-z;z-=x;nxt.add(used|x)
        if not nxt:return False
        masks=nxt
    return True

@lru_cache(None)
def subsets(t,d):
    return tuple(combinations(range(t),d))

def numerator(a,b,core,maxpow,row_types,col_types):
    k=a+b; bits=(k+maxpow).bit_length();mask=(1<<bits)-1
    assert row_types[0]==col_types[0]==0
    p=len(row_types);q=len(col_types);units=[1<<(bits*i) for i in range(p+q)]
    ru={v:units[i] for i,v in enumerate(row_types)};cu={v:units[p+i] for i,v in enumerate(col_types)}
    rm=[tuple(combinations_with_replacement(row_types[1:],i)) for i in range(k+1)]
    cm=[tuple(combinations_with_replacement(col_types[1:],i)) for i in range(k+1)]
    terms=[Counter() for _ in range(k+1)]
    for d in range(k+1):
        for cr in range(min(a,d)+1):
            for cc in range(min(b,d)+1):
                nr,nc=d-cr,d-cc
                if nr>cc or nc>cr:continue
                for R in subsets(a,cr):
                    for C in subsets(b,cc):
                        for U in rm[nr]:
                            urows=[sum(((u>>c)&1)<<i for i,c in enumerate(C)) for u in U]
                            if any(x==0 for x in urows):continue
                            for V in cm[nc]:
                                rows=[sum(((core[r]>>c)&1)<<i for i,c in enumerate(C))+sum(((v>>r)&1)<<(cc+j) for j,v in enumerate(V)) for r in R]+urows
                                if matchable(rows,d):
                                    terms[d][sum(ru[u] for u in U)+sum(cu[v] for v in V)]+=1
    N=defaultdict(int); fac=[factorial(i) for i in range(k+1)]; falling=[falling_coeffs(i) for i in range(k+1)]
    for d,ts in enumerate(terms):
        W=defaultdict(int)
        for key,count in ts.items():
            w={0:1};div=1;z=key;i=0
            while z:
                v=z&mask;z>>=bits
                if v:
                    div*=fac[v];u=units[i]
                    w={old+u*j:c*x for old,c in w.items() for j,x in enumerate(falling[v]) if x}
                i+=1
            scale=fac[d]*count
            assert scale%div==0
            for key2,c in w.items():W[key2]+=scale//div*c
        for h in range(k-d):W=mulsum(W,units,h)
        for key,c in W.items():N[key]+=(-1)**d*c
    return {key:c for key,c in N.items() if c},units,bits,mask

def amgm(N,units,bits,mask,broad=False):
    capacity={k:2*c for k,c in N.items() if c>0}
    neg=[(k,-c) for k,c in N.items() if c<0]
    opts={}
    for key,c in neg:
        au=[(u,(key>>(bits*i))&mask) for i,u in enumerate(units) if (key>>(bits*i))&mask]
        if broad:
            opts[key]=[]
            for diffs in product(*(range(-e,e+1) for u,e in au)):
                if sum(diffs):continue
                v=sum(u*d for (u,e),d in zip(au,diffs))
                if v<=0:continue
                q,r=key+v,key-v
                if q in capacity and r in capacity:opts[key].append((q,r))
        else:
            us=[u for u,e in au]
            opts[key]=[(key+u-v,key-u+v) for i,u in enumerate(us) for v in us[i+1:] if capacity.get(key+u-v,0)>0 and capacity.get(key-u+v,0)>0]
    neg.sort(key=lambda t:(len(opts[t[0]]),-t[1]))
    remaining=[]
    for key,c in neg:
        for q,r in sorted(opts[key],key=lambda t:-min(capacity[t[0]],capacity[t[1]])):
            h=min(c,capacity[q],capacity[r])
            assert h>=0
            capacity[q]-=h;capacity[r]-=h;c-=h
            if not c:break
        if c:remaining.append((key,c))
    return remaining

@lru_cache(None)
def type_sets(m):
    z=set()
    def go(a,b,t):
        t=t|{((1<<a)-1)^((1<<b)-1)}
        if a==b==m:
            z.add(tuple(sorted(t)));return
        if a<m:go(a+1,b,t)
        if b<a:go(a,b+1,t)
    go(0,0,set())
    return sorted(z)

def monotone_boards(a,b):
    z=set()
    def go(i,l,u,rows):
        if i==a:z.add(tuple(rows));return
        for x in range(l,b+1):
            for y in range(max(x,u),b+1):
                go(i+1,x,y,rows+[((1<<y)-1)^((1<<x)-1)])
    go(0,0,0,[])
    return sorted(z)

def run():
    totals=[]
    for b in (1,2,3):
        a=6-b;summary=Counter();nt=0
        for core in monotone_boards(a,b):
            for rt,ct in product(type_sets(b),type_sets(a)):
                if any(c not in rt for c in core): continue
                if any(sum(((core[i]>>j)&1)<<i for i in range(a)) not in ct for j in range(b)):continue
                nt+=1;N,U,bits,mask=numerator(a,b,core,3,rt,ct)
                for p in (0,1,2,3):
                    if p:N=mulsum(N,U,0)
                    if not amgm(N,U,bits,mask):
                        summary[(p,'simple')]+=1;break
                    if not amgm(N,U,bits,mask,True):
                        summary[(p,'broad')]+=1;break
                else:
                    raise AssertionError((b,core,rt,ct))
        print('RESULT',b,nt,summary,'FAILED 0',flush=True)
        totals.append((nt,dict(summary)))
    assert totals==[(372,{(0,'simple'):362,(0,'broad'):10}),
                    (788,{(0,'simple'):745,(0,'broad'):41,(1,'broad'):2}),
                    (1002,{(0,'simple'):940,(1,'simple'):62})]
    print('PASS: all 2162 mixed six-cover patterns',flush=True)

if __name__=='__main__':run()
