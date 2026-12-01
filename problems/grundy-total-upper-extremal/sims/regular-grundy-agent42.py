#!/usr/bin/env python3
"""Explicit regular equality constructions for Grundy total domination."""
from itertools import combinations
from collections import Counter

def edge(u,v):
    assert u != v
    return tuple(sorted((u,v)))

def clique(V):
    return {edge(u,v) for u,v in combinations(V,2)}

def motif_path(P):
    assert len(P) >= 3 and len(P)%2==1
    return (P[1],(P[0],P[2]),[(P[i],P[i+1]) for i in range(3,len(P),2)])

def check(n,d,E,S,M=None):
    N=[set() for _ in range(n)]
    for u,v in E:
        assert 0<=u<v<n
        N[u].add(v); N[v].add(u)
    assert all(len(X)==d for X in N),(n,d,Counter(map(len,N)))
    assert len(S)==n-d+1 and len(set(S))==len(S)
    W=set(range(n))
    for i,u in enumerate(S):
        Q=W & N[u]
        assert len(Q)==(d if i==0 else 1),(n,d,i,u,Q)
        W-=Q
    assert not W
    if M is not None:
        x,(a,b),pairs=M
        U=[x,a,b]+[v for p in pairs for v in p]
        assert len(U)==len(set(U))==d-1
        assert set(U)==set(range(n))-set(S)
        assert all(edge(*p) in E for p in [(x,a),(x,b)]+pairs)
    return N

