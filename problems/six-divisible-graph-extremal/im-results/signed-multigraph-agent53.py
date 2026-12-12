"""Explicit 6-divisible-free multigraphs of order 40t+4. Python 3."""
from collections import Counter

R = 15
SPLITS = (3, 7, 11, 12, 13)

def sequence():
    def v(d): return tuple(d.get(i, 0) % 6 for i in range(R))
    S = []
    for i in range(3):
        a, b, c, f = range(4*i, 4*i+4)
        S += [v({a:1,b:1,c:1,f:4})] + [v({f:1})]*3
        for j in (a,b,c):
            S += [v({j:1})]*2 + [v({j:1,f:1})]*3
    S += [v({12:1})]*4 + [v({13:1})]*4
    S += [v({14:1,3:-1,7:-1,11:-1,12:-1,13:-1})]
    for i in range(3):
        a,b,c,f = range(4*i,4*i+4)
        extra = {12+i:3} if i<2 else {}
        S += [v({14:1,a:-1,b:1,f:-1,**extra}),
              v({14:1,b:-1,c:1,f:-1,**extra})]
        if i<2: S += [v({14:1,12+i:2})]*2
    assert len(S)==76
    A = []
    for old in S:
        x = list(old); x[13] = (x[13]+5*x[14]) % 6
        for j in SPLITS:
            y = x[j]; x.append(6-y if y>=3 else 0)
            if y>=3: x[j]=0
        A.append(tuple(x))
    for i,j in enumerate(SPLITS):
        A += [tuple(int(k in (j,R+i)) for k in range(20))]*5
    assert len(A)==101
    assert Counter(map(sum,A))=={1:35,2:54,4:2,5:3,7:1,9:2,10:2,12:2}
    return A

def construct(t):
    assert t>=1
    S=sequence(); e=lambda j:tuple(int(i==j) for i in range(20))
    P=S.copy()
    for _ in range(4): P.remove(e(12))
    coords=1; outgoing=0; terms=[(0,)]*5
    for _ in range(t):
        terms.remove((outgoing,))
        ids=[]
        for j in range(20):
            if j==12: ids.append(outgoing)
            else: ids.append(coords); coords+=1
        terms.extend(tuple(ids[j] for j,x in enumerate(a) for _ in range(x)) for a in P)
        outgoing=ids[13]
    assert coords==19*t+1 and len(terms)==96*t+5
    edges=[(0,1)]*5+[(0,2)]*5+[(1,2)]*2
    n=3+coords
    for term in terms:
        slots=[3+j for j in term]; d=len(slots)
        if d==1: edges.append((0,slots[0])); continue
        if d==2 and slots[0]!=slots[1]: edges.append(tuple(slots));continue
        s=max(1,(d+1)//4); path=list(range(n,n+s));n+=s
        edges+=list(zip(path,path[1:]))
        capacities=[6-int(i>0)-int(i<s-1) for i in range(s)]
        slots += [0]*(sum(capacities)-d)
        assert len(slots)==sum(capacities)
        for p,c in zip(path,capacities):
            edges += [(p,q) for q in slots[:c]];slots=slots[c:]
        assert not slots
    assert (n,len(edges))==(40*t+4,201*t+17)
    assert all(0<=a<n and 0<=b<n and a!=b for a,b in edges)
    return n,edges

if __name__=='__main__':
    for t in (1,4,10):
        n,E=construct(t);print(t,n,len(E),len(E)-5*n)
