#!/usr/bin/env python3
"""Exact rigid two-port replacement in both ambient degree parities."""
from itertools import product
import random


def gadget(pi, s):
    """Return internal order, internal edges, port vertices. pi=root degree parity."""
    if pi:
        k = 2 if s else 4
        return k, [(i, i+1) for i in range(k-1)], (0,k-1)
    if s:
        return 6, [(0,1),(0,2),(2,3),(3,4),(4,5),(5,1)], (0,1)
    return 8, [(0,1),(0,2),(0,3),(2,3),(1,4),(1,5),(4,5),(0,6),(1,7)], (0,1)


def weights(n, edges, bits):
    d=[0]*n;r=[0]*n
    for (u,v),x in zip(edges,bits):
        d[u]+=1;d[v]+=1;r[u]+=x;r[v]+=x
    return d,[(a+2*b)%8 for a,b in zip(d,r)]


def table(pi,s):
    n,E,(a,b)=gadget(pi,s)
    F=E+[(a,n),(b,n+1)]
    T={}
    for bits in product((0,1),repeat=len(F)):
        d,W=weights(n+2,F,bits)
        assert d[a]%2!=pi and d[b]%2!=pi
        if all(W[u]!=W[v] for u,v in E):
            y,z=bits[-2:]
            assert y^z==s
            assert all((W[u]//2)%2!=(W[v]//2)%2 for u,v in E if d[u]%2==d[v]%2)
            T.setdefault((y,z),[]).append(bits)
    assert set(T)=={(0,s),(1,1^s)}
    assert len(T[(0,s)])==len(T[(1,1^s)])=={(1,1):2,(1,0):2,(0,1):8,(0,0):32}[pi,s]
    return T


TABLE={(pi,s):table(pi,s) for pi,s in product((0,1),repeat=2)}


def degrees(n,J,P):
    d=[0]*n
    for u,v in J+[(u,v) for u,v,s in P]:
        d[u]+=1;d[v]+=1
    assert len({x%2 for x in d})==1
    return d


def signed_residues(n,J,P,bits):
    d=degrees(n,J,P);r=[0]*n
    for (u,v),x in zip(J,bits):r[u]+=x;r[v]+=x
    for (u,v,s),x in zip(P,bits[len(J):]):r[u]+=x;r[v]+=x^s
    return [(x+2*y)%8 for x,y in zip(d,r)]


def expand(n,J,P,bits):
    """Every signed assignment has a literal extension of exactly its root weights."""
    d=degrees(n,J,P);pi=d[0]%2
    E=J[:];Z=list(bits[:len(J)]);N=n
    for (u,v,s),x in zip(P,bits[len(J):]):
        k,F,(a,b)=gadget(pi,s)
        E += [(N+i,N+j) for i,j in F]+[(N+a,u),(N+b,v)]
        Z += TABLE[pi,s][(x,x^s)][0]
        N += k
    D,W=weights(N,E,Z)
    assert len(E)==len(set(tuple(sorted(e)) for e in E))
    assert D[:n]==d and W[:n]==signed_residues(n,J,P,bits)
    assert all(W[u]!=W[v] for u,v in E[len(J):])
    # Genuine comparisons and properness agree exactly.
    assert all(W[u]!=W[v] for u,v in E)==all(W[u]!=W[v] for u,v in J)
    # H consists of J and the internal even-order bipartite components.
    H=[[] for _ in range(N)]
    for u,v in E:
        if D[u]%2==D[v]%2:H[u].append(v);H[v].append(u)
    C=[-1]*N;total=0;rootcolor=None
    for v in range(N):
        if C[v]>=0:continue
        C[v]=0;Q=[v]
        for u in Q:
            for w in H[u]:
                if C[w]<0:C[w]=1-C[u];Q.append(w)
                else:assert C[w]!=C[u]
        assert len(Q)%2==0
        if v==0:
            assert sorted(Q)==list(range(n));rootcolor=sum(C[u] for u in Q)%2
        else:
            assert all((W[u]//2)%2!=(W[w]//2)%2 for u in Q for w in H[u])
        total^=sum(C[u] for u in Q)%2
    assert total==(rootcolor^(sum(s for _,_,s in P)%2))
    assert sum(x//2 for x in D)%2==sum(x//2 for x in d)%2
    return N,E,Z,W,total


def trials(N=10000,seed=1484112):
    rng=random.Random(seed);passed=0;solved=0;V=Ecnt=0;signs=[0]*4
    for _ in range(N):
        n=2*rng.randint(1,8);a=rng.randrange(1,n);pi=rng.randrange(2)
        # Connected bipartite J: double star with optional edges.
        J=[(0,v) for v in range(a,n)]+[(u,a) for u in range(1,a)]
        J += [(u,v) for u in range(1,a) for v in range(a+1,n) if rng.random()<.18]
        d=[0]*n
        for u,v in J:d[u]+=1;d[v]+=1
        wrong=[v for v in range(n) if d[v]%2!=pi];rng.shuffle(wrong)
        P=[(wrong[i],wrong[i+1],rng.randrange(2)) for i in range(0,len(wrong),2)]
        for _ in range(rng.randrange(7)):
            u,v=rng.randrange(n),rng.randrange(n)
            if u==v:P.append((u,v,rng.randrange(2)))
            else:P += [(u,v,rng.randrange(2)),(u,v,rng.randrange(2))]
        for _,_,s in P:signs[2*pi+s]+=1
        bits=[rng.randrange(2) for _ in J+P]
        k,F,Z,W,par=expand(n,J,P,bits)
        passed+=1;V+=k;Ecnt+=len(F)
        solved+=all(W[u]!=W[v] for u,v in F)
    print('random signed expansions',passed,'vertices',V,'edges',Ecnt,'pair types',signs,'proper witnesses',solved)


if __name__=='__main__':
    for (pi,s),T in TABLE.items():
        print('root parity',pi,'sign',s,'exact port multiplicities',{k:len(v) for k,v in T.items()})
    trials()