def dense_base(d,k):
    assert d>=k+2 and d%2==k%2==0 and k>=4
    n=d+k; X=list(range(2,d+1)); A=list(range(d+1,n))
    t0,t1,t2=A[:3]; x,y=X[:2]; a,b=X[-1],X[2]
    pairsA=[tuple(A[i:i+2]) for i in range(3,len(A),2)]
    E={edge(0,1)}|{edge(v,z) for v in [0,1] for z in X}
    E|=clique([t0,t1,t2])|{edge(*p) for p in pairsA}
    missing={edge(x,t0),edge(x,t1),edge(y,t2)}
    E|={edge(z,t) for z in X for t in A}-missing
    N=len(X)
    E|={edge(X[i],X[j]) for i in range(N) for j in range(i+1,N) if min(j-i,N-j+i)>k//2}
    pairsX=[(y,X[3])]+[(X[i],X[i+1]) for i in range(4,N-1,2)]
    E|={edge(x,z) for z in [a,b,y]}|{edge(*p) for p in pairsX}
    S=[0,1]+[z for p in pairsA for z in p]+[x,t0,t2]
    M=(t1,(a,b),pairsX)
    check(n,d,E,S,M)
    return n,E,S,M

def equal_base(d):
    assert d>=6 and d%2==0
    n=2*d; m=d-3; P=list(range(2,2+m)); x,y=d-1,d
    cyc=P[:2]+[x,y]+P[2:]
    R={edge(cyc[i],cyc[(i+1)%len(cyc)]) for i in range(len(cyc))}
    R.remove(edge(P[0],P[-1])); R.add(edge(x,P[-1]))
    T=list(range(d+1,d+1+m)); a,b=n-2,n-1
    E=clique(range(d+1))-R|clique(T+[a,b])
    E|={edge(P[i],T[i]) for i in range(m)}|{edge(P[i],T[i-1]) for i in range(1,m)}
    E|={edge(z,w) for z in [x,y] for w in [a,b]}|{edge(x,T[-1])}
    S=[0,1]+P+[a,T[0]]
    M=(b,(x,y),[(T[i],T[i+1]) for i in range(1,m,2)])
    check(n,d,E,S,M)
    return n,E,S,M

def plus_one_base(d):
    assert d>=4 and d%2==0
    r=d-1; n=2*d+2; U=list(range(2,d+1)); T=list(range(d+1,2*d));a,b=n-2,n-1
    assert len(U)==len(T)==r
    E=clique(range(d+1))|clique(T+[a,b])
    for V in [U,T]:
        E-={edge(V[i],V[i+1]) for i in range(r-1)}
    E|={edge(U[0],T[0]),edge(U[-1],T[1])}
    for i in range(1,r-1):E|={edge(U[i],T[i]),edge(U[i],T[i+1])}
    S=[0,1,U[0],U[-1]]+U[1:-1]+[a,T[1]]
    unused_path=T[::2]+[b]+T[3::2]
    M=motif_path(unused_path)
    check(n,d,E,S,M)
    return n,E,S,M

def extend_d(d,state):
    n,E,S,M=state; x,(p,q),pairs=M
    U=[p,q]+[v for p in pairs for v in p]
    assert len(U)==d-2
    R={edge(x,p),edge(x,q)}|{edge(*p) for p in pairs}
    E=E-R
    a,b=n,n+1;T=list(range(n+2,n+d))
    E|=clique([a,b]+T)|{edge(x,a),edge(x,b)}|{edge(u,t) for u,t in zip(U,T)}
    S=S+U+[a,T[0]]
    M=motif_path([x,b]+T[1:]); n+=d
    check(n,d,E,S,M)
    return n,E,S,M

def four_plus_two(state):
    n,E,S,M=state;x,(p,q),pairs=M;U=[x,p,q];assert not pairs and clique(U)<=E
    a,b=n,n+1;E=E-clique(U)|{edge(a,b)}|{edge(z,w) for z in U for w in [a,b]}
    S=S+[a,x];M=(b,(p,q),[]);n+=2
    check(n,4,E,S,M)
    return n,E,S,M

def possible(n,d):
    if not (1<=d<n) or n*d%2:return False
    k=n-d
    return k%2==1 or (d>=4 and k>=4 and n>=10)

def build(n,d):
    assert possible(n,d)
    k=n-d
    if k%2:
        a=(k+1)//2
        E={edge(i,j) for i in range(n) for j in range(i+1,n) if a<=(j-i)%n<=a+d-1}
        S=list(range(k+1));check(n,d,E,S);return E,S
    if d==4:
        state=plus_one_base(d)
        if k%4==0:state=four_plus_two(state)
    else:
        k0=4+(k-4)%d
        if k0<=d-2:state=dense_base(d,k0)
        elif k0==d:state=equal_base(d)
        else:
            assert k0==d+2
            state=plus_one_base(d)
    while state[0]<n:state=extend_d(d,state)
    assert state[0]==n
    return state[1],state[2]

def independent_peel(N):
    n=len(N)
    for A in N:
        W=set(range(n))-A
        while W:
            Q=next((W&B for B in N if len(W&B)==1),None)
            if Q is None:break
            W-=Q
        if not W:return True
    return False

def all_regular(n,d):
    """Independent exact enumeration of labeled graphs via row recursion."""
    rem=[d]*n
    def rec(i,E):
        if i==n:
            yield frozenset(E);return
        cand=[j for j in range(i+1,n) if rem[j]>0]
        if rem[i]>len(cand):return
        for T in combinations(cand,rem[i]):
            di=rem[i];rem[i]=0
            for j in T:rem[j]-=1
            if all(0<=rem[j]<=n-i-2 for j in range(i+1,n)):
                yield from rec(i+1,E+[(i,j)for j in T])
            for j in T:rem[j]+=1
            rem[i]=di
    yield from rec(0,[])

def main():
    cases=even=0
    for n in range(2,101):
        for d in range(1,n):
            if not possible(n,d):continue
            E,S=build(n,d);N=check(n,d,E,S)
            if n<=32:assert independent_peel(N)
            cases+=1;even+=(n-d)%2==0
    print('Constructed and checked',cases,'feasible pairs through n=100,',even,'even co-degree.')
    count=0
    for H in all_regular(8,3):
        E=clique(range(8))-H;N=[set()for _ in range(8)]
        for u,v in E:N[u].add(v);N[v].add(u)
        assert not independent_peel(N);count+=1
    print('Checked all',count,'labeled cubic complements on 8 vertices; no equality.')
    assert count>0
    for n,d in [(10,4),(10,6),(12,4),(12,6),(20,8),(100,48),(202,4),(200,98),(202,196)]:
        E,S=build(n,d);check(n,d,E,S)
    print('Additional large and boundary cases passed.')

if __name__=='__main__':main()
