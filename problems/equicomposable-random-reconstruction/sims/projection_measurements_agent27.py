#!/usr/bin/env python3
"""Exact small-word diagnostics for projection hypergraphs and cross-moment forests."""
from collections import Counter, defaultdict
from itertools import product, combinations_with_replacement
from math import floor


def moments(mask,L):
    p=[0]
    for i in range(L):p.append(p[-1]+((mask>>i)&1))
    return tuple((sum(v),sum(x*x for x in v)) for l in range(1,L+1) for v in [[p[i+l]-p[i] for i in range(L+1-l)]])


def partition(q,word):
    p=list(range(q));active=set()
    def root(a):
        while p[a]!=a:a=p[a]
        return a
    for a,b in zip(word,word[::-1]):
        if a!=b:active.update((a,b));p[root(a)]=root(b)
    groups=defaultdict(set)
    for a in active:groups[root(a)].add(a)
    return list(groups.values())


def hcomponents(c,edges):
    p=list(range(c))
    def root(a):
        while p[a]!=a:a=p[a]
        return a
    for edge in edges:
        for a,b in zip(edge,edge[1:]):p[root(a)]=root(b)
    return len({root(a) for a in range(c)})


def cross(q,L,masks,a,b,l):
    z=(1<<l)-1
    return sum(((masks[a]>>i)&z).bit_count()*((masks[b]>>i)&z).bit_count() for i in range(L+1-l))


def check_words(q=4,Lmax=7):
    cutcases=forestcases=0
    for L in range(2,Lmax+1):
        sig=[moments(b,L) for b in range(1<<L)];counts=Counter(sig)
        ids={s:i for i,s in enumerate(counts)};ss=[ids[s] for s in sig]
        # Each cut and its complement give equivalent data; include the trivial cut.
        cuts=list(range(1<<(q-1)))
        classes=defaultdict(list)
        for w in product(range(q),repeat=L):
            masks=[0]*q
            for i,a in enumerate(w):masks[a]|=1<<i
            ms=tuple(ss[m] for m in masks)
            if not all(counts[sig[m]]<=2 for m in masks):continue
            cs=[sum(masks[a] for a in range(q) if c>>a&1) for c in cuts]
            classes[ms].append((w,masks,[ss[m] for m in cs],[counts[sig[m]]<=2 for m in cs]))
        for group in classes.values():
            w,masks,_,_=group[0];comps=partition(q,w);c=len(comps)
            assert len(group)==1<<c
            edges=[tuple(j for j,A in enumerate(comps) if 0<sum((cut>>a)&1 for a in A)<len(A)) for cut in cuts]
            for i,j in combinations_with_replacement(range(len(cuts)),2):
                k=hcomponents(c,[edges[i],edges[j]])
                for _,_,s,good in group:
                    if not (good[i] and good[j]):continue
                    actual=sum(t[i]==s[i] and t[j]==s[j] for _,_,t,_ in group)
                    assert actual==1<<k,(L,w,i,j,actual,k)
                    cutcases+=1
            # Find all informative cross-moment pairs between marginal components.
            # Exact direct comparison after flipping one component of representative.
            def flipmask(m):return int(f'{m:0{L}b}'[::-1],2)
            obs=[]
            for i,A in enumerate(comps):
                for j in range(i+1,c):
                    for a in A:
                        for b in comps[j]:
                            rev=masks[:];rev[a]=flipmask(rev[a])
                            for l in range(1,L+1):
                                if cross(q,L,masks,a,b,l)!=cross(q,L,rev,a,b,l):
                                    obs.append((i,j,a,b,l));break
                            else:continue
                            break
                        else:continue
                        break
                    else:continue
            k=hcomponents(c,[(i,j) for i,j,*_ in obs])
            direct=[tuple(cross(q,L,m,a,b,l) for a in range(q) for b in range(a+1,q) for l in range(1,L+1)) for _,m,_,_ in group]
            ds=Counter(direct)
            assert set(ds.values())=={1<<k}
            # A spanning forest of witness observations has exactly the same classes.
            forest=[];cur=c
            for i,j,a,b,l in obs:
                nex=hcomponents(c,[(x,y) for x,y,*_ in forest]+[(i,j)])
                if nex<cur:forest.append((i,j,a,b,l));cur=nex
            assert len(forest)==c-k
            f=[tuple(cross(q,L,m,a,b,l) for _,_,a,b,l in forest) for _,m,_,_ in group]
            fs=Counter(f)
            assert set(fs.values())=={1<<k}
            forestcases+=len(group)
        print('L',L,'projection cases',cutcases,'forest cases',forestcases,flush=True)
    return cutcases,forestcases


def check_central(nmax=100):
    count=0
    for n in range(3,nmax+1):
        d=(n-1)//2;l=n//2;M=(n+1)//2;L=n-1
        def W(i,j):return max(0,min(i,j,L-l+1)-max(1,max(i,j)-l+1)+1)
        for i in range(1,d+1):
            for j in range(1,d+1):
                assert W(i,j)-W(i,n-j)==min(i,j,M-i,M-j)
                count+=1
    return count


if __name__=='__main__':
    print('PASS projection/forest',check_words(), 'central entries',check_central(),flush=True)
