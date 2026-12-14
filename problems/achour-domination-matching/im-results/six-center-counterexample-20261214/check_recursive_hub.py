"""Independent generator and checks for the exact six-copy recursion."""
from itertools import combinations

Q = [(2,3),(3,4),(5,6),(6,7),(7,8),(8,5),(2,10),(5,10),(7,10),(4,11),(6,11),(8,11),(3,9)]
W = [(2,3),(5,10),(6,11),(7,8)]

def shift(edges,d):
    return [(u+d,v+d) for u,v in edges]

def base():
    return (24, Q+shift(Q,12)+[(0,1),(0,9),(1,9),(12,13),(12,21),(13,21),(0,12),(1,13)],
            [9,10,11,21,22,23], W+shift(W,12)+[(0,12),(1,13)], 2,14)

cycles = [[(5*j,5*j+1),(5*j+1,5*j+3),(5*j+3,5*j+2),(5*j+2,5*j)] for j in range(3)]
blocks = [cycles[j]+[(5*j,5*j+4),(5*j+3,15)] for j in range(3)]
HE = sum(blocks,[])
HM = [(0,4),(3,15),(5,9),(6,8),(10,14),(11,13)]
ports = [4,9,14]

def touch(a,b):
    return bool(set(a)&set(b))

for cycle, block in zip(cycles, blocks):
    assert all(not touch(a,b) or b in block for a in cycle for b in HE)
    assert all(not any(r in a for r in ports) for a in cycle)
    assert all(not all(any(touch(a,b) for b in chosen) for a in cycle)
               for k in range(2) for chosen in combinations(block,k))

def step(X):
    n,E,S,M,p,q = X
    e=HE.copy(); s=[0,5,10,15]; m=HM.copy()
    for k in range(6):
        d=16+k*n
        e.extend(shift(E,d)); s.extend(v+d for v in S); m.extend(shift(M,d))
        e.append((ports[k//2],p+d))
    return (6*n+16,e,s,m,q+16,q+16+n)

def check(X,h):
    n,E,S,M,p,q = X
    A=[set() for _ in range(n)]
    for u,v in E:
        assert 0<=u<n and 0<=v<n and u!=v and v not in A[u]
        A[u].add(v); A[v].add(u)
    assert min(map(len,A))==2 and max(map(len,A))==3
    seen={0}; stack=[0]
    while stack:
        u=stack.pop()
        for v in A[u]-seen:
            seen.add(v); stack.append(v)
    assert len(seen)==n
    covered=set()
    for v in S:
        N=A[v]|{v}
        assert len(N)==4 and not N&covered
        covered.update(N)
    assert len(covered)==n==4*len(S)
    covered=set()
    for u,v in M:
        assert v in A[u] and u not in covered and v not in covered
        covered.update([u,v])
    assert all(u in covered or v in covered for u,v in E)
    assert p!=q and p not in S and q not in S and len(A[p])==len(A[q])==2
    assert p in covered and q in covered
    i=len(S); s=len(M)
    assert 5*i+4==34*6**h and 5*s+6==56*6**h
    assert s-(3*i+1)//2==6**h
    print(f'PASS h={h} n={n} m={len(E)} i={i} matching={s} gap={6**h}')

if __name__=='__main__':
    X=base()
    for h in range(5):
        check(X,h)
        if h<4: X=step(X)
