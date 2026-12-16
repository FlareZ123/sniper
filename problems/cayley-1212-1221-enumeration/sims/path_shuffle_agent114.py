#!/usr/bin/env python3
"""Exact local rank-word and literal checks for consecutive path shuffles.

All asymptotics are proved in the manuscript; this is a finite diagnostic.
"""
from collections import Counter
from itertools import product, permutations, combinations_with_replacement
from math import comb, factorial, prod
from random import Random
from critical_pressure_agent114 import F,M,L,inspect,rootword,laminar,insert,random_word

RNG=Random(114427)


def groups(top,word,q):
    g=[[] for _ in range(q+2)]
    for a,t in zip(reversed(top),word):
        g[t].append(a)
    return g


def local_choices(g,t,random=False):
    """Block t+1: L of t-1, M of t, F of t+1; 1<=t<=q."""
    chains=[(a,L) for a in reversed(g[t-1])]+[(a,F) for a in g[t+1]]
    result=[chains]
    prev=max(a for gg in g for a in gg)+1
    for a in g[t]:
        nxt=[]
        for order in result:
            lo=max((i+1 for i,(b,s) in enumerate(order) if s==L and b<prev),default=0)
            hi=min((i for i,(b,s) in enumerate(order) if s==F and b<prev),default=len(order))
            assert lo<=hi
            inds=[RNG.randint(lo,hi)] if random else range(lo,hi+1)
            for i in inds:
                nxt.append(order[:i]+[(a,M)]+order[i:])
        result=nxt;prev=a
    return result


def local_count(word,t):
    projected=[x for x in word if abs(x-t)<=1]
    inds=[i for i,x in enumerate(projected,1) if x==t]
    return prod(i+1 for i in inds[:-1])


def all_orders(g,word,q,random=False):
    out=[[[ (a,F) for a in g[1] ]]]
    for t in range(1,q+1):
        choices=local_choices(g,t,random)
        if not random: assert len(choices)==local_count(word,t)
        out.append(choices)
    out.append([[ (a,L) for a in reversed(g[q]) ]])
    return out


def construct(root,top,blocks,word,orders,gaps,binary=False,orientation='late',free=(False,False)):
    q=len(blocks)-2+sum(free); g=groups(top,word,q)
    orders=[list(o) for o in orders]
    pre=[];post=[];scaffolds={}
    if binary:
        assert q>=2 and all(g[t] for t in range(1,q+1))
        # The q-2 labels directly above the tops, in increasing prefix size.
        for j in range(q-1,1,-1):
            a=max(top)+j-1;scaffolds[j]=a
            pre.extend([(a,F),(a,M)])
        if not free[0]:pre.append(orders[0].pop(0))
        if not free[1]:post.append(orders[-1].pop())
    if free[0]:pre.extend(orders.pop(0))
    if free[1]:post=orders.pop()+post
    inside=pre[:]
    for i,(child,order,gg) in enumerate(zip(blocks,orders,gaps),1+int(free[0])):
        b=child[0][0]; stripped=[x for x in child if x!=(b,M)]
        block=insert(stripped,order,list(gg))
        # Root marker must be after all L of type i-2 and before all F of i.
        # Deterministically use the slot immediately after the last such L,
        # or just after the child opening if there are no such L tokens.
        closings=[j for j,(a,s) in enumerate(block) if s==L and a in top]
        at=max(closings,default=0)+1
        block.insert(at,(b,M))
        if binary and i-2 in scaffolds:
            assert closings
            block.insert(at,(scaffolds[i-2],L))
        inside+=block
    return rootword(root,inside+post,orientation)


def brute_local(q=4,rmax=6):
    words=orders=0
    for r in range(1,rmax+1):
        for word in product(range(1,q+1),repeat=r):
            top=list(range(1,r+1));g=groups(top,word,q)
            for t in range(1,q+1):
                choices=local_choices(g,t)
                assert len(choices)==local_count(word,t)
                # Independently enumerate all permutations of this block's
                # top tokens for small r and test the defining inequalities.
                if r<=4:
                    ts=set(choices[0]);expect=set()
                    prev={a:(g[t][j-1] if j else r+1) for j,a in enumerate(g[t])}
                    for o in permutations(ts):
                        pos={x:i for i,x in enumerate(o)}
                        cl=[pos[(a,L)] for a in reversed(g[t-1])]
                        op=[pos[(a,F)] for a in g[t+1]]
                        if cl!=sorted(cl) or op!=sorted(op) or max(cl,default=-1)>=min(op,default=r):continue
                        if any(not all((b>=prev[a] or pos[(b,L)]<pos[(a,M)]) for b in g[t-1]) or
                               not all((b>=prev[a] or pos[(a,M)]<pos[(b,F)]) for b in g[t+1]) for a in g[t]):continue
                        expect.add(o)
                    assert set(map(tuple,choices))==expect
                orders+=len(choices)
            words+=1
    return words,orders


