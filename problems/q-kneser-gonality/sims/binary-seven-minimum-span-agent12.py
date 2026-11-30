#!/usr/bin/env python3
"""Exact finite certificate for the binary k=7 minimum-span restriction theorem."""
from collections import Counter
from itertools import combinations

def mul(a,b):
    c=0
    for _ in range(3):
        if b&1: c^=a
        b>>=1; a<<=1
        if a&8: a^=11  # X^3+X+1
    return c

def mat(a):
    return sum(mul(a,1<<i)<<(3*i) for i in range(3))

def ev(a,x):
    v=0
    for i in range(3):
        if x>>i&1: v^=(a>>(3*i))&7
    return v

M=[mat(a) for a in range(8)]
I=M[1]
W=set(M)
G={a for a in range(512) if all(ev(a,x) not in (0,x) for x in range(1,8))}
assert len(G)==48
# Enumerate every U for which U+<I> is a 3D nonsingular matrix space.
Us={frozenset((0,a,b,a^b)) for a,b in combinations(sorted(G),2) if a^b in G}
Ws={frozenset(set(U)|{x^I for x in U}) for U in Us}
assert len(Us)==32 and len(Ws)==8
assert set().union(*(S-{0,I} for S in Ws))==G
assert all(S&T=={0,I} for S,T in combinations(Ws,2))
GL=[a for a in range(512) if all(ev(a,x) for x in range(1,8))]
def compose(a,b):
    return sum(ev(a,ev(b,1<<i))<<(3*i) for i in range(3))
def inv(a):
    return sum(next(x for x in range(1,8) if ev(a,x)==1<<i)<<(3*i) for i in range(3))
assert {frozenset(compose(compose(g,a),inv(g)) for a in W) for g in GL}==Ws
# For two Singer sextets, the agreement graph is connected.
for S,T in combinations(Ws,2):
    A,B=S-{0,I},T-{0,I}
    seen={min(A)}
    while True:
        new=seen|{b for a in seen for b in (B if a in A else A)
                  if any(ev(a,x)==ev(b,x) for x in range(1,8))}
        if new==seen: break
        seen=new
    assert seen==A|B
# Enumerate all subspaces of the 7-dimensional quotient, deduplicating.
levels=[{frozenset((0,))}]
for d in range(1,8):
    nxt=set()
    for L in levels[-1]:
        rem=set(range(1,128))-L
        while rem:
            a=min(rem); C={x^a for x in L}; rem-=C; nxt.add(L|C)
    levels.append(nxt)
assert [len(x) for x in levels]==[1,127,2667,11811,11811,2667,127,1]

def check(U):
    rep={a:min(a^u for u in U) for a in range(512)}
    reps=sorted(set(rep.values()))
    assert len(reps)==128
    coord={0:0}; basis=[]
    for a in reps:
        if a not in coord:
            old=coord.copy(); n=len(basis); basis.append(a)
            for v,c in old.items(): coord[rep[v^a]]=c^(1<<n)
    assert len(basis)==7 and len(coord)==128
    cls={a:coord[rep[a]] for a in range(512)}
    members={x:sorted(a for a in G if cls[a]==x) for x in range(128)}
    counts={x:len(v) for x,v in members.items()}
    assert Counter(counts.values())=={0:84,1:42,3:2}
    assert {x for x,v in counts.items() if v==3}=={cls[0],cls[I]}
    rows=[(z,a) for z in range(1,8) for a in range(1,8) if a!=z]
    rejects=Counter(); stats={}
    for d in range(2,8):
        s=d+2; cap=1<<(9-s); num=0; maxc=0; maxg=0
        for L in levels[d]:
            rem=set(range(128))
            while rem:
                a=min(rem); C={x^a for x in L}; rem-=C
                c=sum(bool(members[x]) for x in C)
                g=sum(counts[x] for x in C)
                maxc=max(maxc,c); maxg=max(maxg,g)
                if c*cap<96: continue
                num+=1
                assert s<7, ("capacity survived",s,U,C)
                if s==6:
                    types=[t for x in C for t in members[x]]
                    bins=[{t for t in types if ev(t,z)==a} for z,a in rows]
                    if min(map(len,bins))<2:
                        rejects['small bin']+=1
                        continue
                    forced=set().union(*(R for R in bins if len(R)==2))
                    # Each two-type row forces BOTH weights to 8. Distinct
                    # forced types in one U-coset contradict its capacity 8.
                    assert len({cls[t] for t in forced})<len(forced)
                    rejects['forced coset conflict']+=1
        stats[s]=(maxc,maxg,num)
    assert stats=={4:(4,8,9863),5:(8,12,3892),6:(14,18,168),
                   7:(20,24,0),8:(28,32,0),9:(44,48,0)}
    assert rejects=={'small bin':133,'forced coset conflict':35}
    print('U', sorted(U), 'stats',stats,'s=6 rejects',dict(rejects))

reps=sorted((U for U in Us if U<=W),key=lambda U:sorted(U))
assert len(reps)==4
for U in reps:
    check(U)
print('PASS: all high-span dimensions >=6 excluded; dimensions 4 and 5 have at most 8 and 12 admissible types.')
