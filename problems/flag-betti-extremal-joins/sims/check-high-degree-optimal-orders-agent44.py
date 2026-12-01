"""Direct rank checks for high-degree optimizer classification and rank invariant."""
from functools import lru_cache
from math import factorial, prod
from itertools import combinations
from random import Random
from pathlib import Path
import runpy
core=runpy.run_path(str(Path(__file__).with_name('check-high-degree-profile-agent44.py')))
Q,B,betti,rank=[core[x] for x in ('Q','B','betti','rank')]

def edge(a,b): return tuple(sorted((a,b)))

def prepeak_count(p,s):
    n=2*p+s
    initial={(2*i,2*i+1) for i in range(p)}
    initial|={(i,j) for i in range(n) for j in range(max(i+1,2*p),n)}
    peak={(2*i,2*i+1) for i in range(p)}
    for i in range(s): peak|={(2*i,2*p+i),(2*i+1,2*p+i)}
    removable=sorted(initial-peak)
    full=(1<<len(removable))-1
    @lru_cache(None)
    def dp(mask):
        E=initial-{e for i,e in enumerate(removable) if mask>>i&1}
        if betti(n,E,p)!=B(p,s,len(E)): return 0
        if mask==full: return 1
        return sum(dp(mask|1<<i) for i in range(len(removable)) if not mask>>i&1)
    ans=dp(0)
    pred=factorial(s)*prod(3**j*factorial(2*p-2)*factorial(j) for j in range(s))
    assert ans==pred,(p,s,ans,pred)
    return ans,dp.cache_info().currsize

def faces(n,E,k):
    return [f for f in combinations(range(n),k) if not any((a,b) in E for a,b in combinations(f,2))]

def cross_rank(n,p,E,F):
    # F subset E: inclusion I(E) -> I(F). E is prepeak, so no p+1 faces.
    src=faces(n,E,p); tgt=faces(n,F,p)
    lower={f:i for i,f in enumerate(faces(n,E,p-1))}
    target={f:i for i,f in enumerate(tgt)}
    basis={}; cycles=[]
    for f in src:
        x=sum(1<<lower[g] for g in combinations(f,p-1))
        y=1<<target[f]
        while x:
            h=x.bit_length()-1
            if h in basis:
                a,b=basis[h]; x^=a; y^=b
            else: basis[h]=(x,y); break
        if not x: cycles.append(y)
    bounds=[sum(1<<target[g] for g in combinations(f,p)) for f in faces(n,F,p+1)]
    return rank(bounds+cycles)-rank(bounds)

def random_rank_tests(p,s,rng):
    n=2*p+s
    E={(2*i,2*i+1) for i in range(p)}
    E|={(i,j) for i in range(n) for j in range(max(i+1,2*p),n)}
    triples=[(2*i,2*i+1,2*p+i) for i in range(s)]
    states=[]
    for j in range(s):
        selected=[set(rng.sample(list(triples[i]),2)) for i in range(j)]
        first=[edge(2*p+j,v) for i,T in enumerate(selected) for v in T]
        first.extend(edge(2*p+j,v) for i in range(j+1,p) for v in (2*i,2*i+1))
        rng.shuffle(first)
        states.append((E.copy(),j,[T.copy() for T in selected],False))
        for k,e in enumerate(first):
            E.remove(e)
            states.append((E.copy(),j,[T.copy() for T in selected],k+1==len(first)))
        order=list(range(j));rng.shuffle(order)
        for i in order:
            v=next(iter(set(triples[i])-selected[i])); E.remove(edge(2*p+j,v));selected[i].add(v)
            states.append((E.copy(),j,[T.copy() for T in selected],True))
    order=list(range(s));rng.shuffle(order)
    post=[(E.copy(),{})]; merges={}
    for i in order:
        f=edge(*rng.sample(list(triples[i]),2));E.remove(f);merges[i]=set(f);post.append((E.copy(),{k:v.copy() for k,v in merges.items()}))
    count=0
    for G,j,T,active in states:
        u=set(triples[j][:2]); w={triples[j][0],triples[j][2]}
        for H,M in post:
            if any(M.get(i)==set(triples[i][:2]) for i in range(j+1,s)): predicted=0
            else:
                old=prod(1 if i in M else 2 for i in range(j)) if M.get(j)!=u else 0
                new=0
                if active and M.get(j)!=w:
                    new=prod((len(T[i])-1 if i not in M else int(T[i]!=M[i])) for i in range(j))
                predicted=max(old,new) if j in M else old+new
            actual=cross_rank(n,p,G,H)
            assert actual==predicted,(p,s,j,T,active,M,actual,predicted)
            count+=1
    return count

if __name__=='__main__':
    for p,s in [(2,1),(2,2),(3,1),(3,2),(3,3),(4,1),(4,2)]:
        print('count',p,s,prepeak_count(p,s),flush=True)
    rng=Random(4401)
    count=sum(random_rank_tests(p,s,rng) for p in range(2,5) for s in range(1,p+1) for _ in range(5))
    print('rank-invariant comparisons:',count)
