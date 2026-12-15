"""Exact local cut classification checks; only the 27-word C3 case is a
dependency of the general analytic proof. Standard library only.
"""
from itertools import product, permutations, combinations
from collections import Counter

def cat(d):
    p=d-1
    return [(0,)+(0,)*p,(0,)+(1,)*p]+[(1,)+(1,)*i+(2,)+(0,)*(p-1-i) for i in range(p)]+[(2,)+(0,)*i+(2,)+(1,)*(p-1-i) for i in range(p)]

def ham(a,b):return sum(x!=y for x,y in zip(a,b))
def valid(T):
    d=len(T[0]);assert len(set(T))==len(T)
    return all(sum(1<<(d-ham(t,u)) for u in T if t!=u)==1<<d for t in T) and all(any(len({a,b,c})==3 for a,b,c in zip(x,y,z)) for x,y,z in combinations(T,3))

def cuts(T):
    d=len(T[0]);S=len(T);D={}
    for z in product(range(3),repeat=d):
        adj=[set() for _ in T]
        for i,j in combinations(range(S),2):
            if not any(len({a,b,c})==3 for a,b,c in zip(T[i],T[j],z)):
                adj[i].add(j);adj[j].add(i)
        b={0:0};stack=[0]
        while stack:
            i=stack.pop()
            for j in adj[i]:
                if j in b:assert b[i]!=b[j]
                else:b[j]=1-b[i];stack.append(j)
        assert len(b)==S
        bits=tuple(b[i] for i in range(S))
        # Independent parity formula.
        assert bits==tuple(0 if i==0 else (1+ham(T[i],T[0])+ham(T[i],z)+ham(T[0],z))%2 for i in range(S))
        D.setdefault(bits,[]).append(z)
    for b,Z in D.items():
        if sum(1<<(d-ham(T[0],z)) for z in Z)==sum(1<<(d-ham(T[0],t)) for t,v in zip(T,b) if v):
            for t,v in zip(T,b):assert sum(1<<(d-ham(t,z)) for z in Z)==sum(1<<(d-ham(t,u)) for u,w in zip(T,b) if v!=w)
            yield b,Z

def isomorphic(T,U):
    d=len(T[0]);U=tuple(sorted(U))
    # Normalize target distinguished word to zero. Then only coordinate
    # permutations and two residual symbol choices per coordinate remain.
    root=U[0];U=tuple(sorted(tuple((x-y)%3 for x,y in zip(w,root)) for w in U))
    for t in T:
        V=[tuple((x-y)%3 for x,y in zip(w,t)) for w in T]
        for f in product((1,2),repeat=d):
            W=[tuple(x*y%3 for x,y in zip(w,f)) for w in V]
            for order in permutations(range(d)):
                if tuple(sorted(tuple(w[i] for i in order) for w in W))==U:return True
    return False

simplex=[(a,b,(a+b)%3,(a+2*b)%3) for a,b in product(range(3),repeat=2)]
assert valid(simplex)
assert all(ham(t,u)==3 for t,u in combinations(simplex,2))
for d in range(3,9):
    T=cat(d);assert valid(T)
    C=Counter()
    for b,Z in cuts(T):
        s=min(sum(b),len(T)-sum(b));C[s,len(Z)]+=1
        if d==3:print(''.join(map(str,b)),','.join(''.join(map(str,z)) for z in Z),sum(1<<(3-ham(T[0],z)) for z in Z))
        if s>1:
            K=[w+(v,) for w,v in zip(T,b)]+[z+(2,) for z in Z]
            assert valid(K)
            if d==3:assert isomorphic(K,cat(4) if len(Z)==2 else simplex)
    expected={(1,1):2*d,(d,2):d} if d>=4 else {(1,1):6,(3,2):9,(3,3):1}
    assert C==expected,(d,C)
    print('dimension',d,'local Kraft cuts',sorted(C.items()),flush=True)
assert Counter((min(sum(b),9-sum(b)),len(Z)) for b,Z in cuts(simplex))=={(1,1):9}
print('Exceptional 3D cuts, 4D simplex and caterpillar checks PASS.')
