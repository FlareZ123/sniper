#!/usr/bin/env python3
"""Independent exact specified-row distance and marked heterogeneous fixture."""
from collections import Counter, defaultdict, deque
from itertools import combinations, product
from random import Random

def multiplicities(s):
    return Counter(a for row in s for a in row)

def max_match(s, i, T):
    A = set(s[i])-set(T); B = set(T)-set(s[i]); match = {}
    def dfs(b,seen):
        for a in sorted(A):
            if a in seen or not any(b in row and a not in row for j,row in enumerate(s) if j!=i): continue
            seen.add(a)
            if a not in match or dfs(match[a],seen):
                match[a]=b; return True
        return False
    for b in sorted(B): dfs(b,set())
    return match

def exact_formula(s,i,T):
    d=len(set(s[i])-set(T)); return 2*d-len(max_match(s,i,T))

def construct(s,i,T):
    initial=tuple(map(frozenset,s)); s=list(map(set,s)); T=set(T)
    predicted=exact_formula(initial,i,T); moves=[]
    def swap(j,h,a,b):
        assert j!=h and a in s[j]-s[h] and b in s[h]-s[j]
        s[j].remove(a);s[j].add(b);s[h].remove(b);s[h].add(a);moves.append((j,h,a,b))
    matching=max_match(initial,i,T)
    for a,b in matching.items():
        j=next(j for j,row in enumerate(s) if j!=i and b in row and a not in row)
        swap(i,j,a,b)
    while s[i]!=T:
        A=s[i]-T;B=T-s[i]
        direct=next(((j,a,b) for j,row in enumerate(s) if j!=i for a in A for b in B if b in row and a not in row),None)
        if direct:
            j,a,b=direct;swap(i,j,a,b);continue
        a=min(A);b=min(B)
        j=next(j for j,row in enumerate(s) if j!=i and b in row)
        h=next(h for h,row in enumerate(s) if h!=i and a not in row)
        assert h!=j and b not in s[h]
        x=min(s[h]-s[j]);swap(j,h,b,x);swap(i,h,a,b)
    assert tuple(map(len,s))==tuple(map(len,initial))
    assert multiplicities(s)==multiplicities(initial)
    assert len(moves)==predicted
    return tuple(map(frozenset,s)),moves

def neigh(s,valid=lambda row: True):
    for i,j in combinations(range(len(s)),2):
        for a in s[i]-s[j]:
            for b in s[j]-s[i]:
                ri=(s[i]-{a})|{b};rj=(s[j]-{b})|{a}
                if valid(ri) and valid(rj):yield s[:i]+(ri,)+s[i+1:j]+(rj,)+s[j+1:]

def exhaust(n,r,k):
    rows=list(map(frozenset,combinations(range(n),r)));groups=defaultdict(list)
    for s in product(rows,repeat=k):groups[tuple(multiplicities(s).get(i,0) for i in range(n))].append(s)
    count=0
    for group in groups.values():
        targets={s[0] for s in group}
        adjacency={s:list(neigh(s)) for s in group}
        for T in targets:
            dist={s:0 for s in group if s[0]==T};q=deque(dist)
            while q:
                s=q.popleft()
                for t in adjacency[s]:
                    if t not in dist:dist[t]=dist[s]+1;q.append(t)
            assert len(dist)==len(group)
            for s in group:
                assert exact_formula(s,0,T)==dist[s],(s,T,dist[s])
                construct(s,0,T);count+=1
    return count

def sharp_fixture(r,k,d):
    assert 0<d<=r and k>=3
    delta=min(d,r-(d+k-3)//(k-2));q=d-delta
    A=set(range(d));B=set(range(d,2*d));C=set(range(2*d,r+d));Aprime=set(range(delta))
    cap=r-delta;n=r+d
    donor_blocks=[sorted(B)[j:j+cap] for j in range(0,d,cap)]
    assert len(donor_blocks)<=k-2
    rows=[frozenset(A|C)]
    for bs in donor_blocks:
        f=r-delta-len(bs);rows.append(frozenset(Aprime|set(bs)|set(range(n,n+f))));n+=f
    while len(rows)<k:
        rows.append(frozenset(range(n,n+r)));n+=r
    T=frozenset(B|C);s=tuple(rows)
    assert exact_formula(s,0,T)==d+delta
    t,moves=construct(s,0,T)
    return s,t,moves

def strict_fixture():
    col=[0,0,1,2,0,1,1,1,0,0,0,2,2,2,0,0,0,1]
    X=tuple(map(frozenset,[(0,4,5,6,7),(1,2,3,8,9),(2,10,11,12,13),(3,14,15,16,17)]))
    Y=tuple((row-{i})|{(i-1)%4} for i,row in enumerate(X))
    def valid(row):return len(row)==5 and max(Counter(col[a] for a in row).values())<=3
    assert all(map(valid,X+Y)) and multiplicities(X)==multiplicities(Y)
    assert all(sum(col[a]==c for a in X[1]-{1})<3 for c in range(3))
    L={X}|set(neigh(X,valid));R={Y}|set(neigh(Y,valid));assert not (L&R)
    L2=L|{t for s in L for t in neigh(s,valid)}
    assert not (L2&R)
    R2=R|{t for s in R for t in neigh(s,valid)}
    assert L2&R2
    print('strict rank5 marked-cycle exact distance4; frontier sizes',len(L),len(R),len(L2),len(R2),flush=True)
    return X,Y

def main():
    total=0
    for n,r,k in [(3,1,4),(4,2,3),(4,2,4),(5,2,4),(5,3,4)]:
        count=exhaust(n,r,k);total+=count;print('uniform exact BFS',n,r,k,count,flush=True)
    cases=0
    for r in range(1,21):
        for k in range(3,14):
            for d in range(1,r+1):sharp_fixture(r,k,d);cases+=1
    print('uniform total exact distances',total,'sharp parameter fixtures',cases,flush=True)
    strict_fixture()
if __name__=='__main__':main()
