"""Independent exact enumeration of unlabeled graphs at n<=6 and formula checks.
Stdlib only. Graphs are (n, edge tuple), labels 0..n-1.
"""
from functools import lru_cache
from itertools import combinations, permutations


def rank(G):
    n, E = G
    adj = [0]*n
    for a,b in E:
        adj[a] |= 1<<b; adj[b] |= 1<<a
    def expand(T):
        u=0
        while T:
            x=T&-T; T^=x; u |= adj[x.bit_length()-1]
        return u
    @lru_cache(None)
    def F(S):
        if S.bit_count()<3: return 0
        x=S&-S; seen=x; front=x
        while front:
            front=expand(front)&S&~seen; seen|=front
        if seen!=S: return max(F(seen),F(S^seen))
        if all((adj[i]&S)==(S^(1<<i)) for i in range(n) if S>>i&1): return 0
        best=S.bit_count()
        for i in range(n):
            x=1<<i
            if not S&x: continue
            best=min(best,1+F(S^x))
            seen=x; front=x; cost=0
            while front:
                cost=max(cost,F(front))
                front=expand(front)&S&~seen; seen|=front
            best=min(best,1+cost)
            if best==1: break
        return best
    return F((1<<n)-1)


def complement(G):
    n,E=G; return n,tuple(set(combinations(range(n),2))-set(E))
def union(*Gs):
    E=[]; n=0
    for v,e in Gs:
        E.extend((a+n,b+n) for a,b in e); n+=v
    return n,tuple(E)
def path(n): return n,tuple((i,i+1) for i in range(n-1))
def cycle(n): return n,path(n)[1]+((0,n-1),)
def Q(m,s): return complement(union(*([path(2)]*m+[(s,())])))
def add(G,nbrs):
    n,E=G; return n+1,E+tuple((x,n) for x in nbrs)
def A(m,s):
    G=Q(m,s); n=G[0]; return add(add(add(G,range(n)),range(n)),[n,n+1])
def B(m,s):
    G=Q(m,s+1); n=G[0]; return add(add(add(G,range(n-1)),range(n+1)),[n,n+1])
def C(m,s):
    G=Q(m,s); n=G[0]; return add(add(add(G,range(n)),range(n+1)),[n,n+1])
def Uleaf(m,s): return add(Q(m,s),[2*m])
def Lleaf(m,s): return add(Q(m,s),[0])

def templates(k):
    out=[Q(k,2),Q(k+1,0)]
    for X,m,s in [(path(3),k-1,1),(path(4),k-1,0),(cycle(3),k-1,1),(cycle(5),k-2,1)]:
        out.append(complement(union(X,*([path(2)]*m+[(s,())]))))
    out += [Uleaf(k,1),Lleaf(k,1),A(k-1,1),B(k-1,0),union(Q(k,1),(1,()))]
    return out

def enc(G):
    n,E=G; ix={e:i for i,e in enumerate(combinations(range(n),2))}
    return sum(1<<ix[tuple(sorted(e))] for e in E)
def orbit_maps(n):
    es=list(combinations(range(n),2)); ix={e:i for i,e in enumerate(es)}
    return [tuple(1<<ix[tuple(sorted((p[a],p[b])))] for a,b in es) for p in permutations(range(n))]
def orbit(M,maps):
    bits=[i for i in range(M.bit_length()) if M>>i&1]
    return {sum(p[i] for i in bits) for p in maps}

def exact_small(n):
    es=list(combinations(range(n),2)); maps=orbit_maps(n); seen=set(); maxima=set(); counts=0
    for M in range(1<<len(es)):
        if M in seen: continue
        O=orbit(M,maps); seen.update(O); assert M==min(O); counts+=1
        G=n,tuple(e for i,e in enumerate(es) if M>>i&1)
        if rank(G)==(n-1)//2: maxima.add(M)
    assert len(seen)==1<<len(es)
    print(n,counts,len(maxima),sorted(maxima))
    if n==6:
        extras=[(6,((0,1),(0,2),(0,4),(0,5),(1,2),(1,3),(1,4),(3,4),(4,5))),
                (6,((0,1),(0,2),(0,5),(1,2),(1,3),(1,4),(1,5),(3,4),(4,5)))]
        predicted={min(orbit(enc(G),maps)) for G in templates(2)+extras}
        assert len(predicted)==13 and predicted==maxima
    return len(maxima)

if __name__=='__main__':
    assert [exact_small(n) for n in (2,4,6)]==[2,6,13]
    cases=0
    for m in range(5):
        for s in range(4):
            for X,R in [(path(3),m+(s>0)),(path(4),m+1),(cycle(3),m+(s>0)),(cycle(4),m+(s>0)),(cycle(5),m+1+(s>0))]:
                assert rank(complement(union(X,*([path(2)]*m+[(s,())]))))==R; cases+=1
            assert rank(A(m,s))==(1 if m==0 else m+(s>0)); cases+=1
            assert rank(B(m,s))==m+1; cases+=1
            assert rank(C(m,s))==(m if m else int(s>0)); cases+=1
            if s: assert rank(Uleaf(m,s))==(m if m else int(s>1)); cases+=1
            if m: assert rank(Lleaf(m,s))==m-int(s==0); cases+=1
    for k in range(2,8):
        for G in templates(k): assert rank(G)==k; cases+=1
    print('PASS formula and template checks',cases)
