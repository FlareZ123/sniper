#!/usr/bin/env python3
"""Exact certificate: subcubic trees have a (q,q,q) cover, q=ceil(n/9).
Only Python standard library, integer arithmetic. See the accompanying proof.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations_with_replacement, product

@lru_cache(None)
def size(t):
    return 1 + sum(map(size,t))

@lru_cache(None)
def arm(k):
    assert k >= 1
    return () if k == 1 else (arm(k-1),)

def path(n,j):
    return tuple(sorted(arm(k) for k in (j,n-1-j) if k))

# All rooted paths on <=5 vertices, the three non-end-rooted P7's,
# and the length-three balanced claw rooted one edge from its hub.
RETAIN = frozenset(path(n,j) for n in range(1,6) for j in range((n-1)//2+1)) | \
         frozenset(path(7,j) for j in (1,2,3)) | \
         frozenset({tuple(sorted((arm(2),(arm(3),arm(3)))))})
OPTIONS = frozenset([()] + [(t,) for t in RETAIN] +
                    [tuple(sorted((t,u))) for t,u in combinations_with_replacement(sorted(RETAIN),2)])
assert len(RETAIN)==13 and RETAIN <= OPTIONS and len(OPTIONS)==105
GOOD = OPTIONS-RETAIN
assert len(GOOD)==92 and max(map(size,GOOD))==21 and max(map(size,RETAIN))==10

# Efficient exact Pareto minimum of integer triples, including negative offsets.
def pareto(ps):
    ps=sorted(set(ps))
    bs=sorted({b for a,b,c in ps}); ranks={b:i+1 for i,b in enumerate(bs)}
    if not ps: return ()
    inf=1+max(c for a,b,c in ps)
    bit=[inf]*(len(bs)+1); out=[]
    for a,b,c in ps:
        i=ranks[b]; j=i; m=inf
        while j:
            m=min(m,bit[j]); j-=j&-j
        if m<=c: continue
        out.append((a,b,c))
        while i<len(bit):
            bit[i]=min(bit[i],c); i+=i&-i
    return tuple(out)

@lru_cache(None)
def plus(A,B):
    return pareto((a+x,b+y,c+z) for a,b,c in A for x,y,z in B)

EM=(-1,0,1,2)
UNIT={r:tuple(int(i==r) for i in range(3)) for r in EM}

@lru_cache(None)
def local(t,p):
    """One antichain per exact outgoing emission e=-1,0,1,2.
    p=-1 means no external coverage; p>=0 pre-covers the depth-p prefix.
    e=max(-1,max(radius-depth(center))) for the selected internal balls.
    """
    out=[[] for _ in EM]
    for r in EM: # -1 = no ball at root
        for ee in product(EM,repeat=len(t)):
            if p<0 and r<0 and not any(e>=1 for e in ee): continue
            P=(UNIT[r],)
            for i,ch in enumerate(t):
                pc=max(-1,p-1,r-1,max((e-2 for j,e in enumerate(ee) if i!=j),default=-1))
                P=plus(P,local(ch,pc)[ee[i]+1])
                if not P: break
            e=max(-1,r,max((e-1 for e in ee),default=-1))
            out[e+1].extend(P)
    return tuple(pareto(P) for P in out)

@lru_cache(None)
def whole(t):
    return pareto(p for P in local(t,-1) for p in P)

def le(p,q):
    return all(a<=b for a,b in zip(p,q))

def dominates(P,Q):
    # Every profile of Q is componentwise >= some profile of P.
    return all(any(le(p,q) for p in P) for q in Q)

def menus():
    by=defaultdict(set)
    for t in GOOD:
        q,r=divmod(size(t),9)
        by[r].add(tuple(tuple(x-q for x in p) for p in whole(t)))
    hard=[]; counts=[]
    for r,Ps in sorted(by.items()):
        if r==0:
            assert all(any(max(p)<=0 for p in P) for P in Ps)
            counts.append(0); continue
        worst=sorted(P for P in Ps if not any(P!=Q and dominates(P,Q) for Q in Ps))
        assert all(any(dominates(P,Q) for Q in worst) for P in Ps)
        counts.append(len(worst)); hard.extend((r,P) for P in worst)
    assert counts==[0,3,3,4,2,2,2,2,1] and len(hard)==19
    residual=sorted({(size(t),whole(t)) for t in RETAIN}|{(0,((0,0,0),))})
    assert [n for n,_ in residual]==[0,1,2,3,4,5,7,10]
    return hard,residual

def verify():
    hard,residual=menus(); counts=Counter(); bundles=Counter(); repairs=0
    def fits(P,Q,W):
        return any(a+x<=W and b+y<=W and c+z<=W
                   for a,b,c in P for x,y,z in Q)
    def walk(i,mask,sm,depth,P):
        nonlocal repairs
        counts[depth]+=1
        assert depth<=8
        # All zero-sum-free remainders, with all possible final trees.
        for n,Q in residual:
            assert fits(P,Q,(sm+n+8)//9),("remainder",i,mask,sm,depth,n)
            repairs+=1
        # mask of all subset sums in Z/9, initially the empty sum only.
        for j in range(i,len(hard)):
            r,Q=hard[j]
            rotated=((mask<<r)|(mask>>(9-r)))&511
            if rotated&1:
                if (sm+r)%9==0:
                    assert fits(P,Q,(sm+r)//9),("minimal bundle",i,j,mask,sm,depth)
                    bundles[depth+1]+=1
            else:
                walk(j,mask|rotated,sm+r,depth+1,plus(P,Q))
    walk(0,1,0,0,((0,0,0),))
    assert [counts[i] for i in range(9)]==[1,19,169,808,1679,899,597,281,118]
    assert [bundles[i] for i in range(2,10)]==[21,155,587,1143,651,492,230,141]
    assert repairs==36568
    print('PASS: 13 retained, 92 removable, 19 worst offset menus;',
          sum(bundles.values()),'minimal zero-sum bundles;',sum(counts.values()),
          'zero-sum-free multisets;',repairs,'remainder/residual checks')

if __name__=='__main__':
    verify()
