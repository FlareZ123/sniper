from math import comb
from functools import lru_cache

# Integer binomial coefficient, including out-of-range values.
def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

# Exact upper bound E for edges; F for connected full-span sets.
# Independently verify the standard binary initial-segment formula for E.
def bounds(n):
    E=[0,0]; F={1:0}
    for k in range(1,n+1):
        half=1<<(k-1)
        nxt=[0]*(2*half+1)
        for s in range(1,2*half+1):
            nxt[s]=nxt[s-1]+(s-1).bit_count()
        for a in range(half+1):
            for b in range(a+1):
                assert E[a]+E[b]+b <= nxt[a+b]
        G={}
        for v,f in F.items():
            for u in range(1,v+1):
                s=v+u
                G[s]=max(G.get(s,-1),min(nxt[s],f+E[u]+u))
        E,F=nxt,G
    return E,F

# Kruskal-Katona repeated lower shadow (size of colex shadow).
@lru_cache(None)
def shadow(m,a,k):
    if m == 0: return 0
    if k==0: return m
    if a<k: return 0
    if k==a: return 1
    if a==0: return 0
    b=a
    while C(b+1,a)<=m:b+=1
    # The remaining term is (a-1)-uniform, on coordinates below b.
    return C(b,a-k)+shadow(m-C(b,a),a-1,k)

# Enumerate necessary downset profiles, using KK (not the author's pair bound).
def profiles(n,M):
    def walk(f,left):
        a=len(f)
        if a>n or (1<<a)>M:
            yield tuple(f+[0]*(n+1-a));return
        hi=min(left,C(n,a),f[-1]*(n-a+1)//a)
        for m in range(hi+1):
            if shadow(m,a,1)<=f[-1]:yield from walk(f+[m],left-m)
    yield from walk([1,n],M-n-1)

# For nested downsets, kth neighborhood's layer z equals the k-upper
# shadow of S layer z-k (complete for z<=k+1). Apply KK to complements.
# For the first nontrivial layer, use complement-clique counting in J.
@lru_cache(None)
def layer_bounds(n,f,r,k):
    h=(r-1).bit_length(); delta=n-1-h
    L=[C(n,z) if z<=k+1 else shadow(f[z-k],n-z+k,k)
       for z in range(n+1)]
    z=k+2
    if z<=n:
        m=f[2]
        non=min(n*C(delta,z-1)//z,
                (C(n,2)-m)*C(delta-1,z-2)//C(z,2))
        L[z]=max(L[z],C(n,z)-non)
    return tuple(L)

def shell_constant(n,k):
    return max(C(n,j)//(j+1)*sum(C(n-j-1,l) for l in range(k-j+1))
               for j in range(1,k+1))

def check():
    n=9; E,F=bounds(n);N=1<<n;d=N//2-1
    t=max(s for s in range(N//2+1) if n*s-2*E[s]<=d)
    feasible=[s for s,v in F.items() if s<=t and n*s-2*v<=d]
    M=max(feasible);R=max(F[s]//n for s in feasible)
    print('cheap',t,M,R)
    assert (t,M,R)==(85,83,27) and 3*t<N
    P=list(profiles(n,M));print('profiles',len(P))
    cheap=[b for b in P if sum((n-2*i)*x for i,x in enumerate(b))<=d]
    caps=[max(sum(b[:z+1]) for b in cheap) for z in range(n+1)]
    print('cheap profiles',len(cheap),'caps',caps)
    constants=[shell_constant(n,k) for k in range(1,3)]
    print('constants',constants)
    minima={r:None for r in range(1,R+1)}
    total=0
    for s in P:
        e=sum(i*x for i,x in enumerate(s))
        for r in range(1,min(R,e//n,1<<(2*s[2]//n))+1):
            total+=1
            ls=[layer_bounds(n,s,r,k) for k in (1,2)]
            exc=[max(sum(l[:z+1])-caps[z] for z in range(n+1)) for l in ls]
            margin=max(x-m*r for x,m in zip(exc,constants))
            minima[r]=margin if minima[r] is None else min(minima[r],margin)
            assert margin>=0,(r,s,exc)
    print('checked rank profiles',total)
    print('minimum margin by rank',minima)
    assert (len(P),len(cheap),total)==(14794,3327,258620)
    print('PASS Q9: all support profiles and ranks excluded')

if __name__=='__main__':
    check()
