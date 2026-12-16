"""Construct three-type colorings of connected partial 2-trees with any even defect set.
Pure Python; graph vertices 0..n-1, simple undirected edge list.
The state table is independently replayed and the returned witnesses checked literally.
"""
from dataclasses import dataclass
from itertools import product, combinations
import random


def bit(m,r,d): return (m >> (2*r+d)) & 1

def series_mask(x,y,k,t):
    z=0
    for a,b,d in product(range(2),repeat=3):
        if bit(x,a,d) and bit(y,b,d^k^t):
            for r in ([0,1] if a==b==1 else [a^b]): z |= 1<<(2*r+d)
    return z

def parallel_mask(x,y):
    return sum(1<<(2*r+d) for r,d in product(range(2),repeat=2)
               if any(bit(x,r,b) and bit(y,r,d^b) for b in range(2)))

ALLOWED={(False,False,m) for m in (5,10)} | {(True,False,m) for m in (7,11,12,13,14,15)} | {(True,True,m) for m in (6,7,9,11,12,13,14,15)}

def check_table():
    ns=np=0
    for (c,a,x),(d,b,y) in product(ALLOWED,repeat=2):
        if c or d:
            for k,t in product(range(2),repeat=2):
                assert (c and d,False,series_mask(x,y,k,t)) in ALLOWED
                ns+=1
        if not (a and b):
            assert (c or d,a or b,parallel_mask(x,y)) in ALLOWED
            np+=1
    assert all(not c or (m&5 and m&10) for c,a,m in ALLOWED)
    print('PASS finite closure',ns,'series cases',np,'parallel cases')

@dataclass
class Node:
    u:int; v:int; k:int; mask:int; c:bool; a:bool
    kind:str; left:object=None; right:object=None; t:int=0


def completion(n,E):
    """Returns a root edge and edge->attached vertices of a 2-tree completion,
    or None if width >2. The supplied graph must be connected (n>=2)."""
    adj=[set() for _ in range(n)]
    for u,v in E:
        assert 0<=u<v<n
        adj[u].add(v); adj[v].add(u)
    alive=set(range(n)); attach={}
    while len(alive)>2:
        w=next((v for v in sorted(alive) if len(adj[v])<=2),None)
        if w is None:return None
        N=sorted(adj[w]); assert N
        if len(N)==1:
            u=N[0];v=min(adj[u]-{w})
        else:u,v=N
        attach.setdefault(tuple(sorted((u,v))),[]).append(w)
        for v0 in N:adj[v0].remove(w)
        adj[w].clear();alive.remove(w)
        adj[u].add(v);adj[v].add(u)
    u,v=sorted(alive);assert v in adj[u]
    return (u,v),attach


def witness(n,E,T):
    E={tuple(sorted(e)) for e in E};T=set(T);assert len(T)%2==0
    if n==1:return [0]
    info=completion(n,E)
    if info is None:return None
    (p,q),attach=info
    def build(u,v):
        key=tuple(sorted((u,v))); e=key in E
        X=Node(u,v,0,9 if e else 5,e,e,'leaf')
        for w in attach.get(key,[]):
            A,B=build(u,w),build(w,v);t=int(w in T)
            assert A.c or B.c
            S=Node(u,v,A.k^B.k^t,series_mask(A.mask,B.mask,A.k,t),A.c and B.c,False,'series',A,B,t)
            assert (S.c,S.a,S.mask) in ALLOWED
            X=Node(u,v,X.k^S.k,parallel_mask(X.mask,S.mask),X.c or S.c,X.a or S.a,'parallel',X,S)
            assert (X.c,X.a,X.mask) in ALLOWED
        return X
    X=build(p,q);assert X.c and X.k==(int(p in T)^int(q in T))
    d=int(p in T); r=next(r for r in range(2) if bit(X.mask,r,d));C=[None]*n
    def assign(Z,x,y,d):
        assert bit(Z.mask,int(x!=y),d)
        for v,c in ((Z.u,x),(Z.v,y)):
            assert C[v] in (None,c);C[v]=c
        if Z.kind=='leaf':return
        A,B=Z.left,Z.right
        if Z.kind=='parallel':
            r=int(x!=y);s=next(s for s in range(2) if bit(A.mask,r,s) and bit(B.mask,r,d^s))
            assign(A,x,y,s);assign(B,x,y,d^s)
        else:
            h=d^A.k^Z.t
            z=next(z for z in range(3) if bit(A.mask,int(x!=z),d) and bit(B.mask,int(z!=y),h))
            assign(A,x,z,d);assign(B,z,y,h)
    assign(X,0,r,d)
    assert all(c is not None for c in C)
    defects=[0]*n
    for u,v in E:
        if C[u]!=C[v]:defects[u]^=1;defects[v]^=1
    assert {v for v,d in enumerate(defects) if d}==T
    return C


def connected(n,E):
    a=[[] for _ in range(n)]
    for u,v in E:a[u].append(v);a[v].append(u)
    Q=[0];seen={0}
    for u in Q:
        for v in a[u]:
            if v not in seen:seen.add(v);Q.append(v)
    return len(seen)==n


def tests():
    check_table();g=tr=0
    for n in range(2,6):
        allE=list(combinations(range(n),2))
        for m in range(1<<len(allE)):
            E=[e for i,e in enumerate(allE) if m>>i&1]
            if not connected(n,E) or completion(n,E) is None:continue
            g+=1
            for t in range(1<<n):
                if t.bit_count()%2==0:
                    assert witness(n,E,{v for v in range(n) if t>>v&1}) is not None;tr+=1
    print('PASS',g,'all labelled connected width-two graphs through n=5;',tr,'literal even-defect witnesses')
    rng=random.Random(434343)
    for j in range(200):
        n=rng.randrange(6,100);E=[(0,1)];tree={(0,1)}
        for w in range(2,n):
            u,v=rng.choice(sorted(tree));tree|={(u,w),(v,w)}
            # Keep at least one incident edge so the partial graph stays connected.
            if rng.randrange(2): E.append((u,w))
            else:E.append((v,w))
            if rng.randrange(2):E.extend([(u,w),(v,w)])
        T=set(rng.sample(range(n),2*rng.randrange(n//2+1)))
        assert witness(n,E,T) is not None
    print('PASS 200 seeded partial 2-trees with random even defect sets')
    adj=[56,172,194,83,9,3,12,6];E=[(j,i) for i in range(len(adj)) for j in range(i) if adj[i]>>j&1]
    print('Nine-label prism chord witness:',witness(8,E,{3,7}),'completion',completion(8,E))

if __name__=='__main__':tests()
