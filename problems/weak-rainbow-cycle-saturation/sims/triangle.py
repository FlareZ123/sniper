"""Exact weak-rainbow triangle witness replay. No external dependencies."""
from collections import Counter, deque
from itertools import combinations

BASE = {
    5: [(x,y,i+1) for i,(x,y) in enumerate((x,y) for x in range(2) for y in range(2,5))],
    6: [(0,1,1),(0,3,2),(0,5,3),(1,2,4),(2,3,3),(3,4,1),(4,5,4)],
    7: [(4,5,5),(3,5,4),(1,2,2),(1,5,1),(2,3,5),(2,6,3),(0,4,2),(5,6,2),(0,1,3)],
    8: [(1,2,5),(6,7,5),(5,7,7),(3,6,2),(0,4,6),(1,4,2),(0,2,7),(3,5,3),(1,5,5),(3,4,1)],
}

def pair(x,y):
    return (min(x,y),max(x,y))

def blocked(n,I,A,x,y):
    """True iff some allowed distinct-added-color assignment blocks xy."""
    common=None
    mixed=Counter()
    for z in range(n):
        if z in (x,y): continue
        e,f=pair(x,z),pair(y,z)
        if e in A and f in A:
            return False
        if e in I and f in I and I[e]!=I[f]:
            c={I[e],I[f]}
            common=c if common is None else common & c
        elif e in I and f in A:
            mixed[I[e]]+=1
        elif f in I and e in A:
            mixed[I[f]]+=1
    repeated={c for c,k in mixed.items() if k>=2}
    if len(repeated)>=2: return False
    if common is not None and not common: return False
    if repeated and common is not None and repeated.isdisjoint(common): return False
    return True

def saturate(n,I):
    A=set(); order=[]
    missing=set(combinations(range(n),2))-set(I)
    while missing:
        ready=[e for e in sorted(missing) if not blocked(n,I,A,*e)]
        if not ready: return None
        for e in ready:
            A.add(e);missing.remove(e);order.append(e)
    return order

def conn(n,I,skip=None):
    V=set(range(n))-{skip}; S={min(V)};Q=deque(S)
    while Q:
        x=Q.popleft()
        for y in sorted(V-S):
            if pair(x,y) not in I:
                S.add(y);Q.append(y)
    return S==V

def extend(n,I):
    u,v=next((x,y) for x,y in sorted(I) if conn(n,I,x) and conn(n,I,y))
    I=I.copy(); c=max(I.values())+1
    I.update({pair(u,n):c,pair(n,n+1):c+1,pair(n+1,v):c+2})
    return I,(u,v)

def make(n):
    assert n>=5
    if n in BASE: return {pair(x,y):c for x,y,c in BASE[n]}
    if n in (9,10): return extend(n-2,make(n-2))[0]
    b=6+(n-6)%5
    I=make(b); M=b
    while M<n:
        offset=M-1
        remap=lambda x: 0 if x==0 else x+offset
        for (x,y),c in make(6).items():
            I[pair(remap(x),remap(y))]=c
        M+=5
    return I

if __name__=='__main__':
    for n in range(5,61):
        I=make(n);m=len(I)
        assert m==(7*(n-1)+4)//5,(n,m)
        order=saturate(n,I)
        assert order is not None,(n,I)
        assert n==5 or conn(n,I)
        if n<=10: print('base',n,'edges',m,'order',order)
    I=make(6);assert saturate(6,{e:i+1 for i,e in enumerate(I)}) is None
    print('Exact witness checks for every n=5..60 passed.')
