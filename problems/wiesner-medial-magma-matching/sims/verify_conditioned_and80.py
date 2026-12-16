#!/usr/bin/env python3
"""Integer-only replay for conditioned stable-AND n=19,m=7,b=1 certificates.
No optimization libraries. See corresponding manuscript for each necessary inequality.
"""
import json,sys
from collections import Counter
from functools import lru_cache
from itertools import permutations, product
from math import comb
from pathlib import Path

@lru_cache(None)
def compositions(n,d):
    if d==1:return ((n,),)
    return tuple((i,)+u for i in range(n+1) for u in compositions(n-i,d-1))
def overlap(a,b):return sum(min(x,y) for x,y in zip(a,b))
def q(a):return sum(comb(x,2) for x in a)
def partitions_by_v(v):return ((0,),)+tuple(tuple(i for i in range(1,6) if v[i]==t) for t in sorted(set(v[1:]),reverse=True))
def canonical(x,groups):return all(tuple(x[i] for i in ix)==tuple(sorted((x[i] for i in ix),reverse=True)) for ix in groups)
def orbit(x,groups):
    out=[]
    for pp in product(*(set(permutations(x[i] for i in ix)) for ix in groups)):
        y=list(x)
        for ix,p in zip(groups,pp):
            for i,a in zip(ix,p):y[i]=a
        out.append(tuple(y))
    return out

def owner_domains(v):
    D=[]
    for i in range(6):
        d=[]
        for w in product(range(3),repeat=5):
            g=list(w);g.insert(i,12-sum(w));g=tuple(g)
            if g[i]<4:continue
            full=(7+g[0],)+g[1:]
            other=(6+v[0],)+v[1:]
            if overlap(full,other)<=9:d.append(g)
        D.append(d)
    # Arc consistency is a necessary filter, not an assumption of existence.
    while True:
        new=[[g for g in D[i] if all(any(overlap(g,h)<=2 for h in D[j]) for j in range(6) if i!=j)] for i in range(6)]
        if new==D:return D
        D=new

def grid(s):
    w=sorted(i+j for i in range(s) for j in range(s));p=[0]
    for x in w:p.append(p[-1]+x)
    return p
W=grid(12)
def grid_bal(z,p):
    t,r=divmod(z,p);return (p-r)*W[t]+r*W[t+1] if r else p*W[t]

def hall_orbit(desc,groups):
    assert len(desc)==len(groups)
    for ix,d in zip(groups,desc):assert len(ix)==len(d) and all(0<=z<=3 for z in d) and list(d)==sorted(d,reverse=True)
    o=[]
    for ww in product(*(set(permutations(d)) for d in desc)):
        L=[];U=[]
        for ix,w in zip(groups,ww):
            L.extend(i for i,z in zip(ix,w) if z&2);U.extend(i for i,z in zip(ix,w) if z&1)
        assert L
        o.append((tuple(L),tuple(U)))
    assert len(set(o))==len(o)
    return o

