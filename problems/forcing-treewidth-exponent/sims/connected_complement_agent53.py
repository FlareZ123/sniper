from itertools import combinations
from collections import deque
from random import Random

def adj(n,E):
    N=[set() for _ in range(n)]
    for u,v in E:N[u].add(v);N[v].add(u)
    return N

def components(N,W):
    W=set(W);C=[]
    while W:
        v=min(W);W.remove(v);q=[v]
        for u in q:
            for w in sorted(N[u]&W):W.remove(w);q.append(w)
        C.append(set(q))
    return C

def event_ok(N,B,e,R):
    u,v=e
    if v in B:return False
    if u==v:return 'D' in R and not (N[u]-B)
    return (u in B or 'T' in R) and N[u]-B=={v}

def check(N,S,F,R):
    B=set(S)
    for e in F:
        assert event_ok(N,B,e,R),(N,S,F,R,B,e)
        B.add(e[1])
    return B==set(range(len(N)))

def closure(N,S,R):
    B=set(S);F=[]
    while True:
        e=None
        for u,row in enumerate(N):
            W=row-B
            if len(W)==1 and (u in B or 'T' in R):e=(u,next(iter(W)));break
            if not W and u not in B and 'D' in R:e=(u,u);break
        if e is None:return F if len(B)==len(N) else None
        B.add(e[1]);F.append(e)

def push(N,S,F,R):
    n=len(N);V=set(range(n));S=set(S);W=V-S
    assert W and len(components(N,V))==1 and check(N,S,F,R)
    C0=max(components(N,W),key=len);steps=0
    while C0!=W:
        Q=deque(sorted(C0));dist={v:0 for v in C0};parent={}
        while Q:
            u=Q.popleft()
            if u in W-C0:break
            for v in sorted(N[u]):
                if v not in dist:dist[v]=dist[u]+1;parent[v]=u;Q.append(v)
        s=parent[u];d=dist[u];assert s in S and d>=2
        C=next(C for C in components(N,W) if u in C)
        L=[e for e in F if e[1] in C]
        H=C|S;B=set(S)
        for a,b in L:
            assert a in H and b not in B
            if a==b:assert 'D' in R and not (N[a]&H-B)
            else:assert N[a]&H-B=={b} and (a in B or 'T' in R)
            B.add(b)
        assert B==H
        if not any(a==s for a,b in L):
            j=max(i for i,e in enumerate(L) if e[1] in N[s]);L[j]=(s,L[j][1])
        A={a for a,b in L};assert len(A)==len(C) and s in A
        S2=H-A;assert len(S2)==len(S) and s not in S2
        F2=[(b,a) for a,b in reversed(L)]
        B=set(S2)
        for e in F2:
            assert e[0] in C and event_ok(N,B,e,R),(N,S,F,R,C,s,L,e,B)
            B.add(e[1])
        assert H<=B
        for e in F:
            if e[1] in B:continue
            assert event_ok(N,B,e,R)
            B.add(e[1]);F2.append(e)
        assert B==V and check(N,S2,F2,R)
        W2=V-S2;assert C0<=W2
        C2=next(K for K in components(N,W2) if C0<=K)
        if C2==C0:
            assert s in W2-C0 and dist[s]==d-1
        C0=C2;S=S2;W=W2;F=F2;steps+=1
        assert steps<=n*n
    return S,F,steps

if __name__=='__main__':
    rng=Random(53);tested=changed=maxsteps=0
    for n in range(2,11):
        E=list(combinations(range(n),2));reps=1<<len(E) if n<=5 else 500
        for i in range(reps):
            p=rng.random();N=adj(n,[e for j,e in enumerate(E) if (i>>j&1) if n<=5]) if n<=5 else adj(n,[e for e in E if rng.random()<p])
            if len(components(N,range(n)))!=1:continue
            seeds=range(1<<n) if n<=5 else [rng.randrange(1<<n) for _ in range(12)]
            for b in seeds:
                S={i for i in range(n) if b>>i&1}
                if len(S)==n:continue
                for R in ('Z','ZD','ZT'):
                    F=closure(N,S,R)
                    if F is None:continue
                    S2,F2,k=push(N,S,F,R)
                    assert len(S2)==len(S) and len(components(N,set(range(n))-S2))==1
                    tested+=1;changed+=k>0;maxsteps=max(maxsteps,k)
    print('PASS',tested,'successful seed sets,',changed,'nontrivial pushes, max',maxsteps,'steps')
