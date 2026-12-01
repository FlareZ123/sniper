#!/usr/bin/env python3
"""Any base graph on <=7 vertices with clique-partition rank <=3,
plus a center with arbitrary base neighborhood and arbitrary private
leaves, has real sigma roots. Exact, no third-party dependencies."""
from itertools import permutations, product
from functools import lru_cache
from collections import Counter
from math import comb

def canon(adj):
    n=len(adj)
    groups={}
    for i,a in enumerate(adj):groups.setdefault(a.bit_count(),[]).append(i)
    best=None
    for pp in product(*(permutations(groups[d]) for d in sorted(groups))):
        p=sum(pp,());code=0
        for i in range(n):
            for j in range(i):code=(code<<1)|((adj[p[i]]>>p[j])&1)
        if best is None or code<best:best=code
    return best

def extend(adj,mask):
    n=len(adj)
    return tuple(a|(((mask>>i)&1)<<n) for i,a in enumerate(adj))+(mask,)

def atlas():
    gs=[()]
    for n in range(8):
        yield n,gs
        if n==7:break
        nxt={}
        for g in gs:
            for m in range(1<<n):
                h=extend(g,m);key=canon(h)
                if key not in nxt:nxt[key]=h
        gs=list(nxt.values())

def ranks(g):
    n=len(g)
    cl=[True]*(1<<n)
    for m in range(1,1<<n):
        u=m&-m;v=u.bit_length()-1;r=m^u
        cl[m]=cl[r] and not(r&~g[v])
    @lru_cache(None)
    def p(m):
        if not m:return (1,)
        u=m&-m;rest=m^u;sub=rest;ans=[0]*(m.bit_count()+1)
        while True:
            if cl[sub|u]:
                k=sub.bit_count()
                for i,a in enumerate(p(rest^sub)):ans[k+i]+=a
            if not sub:break
            sub=(sub-1)&rest
        while len(ans)>1 and ans[-1]==0:ans.pop()
        return tuple(ans)
    return p,cl

def trim(p):
    while len(p)>1 and p[-1]==0:p.pop()
    return p

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=v
    return trim(c)

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b):c[i+j]+=v*w
    return trim(c)

def pw(a,n):
    r=[1]
    for i in range(n):r=mul(r,a)
    return r

def lincomb(terms):
    p=[0]
    for c,vs in terms:
        q=[c]
        for v in vs:q=mul(q,v)
        p=add(p,q)
    return p

# Discriminant of monic quartic x^4+a x^3+b x^2+c x+d.
DTERMS=[(256,0,0,0,3),(-192,1,0,1,2),(-128,0,2,0,2),(144,0,1,2,1),(-27,0,0,4,0),(144,2,1,0,2),(-6,2,0,2,1),(-80,1,2,1,1),(18,1,1,3,0),(16,0,4,0,1),(-4,0,3,2,0),(-27,4,0,0,2),(18,3,1,1,1),(-4,3,0,3,0),(-4,2,3,0,1),(1,2,2,2,0)]

def checks(a,b,c,d):
    F=lincomb([(3,[a,a]),(-8,[b])])
    G=lincomb([(3,[a,a,a,a]),(16,[b,b]),(-16,[a,a,b]),(16,[a,c]),(-64,[d])])
    powers=[[pw(v,i) for i in range(5)] for v in (a,b,c,d)]
    D=lincomb([(coeff,[powers[i][ex] for i,ex in enumerate(ee)]) for coeff,*ee in DTERMS])
    return (F,G,D)

def shift(p,k):
    return [sum(a*comb(i,j)*k**(i-j) for i,a in enumerate(p) if i>=j) for j in range(len(p))]

def positive(p):
    # Check every integer before the first nonnegative Taylor-coefficient shift.
    if p[-1]<0:return False,-1
    for k in range(201):
        q=shift(p,k)
        if q[0]<0:return False,k
        if min(q)>=0:return True,k
    return False,201

def main():
    pairs=set();cnt=Counter();maxshift=0;bad=[];total=0
    for n,gs in atlas():
        full=(1<<n)-1;nr=0;new=0
        for g in gs:
            p,cl=ranks(g);base=p(full)
            if len(base)>4:continue
            nr+=1
            # Center belongs to one clique with a clique subset of its base neighbors.
            for mask in range(1<<n):
                core=[0]*5;sub=mask
                while True:
                    if cl[sub]:
                        for k,v in enumerate(p(full^sub)):
                            j=k+sub.bit_count();assert j<=4
                            core[j]+=v
                    if not sub:break
                    sub=(sub-1)&mask
                bpad=base+(0,)*(4-len(base))
                pair=(tuple(core),bpad)
                if pair in pairs:continue
                pairs.add(pair);new+=1
                polys=checks(*([core[k],bpad[k-1]] for k in range(1,5)))
                for j,q in enumerate(polys):
                    ok,k=positive(q);maxshift=max(maxshift,k)
                    if not ok:bad.append((n,g,mask,pair,j,q,k))
                total+=3
        cnt[n]=(len(gs),nr,new)
        print(n,len(gs),nr,new,'cumulative pairs',len(pairs),'bad',len(bad),'max shift',maxshift,flush=True)
    print('checks',total,'bad',len(bad),'max shift',maxshift)
    for b in bad[:10]:print('FAIL',b)
    assert not bad
    assert len(pairs)==6224 and total==18672 and maxshift==10
    assert list(cnt.values())==[(1,1,1),(1,1,1),(2,2,4),(4,4,12),(11,11,45),(34,33,208),(156,121,1138),(1044,377,4815)]
if __name__=='__main__':main()
