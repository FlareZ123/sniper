#!/usr/bin/env python3
"""Exact constant-size certificates for Agent23's all-rank-three one-slot theorem."""
from itertools import combinations, product
from functools import lru_cache

TEMPLATES = (
    ((0,7),(4,2),(2,3),(7,1),(1,4)),
    ((0,7),(5,2),(2,3),(7,5),(1,7)),
    ((0,7),(7,3),(1,9),(9,7),(2,9)),
    ((0,7),(7,8),(8,3),(1,7),(2,8)),
)

def endpoints(s):
    return (tuple(frozenset((i,s+2*i,s+2*i+1)) for i in range(s)),
            tuple(frozenset(((i-1)%s,s+2*i,s+2*i+1)) for i in range(s)))

def check_path(P, forbidden, path):
    s=len(P); cls=list(range(s))+[e for pair in P for e in pair]
    F={frozenset(x) for x in forbidden}
    X,Y=endpoints(s); rows=list(map(set,X))
    def legal(row):
        c=frozenset(cls[t] for t in row)
        return len(c)==3 and c not in F
    assert all(map(legal, X)) and all(map(legal,Y))
    for a,b in path:
        i=next(i for i,row in enumerate(rows) if a in row)
        j=next(j for j,row in enumerate(rows) if b in row)
        if i==j:return False
        rows[i].remove(a); rows[i].add(b)
        rows[j].remove(b); rows[j].add(a)
        if not legal(rows[i]) or not legal(rows[j]):return False
    return tuple(map(frozenset,rows))==Y

def lower_example():
    P=[((i+1)%4,(i+2)%4) for i in range(4)]
    cls=list(range(4))+[e for pair in P for e in pair]
    X,Y=endpoints(4)
    def mask(row):return sum(1<<t for t in row)
    X,Y=tuple(map(mask,X)),tuple(map(mask,Y))
    valid=set()
    for t in combinations(range(12),3):
        if len({cls[u] for u in t})==3:valid.add(mask(t))
    visits=0
    @lru_cache(None)
    def reachable(S,left):
        nonlocal visits
        if S==Y:return True
        if left==0:return False
        W=sum((a&~b).bit_count() for a,b in zip(S,Y))
        if W>2*left:return False
        visits+=1
        for i,j in combinations(range(4),2):
            A=S[i]
            while A:
                a=A&-A; A-=a
                B=S[j]
                while B:
                    b=B&-B; B-=b
                    r,t=S[i]^a^b,S[j]^a^b
                    if r not in valid or t not in valid:continue
                    Z=S[:i]+(r,)+S[i+1:j]+(t,)+S[j+1:]
                    if reachable(Z,left-1):return True
        return False
    assert not reachable(X,4)
    assert any(check_path(P,[],t) for t in TEMPLATES)
    print("sharp example: no path <=4;",visits,"unpruned nonterminal states; path 5")

def main():
    P=[((i+1)%3,3+i) for i in range(3)]
    F=[(i,(i-1)%3,3+i) for i in range(3)]+[(3,4,5)]
    assert check_path(P,F,((0,6),(6,2),(1,6)))
    print("three-row stronger-oracle template PASS")
    choices=[list(combinations(((i+1)%4,(i+2)%4,4+i%2),2)) for i in range(4)]
    F=[((i+1)%4,(i+2)%4,4+i%2) for i in range(4)]
    counts=[0]*len(TEMPLATES); n=0
    for P in product(*choices):
        good=[check_path(P,F,t) for t in TEMPLATES]
        assert any(good),P
        counts=[a+b for a,b in zip(counts,good)]
        n+=1
    assert n==81 and counts==[36,18,18,27]
    print("four-row profiles",n,"template coverage",counts,"union",n)
    lower_example()
    print("PASS")
if __name__=="__main__":main()
