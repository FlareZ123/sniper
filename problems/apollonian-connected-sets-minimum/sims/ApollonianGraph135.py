#!/usr/bin/env python3
"""Direct graph-level diagnostic, independent of the rooted-expression checker."""
from itertools import combinations, permutations
import sys

def graphs(n):
    if n == 3:
        yield (6,5,3), (7,)
        return
    for a, cliques in graphs(n-1):
        bit=1<<(n-1)
        for q in cliques:
            yield tuple(x | (bit if q>>i&1 else 0) for i,x in enumerate(a))+(q,), cliques+tuple((q^(1<<i))|bit for i in range(n-1) if q>>i&1)

def conn(a):
    out=[]
    for s in range(1,1<<len(a)):
        seen=0; todo=s&-s
        while todo:
            b=todo&-todo; todo^=b; seen|=b
            todo|=a[b.bit_length()-1]&s&~seen
        if seen==s: out.append((s,s.bit_count()))
    return out

def path(order):
    n=len(order);a=[0]*n
    for i,x in enumerate(order):
        for y in order[max(0,i-3):i]+order[i+1:i+4]:a[x]|=1<<y
    return tuple(a)

def poly(cs,n):
    c=[0]*(n+1)
    for _,k in cs:c[k]+=1
    return tuple(c)

UP=[tuple(s for s in range(1,8) if mask>>(s-1)&1) for mask in range(1,128) if all((t&s)!=s or not(mask>>(s-1)&1) or mask>>(t-1)&1 for s in range(1,8) for t in range(1,8))]
assert len(UP)==18

def signature(cs,q,n):
    b=[1<<i for i in range(n) if q>>i&1];sig=[[0]*(n+1) for _ in range(8)]
    for s,k in cs:
        if s&q:
            t=int(bool(s&b[0]))+2*int(bool(s&b[1]))+4*int(bool(s&b[2]))
            sig[t][k]+=1
    return sig

def vector(sig,n):
    return tuple(sum(sig[s][k] for s in u) for u in UP for k in range(1,n+1))

def run(n):
    pc=conn(path(tuple(range(n))));target=poly(pc,n)
    # Full path-isomorphism dictionary and its terminal root triangles.
    iso={}
    for order in permutations(range(n)):
        g=path(order);q=sum(1<<i for i in order[:3])
        iso.setdefault(g,set()).add(q)
    path_sig=signature(pc,7,n)
    pv=[]
    for perm in permutations(range(3)):
        sig=[path_sig[sum(1<<perm[i] for i in range(3) if t>>i&1)] for t in range(8)]
        pv.append(vector(sig,n))
    pv=list(set(pv));root_target=sum(sum(x) for x in path_sig)
    gcount=roots=eq=root_eq=0
    for a,qs in graphs(n):
        cs=conn(a);p=poly(cs,n)
        assert all(x>=y for x,y in zip(p,target)),(n,a,p,target)
        assert (sum(p)==sum(target))==(a in iso),(n,a,'global equality')
        eq+=a in iso;gcount+=1
        for q in qs:
            sig=signature(cs,q,n);v=vector(sig,n)
            assert any(all(x>=y for x,y in zip(v,w)) for w in pv),(n,a,q,'weighted cone')
            s=sum(sum(x) for x in sig)
            assert (s==root_target)==(q in iso.get(a,set())),(n,a,q,'root equality')
            root_eq+=s==root_target;roots+=1
    print(f'n={n}: {gcount} constructions; {roots} roots; {eq} global / {root_eq} rooted equalities; every coefficient and weighted cone PASS',flush=True)
    return gcount,roots

if __name__=='__main__':
    counts=[run(n) for n in range(3,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 9)]
    print('TOTAL',tuple(map(sum,zip(*counts))))
