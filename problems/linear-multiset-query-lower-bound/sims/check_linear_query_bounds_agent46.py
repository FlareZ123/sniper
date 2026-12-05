#!/usr/bin/env python3
"""Literal interval-deck checks for Agent46's linear-query partial theorems."""
from collections import Counter
from itertools import combinations

def path_deck(w):
    pref=[0]
    for b in w: pref.append(pref[-1]+b)
    n=len(w)
    return tuple(tuple(sorted(Counter(pref[i+s]-pref[i] for i in range(n-s+1)).items())) for s in range(1,n+1))

def marked(n, positions):
    ps=set(positions)
    return tuple(int(i in ps) for i in range(1,n+1))

def path_witness(r,d):
    n=2*r
    if d<r:
        a,c=r+1-d,r+1+d
        return marked(n,[a,r+1,c]),marked(n,[a,r,c])
    return marked(n,[r+1,n]),marked(n,[r,n])

def cycle_deck(w):
    n=len(w); pref=[0]
    for b in w+w: pref.append(pref[-1]+b)
    return tuple(tuple(sorted(Counter(pref[i+s]-pref[i] for i in range(n)).items())) for s in range(1,n))+(((sum(w),1),),)

def pair_word(r,A):
    A=set(A)
    return tuple(v for j in range(r) for v in (int(j in A),int(j not in A)))

def expected_cycle(r,d):
    res=[]
    for s in range(1,2*r):
        if s%2: res.append(((s//2,r),(s//2+1,r)))
        else:
            k=s//2
            corr=int(k==d)+int(k==r-d)
            z=2-corr
            res.append(tuple((a,b) for a,b in [(k-1,z),(k,2*r-2*z),(k+1,z)] if b))
    return tuple(res)+(((r,1),),)

def canonical(w):
    rev=w[::-1]; n=len(w)
    return min(*(w[j:]+w[:j] for j in range(n)),*(rev[j:]+rev[:j] for j in range(n)))

def star_deck(w):
    m=len(w); pref=[0]
    for x in w: pref.append(pref[-1]+x)
    res=[]
    for s in range(1,m+4):
        h=Counter()
        if s<=m: h.update(pref[i+s]-pref[i] for i in range(m-s+1))
        if s==1: h[0]+=2
        for a,b in ((0,1),(1,2),(2,1)):
            j=s-1-a
            if 0<=j<=m: h[pref[j]]+=b
        res.append(tuple(sorted(h.items())))
    return tuple(res)

def diff_sizes(x,y):
    return [i for i,(a,b) in enumerate(zip(x,y),1) if a!=b]

if __name__=="__main__":
    pcount=0
    for r in range(3,81):
        for d in range(2,r+1):
            a,b=path_witness(r,d)
            assert a!=b and a!=b[::-1]
            assert diff_sizes(path_deck(a),path_deck(b))==[d],(r,d)
            pcount+=1
    print("Path single-size witnesses:",pcount,"PASS")
    ccount=0
    for r in range(3,61):
        for d in range(1,r//2+1):
            a=pair_word(r,{0,d})
            assert cycle_deck(a)==expected_cycle(r,d),(r,d)
            ccount+=1
    print("Cycle equality-oracle witnesses:",ccount,"PASS")
    excount=hits=0
    for r in range(3,9):
        hard={expected_cycle(r,d):canonical(pair_word(r,{0,d})) for d in range(1,r//2+1)}
        assert len(hard)==r//2
        for A in combinations(range(1,2*r+1),r):
            w=marked(2*r,A);sig=cycle_deck(w)
            if sig in hard:
                assert canonical(w)==hard[sig],(r,w)
                hits+=1
            excount+=1
    print("Cycle exhaustive balanced labelings:",excount,"PASS; matching hard deck",hits)
    A={0,1,4,10,12,17}; B={0,1,8,11,13,17}
    assert Counter(j-i for i,j in combinations(sorted(A),2))==Counter(j-i for i,j in combinations(sorted(B),2))
    hcount=0
    for r in range(36,61):
        a=pair_word(r,A);b=pair_word(r,B)
        assert cycle_deck(a)==cycle_deck(b) and canonical(a)!=canonical(b)
        hcount+=1
    print("Homometric negative controls:",hcount,"PASS")
    scount=0
    for m in range(5,101):
        for p in range(1,(m-3)//2+1):
            a=marked(m,[p,m-p]);b=a[::-1]
            want=sorted([p+1,p+2,p+3,m-p+1,m-p+2,m-p+3])
            assert diff_sizes(star_deck(a),star_deck(b))==want,(m,p)
            scount+=1
    print("Star reversal witnesses:",scount,"PASS")