def exact_cases():
    stats=[0,0]
    for q,r in [(2,2),(2,3),(3,3),(3,4),(4,4),(4,5)]:
        sizes=[1]*(q+2);base=sum(sizes)
        blocks=[laminar([i+1],'early',True) for i in range(base)]
        top=list(range(base+1,base+r+1))
        for binary in (False,True):
            root=base+r+1+(q-2 if binary else 0)
            seen=set();expected=0
            for word in product(range(1,q+1),repeat=r):
                if len(set(word))<q:continue
                g=groups(top,word,q);choices=all_orders(g,word,q)
                expected+=prod(map(len,choices))
                for order in product(*choices):
                    # singleton children have exactly one internal gap;
                    # moved boundary top endpoints do not use that gap.
                    gaps=[[1]*(len(o)-int(binary and i in (0,q+1))) for i,o in enumerate(order)]
                    v=tuple(construct(root,top,blocks,word,order,gaps,binary))
                    assert v not in seen;seen.add(v)
                    c,lf,deg=inspect(v)
                    assert c==2*r+(q-4 if binary else 0),(q,r,binary,c,v)
                    if binary:assert lf==q+2 and deg<=2
            assert len(seen)==expected
            stats[int(binary)]+=expected
    return stats


def random_cases(N=750):
    for it in range(N):
        q=RNG.randint(2,7);binary=bool(it%2);sc=q-2 if binary else 0
        n=RNG.randrange(2*q+sc+4,110);r=RNG.randrange(q,n-q-2-sc)
        low=list(range(1,n-r-sc));RNG.shuffle(low)
        cuts=[0]+sorted(RNG.sample(range(1,len(low)),q+1))+[len(low)]
        blocks=[];c0=leaves=0
        for i,j in zip(cuts,cuts[1:]):
            v,c,l=random_word(low[i:j],binary,'late');blocks.append(v);c0+=c;leaves+=l
        top=list(range(n-r-sc,n-sc));word=list(range(1,q+1))+[RNG.randint(1,q) for _ in range(r-q)]
        RNG.shuffle(word);g=groups(top,word,q);choices=all_orders(g,word,q,True)
        order=[x[0] for x in choices]
        gaps=[sorted(RNG.choices(range(1,len(ch)-1),k=len(o)-int(binary and i in (0,q+1)))) for i,(ch,o) in enumerate(zip(blocks,order))]
        v=construct(n,top,blocks,word,order,gaps,binary,'early' if it%3 else 'late')
        c,lf,deg=inspect(v)
        assert c==c0+2*r+(q-4 if binary else 0),(q,r,binary,c,c0)
        if binary:assert deg<=2 and lf==leaves,(q,r,lf,leaves,deg)
    return N


def mixed_cases(N=750):
    for it in range(N):
        q=RNG.randint(2,7);binary=bool(it%2);sc=q-2 if binary else 0
        free=(bool(RNG.getrandbits(1)),bool(RNG.getrandbits(1)))
        b=q+2-sum(free)
        n=RNG.randrange(q+b+sc+2,110);r=RNG.randrange(q,n-b-sc)
        low=list(range(1,n-r-sc));RNG.shuffle(low)
        cuts=[0]+sorted(RNG.sample(range(1,len(low)),b-1))+[len(low)]
        blocks=[];c0=leaves=0
        for i,j in zip(cuts,cuts[1:]):
            v,c,l=random_word(low[i:j],binary,'late');blocks.append(v);c0+=c;leaves+=l
        top=list(range(n-r-sc,n-sc));word=list(range(1,q+1))+[RNG.randint(1,q) for _ in range(r-q)]
        RNG.shuffle(word);g=groups(top,word,q);choices=all_orders(g,word,q,True)
        order=[x[0] for x in choices]
        kept=order[int(free[0]):len(order)-int(free[1])]
        gaps=[sorted(RNG.choices(range(1,len(ch)-1),k=len(o)-int(binary and ((i==0 and not free[0]) or (i==b-1 and not free[1]))))) for i,(ch,o) in enumerate(zip(blocks,kept))]
        v=construct(n,top,blocks,word,order,gaps,binary,'early' if it%3 else 'late',free)
        c,lf,deg=inspect(v)
        expected=c0+2*r-int(free[0])*len(g[1])-int(free[1])*len(g[q])+int(binary)*(q-4+sum(free))
        assert c==expected,(q,r,binary,free,c,expected)
        if binary:assert deg<=2 and lf==leaves,(q,r,lf,leaves,deg)
    return N


if __name__=='__main__':
    print('PASS rank words, local orders:',brute_local())
    print('PASS exact literal words (unrestricted, binary):',exact_cases())
    print('PASS recursive literal words:',random_cases())
    print('PASS mixed one-/two-flag recursive literal words:',mixed_cases())
