"""Exact finite regression for mixed metric affine profiles (no dependencies).
Tests literal graph distances, kernel threads (including loops and bridges),
integer affine intervals, and each cross-interval collision predicate.
This is not an implementation of the symbolic ILP optimizer.
"""
from collections import deque
from itertools import combinations
from random import Random

def graph(n, edges):
    g=[set() for _ in range(n)]
    for u,v in edges:
        assert u!=v and v not in g[u]
        g[u].add(v); g[v].add(u)
    return g

def distances(g, s):
    d=[-1]*len(g); d[s]=0; q=deque([s])
    while q:
        u=q.popleft()
        for v in g[u]:
            if d[v]<0: d[v]=d[u]+1; q.append(v)
    return d

def kernel(g):
    B={v for v in range(len(g)) if len(g[v])!=2} or {0}
    assert min(map(len,g))>=2
    seen=set(); T=[]; pos={}
    for b in sorted(B):
        for v in sorted(g[b]):
            if tuple(sorted((b,v))) in seen: continue
            path=[b,v]; seen.add(tuple(sorted((b,v))))
            while path[-1] not in B:
                u=path[-1]; z,=g[u]-{path[-2]}
                edge=tuple(sorted((u,z)))
                assert edge not in seen
                seen.add(edge); path.append(z)
            for x,u in enumerate(path[1:-1],1):
                assert u not in pos
                pos[u]=(len(T),x)
            T.append(path)
    assert len(seen)==sum(map(len,g))//2 and set(pos)|B==set(range(len(g)))
    return sorted(B),T,pos

def lines(g,D,T,pos,i,e,s):
    P=T[i]; L=len(P)-1; a,b=P[0],P[-1]
    if s not in pos:
        out=[(1,D[a][s]),(-1,L-e+D[b][s])]
    else:
        j,z=pos[s]; Q=T[j]; K=len(Q)-1; u,v=Q[0],Q[-1]
        out=[(1,D[a][u]+z),(1,D[a][v]+K-z),
             (-1,L-e+D[b][u]+z),(-1,L-e+D[b][v]+K-z)]
    if s in pos and pos[s][0]==i:
        z=pos[s][1]
        direct=[(-1,z-e),(1,-z)]
    else:
        z=None; direct=[]
    return out,direct,z

def branch_value(D,T,pos,b,s):
    if s not in pos: return D[b][s]
    i,z=pos[s]; P=T[i]
    return min(D[b][P[0]]+z,D[b][P[-1]]+len(P)-1-z)

def literal(D,element,S):
    if element[0]=="v": return tuple(D[s][element[1]] for s in S)
    _,u,v=element
    return tuple(min(D[s][u],D[s][v]) for s in S)

def parts(g,D,S):
    B,T,pos=kernel(g)
    out=[]
    for b in B:
        f=tuple((1,branch_value(D,T,pos,b,s)) for s in S)
        out.append((0,0,f,[("v",b)]))
    for i,P in enumerate(T):
        L=len(P)-1
        for e in (0,1):
            lo,hi=(1,L-1) if e==0 else (0,L-1)
            if lo>hi: continue
            F=[lines(g,D,T,pos,i,e,s) for s in S]
            cuts={lo,hi+1}
            for base,direct,z in F:
                if z is not None: cuts.add(z)
                for a,b in base+direct:
                    for aa,bb in base+direct:
                        if a==1 and aa==-1:
                            k=(bb-b)//2
                            cuts.update((k,k+1))
            C=sorted(c for c in cuts if lo<=c<=hi+1)
            for l,h1 in zip(C,C[1:]):
                h=h1-1
                chosen=[]
                for base,direct,z in F:
                    active=base+([] if z is None else [direct[int(l>=z)]])
                    chosen.append(min(active,key=lambda ab:ab[0]*l+ab[1]))
                elements=[("v",P[x]) if e==0 else ("e",*sorted((P[x],P[x+1])))
                          for x in range(l,h+1)]
                out.append((l,h,tuple(chosen),elements))
    return out

