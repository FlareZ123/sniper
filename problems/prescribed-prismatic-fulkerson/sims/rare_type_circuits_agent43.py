"""Exact rare-type circuit solver for a prescribed singleton in odd prisms.
No external dependencies. Run as script for exhaustive and seeded checks.
Colors are 2*a+b (a,b in F_2); rare type has difference 1.
"""
from itertools import combinations, permutations, product
from functools import lru_cache
from random import Random
from collections import Counter


def compression(blue, hole=0):
    n = len(blue)
    assert n >= 5 and n % 2 and sorted(blue) == list(range(n))
    layer = {}; D = []; mark = []
    for j, order in enumerate((list(range(n)), list(blue))):
        i = order.index(hole); q = order[i+1:]+order[:i]
        for k in range(0,n-1,2):
            u,v = j*n+q[k], j*n+q[k+1]
            layer[u]=v; layer[v]=u
        for k in range(1,n-2,2):
            D.append((j*n+q[k],j*n+q[k+1])); mark.append(0)
        D.append((j*n+q[0],j*n+q[-1])); mark.append(1)
    cycles=[]; seen=set(); ends={}; count=0
    for u in layer:
        if u in seen: continue
        v=u; C=[]; step=0
        while v not in seen:
            C.append(v); seen.add(v)
            v=layer[v] if step==0 else (v+n)%(2*n)
            step^=1
        assert v==u and step==0 and len(C)%4==0
        cycles.append(C)
        for i,v in enumerate(C):
            ends[v]=(count+(i-1)%len(C),count+i)
        count+=len(C)
    assert count==2*(n-1) and len(D)==n-1
    return cycles, ends, D, mark, count


def signed_components(N, edges):
    """Solve z_u xor z_v = w. Return component potentials and IDs."""
    adj=[[] for _ in range(N)]
    for u,v,w in edges:
        adj[u].append((v,w)); adj[v].append((u,w))
    p=[-1]*N; comp=[-1]*N; k=0
    for u in range(N):
        if p[u]>=0: continue
        p[u]=0; comp[u]=k; stack=[u]
        while stack:
            x=stack.pop()
            for y,w in adj[x]:
                b=p[x]^w
                if p[y]<0:
                    p[y]=b; comp[y]=k; stack.append(y)
                elif p[y]!=b: return None
        k+=1
    return p,comp,k


def rare_test(data,T,count_all=False):
    """T is a bit mask on D. Return witness, or exact ordered count."""
    cycles,ends,D,mark,N=data; ae=[]
    for i,(u,v) in enumerate(D):
        rare=(T>>i)&1
        for w in (u,v): ae.append((*ends[w],1^rare))
        if rare: ae.append((ends[u][0],ends[v][0],mark[i]))
    A=signed_components(N,ae)
    if A is None: return 0 if count_all else None
    p,comp,k=A; total=0
    # Complementing all a bits preserves the b constraints; fix root 0.
    for roots in range(0,1<<k,2):
        a=[p[i]^((roots>>comp[i])&1) for i in range(N)]; be=[]
        for i,(u,v) in enumerate(D):
            if T>>i&1:
                for w in (u,v): be.append((*ends[w],1))
            else:
                x,y=ends[u]; z,t=ends[v]
                if a[x]!=a[z]: z,t=t,z
                assert a[x]==a[z] and a[y]==a[t]
                be.extend(((x,z,mark[i]),(y,t,mark[i])))
        B=signed_components(N,be)
        if B is None: continue
        b,_,h=B
        c=tuple(2*a[i]+b[i] for i in range(N))
        for i,(u,v) in enumerate(D):
            U={c[j] for j in ends[u]}; V={c[j] for j in ends[v]}
            assert len(U)==len(V)==2 and ((U==V) if mark[i]==0 else U.isdisjoint(V))
            assert ((c[ends[u][0]]^c[ends[u][1]])==1)==bool(T>>i&1)
        if not count_all: return c
        total+=1<<(h+1) # both global a orientations, all b roots
    return total if count_all else None


