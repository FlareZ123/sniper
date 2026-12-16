from collections import Counter
from math import prod

def good_pair(l,r,typ):
    a,x=l;b,y=r
    if typ=='A':
        return x<y if a else b or x!=y
    if a and b:return x==y
    if a and not b:return x<=y
    if not a and b:return x>=y
    return x!=y

def children(words,n,typ):
    for w in words:
        for b in (False,True):
            for v in range(n+1):
                if all(good_pair(a,(b,v),typ) for a in w):
                    yield w+((b,v),)

def uset(w):return frozenset(v for b,v in w if not b)

def formula(n,S):
    return prod(n-v-j for j,v in enumerate(sorted(S,reverse=True)))

A=B=[()]
for n in range(9):
    if n:
        A=list(children(A,n-1,'A'));B=list(children(B,n-1,'B'))
    a=Counter(map(uset,A));b=Counter(map(uset,B))
    c={frozenset(v for v in range(n) if m>>v&1):formula(n,[v for v in range(n) if m>>v&1]) for m in range(1<<n)}
    assert a==b==c,(n,a,b,c)
    print(n,len(A),len(B),len(a),flush=True)
