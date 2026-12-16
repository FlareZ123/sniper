#!/usr/bin/env python3
"""Independent exact marked-path audit and constructive rainbow-core diagnostics.
No external dependency. The graph-wide theorems are analytic, not inferred from tests.
"""
from collections import deque
from itertools import combinations, product
from math import gcd
from random import Random


def relation_counts(k, returning):
    pairs = list(product(range(k), repeat=2))
    def start(m):
        return frozenset((a,b,a,b) for a,b in pairs if not m or a!=b)
    def step(R,m):
        return frozenset((a,b,d,e) for a,b,c,d in R for e in range(k)
                         if e!=c and (not m or e!=d))
    initial = [start(m) for m in (0,1)]
    if returning:
        initial = [step(R,m) for R in initial for m in (0,1)]
    dist = {R: 3 if returning else 2 for R in initial}
    q = deque(dist)
    while q:
        R = q.popleft()
        for m in (0,1):
            S = step(R,m)
            if S not in dist:
                dist[S] = dist[R]+1
                q.append(S)
    return len(dist),max(dist.values())


def interfaces():
    cases = 0
    for n in range(3,10):
        words = [(a,b) for a in range(3) for b in range(3)]
        for _ in range(n-2):
            words = [w+(c,) for w in words for c in range(3) if c!=w[-2]]
        for mask in range(1<<(n-1)):
            # bit i-1 means internal vertex i is unmarked
            U={i for i in range(1,n) if mask>>(i-1)&1}
            valid=[w for w in words if all(w[i-1]!=w[i] or i in U for i in range(1,n))]
            for a,b,c in [(0,1,2),(0,1,0),(0,1,1)]:
                got=any((w[0],w[1],w[-2],w[-1])==(a,c,c,b) for w in valid)
                if c==2:
                    S=U & set(range(2,n-1)); r=n%3
                    want=r==0 or (r==1 and bool(S)) or (r==2 and any(y-x>1 for x,y in combinations(sorted(S),2)))
                else:
                    V=U if c==0 else {n-i for i in U}
                    S=V & set(range(3,n-1)); r=n%3
                    want=1 in V and (r==0 or (r==1 and bool(S)) or (r==2 and
                         (any(y-x>1 for x,y in combinations(sorted(S),2)) or any(x%3==1 for x in S))))
                assert got==want,(n,U,a,b,c,got,want)
                cases+=1
    return cases


def adj(n,E):
    A=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E):
        A[u].append((v,i)); A[v].append((u,i))
    return A


def coloring(A,V,colors):
    V=set(V); P={}
    def visit():
        if len(P)==len(V): return dict(P)
        v=max(V-P.keys(),key=lambda u:(len({P[w] for w,_ in A[u] if w in P}),sum(w in V for w,_ in A[u])))
        blocked={P[w] for w,_ in A[v] if w in P}
        for c in colors:
            if c not in blocked:
                P[v]=c
                r=visit()
                if r is not None: return r
                del P[v]
        return None
    return visit()


def components(A):
    unseen=set(range(len(A)))
    while unseen:
        r=min(unseen); order=[r]; unseen.remove(r); parent={r:None}
        for v in order:
            for w,i in A[v]:
                if w in unseen:
                    unseen.remove(w); order.append(w); parent[w]=(v,i)
        yield order,parent


def parity_construct(n,E,K):
    A=adj(n,E); labels=[0]*len(E); target={}
    for V,parent in components(A):
        even=[v for v in V if len(A[v])%2==0]; odd=[v for v in V if len(A[v])%2]
        assert all(K[v]%2 for v in even)
        for W in (even,odd):
            c=coloring(A,W,(1,2,3))
            if c is None:
                c=coloring(A,W,(0,1,2,3))
                if c is None: return None
                if not odd:
                    big=max(range(4),key=lambda j:list(c.values()).count(j))
                    c={v:(0 if x==big else big if x==0 else x) for v,x in c.items()}
            target.update(c)
        Z={v for v in V if target[v]==0}
        if len(Z)%2 and not odd:
            assert len(Z)>=3
            # Euler circuit, using every edge exactly once.
            used=set(); stack=[(V[0],None)]; out=[]; ptr={v:0 for v in V}
            while stack:
                v,_=stack[-1]
                while ptr[v]<len(A[v]) and A[v][ptr[v]][1] in used: ptr[v]+=1
                if ptr[v]==len(A[v]): out.append(stack.pop())
                else:
                    w,i=A[v][ptr[v]]; used.add(i); stack.append((w,i))
            out.reverse()
            pos=[]; seen=set()
            for j,(v,_) in enumerate(out[:-1]):
                if v in Z and v not in seen: pos.append(j); seen.add(v)
            assert seen==Z
            intervals=[(pos[0],pos[1],1),(pos[1],pos[2],2)]
            intervals += [(pos[j],pos[j+1],1) for j in range(3,len(pos),2)]
            for a,b,t in intervals:
                for _,i in out[a+1:b+1]: labels[i]=t
        else:
            t=1
            if len(Z)%2:
                w=next(v for v in odd if v not in Z)
                t=1 if target[w]!=1 else 2
                Z.add(w)
            for v in reversed(V[1:]):
                if v in Z:
                    w,i=parent[v]; labels[i]=t
                    Z.symmetric_difference_update((v,w))
            assert not Z
    S=[0]*n
    for (u,v),c in zip(E,labels): S[u]^=c; S[v]^=c
    ports=[]
    for v in range(n):
        s,p,k=S[v],target[v],K[v]
        t=s^p
        if len(A[v])%2==0:
            assert t and (p==0 or p==t) and k%2
        if k%2:
            assert t
            ports.append([t]*k)
        else:
            a,b=next((a,b) for a in (1,2,3) for b in (1,2,3) if a^b==t)
            ports.append([a,b]+[1]*(k-2))
    # labels are two-bit 0=background,1=color0,2=color1.
    port_pairs={1:(0,2),2:(1,2),3:(0,1)}
    return [(u,v,{0:2,1:0,2:1}[c]) for (u,v),c in zip(E,labels)], [[port_pairs[t] for t in ts] for ts in ports]


