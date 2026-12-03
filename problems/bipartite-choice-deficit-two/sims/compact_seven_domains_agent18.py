#!/usr/bin/env python3
"""Exhaustive maximal support domains for seven rows with no three-cover."""
from itertools import permutations, product, combinations_with_replacement
from functools import lru_cache
from collections import Counter, defaultdict


def lattice(n):
    N=1<<n; full=N-1; all_sets=(1<<N)-1
    sub=[sum(1<<t for t in range(N) if t&s==t) for s in range(N)]
    down=[m for m in range(1,1<<N,2)
          if all((m&sub[s])==sub[s] for s in range(N) if m>>s&1)]
    elt={m:tuple(s for s in range(N) if m>>s&1) for m in down}
    forbidden=[sum(1<<r for r in range(N) if r|s==full) for s in range(N)]
    @lru_cache(None)
    def allowed(x,y):
        z=0
        for s in elt[x]:
            for t in elt[y]:z|=forbidden[s|t]
        return all_sets^z
    ps=list(permutations(range(n)))
    mp=[[sum(1<<p[j] for j in range(n) if s>>j&1) for s in range(N)] for p in ps]
    act={m:[sum(1<<q[s] for s in elt[m]) for q in mp] for m in down}
    return down,elt,allowed,ps,act


def independent_three_domains():
    D,elt,A,ps,act=lattice(4)
    assert len(D)==167
    reps=set(); count=0
    for x in D:
        for y in D:
            z=A(x,y)
            if not z:continue
            assert z in elt
            if A(x,z)!=y or A(y,z)!=x:continue
            count+=1
            reps.add(min(tuple(sorted(act[m][j] for m in (x,y,z))) for j in range(len(ps))))
    assert (count,len(reps))==(578,21)
    result=[]
    for t in sorted(reps):
        # S clique; fourth independent vertex exists iff some S vertex misses all three T rows.
        if not all(any(m>>(1<<i)&1 for m in t) for i in range(4)):continue
        su=set(range(1,16))
        for i,m in enumerate(t):su|={(1<<(i+4))|s for s in elt[m]}
        result.append(tuple(sorted(su)))
    assert len(result)==20
    return result


def alpha_two_triple_domains():
    D,elt,A,ps,act=lattice(3)
    cap1=sum(1<<s for s in range(8) if s.bit_count()<=1); cap2=127
    D1=[m for m in D if not m&~cap1];D2=[m for m in D if not m&~cap2]
    assert (len(D2),len(D1))==(18,8)
    count=0;reps=set()
    for f in D2:
        for g in product(D1,repeat=3):
            if any(g[j]&~A(f,g[i]) for i in range(3) for j in range(i+1,3)):continue
            h=tuple(cap2&A(f,g[i]) for i in range(3))
            if any(s not in D2 for s in h):continue
            if any(g[i]&~h[j] for i in range(3) for j in range(3) if i!=j):continue
            gm=[]
            for i in range(3):
                v=cap1&A(f,h[i])
                for j in range(3):
                    if j!=i:v&=A(f,g[j])&h[j]
                gm.append(v)
            if tuple(gm)!=g:continue
            fm=cap2
            for i in range(3):
                fm&=A(g[i],h[i])
                for j in range(i+1,3):fm&=A(g[i],g[j])
            if fm!=f:continue
            count+=1
            reps.add(min((act[f][i],tuple(act[h[k]][i] for k in p),tuple(act[g[k]][i] for k in p))
                         for i in range(6) for p in ps))
    assert (count,len(reps))==(682,56)
    result=[]
    for f,h,g in sorted(reps):
        # S,T cliques; r0 isolated from T. Alpha>=3 iff S vertex misses r0 and at least one T vertex.
        if not all((f>>(1<<i)&1) or all(s>>(1<<i)&1 for s in h) for i in range(3)):continue
        su=set(range(1,8));su|={8|s for s in elt[f]}
        for i in range(3):
            su|={(1<<(i+4))|s for s in elt[h[i]]}
            su|={(112^(1<<(i+4)))|s for s in elt[g[i]]}
        result.append(tuple(sorted(su)))
    assert len(result)==49
    return result


def graph(su):
    adj=[0]*7
    for s in su:
        for i in range(7):
            if s>>i&1:adj[i]|=s^(1<<i)
    return adj


def canonical(su):
    groups={}
    for i in range(7):
        key=tuple(sum(1 for s in su if s.bit_count()==j and s>>i&1) for j in range(2,5))
        groups.setdefault(key,[]).append(i)
    blocks=[groups[k] for k in sorted(groups)];best=None
    for p in product(*(permutations(b) for b in blocks)):
        order=sum(p,()); mp=[0]*128
        for j,i in enumerate(order):mp[1<<i]=1<<j
        for s in range(1,128):
            if s&(s-1):mp[s]=mp[s&-s]|mp[s^(s&-s)]
        can=tuple(sorted(mp[s] for s in su))
        if best is None or can<best:best=can
    return best


def reduction(su):
    adj=graph(su);seen=0; comps=[]
    for i in range(7):
        if seen>>i&1:continue
        q=[i];seen|=1<<i
        for j in q:
            for k in range(7):
                if adj[j]>>k&1 and not seen>>k&1:seen|=1<<k;q.append(k)
        if len(q)>1:comps.append(q)
    if len(comps)>1:return 'disconnected'
    if any(x.bit_count()==1 for x in adj):return 'leaf'
    for h in range(1,128):
        if h.bit_count()!=3 or h in su:continue
        for c in range(1,128):
            if c.bit_count()!=2 or c&h:continue
            L=127^h^c
            if all(not adj[i]&(h|L) for i in range(7) if L>>i&1):return 'two-center'
    return 'remaining'


def domains():
    Q=independent_three_domains();T=alpha_two_triple_domains()
    P=[tuple(i for i in range(1,128) if i.bit_count()<=2)]
    full=defaultdict(list)
    for prefix,ds in [('Q',Q),('T',T),('P',P)]:
        for i,su in enumerate(ds):
            assert all((a|b|c)!=127 for a,b,c in combinations_with_replacement(su,3))
            assert all(t in su for s in su for t in range(1,128) if t&s==t)
            full[canonical(su)].append((prefix,i))
    assert len(full)==44
    assert Counter(reduction(s) for s in full)==Counter(remaining=38,leaf=4,disconnected=1,**{'two-center':1})
    return full

if __name__=='__main__':
    full=domains()
    for i,(su,orig) in enumerate(full.items()):
        print(i,reduction(su),orig,','.join(map(str,su)))
    print('PASS: 44 maximal domains, 6 eliminated, 38 remaining')
