#!/usr/bin/env python3
"""Finite check of the four-point criterion, independent cyclic exact covers.
Only gcd-one normalized four-point sets with maximum <= given bound.
The period follows from the elementary unit-root matching lemma in the proof.
No bound is used in the theorem itself.
"""
from itertools import combinations
from math import gcd,lcm
from collections import Counter
import argparse

def v2(x): return (x & -x).bit_length()-1

def candidate_period(B):
    a,b,c,d=B
    pairs=((b-a,d-c),(c-a,d-b),(d-a,c-b))
    return lcm(*(2*gcd(x,y) for x,y in pairs if v2(x)==v2(y)))

def exact_covers(B,P):
    """Return up to two cyclic tiling complements containing 0.
    Because at most one subgroup coset contains 0, two witnesses prove nonrigidity.
    Exhaustive if fewer than two are returned.
    """
    if P%4 or len(set(b%P for b in B))<4:return []
    ms=[sum(1<<((b+i)%P) for b in B) for i in range(P)]
    opts=[tuple((j-b)%P for b in B) for j in range(P)]
    full=(1<<P)-1;ans=[]
    def rec(mask,anchors):
        if mask==full:
            ans.append(tuple(anchors));return
        todo=full^mask;best=None
        while todo:
            j=(todo&-todo).bit_length()-1;todo&=todo-1
            os=[i for i in opts[j] if not (ms[i]&mask)]
            if not os:return
            if best is None or len(os)<len(best):
                best=os
                if len(best)==1:break
        for i in best:
            rec(mask|ms[i],anchors+[i])
            if len(ans)>=2:return
    rec(ms[0],[0]);return ans

def prediction(B):
    e=[x for x in B if x%2==0];o=[x for x in B if x%2]
    if len(e)!=2 or len(o)!=2:return False,False
    a=e[1]-e[0];b=o[1]-o[0]
    if v2(a)!=v2(b):return False,False
    return True,gcd(a,b)==2

def main(N):
    counts=Counter();maxP=0
    for b,c,d in combinations(range(1,N+1),3):
        B=(0,b,c,d)
        if gcd(b,c,d)!=1:continue
        P=candidate_period(B);maxP=max(P,maxP)
        ans=exact_covers(B,P)
        exact=bool(ans)
        rigid=exact and len(ans)==1 and set(ans[0])==set(range(0,P,4))
        assert (exact,rigid)==prediction(B),(B,P,ans,prediction(B))
        counts['rigid' if rigid else 'nonrigid' if exact else 'nontile']+=1
    print('bound',N,'tested',sum(counts.values()),'maximum common period',maxP,'counts',dict(counts))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--bound',type=int,default=32);main(p.parse_args().bound)
