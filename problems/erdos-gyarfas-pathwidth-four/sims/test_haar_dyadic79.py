#!/usr/bin/env python3
"""Exact replay of the abelian Haar word certificate and HNF quotient census."""
from itertools import product

S=((0,0),(1,0),(0,1))
TABLE=(('0101',(2,0)),('0202',(0,2)),('0102',(1,1)),
       ('0212',(1,-2)),('0121',(2,-1)),('1212',(2,-2)),
       ('01210202',(2,1)),('01010212',(1,2)),
       ('01212102',(3,-1)),('01012102',(3,0)))
W16='0101012010201212'

def norm(v):
    x,y=v
    return max(abs(x),abs(y),abs(x+y))

def ball(r):
    return [(x,y) for x in range(-r,r+1) for y in range(-r,r+1) if norm((x,y))<=r]

def trace(word):
    x=y=0
    path=[(0,(x,y))]
    for i,letter in enumerate(word):
        u,v=S[int(letter)]
        sign=1 if i%2==0 else -1
        x+=sign*u; y+=sign*v
        path.append(((i+1)%2,(x,y)))
    return path

def simple(word,key):
    path=[(side,key(p)) for side,p in trace(word)]
    return path[0]==path[-1] and len(set(path[:-1]))==len(word)

def has_cycle(key,L):
    start=(0,key((0,0)))
    seen={start}
    def dfs(side,p,depth):
        sign=1 if side==0 else -1
        for x,y in S:
            q=key((p[0]+sign*x,p[1]+sign*y))
            v=(1-side,q)
            if depth==L-1:
                if v==start: return True
            elif v not in seen:
                seen.add(v)
                if dfs(1-side,q,depth+1): return True
                seen.remove(v)
        return False
    return dfs(*start,0)

def choose(key):
    z=key((0,0))
    return next((w for w,v in TABLE if key(v)==z),W16)

def hnf(a,b,c):
    def key(v):
        x,y=v; q,r=divmod(y,c)
        return ((x-q*b)%a,r)
    return key

def main():
    assert len(ball(2))==19 and len(ball(4))==61
    ratios=[b for b in range(19) if all((x+b*y)%19 for x,y in ball(4) if (x,y)!=(0,0))]
    assert ratios==[8,12]
    # Independent exhaustive enumeration of all cyclic nonbacktracking words.
    checked_words=0
    for L in (4,8):
        for w in product('012',repeat=L):
            checked_words+=1
            if all(w[i]!=w[(i+1)%L] for i in range(L)):
                assert trace(w)[-1]!=(0,(0,0))
    tested=0; smallest=None; hist={4:0,8:0,16:0}
    for a in range(1,65):
        for c in range(1,65//a+1):
            for b in range(a):
                key=hnf(a,b,c);z=key((0,0))
                if len({key(s) for s in S})!=3: continue
                tested+=1
                rel=any(key(v)==z for v in ball(4) if v!=(0,0))
                c4=has_cycle(key,4);c8=has_cycle(key,8)
                assert (c4 or c8)==rel,(a,b,c,rel,c4,c8)
                w=choose(key)
                assert simple(w,key),(a,b,c,w)
                hist[len(w)]+=1
                if not rel:
                    smallest=a*c if smallest is None else min(smallest,a*c)
    assert smallest==19
    # For A=Z/19, this HNF is the graph with shifts {0,1,8}.
    key=hnf(19,11,1)
    assert not has_cycle(key,4) and not has_cycle(key,8) and simple(W16,key)
    print('PASS: words',checked_words,'HNF quotients',tested,'certificate lengths',hist,
          'minimum side order',smallest,'normalized ratios',ratios)

if __name__=='__main__':
    main()
