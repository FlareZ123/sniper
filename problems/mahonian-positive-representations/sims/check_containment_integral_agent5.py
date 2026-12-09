#!/usr/bin/env python3
"""Exact diagnostics for minority-crossing rounding; no floating point."""
from itertools import permutations, product
from random import Random

def inside(t, x, y):
    return min(x,y) < t < max(x,y)

def disjoint(x,a,b,y):
    return max(x,a) < min(b,y) or max(b,y) < min(x,a)

def q4(x,a,b,y):
    return 4 - 2*(inside(b,x,a)+inside(y,x,a)) - (inside(x,b,y)+inside(a,b,y))

def minority(t,b,y,end):
    return (b<t<y and end<t) or (y<t<b and end>t)

def check_middle(w,R):
    # Python starts are zero-based. The first free block is the one
    # beginning at i (D term) or k-1 (minority term).
    m=len(w)
    rational4=D=0
    for i in range(m-1):
        x,a=w[i:i+2]
        for j in range(i+R+1,m-1):
            b,y=w[j:j+2]
            d=int(disjoint(x,a,b,y))
            c=inside(x,b,y)+inside(a,b,y)
            v=q4(x,a,b,y)
            assert v==4*d+c
            rational4+=v
            D+=d
    I=paths=err=omitted=0
    for k in range(m):
        t=w[k]
        if k==0:
            omitted+=sum(inside(t,*w[j:j+2]) for j in range(R+1,m-1))
        elif k+R<m-1:
            # The incoming edge has one additional near-diagonal incidence.
            omitted+=inside(t,*w[k+R:k+R+2])
        if not (1<=k<m-1 and k+R+1<m-1):
            continue
        js=range(k+R+1,m-1)
        total=sum(inside(t,*w[j:j+2]) for j in js)
        lower=sum(minority(t,*w[j:j+2],w[-1]) for j in js)
        assert 0<=total-2*lower<=1
        assert not minority(t,*w[-2:],w[-1])
        assert total-2*lower == ((w[k+R+1]>t)!=(w[-1]>t))
        I+=lower
        paths+=1
        err+=2*(total-2*lower)
    assert rational4-4*(D+I)==omitted+err
    assert 0<=rational4-4*(D+I)<=4*m
    # Literal selection rules for two padded free blocks and the suffix anchor.
    literalD=0
    for start in range(m):
        for second in range(start+R+1,m-1):
            literalD+=disjoint(*w[start:start+2],*w[second:second+2])
    literalI=0
    for start in range(m):
        for second in range(start+R+2,m-2):
            literalI+=minority(w[start+1],*w[second:second+2],w[-1])
    assert literalD==D and literalI==I
    return rational4-4*(D+I), I

def main():
    exhaustive=random_count=path_count=positive_loss=positive_minor=0
    # Independent exhaustive Boolean paths for the balance identity.
    for n in range(1,15):
        for p in product((False,True),repeat=n):
            up=sum(not a and b for a,b in zip(p,p[1:]))
            down=sum(a and not b for a,b in zip(p,p[1:]))
            low=down if p[-1] else up
            assert up-down==int(p[-1])-int(p[0])
            assert up+down-2*low==int(p[0]!=p[-1])
            path_count+=1
    for m in range(0,9):
        for p in permutations(range(m)):
            for R in range(1,max(2,m)):
                loss,I=check_middle(p,R)
                positive_loss+=loss>0;positive_minor+=I>0;exhaustive+=1
    rng=Random(20261206)
    for _ in range(2000):
        m=rng.randrange(2,81);p=list(range(m));rng.shuffle(p)
        R=rng.randrange(1,m+1)
        loss,I=check_middle(p,R)
        positive_loss+=loss>0;positive_minor+=I>0;random_count+=1
    print('PASS',path_count,'Boolean paths;',exhaustive,'exhaustive permutation/radius pairs;',random_count,'random pairs;',positive_loss,'nonzero losses;',positive_minor,'nonzero minority counts')

if __name__=='__main__':main()
