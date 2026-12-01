#!/usr/bin/env python3
"""Independent exact regression for principal-filter CONS bijection.
Naturally labelled finite posets, exhaustive through n=4 for every coarse map
and rank permutation; every n=5 naturally labelled poset for beta=(5).
Also checks exact marginal and pairwise record probabilities at n<=5.
"""
from itertools import permutations, product, combinations
from fractions import Fraction
from collections import Counter
from math import factorial

def posets(n):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        le=[1<<i for i in range(n)]
        for k,(i,j) in enumerate(edges):
            if mask>>k&1: le[i]|=1<<j
        if all(not(le[i]>>j&1) or le[j]&~le[i]==0 for i in range(n) for j in range(i+1,n)):
            yield tuple(le)

def ordered_partitions(n):
    for k in range(1,n+1):
        for f in product(range(k),repeat=n):
            if len(set(f))==k:
                yield tuple(tuple(i for i in range(n) if f[i]==j) for j in range(k)), f

def respects(le,f):
    return all(not(le[i]>>j&1) or f[i]<=f[j] for i in range(len(f)) for j in range(i+1,len(f)))

def min_of(le,block):
    b=sum(1<<x for x in block)
    mins=[x for x in block if le[x]&b==b]
    return mins[0] if mins else None

def encode(le,coarse,rank):
    refined=[]; output=[]
    for block in coarse:
        residual=set(block); group=[]
        while residual:
            v=max(residual,key=rank.__getitem__)
            filt=tuple(sorted(x for x in residual if le[v]>>x&1))
            assert v in filt
            group.append((filt, v)); residual.difference_update(filt)
        for filt,v in reversed(group):
            refined.append(filt)
            output.extend(rank[x] for x in filt if x!=v)
            output.append(rank[v])
    return tuple(refined),tuple(output)

def coarsen(refined,beta):
    blocks=[]; z=0
    for b in beta:
        acc=[]
        while len(acc)<b and z<len(refined):
            acc.extend(refined[z]);z+=1
        if len(acc)!=b: return None
        blocks.append(tuple(sorted(acc)))
    return tuple(blocks) if z==len(refined) else None

def consistent(refined,beta,word):
    j=0; b=0; prev=-1
    for block in refined:
        k=len(block); w=word[j:j+k];j+=k
        if w[-1]!=max(w) or w[-1]<=prev: return False
        prev=w[-1];b+=k
        if b==beta[0]: beta=beta[1:];b=0;prev=-1
        elif b>beta[0]: return False
    return not beta and j==len(word)

def decode(le,refined,beta,word):
    coarse=coarsen(refined,beta)
    assert coarse is not None
    rank=[-1]*len(word);j=0
    for block in refined:
        v=min_of(le,block);assert v is not None
        for x in [x for x in block if x!=v]+[v]:
            rank[x]=word[j];j+=1
    return coarse,tuple(rank)

def check_records(le,perms):
    n=len(le);ds=[{x for x in range(n) if le[x]>>v&1} for v in range(n)]
    marginal=Counter();joint=Counter()
    for rank in perms:
        roots=[v for v in range(n) if rank[v]==max(rank[x] for x in ds[v])]
        ref,_=encode(le,(tuple(range(n)),),rank)
        assert set(roots)=={min_of(le,b) for b in ref}
        marginal.update(roots);joint.update(combinations(roots,2))
    for x in range(n):
        assert Fraction(marginal[x],len(perms))==Fraction(1,len(ds[x]))
    for x,y in combinations(range(n),2):
        a,b,c=len(ds[x]),len(ds[y]),len(ds[x]&ds[y])
        q=Fraction(1,a*b) if le[x]>>y&1 else Fraction(a+b,a*b*(a+b-c))
        assert Fraction(joint[x,y],len(perms))==q

def check(n):
    perms=list(permutations(range(n)))
    parts=list(ordered_partitions(n)); total=0; pcount=0
    for le in posets(n):
        pcount+=1
        order=[blocks for blocks,f in parts if respects(le,f)]
        pointed=[blocks for blocks in order if all(min_of(le,b) is not None for b in blocks)]
        grouped={}
        for coarse in order:
            beta=tuple(map(len,coarse))
            if n==5 and beta!=(n,): continue
            actual=grouped.setdefault(beta,set())
            for rank in perms:
                ref,word=encode(le,coarse,rank)
                assert consistent(ref,beta,word)
                assert decode(le,ref,beta,word)==(coarse,rank)
                assert (ref,word) not in actual
                actual.add((ref,word));total+=1
        for beta,actual in grouped.items():
            expected={(ref,w) for ref in pointed if coarsen(ref,beta) is not None for w in perms if consistent(ref,beta,w)}
            assert actual==expected
            for ref,w in expected:
                coarse,rank=decode(le,ref,beta,w)
                assert encode(le,coarse,rank)==(ref,w)
            counts=Counter(ref for ref,_ in expected)
            for ref,count in counts.items():
                k=0;s=0; denom=1
                for block in ref:
                    s+=len(block);denom*=s
                    if s==beta[k]: k+=1;s=0
                assert count*denom==factorial(n)
        check_records(le,perms)
    print(f'n={n}: {pcount} posets, {total} rank/coarse pairs, all tests passed',flush=True)
    return pcount,total

if __name__=='__main__':
    import sys
    counts=[check(n) for n in range(1,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 6)]
    print('TOTAL',sum(x for x,y in counts),sum(y for x,y in counts))