def expand(n,core,ports,q):
    G=list(core); N=n
    for v,ps in enumerate(ports):
        for a,b in ps:
            c=next(x for x in range(q) if x not in (a,b))
            G.extend(((v,N,a),(N,N+1,c),(N+1,v,b))); N+=2
    return G,N


def verify(n,edges,q,parity=False):
    P=[[0]*q for _ in range(n)]
    for u,v,c in edges: P[u][c]+=1;P[v][c]+=1
    for u,v,_ in edges:
        if parity: assert any((x-y)%2 for x,y in zip(P[u],P[v])),(u,v,P[u],P[v])
        else: assert gcd(*(x-y for x,y in zip(P[u],P[v])))==1,(u,v,P[u],P[v])
    return len(edges)


def literal_small(n,E):
    # Independent exhaustive core-edge choices, then literal private triangle profiles.
    A=adj(n,E); Ts=(3,5,6)
    for cs in product((1,2,4),repeat=len(E)):
        S=[0]*n
        for (u,v),c in zip(E,cs): S[u]^=c;S[v]^=c
        L=[{S[v]^t for t in Ts if all(S[v]^t!=z for z in Ts if z!=t)} for v in range(n)]
        p={}
        def go():
            if len(p)==n: return True
            v=min((v for v in range(n) if v not in p),key=lambda v:len(L[v]-{p[w] for w,_ in A[v] if w in p}))
            for c in L[v]-{p[w] for w,_ in A[v] if w in p}:
                p[v]=c
                if go():return True
                del p[v]
            return False
        if go():return True
    return False


def binary_two_bulk(q,k,code):
    # Return explicit (port0,port1,interior) triples for the code.
    markers=[i+2 for i in range(q-2) if code>>i&1]
    assert len(markers)<=2*k
    pairs=[tuple(markers[i:i+2]) for i in range(0,len(markers),2)]
    pairs=[p if len(p)==2 else (0,p[0]) for p in pairs]
    pairs += [(0,1)]*(k-len(pairs))
    if len(markers)<=1:
        c=next(i for i in range(2,q) if i not in markers)
        return [(a,b,c) for a,b in pairs]
    return [(a,b,next(i for i in range(q) if i not in (a,b))) for a,b in pairs]


