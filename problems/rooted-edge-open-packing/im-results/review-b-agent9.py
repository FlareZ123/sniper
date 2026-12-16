from itertools import combinations
from functools import lru_cache

def graphs(n):
    pairs=list(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        yield frozenset(e for i,e in enumerate(pairs) if mask>>i&1)

def independent(S,E):
    return not any(a in S and b in S for a,b in E)

def subsets(V):
    V=tuple(V)
    for k in range(len(V)+1):
        for S in combinations(V,k): yield frozenset(S)

def nbr(S,E):
    return S|frozenset(b for a,b in E if a in S)|frozenset(a for a,b in E if b in S)

def induced(E,V):
    return frozenset((a,b) for a,b in E if a in V and b in V)

@lru_cache(None)
def r(E):
    # Direct pairwise conflicts on selected EDGES, not star-forest vertex subsets.
    es=tuple(sorted(E)); masks=[]
    for i,e in enumerate(es):
        a=0
        for j,f in enumerate(es):
            if i!=j and any(tuple(sorted((u,v))) in E-{e,f} for u in e for v in f if u!=v): a|=1<<j
        masks.append(a)
    @lru_cache(None)
    def mis(S):
        if not S:return 0
        i=max((i for i in range(len(es)) if S>>i&1),key=lambda i:(masks[i]&S).bit_count())
        T=S^(1<<i)
        return max(mis(T),1+mis(T&~masks[i]))
    return mis((1<<len(es))-1)

@lru_cache(None)
def alpha(V,E):
    return max(len(S) for S in subsets(V) if independent(S,E))

@lru_cache(None)
def fs(V,E,s):
    return max(s*len(I)+alpha(frozenset(u for u in V-I if sum(u in e and bool((set(e)-{u})&I) for e in E)==1),E) for I in subsets(V) if independent(I,E))

@lru_cache(None)
def profile(V,E,v):
    A=r(induced(E,V-{v})); D=r(induced(E,V-nbr(frozenset({v}),E))); R=r(E)
    C=max(len(T)+r(induced(E,V-nbr(T|{v},E))) for T in subsets(nbr(frozenset({v}),E)-{v}) if independent(T,E))
    return A,D,R,C

def prod(G,H,n,h,v):
    return frozenset((i*h+a,i*h+b) for i in range(n) for a,b in H)|frozenset((i*h+v,j*h+v) for i,j in G)

def formula(G,H,n,h,v):
    A,D,R,C=profile(frozenset(range(h)),H,v); V=frozenset(range(n)); s=R-A
    return n*A+(fs(V,G,s) if D==A and C==R else s*alpha(V,G))

if __name__=='__main__':
    from collections import Counter
    count=Counter()
    for n in range(5):
        for G in graphs(n):
            for h in range(1,5):
                if n>3 and h>3:continue
                for H in graphs(h):
                    for v in range(h):
                        a=r(prod(G,H,n,h,v)); b=formula(G,H,n,h,v)
                        assert a==b,(G,H,v,a,b)
                        A,D,R,C=profile(frozenset(range(h)),H,v)
                        count[(D==A and C==R,R-A)]+=1
    print('product checks',sum(count.values()),sorted(count.items()))
    for n in range(6):
        V=frozenset(range(n))
        for G in graphs(n):
            assert fs(V,G,0)==r(G)
            # independent host check: count induced vertices of maximum degree <=1 components or stars.
            star=[]; match=[]
            for U in subsets(V):
                E=induced(G,U); deg={u:sum(u in e for e in E) for u in U}
                if all(not(deg[a]>1 and deg[b]>1) for a,b in E):star.append(len(U))
                if all(d<=1 for d in deg.values()): match.append((len(U)-len(E),len(E)))
            assert fs(V,G,1)==max(star)
            for s in (2,3,4):assert fs(V,G,s)==max(s*i+j for i,j in match)
    print('host checks',sum(1<<(n*(n-1)//2) for n in range(6)))

def token_value(V,E,s):
    # Weighted MIS on singleton-center tokens and directed edge tokens.
    T=[(v,None) for v in sorted(V)]+[(a,b) for e in sorted(E) for a,b in (e,e[::-1])]
    def anti(A,B):return not(A&B) and not any(tuple(sorted((a,b))) in E for a in A for b in B)
    def ok(x,y):
        c,l=x; d,m=y
        if c==d:
            return l is None or m is None or (l!=m and tuple(sorted((l,m))) not in E)
        return anti({c} if l is None else {c,l},{d} if m is None else {d,m})
    masks=[sum(1<<j for j,y in enumerate(T) if i!=j and not ok(x,y)) for i,x in enumerate(T)]
    @lru_cache(None)
    def solve(S):
        if not S:return 0
        i=max((i for i in range(len(T)) if S>>i&1),key=lambda i:(S&masks[i]).bit_count())
        Q=S^(1<<i)
        return max(solve(Q),(s if T[i][1] is None else 1)+solve(Q&~masks[i]))
    return solve((1<<len(T))-1)

if __name__=='__main__':
    for n in range(5):
        V=frozenset(range(n))
        for G in graphs(n):
            for s in range(5):assert fs(V,G,s)==token_value(V,G,s)
    print('token graph checks',5*sum(1<<(n*(n-1)//2) for n in range(5)))
    V=frozenset(range(6))
    G1=frozenset([(0,1),(0,3),(0,4),(0,5),(1,2),(1,4),(2,3),(2,4)])
    G2=frozenset([(0,1),(0,2),(0,3),(0,5),(1,3),(1,4),(2,3),(2,4)])
    for s in range(2,9):assert fs(V,G1,s)==3*s+1 and fs(V,G2,s)==3*s
    print('same-invariant obstruction passed')