def eulerian_masks(data):
    """Enumerate all even D subgraphs of the S-cycle quotient via a tree."""
    cycles,ends,D,_,_=data; q={v:i for i,C in enumerate(cycles) for v in C}
    c=len(cycles); E=[(q[u],q[v]) for u,v in D]; adj=[[] for _ in range(c)]
    for i,(u,v) in enumerate(E):
        if u!=v: adj[u].append((v,i)); adj[v].append((u,i))
    par=[None]*c; par[0]=(-1,-1); order=[0]; tree=set()
    for u in order:
        for v,i in adj[u]:
            if par[v] is None: par[v]=(u,i); order.append(v); tree.add(i)
    assert len(order)==c
    free=[i for i in range(len(E)) if i not in tree]
    for bits in range(1<<len(free)):
        T=0; parity=[0]*c
        for j,i in enumerate(free):
            if bits>>j&1:
                T|=1<<i; u,v=E[i]; parity[u]^=1; parity[v]^=1
        for v in reversed(order[1:]):
            if parity[v]:
                u,i=par[v]; T|=1<<i; parity[u]^=1; parity[v]^=1
        assert not any(parity)
        yield T


def exact(data,max_rare=None,count_all=False):
    m=len(data[2]); c=len(data[0])
    if count_all:
        return sum(rare_test(data,T,True) for T in eulerian_masks(data))
    k=m//3 if max_rare is None else min(max_rare,m//3)
    # Choose the smaller search space; both cover every relevant mask.
    from math import comb
    if sum(comb(m,j) for j in range(k+1)) <= 1<<(m-c+1):
        Ts=(sum(1<<i for i in I) for j in range(k+1) for I in combinations(range(m),j))
    else:
        Ts=(T for T in eulerian_masks(data) if T.bit_count()<=k)
    for T in Ts:
        w=rare_test(data,T)
        if w is not None: return T,w
    return None


def literal_count(blue,hole=0):
    """Independent odd-gap subset enumeration of four ordered classes."""
    n=len(blue); X=((1<<n)-1)^(1<<hole); pos={v:i for i,v in enumerate(blue)}
    def good(S):
        vs=[v for v in range(n) if S>>v&1]
        if len(vs)%2==0:return False
        for p in (vs,sorted(pos[v] for v in vs)):
            if any(((p[(i+1)%len(p)]-p[i])%n or n)%2==0 for i in range(len(p))):return False
        return True
    valid=[S for S in range(1,1<<n) if S&X==S and good(S)]
    @lru_cache(None)
    def rec(U,k):
        if k==0:return int(U==0)
        return sum(rec(U^S,k-1) for S in valid if S&U==S)
    return rec(X,4)


def chord_counts(data):
    """Independent one-cycle parity enumeration, counts by rare mask."""
    cycles,_,D,eps,_=data; assert len(cycles)==1
    p={v:i for i,v in enumerate(cycles[0])}
    C=[sorted((p[u],p[v])) for u,v in D]; adj=[[] for _ in D]
    for i,(a,b) in enumerate(C):
        for j,(c,d) in enumerate(C[:i]):
            if a<c<b<d or c<a<d<b: adj[i].append(j); adj[j].append(i)
    counts=Counter()
    for t in product((1,2,3),repeat=len(D)):
        if all(sum(t[i]!=t[j] for j in adj[i])%2==eps[i] for i in range(len(D))):
            counts[sum(1<<i for i,v in enumerate(t) if v==1)]+=4
    return counts


def main():
    exacts=chords=0; hist=Counter(); rng=Random(43)
    for n in (5,7,9,11):
        tails=permutations(range(1,n)) if n<=7 else (rng.sample(range(1,n),n-1) for _ in range(100 if n==9 else 30))
        for tail in tails:
            blue=(0,)+tuple(tail); data=compression(blue); m=n-1
            ct=exact(data,count_all=True); want=literal_count(blue)
            assert ct==want,(blue,ct,want)
            w=exact(data); assert (w is not None)==bool(want); exacts+=1
            if len(data[0])==1 and n<=9:
                cc=chord_counts(data)
                assert all(rare_test(data,T,True)==cc[T] for T in range(1<<m))
                chords+=1
                k=next((k for k in range(m//3+1) if exact(data,k) is not None),None)
                hist[n,k]+=1
    print('PASS',exacts,'literal ordered counts;',chords,'one-cycle all-mask comparisons')
    print('one-cycle rare minima:',sorted(hist.items(),key=str))
    # A rare class of size two really is required for this positive fixed hole.
    data=compression((0,1,3,2,5,4,6)); assert len(data[0])==1
    assert exact(data,1) is None and exact(data,2) is not None
    # A positive fixed-hole instance with no two-type solution, and a negative one.
    data=compression((0,1,3,5,2,4,6)); assert len(data[0])==1 and exact(data) is None
    print('PASS fixed-hole rare-size and infeasible witnesses')

if __name__=='__main__':main()