def common_heavy(q,k,h0,code):
    r=q-2; w=(code>>1).bit_count()
    h=h0+(h0%2!=(code&1)); L=k-h
    C=max(L,w); C+=(C%2!=w%2)
    assert w<=C<=min(k,2*r-w) and 0<=L<=C
    counts=[(code>>(i+1))&1 for i in range(r)]
    for i in [i for i in range(r) if counts[i]==0][:(C-w)//2]: counts[i]=2
    M=[i+2 for i,x in enumerate(counts) for _ in range(x)]
    pairs=[(0,M[j]) if j<L else (1,M[j]) if j<C else (0,1) for j in range(k)]
    triples=[]
    for a,b in pairs:
        c=next(c for c in range(q) if c not in (a,b) and all(any(abs(x-int(i in (t,c)))==1 for i,x in enumerate(counts,2)) for t in (a,b)))
        triples.append((a,b,c))
    return triples


def main():
    expected=[(13,6,13,6),(131,11,130,11),(34,7,32,7),(22,6,20,6)]
    for k,w in zip(range(2,6),expected): assert (*relation_counts(k,False),*relation_counts(k,True))==w
    print('Independent A106 path closure and triangle-interface cases:',interfaces())
    rng=Random(1608); graphs=literal=edges=0
    for n in range(1,6):
        poss=list(combinations(range(n),2))
        for mask in range(1<<len(poss)):
            E=[e for i,e in enumerate(poss) if mask>>i&1]
            out=parity_construct(n,E,[1]*n)
            assert (out is not None)==literal_small(n,E),(n,E)
            literal+=1
            if out:
                G,N=expand(n,*out,3); edges+=verify(N,G,3,True)
            graphs+=1
    # Include explicitly four-chromatic Eulerian and mixed-parity examples.
    for _ in range(2000):
        n=rng.randrange(1,17); E=[(u,v) for u,v in combinations(range(n),2) if rng.random()<.30]
        A=adj(n,E); K=[rng.choice([1,3,5,7]) if len(A[v])%2==0 else rng.randrange(1,8) for v in range(n)]
        out=parity_construct(n,E,K)
        if out:
            G,N=expand(n,*out,3); edges+=verify(N,G,3,True)
        graphs+=1
    # Four color classes each of size three; all vertices even, by removing
    # a perfect matching from complete four-partite K_(3,3,3,3).
    E=[(u,v) for u,v in combinations(range(12),2) if u//3!=v//3]
    removed={(0,3),(1,4),(2,5),(6,9),(7,10),(8,11)}
    E=[e for e in E if e not in removed]
    out=parity_construct(12,E,[1]*12); assert out
    G,N=expand(12,*out,3); edges+=verify(N,G,3,True);graphs+=1
    print('Parity constructions:',graphs,'graphs; literal independent comparisons:',literal,'edges:',edges)
    cases=0
    for q in range(3,8):
        pairs=list(combinations(range(q),2))
        for _ in range(4000):
            k,l=rng.randrange(1,80),rng.randrange(1,80); d,e=rng.randrange(100),rng.randrange(100)
            T,U=rng.choice(pairs),rng.choice(pairs)
            p=[k*(i in T)+d*(i==0) for i in range(q)]
            r=[l*(i in U)+e*(i==0) for i in range(q)]
            assert gcd(*(a-b for a,b in zip(p,r)))==(gcd(k-l,d-e) if T==U else gcd(k,l,d-e))
            c=next(i for i in range(q) if i not in T)
            for a in T:
                z=[int(i in (a,c)) for i in range(q)]
                assert gcd(*(x-y for x,y in zip(p,z)))==1
            cases+=1
    print('Uniform port exact arithmetic and private-edge cases:',cases)
    cases=edges=0
    for _ in range(1000):
        q=rng.randrange(4,9); n=rng.randrange(1,17)
        codes=[rng.randrange(1<<(q-2)) for _ in range(n)]
        K=[max(1,(c.bit_count()+1)//2)+rng.randrange(4) for c in codes]
        G=[(u,v,0) for u,v in combinations(range(n),2) if codes[u]!=codes[v] and rng.random()<.5]; N=n
        for v in range(n):
            for a,b,c in binary_two_bulk(q,K[v],codes[v]):
                G.extend(((v,N,a),(N,N+1,c),(N+1,v,b))); N+=2
        edges+=verify(N,G,q);cases+=1
    print('Two-bulk binary construction:',cases,'graphs;',edges,'literal primitive edges')
    cases=edges=0
    for _ in range(1000):
        q=rng.randrange(4,9); r=q-2; n=rng.randrange(1,17); kmin=r+rng.randrange(4)
        codes=[rng.randrange(1<<(q-1)) for _ in range(n)]
        K=[kmin+rng.randrange(r) for _ in range(n)]
        G=[(u,v,0) for u,v in combinations(range(n),2) if codes[u]!=codes[v] and rng.random()<.5]; N=n
        for v in range(n):
            for a,b,c in common_heavy(q,K[v],kmin-1,codes[v]):
                G.extend(((v,N,a),(N,N+1,c),(N+1,v,b))); N+=2
        edges+=verify(N,G,q);cases+=1
    print('Common heavy-marker construction:',cases,'graphs;',edges,'literal primitive edges')
    # Four-color example K_(2,2,2,2), one reserve at every hub.
    E=[(u,v) for u,v in combinations(range(8),2) if u//2!=v//2]
    # Class Z={0,1}, I={2,3}, J={4,5}, K={6,7}; pair through 2.
    core=[(u,v,1 if (u,v) in {(0,2),(1,2)} else 2) for u,v in E]
    ports=[[(1,2)]]*2+[[(0,2)]]*2+[[(1,2)]]*2+[[(0,1)]]*2
    G,N=expand(8,core,ports,3); print('Four-chromatic Eulerian robust witness:',verify(N,G,3),'edges')

if __name__=='__main__':main()
