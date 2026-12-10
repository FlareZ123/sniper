"""Exact all-length inequalities and excess-two classification.
Uses the exact interval operations and path spectral envelopes from the
independent minimum review; no author program or floating point signs.
"""
from review_minimum_agent69 import *

def target(d,k=1):
    return shift(add(P[d-1],(P[d-2][0]*(k+1),P[d-2][1]*(k+1))),k+1)

def same(a,b):
    f=mul(P[a],P[b])
    return shift(add(add(f,f),add(mul(P[a-1],P[b]),mul(P[a],P[b-1]))))

def same_tail(a,b):
    L=total_gap([a,b],-2)
    t=largeT;d=largeD
    H=1-L+d/(1+2*t)
    # all states force exactly one matching edge; the leaf-matched state has multiplicity two.
    return 2*H+tau(a)*(H+delta(a))+tau(b)*(H+delta(b))

def two_leaf_tail(a,b,c):
    L=total_gap([a,b,c],-1)
    base=2-L+largeD/(1+2*largeT)
    ans=I(0)
    for l,m,r,j in states(2 if b is None else b):
        w=I(1);g=base-j
        if l:w=w*tau(a);g=g+delta(a)
        if r:w=w*tau(c);g=g+delta(c)
        if m:w=w*tau(b);g=g+delta(b)
        if m==2:
            bm=None if b is None else b-1
            w=w*tau(bm);g=g+delta(bm)
        ans=ans+w*g
    return ans

def main():
    n=0;mn=None
    for a in range(3,C):
        for b in range(a,C):
            v=1+A[a+b-2]-A[a]-A[b];assert v>0,(a,b,v);n+=1
            if mn is None or v<mn[0]:mn=(v,a,b)
    print('path split finite',n,mn)
    n=0
    for a in [*range(3,C),None]:
        v=1-total_gap([a,None],-2);assert v.l>0,(a,v);n+=1
    print('path split unbounded',n)
    n=0;mn=None
    for a in range(1,C):
        for b in range(a,C):
            if a+b<5:continue
            v=mean(target(a+b))-mean(same(a,b));assert v>0,(a,b,v);n+=1
            if mn is None or v<mn[0]:mn=(v,a,b)
    print('two leaves same finite',n,mn)
    for a in [*range(1,C),None]:
        v=same_tail(a,None);assert v.l>0,(a,v)
    print('two leaves same unbounded',C)
    n=0;mn=None
    for a in range(1,C):
        for c in range(a,C):
            for b in range(C+1):
                if a+b+c<4:continue
                v=mean(target(a+b+c+1))-mean(two(a,b,c));assert v>0,(a,b,c,v);n+=1
                if mn is None or v<mn[0]:mn=(v,a,b,c)
    print('two leaves distinct finite',n,mn)
    n=0;mn=None
    for a in [*range(1,C),None]:
        for c in [*range(1,C),None]:
            if a is None and c is not None:continue
            if a is not None and c is not None and a>c:continue
            for b in [*range(C+1),None]:
                if None not in (a,b,c):continue
                v=two_leaf_tail(a,b,c);assert v.l>0,(a,b,c,v);n+=1
                if mn is None or v.l<mn[0]:mn=(v.l,a,b,c)
    print('two leaves distinct unbounded',n,'lower numerator >',int(mn[0]*10000),'/10000 at',mn[1:])
    print('PASS')
if __name__=='__main__':main()
