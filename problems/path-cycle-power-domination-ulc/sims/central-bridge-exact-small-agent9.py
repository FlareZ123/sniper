#!/usr/bin/env python3
"""Exhaustive closure of adjacent-rank acceptance masks for symmetric slabs."""
import itertools,sys,time

def rank_masks(n,k):
    return [sum(1<<j for j in c) for c in itertools.combinations(range(n),k)]

def constraints(n):
    m=n//2
    central=rank_masks(n,m);lower=rank_masks(n,m-1)
    opts={}
    for a in range(n):
        for b in range(a+2,n+1):
            if a==0 and b==n:continue
            p=((1<<(b-a))-1)<<a
            for c in range(1,(b-a)//2+1):
                bm=sum(1<<i for i,x in enumerate(lower) if c <= (x&p).bit_count() <= b-a-c)
                am=sum(1<<i for i,x in enumerate(central) if c <= (x&p).bit_count() <= b-a-c)
                if bm:opts[bm]=opts.get(bm,(1<<len(central))-1)&am
    return list(opts.items()), (1<<len(central))-1, (1<<len(lower))-1

def run(n):
    m=n//2;opts,A,B=constraints(n)
    seen={B};start=time.monotonic()
    for b,a in opts:
        seen.update({x&b for x in seen if x&b})
    ties=0
    for b in seen:
        a=A
        for x,y in opts:
            if b&x==b:a&=y
        ac=a.bit_count();bc=b.bit_count();slack=m*ac-(m+1)*bc
        assert slack>=0,(n,b,a,ac,bc,slack)
        ties+=slack==0
    print('PASS',n,'distinct nonempty lower masks',len(seen),'ties',ties,'elapsed',time.monotonic()-start,flush=True)

def root_obstacle():
    def counts(sys):
        return tuple(sum(all(c <= (x&(((1<<(b-a))-1)<<a)).bit_count() <= b-a-c for a,b,c in sys) for x in rank_masks(6,k)) for k in (3,2))
    base=[(1,3,1),(2,6,1)]
    assert counts(base)==(12,7)
    assert counts(base+[(0,2,1)])==(6,4)
    print('PASS root monotonicity obstruction')

if __name__=='__main__':
    root_obstacle()
    for n in (list(map(int,sys.argv[1:])) or [4,6,8,10]):run(n)
