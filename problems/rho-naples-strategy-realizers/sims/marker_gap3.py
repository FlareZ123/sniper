"""Exact small-state falsification checks for permanent-gap/marker cap theorems.
No external dependencies. All state sites 1-based; marker 0 means no live defect.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from random import Random


def step(H, D, a):
    if a in H:
        zs = [a]
    else:
        left = [z for z in H if z < a]
        right = [z for z in H if z > a]
        zs = left[-1:] + right[:1]
    out = []
    for z in zs:
        i = H.index(z)
        x = D[i]
        if x >= min(a, z):
            continue
        E = list(D)
        E.pop(i)
        if i < len(E):
            v = E[i]
            if v and v <= a:
                v = z
            E[i] = max(v, x, z if z < a else 0)
        out.append((H[:i]+H[i+1:], tuple(E), z))
    return out


def colors(H, D):
    return tuple(0 if r == l+1 else 2 if d == r-1 else 1
                 for l, r, d in zip(H, H[1:], D[1:]))


def remove(C, j, left_move=False):
    # Deleting hole j, zero-based; j=0 or last are endpoint deletions.
    if j == 0:
        return C[1:]
    if j == len(C):
        return C[:-1]
    c = 1 if left_move or C[j] != 2 else 2
    return C[:j-1] + (c,) + C[j+1:]


@lru_cache(None)
def ternary_cap(C):
    if not C:
        return 1
    best = max(ternary_cap(remove(C,j)) for j in range(len(C)+1))
    for j,c in enumerate(C):
        if c:
            v = ternary_cap(remove(C,j,True))
            if c == 1:
                v += ternary_cap(remove(C,j+1))
            best = max(best,v)
    return best


@lru_cache(None)
def raw_cap(n,H,D):
    if not H:
        return 1
    return max(sum(raw_cap(n,G,E) for G,E,z in step(H,D,a))
               for a in range(1,n+1))


def all_states(n,h):
    for H in combinations(range(1,n+1),h):
        for D in product(*[(0,*range(l+1,r)) for l,r in zip((0,)+H,H)]):
            yield H,D


def dist_step(S,a):
    T=Counter()
    for (H,D),w in S.items():
        for G,E,z in step(H,D,a):
            T[G,E]+=w
    return T


def union(S):
    return sorted({x for H,D in S for x in H})


def norm_key(S):
    return tuple(sorted(S.items()))


@lru_cache(None)
def fixed(n,K):
    S=dict(K)
    if not S or not K[0][0][0]:
        return sum(S.values())
    return max(fixed(n,norm_key(dist_step(S,a))) for a in range(1,n+1))


def quotient(S):
    U=union(S)
    # Keep one chosen endpoint per internal permanent gap, and a lower
    # sentinel if a marker strictly below this endpoint occurs there.
    if not U:
        return 0,S.copy(),{0:0},[]
    markers={d for H,D in S for d in D if d}
    f={0:0,**{d:0 for d in markers if d<U[0]}}
    active=[];k=1;f[U[0]]=k;active.append(k)
    for l,r in zip(U,U[1:]):
        if r>l+1:
            low=[d for d in markers if l<d<r-1]
            if low:
                k+=1
                for d in low:
                    f[d]=k
            k+=1;f[r-1]=k;active.append(k)
        k+=1;f[r]=k;active.append(k)
    T=Counter()
    for (H,D),w in S.items():
        T[tuple(f[h] for h in H),tuple(f[d] for d in D)]+=w
    return k,T,f,active


def two_hole(n,S):
    W=sum(S.values());diff=[0]*(n+2)
    for (H,D),w in S.items():
        l,r=H;x,y=D
        if x:
            diff[1]-=w;diff[x+1]+=w
        a=max(l,y)+1
        if a<r:
            diff[a]+=w;diff[r]-=w
    v=0;ans=0
    for a in range(1,n+1):
        v+=diff[a];ans=max(ans,W+v)
    return ans


def main():
    N=0;M=0
    for n in range(1,9):
        for h in range(1,n+1):
            for H,D in all_states(n,h):
                assert raw_cap(n,H,D)==ternary_cap(colors(H,D)),(n,H,D)
                N+=1
                for l,r in zip(H,H[1:]):
                    for p in range(l+1,r):
                        A={z:(G,E) for G,E,z in step(H,D,p)}
                        B={z:(G,E) for G,E,z in step(H,D,r-1)}
                        for z,(G,E) in A.items():
                            assert z in B and B[z][0]==G and all(x<=y for x,y in zip(B[z][1],E))
                            M+=1
        print('adaptive',n,N,M,flush=True)
    rng=Random(4421); Q=0;R=0
    for n in range(2,10):
        for h in range(1,min(4,n)+1):
            states=list(all_states(n,h))
            for _ in range(80):
                S=Counter()
                for _ in range(rng.randrange(1,5)):
                    S[rng.choice(states)]+=rng.randrange(1,5)
                m,T,_,_=quotient(S)
                assert m<=3*len(union(S))-2
                a=fixed(n,norm_key(S));b=fixed(m,norm_key(T))
                assert a==b,(n,S,m,T,a,b)
                Q+=1
                if h==2:
                    assert two_hole(n,S)==a,(n,S,a,two_hole(n,S))
                    R+=1
    print('quotient checks',Q,'two-hole checks',R,flush=True)
    # Explicit reachable counterexample to adjacent inversion sorting.
    def word_count(word):
        n=len(word);S=Counter({(tuple(range(1,n+1)),(0,)*n):1})
        for a in word:S=dist_step(S,a)
        return sum(S.values())
    assert word_count((3,3,3,2))==3 and word_count((2,3,3,3))==2
    print('sorting counterexample passed')

if __name__=='__main__':main()