def validate_record(k,v,rec):
    G=partitions_by_v(v);D=owner_domains(v);N=[12-k,k]+list(map(len,G))
    if any(not d for d in D):
        assert rec is None or rec.get('empty',False)
        return 'empty',0,0
    assert rec is not None and not rec.get('empty',False),(k,v)
    assert rec['k']==k and tuple(rec['v'])==v
    weights=rec['weights'];assert all(type(w) is int and w>0 for key,w in weights)
    seen=set();rows=[];ep=[0]*len(G);rhs=0
    qv=q(v)+comb(k,2)
    for key,w in weights:
        serial=json.dumps(key,separators=(',',':'));assert serial not in seen;seen.add(serial)
        name=key[0]
        if name=='N':
            _,i,sign=key;assert 0<=i<len(N) and sign in (-1,1)
            rhs+=w*sign*N[i]
            fn=lambda typ,h,g,i=i,sign=sign:sign if typ==i else 0
        elif name in ('sub','mix'):
            x=tuple(key[1]);assert len(x)==(7 if name=='sub' else 6) and sum(x)==(10 if name=='sub' else 3) and min(x)>=0 and canonical(x,G)
            O=orbit(x,G);rhs+=w*len(O)
            if name=='sub':fn=lambda typ,h,g,O=O:sum(all(a<=b for a,b in zip(u,h)) for u in O)
            else:fn=lambda typ,h,g,O=O:0 if g is None else sum(all(a<=b for a,b in zip(u,g)) for u in O)
        elif name=='Q':
            rhs+=w*(9*comb(12,2)-(grid_bal(144-k*k,6)+W[k*k]+1)//2-qv)
            fn=lambda typ,h,g:0 if g is None else q(g)
        elif name=='E':
            # Six owner labels, two layers. 12 bins at marginal price 1,
            # then 12 at price 2. A budget of 30 buys at most 21 units.
            rhs+=w*21;fn=lambda typ,h,g:0 if g is None else 12-max(g)
        elif name=='hall':
            _,desc,plus=key;assert plus in (0,1)
            O=hall_orbit(desc,G);size=len(O[0][1]);assert size+plus>0
            rhs-=w*plus*sum(sum(v[i] for i in L) for L,U in O)
            def fn(typ,h,g,O=O,plus=plus):
                if g is None:
                    return -sum(min(sum(h[i] for i in L),len(U)+(plus if typ==0 else 0)) for L,U in O)
                own=max(range(6),key=g.__getitem__)
                return sum(sum(g[i] for i in L) for L,U in O if own in U)
        elif name=='grid':
            _,i,s=key;assert 0<=i<len(G) and 1<=s<=22
            ix=G[i];rhs+=w*(len(ix)*max(s*t-W[t] for t in range(145))+s*sum(v[j] for j in ix));ep[i]-=w
            fn=lambda typ,h,g,ix=ix,s=s:s*sum(h[j] for j in ix) if g is None else -s*sum(g[j] for j in ix)
        elif name=='gridcap':
            rhs+=w*(2*9*comb(12,2)-2*qv-W[k*k]);ep=[e+w for e in ep]
            fn=lambda typ,h,g:0 if g is None else 2*q(g)
        else:raise ValueError(key)
        rows.append((w,fn))
    assert min(ep)>=0,ep
    H=[[(7+g[0],)+g[1:]+(0,) for g in d] for d in D]
    B1=(6+v[0],)+v[1:]+(k+1,)
    minima=[];counts=[]
    for typ,num in enumerate(N):
        if not num:minima.append(0);counts.append(0);continue
        if typ<2:
            def candidates():
                for x in compositions(19-typ*(k+1),6):
                    if not canonical(x,G):continue
                    h=x+(typ*(k+1),)
                    if overlap(h,B1)>9:continue
                    if all(any(overlap(h,g)<=9 for g in d) for d in H):yield h,None
        else:
            # Canonical representatives of ALL owner-domain rows in this group.
            def candidates():
                seen=set()
                for i in G[typ-2]:
                    for g in D[i]:
                        t=list(g)
                        for ix in G:
                            for j,x in zip(ix,sorted((g[j] for j in ix),reverse=True)):t[j]=x
                        g=tuple(t)
                        if g not in seen:
                            seen.add(g);yield (7+g[0],)+g[1:]+(0,),g
        scores=[sum(w*fn(typ,h,g) for w,fn in rows) for h,g in candidates()]
        assert scores,(k,v,typ);minima.append(min(scores));counts.append(len(scores))
    gap=sum(n*d for n,d in zip(N,minima))-rhs
    assert gap==rec['gap'] and gap>0,(k,v,gap,rec['gap'],minima,rhs)
    return 'cert',gap,sum(counts)

def verify(path):
    ledger=json.loads(Path(path).read_text());recs={(x['k'],tuple(x['v'])):x for x in ledger};assert len(recs)==len(ledger)
    ks=sorted(set(k for k,v in recs));total=Counter();gaps=[]
    for k in ks:
        count=Counter();r=0
        for v in compositions(12-k,6):
            if max(v)>3 or tuple(sorted(v[1:],reverse=True))!=v[1:]:continue
            key=k,v
            if key not in recs and all(owner_domains(v)):
                count['uncovered']+=1;continue
            status,gap,num=validate_record(k,v,recs.pop(key,None));count[status]+=1;r+=num
            if gap:gaps.append(gap)
        print('k=',k,dict(count),'row representatives=',r,flush=True);total.update(count)
    assert not recs
    print('TOTAL',dict(total),'minimum positive gap',min(gaps) if gaps else None)
    return total
if __name__=='__main__':verify(sys.argv[1])
