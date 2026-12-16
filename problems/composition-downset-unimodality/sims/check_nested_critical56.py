"""Exact finite checks for the nested-critical composition identities.

Run: python3 check_nested_critical56.py
These tests support algebraic and prefix lemmas, not the analytic limit proof.
"""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from random import Random


def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    while len(c)>1 and c[-1]==0: c.pop()
    return tuple(c)


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    while len(c)>1 and c[-1]==0: c.pop()
    return tuple(c)


def sub(a,b): return add(a,tuple(-x for x in b))
def S(p): return (0,)+(1,)*p


@lru_cache(None)
def F(w):
    # Count distinct words by their first letter, greedily placed at the
    # earliest possible position. Independent of maximum splitting.
    a=(1,)
    for j in range(1,max(w,default=0)+1):
        i=next(i for i,x in enumerate(w) if x>=j)
        a=add(a,(0,)*j+F(w[i+1:]))
    return a


def B(p,w): return add((1,),mul(sub(S(p),(1,)),F(w)))


def blocks(w,q):
    a=[[]]
    for x in w:
        if x==q: a.append([])
        else: a[-1].append(x)
    return tuple(map(tuple,a))


def K(w):
    if not w: return 0
    b=blocks(w,max(w))
    return max(len(b)-1,*(K(v) for v in b))


def reorder(w):
    if not w: return w
    q=max(w); b=list(blocks(w,q)); k=K(w)
    if len(b)-1<k:
        i=next(i for i,v in enumerate(b) if K(v)==k)
        b.append(reorder(b.pop(i)))
    return tuple(x for j,v in enumerate(b) for x in ((q,) if j else ())+v)


def mom(a,t,j): return sum(Q(c)*t**i*i**j for i,c in enumerate(a))


def check(w):
    q=max(w,default=1); f=F(w); b=blocks(w,q)
    # Maximum identity; first-failure polynomial positivity.
    p=(1,); g=(0,)
    for v in b:
        g=add(g,mul(p,F(v))); p=mul(p,B(q,v))
    assert f==g and p==B(q,w)
    assert min(p)>=0
    # Count all possible embeddings of prefix + one letter.
    u=S(q)
    for x in w: u=mul(u,add((1,),S(x)))
    assert min(sub(u,p))>=0
    k=K(w); assert len(w)+1<=(k+1)**q
    assert F(reorder(w))==f
    assert all(f[j]>=f[j-1] for j in range(1,k+1))
    # Positive tilted mixture, heterogeneous blocks, exact first two moments.
    if q<2: return
    r=q+1; c=sub(S(r),S(q)); d=B(r,w)
    assert d==add(p,mul(c,f))
    assert min(d)>=0
    for t in (Q(1,2),Q(2,3),Q(1),Q(3,2)):
        weights=[]; means=[]; second=[]; pref=(1,)
        for v in b:
            h=mul(mul(c,F(v)),pref)
            z=mom(h,t,0); weights.append(z)
            means.append(mom(h,t,1)); second.append(mom(h,t,2))
            pref=mul(pref,B(q,v))
        weights.append(mom(pref,t,0)); means.append(mom(pref,t,1)); second.append(mom(pref,t,2))
        assert sum(weights)==mom(d,t,0)
        assert sum(means)==mom(d,t,1)
        assert sum(second)==mom(d,t,2)


def main():
    n=0
    for l in range(7):
        for w in product(range(1,5),repeat=l): check(w); n+=1
    rng=Random(56)
    for _ in range(250):
        w=tuple(rng.randint(1,8) for _ in range(rng.randint(7,18)))
        check(w); n+=1
    print(f'{n} hosts: exact maximum splitting, positivity, embedding bound, prefix/reordering and tilted moments passed')

if __name__=='__main__': main()