def collision(I,J):
    l,h,F,_=I; m,n,G,_=J
    rhs={}
    for (a,b),(aa,bb) in zip(F,G):
        k=-a*aa; t=a*(bb-b) # x+k*y=t
        if k in rhs and rhs[k]!=t: return False
        rhs[k]=t
    if not rhs: return True
    if len(rhs)==1:
        if 1 in rhs: return l+m<=rhs[1]<=h+n
        return l-n<=rhs[-1]<=h-m
    C,D=rhs[1],rhs[-1]
    return (C+D)%2==0 and 2*l<=C+D<=2*h and 2*m<=C-D<=2*n

def check(g,S):
    D=[distances(g,s) for s in range(len(g))]
    I=parts(g,D,S); seen=set(); profiles=[]; pair_checks=0
    for l,h,F,els in I:
        P=[]
        for x,e in zip(range(l,h+1),els):
            assert e not in seen; seen.add(e)
            v=literal(D,e,S)
            assert v==tuple(a*x+b for a,b in F),(g,S,e,v,F,x)
            P.append(v)
        assert len(set(P))==len(P)
        profiles.append(set(P))
    assert len(seen)==len(g)+sum(map(len,g))//2
    for i,j in combinations(range(len(I)),2):
        got=collision(I[i],I[j]); want=bool(profiles[i]&profiles[j])
        assert got==want,(g,S,I[i],I[j],got,want)
        pair_checks+=1
    return len(I),pair_checks

def subdivide(n,E,rng,maxlen=4):
    out=[]
    for u,v in E:
        for _ in range(rng.randrange(maxlen)):
            out.append((u,n)); u=n; n+=1
        out.append((u,v))
    return graph(n,out)

def all_graphs(rng):
    for n in range(3,6):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            g=graph(n,[e for i,e in enumerate(E) if mask>>i&1])
            if min(map(len,g))>=2 and min(distances(g,0))>=0: yield g
    for _ in range(180):
        n=rng.randrange(3,9)
        E={tuple(sorted((i,(i+1)%n))) for i in range(n)}
        for e in combinations(range(n),2):
            if rng.randrange(5)==0: E.add(e)
        yield subdivide(n,sorted(E),rng)
    # A bridge joining two cyclic pieces; kernel has loops and a bridge.
    for _ in range(40):
        E=[(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(2,3)]
        yield subdivide(6,E,rng,6)

def resolves(D,edges,S):
    allq=[("v",v) for v in range(len(D))]+[("e",u,v) for u,v in edges]
    return len({literal(D,x,S) for x in allq})==len(allq)

def weighted_projection(rng):
    cnt=0
    for _ in range(120):
        k=rng.randrange(3,6); n=rng.randrange(k,k+5)
        ce={tuple(sorted((i,(i+1)%k))) for i in range(k)}
        for e in combinations(range(k),2):
            if rng.randrange(4)==0: ce.add(e)
        E=list(sorted(ce)); root=list(range(k))
        for v in range(k,n):
            u=rng.randrange(v); E.append((u,v)); root.append(root[u])
        g=graph(n,E); D=[distances(g,s) for s in range(n)]
        leaves={v for v in range(n) if len(g[v])==1}
        P={root[v] for v in leaves}; costs=[rng.randrange(8) for _ in range(n)]
        best=10**9
        for mask in range(1<<n):
            S=[v for v in range(n) if mask>>v&1]
            val=sum(costs[v] for v in S)
            if val<best and resolves(D,E,S): best=val
        H=graph(k,ce); HD=[distances(H,s) for s in range(k)]
        cbest=10**9
        for mask in range(1<<k):
            U=[v for v in range(k) if mask>>v&1]
            if resolves(HD,list(ce),sorted(P|set(U))):
                cbest=min(cbest,sum(costs[v] for v in leaves)+sum(costs[v] for v in U))
        assert best==cbest,(E,costs,best,cbest)
        cnt+=1
    return cnt

def main():
    rng=Random(2026121524); G=M=I=P=0
    for g in all_graphs(rng):
        G+=1; n=len(g)
        sets=[tuple(range(n)),(0,),(n-1,)]
        for _ in range(8):
            sets.append(tuple(sorted(rng.sample(range(n),rng.randrange(1,min(n,12)+1)))))
        for S in sets:
            i,p=check(g,S); M+=1; I+=i; P+=p
    W=weighted_projection(rng)
    print(f"PASS graphs={G} mark_sets={M} affine_intervals={I} interval_pairs={P} weighted_projection={W}")

if __name__=="__main__": main()
