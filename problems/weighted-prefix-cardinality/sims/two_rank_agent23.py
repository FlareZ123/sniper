"""Sparse exact optimization for two adjacent separator ranks with stock b,a^r."""
from collections import Counter
from itertools import combinations, product
from math import comb
import random


def V(A,s,r):
    if A<1:return 0
    # hockey-stick identity
    z=comb(A+s-1,s)
    if A>=r:z-=comb(A-r+s,s)
    return z


def schedule(counts,s,r,budget):
    """Return number of split groups at each demanded a-count, or None."""
    if s<1 or r<2 or budget<0 or any(a<1 or m<0 for a,m in counts.items()):
        raise ValueError('bad parameters')
    prev=M=S=T=0;out={}
    for a,m in sorted((a,m) for a,m in counts.items() if m):
        X=M-S
        T+=V(a-1,s+1,r)-V(prev-1,s+1,r)-(a-prev)*X
        M+=m
        new=min(budget,S+m,T//2)
        if new<S or M-new>V(a,s,r):return None
        out[a]=new-S;S=new;prev=a
    return out


def optimum(counts,s,r):
    n=sum(counts.values());lo,hi=0,n
    if schedule(counts,s,r,hi) is None:return None
    while lo<hi:
        m=(lo+hi)//2
        if schedule(counts,s,r,m) is None:lo=m+1
        else:hi=m
    return schedule(counts,s,r,lo)


def brute_schedule(counts,s,r):
    levels=sorted(counts);best=None
    for y in product(*(range(counts[a]+1) for a in levels)):
        X=S=0;ok=True
        for i,a in enumerate(levels):
            X+=counts[a]-y[i];S+=y[i]
            blocked=sum((counts[d]-y[j])*(a-d) for j,d in enumerate(levels[:i]))
            if X>V(a,s,r) or 2*S+blocked>V(a-1,s+1,r):ok=False;break
        if ok and (best is None or sum(y)<best):best=sum(y)
    return best


def bases(A,s,r):
    """All terminating bases with at most A a's, in increasing length."""
    for a in range(1,A+1):
        for p in combinations(range(a+s-1),s-1):
            bs=set(p)|{a+s-1}
            w=''.join('b' if j in bs else 'a' for j in range(a+s))
            if 1<=w.index('b')<r:yield w


def construct(counts,s,r,splits):
    """Literal witness for a feasible split schedule; finite enumeration."""
    exact=[];used0=set();used1=set();out=[]
    for a,m in sorted(counts.items()):
        y=splits.get(a,0)
        x=m-y
        avail=(w for w in bases(a,s,r) if w not in used0)
        for _ in range(x):
            w=next(avail);used0.add(w);w+='a'*(a+s-len(w))
            exact.append(w);out.append(w)
        avail=(w for w in bases(a-1,s+1,r) if w not in used1 and
               not any(w.startswith(v) for v in exact))
        for _ in range(2*y):
            w=next(avail);used1.add(w);out.append(w+'a'*(a+s-len(w)))
    return ['b','a'*r]+out


def antichain(w):
    w=sorted(w);return all(not y.startswith(x) for x,y in zip(w,w[1:]))


def main():
    rng=random.Random(236702)
    for _ in range(6000):
        s=rng.randrange(1,4);r=rng.randrange(2,8)
        c=Counter(rng.randrange(1,9) for _ in range(rng.randrange(12)))
        b=brute_schedule(c,s,r);x=optimum(c,s,r)
        assert (x is None)==(b is None)
        if x is None:continue
        assert sum(x.values())==b
        w=construct(c,s,r,x);assert antichain(w)
        W=Counter();target=Counter({1:1,r:1<<r})
        for v in w:W[len(v)]+=1<<v.count('a')
        for a,m in c.items():target[a+s]+=m*(1<<a)
        assert W==target and len(w)==2+sum(c.values())+b
    print('PASS 6000 exact schedule oracle and literal construction comparisons')

if __name__=='__main__':main()
