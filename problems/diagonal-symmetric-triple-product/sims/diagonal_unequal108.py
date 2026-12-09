#!/usr/bin/env python3
"""Literal unequal-cut witnesses; imports the earlier checked switching implementation."""
import argparse
import itertools
import random
from diagonal_semicircle108 import representative, cycles, connected, reduce_color


def reverse_word(w):
    m=len(w)
    return tuple(2*(1-w[-i % m]//2)+1-w[(-i-1) % m] % 2 for i in range(m))


def straights(w):
    z=[u for t in w for u in divmod(t,2)];n=len(z)
    return tuple(int(z[i]==z[(i+1)%n]) for i in range(n))


def from_straights(s):
    z=[0]
    for t in s[:-1]:z.append(z[-1]^(1-t))
    assert (z[-1]^z[0])==1-s[-1]
    return tuple(2*z[i]+z[i+1] for i in range(0,len(z),2))


def qualifies(w):
    m=len(w);s=straights(w);a,b=sum(s[::2]),sum(s[1::2])
    return m>=12 and m%2==0 and a%2==b%2==1 and sum(s)<=2*m-4 and (max(a,b)>=5 or a!=b)


def good_cut(w):
    m=len(w);k=m//2;s=straights(w);z=[u for t in w for u in divmod(t,2)]
    for i in range(m):
        j=2*i
        if z[j]!=z[(j+m-1)%(2*m)]:continue
        if len({z[(j+t)%(2*m)] for t in range(1,m-1)})!=2:continue
        if len({z[(j+t)%(2*m)] for t in range(m,2*m)})!=2:continue
        if sum(s[(j+m+2*t)%(2*m)] for t in range(k))>=2:return i
    return None


def witness(w):
    m=len(w);k=m//2
    i=good_cut(w)
    if i is None:w=reverse_word(w);i=good_cut(w)
    assert i is not None, ('no good cut',w)
    x=representative(w);at=lambda j:(i+j)%m
    g0=list(range(m));rb=[at(j) for j in range(1,k)];bb=[at(j) for j in range(k,m)]
    for j in range(k-1):g0[at(j)]=at(j+1)
    g0[at(k-1)]=i
    R={2*b+e for b in rb for e in (0,1)}|{2*i+w[i]//2}
    B=set(range(2*m))-R
    y=[2*g0[v//2]+v%2 for v in x]
    cr,cb=cycles(y,R),cycles(y,B)
    assert len(R)==m-1 and len(B)==m+1
    assert sum(len(c)>1 for c in cr)==sum(len(c)>1 for c in cb)==1
    s=(len(R)-len(cr))%2
    assert s==(len(B)-len(cb))%2
    h=list(range(m))
    for vertices,bases,count in [(R,rb,s),(B,bb,s+2)]:
        fixed=[c[0] for c in cycles(y,vertices) if len(c)==1]
        for ff in itertools.combinations(fixed,count):
            vv=vertices-set(ff);bb2=[b for b in bases if b not in {f//2 for f in ff}]
            if connected(y,vv,bb2):break
        else:raise AssertionError(('no fixed deletion',w,count,fixed))
        reduce_color(y,h,vv,bb2)
    g=[h[v] for v in g0];literal=[2*g[v//2]+v%2 for v in x]
    lens=sorted(map(len,cycles(literal)))
    assert lens==[1]*(2*s+2)+[m-1-s]*2,(w,lens)
    return s


def main():
    p=argparse.ArgumentParser();p.add_argument('--random',type=int,default=300);a=p.parse_args()
    rng=random.Random(1081210);n=odd=0
    # Arbitrary eligible words.
    while n<a.random:
        m=rng.randrange(12,42,2);w=tuple(rng.randrange(4) for _ in range(m))
        if qualifies(w):odd+=witness(w);n+=1
    print(f'general random cases={n} odd={odd} PASS',flush=True)
    # Sparse straight configurations: exact parity-class pair (1,3), and (1,5).
    for pair in [(1,3),(1,5),(3,5)]:
        n=odd=0
        for _ in range(100):
            m=rng.randrange(12,42,2);s=[0]*(2*m)
            for i in rng.sample(range(0,2*m,2),pair[0])+rng.sample(range(1,2*m,2),pair[1]):s[i]=1
            w=from_straights(s);assert qualifies(w);odd+=witness(w);n+=1
        print(f'straight counts={pair} cases={n} odd={odd} PASS',flush=True)
    # Longest-run case, force a constant bit interval of length >=m-2.
    n=odd=0
    while n<200:
        m=rng.randrange(12,42,2);L=rng.randrange(m-2,2*m-2)
        z=[0]*L+[rng.randrange(2) for _ in range(2*m-L)]
        w=tuple(2*z[i]+z[i+1] for i in range(0,len(z),2))
        if qualifies(w):odd+=witness(w);n+=1
    print(f'long-run cases={n} odd={odd} PASS',flush=True)
if __name__=='__main__':main()
