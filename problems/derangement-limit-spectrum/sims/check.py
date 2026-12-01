#!/usr/bin/env python3
"""Finite structural checks; theorem is proved in the accompanying note."""
from collections import deque
from functools import lru_cache
from itertools import combinations, permutations, product
from math import factorial

def std(w):
    rank={v:i+1 for i,v in enumerate(sorted(w))}
    return tuple(rank[v] for v in w)

def direct(*parts):
    ans=[]; shift=0
    for p in parts:
        ans.extend(x+shift for x in p); shift+=len(p)
    return tuple(ans)

def inflate(s,blocks):
    lens=list(map(len,blocks)); ans=[]
    for i,p in enumerate(blocks):
        shift=sum(lens[j] for j in range(len(blocks)) if s[j]<s[i])
        ans.extend(v+shift for v in p)
    return tuple(ans)

def graph(p):
    adj=[set() for _ in p]
    for i,j in combinations(range(len(p)),2):
        if p[i]>p[j]: adj[i].add(j);adj[j].add(i)
    return adj

def dist(g,s,t):
    todo=deque([(s,0)]); seen={s}
    while todo:
        v,d=todo.popleft()
        if v==t:return d
        for w in g[v]-seen:
            seen.add(w);todo.append((w,d+1))

def oscillation(m):
    path=[1];j=1
    while len(path)<m:
        path.extend((2*j+1,2*j));j+=1
    return std([2 if i==1 else i+2 if i%2==0 else i-2 for i in sorted(path[:m])])

def marked(m,k=3):
    p=oscillation(m);g=graph(p)
    ends=[i for i in range(m) if len(g[i])==1]
    assert len(ends)==2 and sorted(map(len,g))==[1,1]+[2]*(m-2)
    assert dist(g,*ends)==m-1
    ans=set()
    for a,b in product(tuple(permutations(range(1,k+1))),repeat=2):
        blocks=[(1,)]*m
        blocks[ends[0]]=a;blocks[ends[1]]=b
        q=inflate(p,blocks);g=graph(q)
        hubs=[i for i,ngh in enumerate(g) if len(ngh)>=k+1]
        assert len(hubs)==2 and dist(g,*hubs)==m-3
        assert sum(len(ngh)>2 for ngh in g)<=2*k+2
        ans.add(q)
    assert len(ans)==factorial(k)**2
    return ans

def check_antichain():
    families={m:marked(m) for m in range(5,11)}
    comparisons=0
    for m,family in families.items():
        for q in family:
            for h,smaller in families.items():
                if h>=m:continue
                for indices in combinations(range(len(q)),h+4):
                    pat=std([q[i] for i in indices]);comparisons+=1
                    assert pat not in smaller
                    assert sum(abs(v-i)>2 for i,v in enumerate(pat,1))<=8
    print('Antichain: %d inflated permutations, %d exact cross-size subpatterns' %
          (sum(map(len,families.values())),comparisons))

def simple(p):
    n=len(p)
    return all(max(p[a:b])-min(p[a:b])+1!=b-a for a in range(n)
               for b in range(a+2,n+1) if b-a!=n)

def parts(p):
    cuts=[0];top=0
    for i,v in enumerate(p,1):
        top=max(top,v)
        if top==i:cuts.append(i)
    return tuple(tuple(v-a for v in p[a:b]) for a,b in zip(cuts,cuts[1:]))

@lru_cache(None)
def bounded(n,K=2):
    if n==0:return ((),)
    return tuple(direct(p,q) for k in range(1,min(n,K)+1)
                 for p in permutations(range(1,k+1)) if len(parts(p))==1
                 for q in bounded(n-k,K))

def comp(n,m):
    if m==1:
        if n>=1:yield (n,)
        return
    for a in range(1,n-m+2):
        for tail in comp(n-a,m-1):yield (a,)+tail

def check_inflation():
    s4=[p for p in permutations(range(1,5)) if simple(p)]
    s5=[p for p in permutations(range(1,6)) if simple(p)]
    assert len(s4)==2 and len(s5)==6
    checked=0
    for n in range(5,12):
        by_perm={}
        for pi in s5:
            for lens in comp(n,5):
                for blocks in product(*(bounded(l) for l in lens)):
                    p=inflate(pi,blocks)
                    assert p not in by_perm and len(parts(p))==1
                    by_perm[p]=(pi,blocks)
                    for i,block in enumerate(blocks):
                        pos=sum(lens[:i]);val=sum(lens[j] for j in range(5) if pi[j]<pi[i])
                        if any(val+b==pos+j for j,b in enumerate(block,1)):
                            assert abs(val-pos)<=1
                    checked+=1
        for sig in s4:
            for d in range(3):
                for lens in comp(n-d,5):
                    for blocks in product(*(bounded(l) for l in lens)):
                        for tail in permutations(range(1,d+1)):
                            core=inflate(sig,blocks[1:]);p=direct(blocks[0],core,tail)
                            assert p not in by_perm
                            by_perm[p]=(sig,blocks,tail)
                            assert [part for part in parts(p) if len(part)>max(2,d)]==[core]
                            if (1,) in parts(blocks[0]):
                                assert any(i==v for i,v in enumerate(p,1))
                            checked+=1
    print('Inflation: %d exact tuples, no collisions, unique core and offsets verified'%checked)

if __name__=='__main__':
    assert factorial(19)>5**20
    assert all(factorial(j)<=20**(j-1) for j in range(1,21))
    assert factorial(3)**2>=21-1
    print('Exact inequalities: 5 < R < 21, 36 antichain choices/length')
    check_antichain();check_inflation()
