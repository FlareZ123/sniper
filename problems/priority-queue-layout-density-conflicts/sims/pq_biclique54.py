"""Exact biclique algorithms for a normalized one-sided grounded-L graph.
Input h: permutation of 1..n, r[i] (i zero-based) largest reachable
ONE-BASED anchor rank, i+1 <= r[i] <= n. Edge i<j iff j+1<=r[i] and h[i]<h[j].
All counts and comparisons exact. Run this file for deterministic brute tests.
"""
from itertools import permutations, product
from random import Random

NEG = -10**30  # unreachable, never used in arithmetic

def edge(h, r, i, j):
    if i > j: i, j = j, i
    return i < j and j + 1 <= r[i] and h[i] < h[j]

def check_input(h, r):
    n = len(h)
    assert sorted(h) == list(range(1, n+1)) and len(r) == n
    assert all(i+1 <= v <= n for i, v in enumerate(r))

def eligibility(h, r, a, b):
    """a,b are 1-based upper cuts, a < b."""
    return ([i+1<=a and r[i]>=b for i in range(len(h))],
            [i+1<=b and (i+1>a or r[i]>=a) for i in range(len(h))])

def strip_dp(h, a_ok, b_ok, k, witness=False):
    """Return best other-side count for each tracked count capped at k.
    a_ok,b_ok arbitrary eligibility masks. Geometry is not assumed here.
    For exact quotas use k >= 0. Optional predecessor reconstruction.
    """
    n = len(h)
    dp = [[[NEG]*(k+1) for _ in range(n+1)] for _ in range(n+1)]
    pred = {} if witness else None
    dp[0][0][0] = 0
    # Row zero contains empty packing for every height cut.
    for j in range(1,n+1):
        dp[0][j][0] = 0
        if witness: pred[0,j,0] = (0,j-1,0,None)
    for i in range(1,n+1):
        # Horizontal skips.
        for j in range(n+1):
            dp[i][j] = dp[i-1][j][:]
            if witness:
                for p, q in enumerate(dp[i][j]):
                    if q != NEG: pred[i,j,p] = (i-1,j,p,None)
        # For fixed u, strip cumulative histograms; incrementally extend strip
        # leftwards, so forming each prefix costs O(n).
        ca = [0]*(n+1); cb = [0]*(n+1)
        for u in range(i-1,-1,-1):
            if a_ok[u]: ca[h[u]] += 1
            if b_ok[u]: cb[h[u]] += 1
            sa = ca[:]; sb = cb[:]
            for j in range(1,n+1):
                sa[j] += sa[j-1]; sb[j] += sb[j-1]
            # key q = p0-sa[v], represented by q+n.
            buckets = [(NEG,-1,-1)]*(n+k+1)
            best_sat = (NEG,-1,-1)
            threshold = k+n
            pref = [(NEG,-1)]*(k+1)
            for j in range(1,n+1):
                v = j-1
                row = dp[u][v]
                new_threshold = k-sa[j]+n
                # The saturation threshold moves only downwards.
                while threshold > new_threshold:
                    threshold -= 1
                    if buckets[threshold][0] > best_sat[0]:
                        best_sat = buckets[threshold]
                for p0, val in enumerate(row):
                    if val == NEG: continue
                    q = p0-sa[v]+n
                    if val > buckets[q][0]:
                        buckets[q] = (val,v,p0)
                        if q >= threshold and val > best_sat[0]:
                            best_sat = buckets[q]
                    shifted = val-sb[v]
                    if shifted > pref[p0][0]: pref[p0] = (shifted,v)
                dst = dp[i][j]
                for p in range(k+1):
                    cand = best_sat if p == k else buckets[p-sa[j]+n]
                    if cand[0] > dst[p]:
                        dst[p] = cand[0]
                        if witness: pred[i,j,p] = (u,cand[1],cand[2],0)
                    qval,qv = pref[p]
                    if qval != NEG and qval+sb[j] > dst[p]:
                        dst[p] = qval+sb[j]
                        if witness: pred[i,j,p] = (u,qv,p,1)
        # Vertical skips, after all rectangle transitions into this row.
        for j in range(1,n+1):
            for p, val in enumerate(dp[i][j-1]):
                if val > dp[i][j][p]:
                    dp[i][j][p] = val
                    if witness: pred[i,j,p] = (i,j-1,p,None)
    if not witness: return dp[n][n]
    def reconstruct(p):
        assert dp[n][n][p] != NEG
        i=j=n; sets=[[],[]]
        while i or j:
            u,v,p0,side=pred[i,j,p]
            if side is not None:
                ok = a_ok if side==0 else b_ok
                sets[side].extend(x for x in range(u,i) if ok[x] and v<h[x]<=j)
            i,j,p=u,v,p0
        return tuple(sorted(s) for s in sets)
    return dp[n][n],reconstruct

def quota(h,r,s,t):
    """Whether a K_{s,t} exists. Returns a witness or None; non-induced."""
    check_input(h,r); n=len(h)
    assert s>=1 and t>=1
    if s+t>n: return None
    k=min(s,t); l=max(s,t)
    for a in range(1,n):
        for b in range(a+1,n+1):
            aa,bb=eligibility(h,r,a,b)
            for swap in range(1 if s==t else 2):
                x,y=(bb,aa) if swap else (aa,bb)
                if sum(x)<k or sum(y)<l: continue
                if strip_dp(h,x,y,k)[k]>=l:
                    vals,recon=strip_dp(h,x,y,k,True)
                    A,B=recon(k)
                    A,B=A[:k],B[:l]
                    return (A,B) if s<=t else (B,A)
    return None

def maximum_general(h,r):
    check_input(h,r); n=len(h); best=0; best_spec=None
    # k=n means all count states are exact.
    for a in range(1,n):
        for b in range(a+1,n+1):
            x,y=eligibility(h,r,a,b)
            vals=strip_dp(h,x,y,n)
            for p,v in enumerate(vals):
                z=min(p,v)
                if z>best: best=z; best_spec=(x,y,p)
    if not best: return 0,([],[])
    x,y,p=best_spec
    _,recon=strip_dp(h,x,y,n,True)
    A,B=recon(p)
    return best,(A[:best],B[:best])

def maximum_independent_earlier(h,r):
    """Covers all bicliques whose earlier-maximum side is independent.
    Candidate sides need not themselves be independent. No K4-free promise.
    O(n^3) time, O(n) auxiliary memory, recover from best parameters.
    """
    n=len(h); best=0; spec=None
    for f in range(n):
        for a in range(f,n-1):
            if h[f]<h[a]: continue
            expiry=[0]*(n+1)
            ac=0
            for i in range(f,a+1):
                if h[a]<=h[i]<=h[f] and r[i]>=a+2:
                    ac+=1; expiry[r[i]]+=1
            bc=sum(r[i]>=a+1 and h[i]<h[a] for i in range(f))
            for b in range(a+1,n):
                if b>a+1: ac-=expiry[b]
                if h[b]>h[f]: bc+=1
                z=min(ac,bc)
                if z>best: best=z; spec=(f,a,b)
    if not best: return 0,([],[])
    f,a,b=spec
    A=[i for i in range(f,a+1) if h[a]<=h[i]<=h[f] and r[i]>=b+1]
    B=[i for i in range(f) if r[i]>=a+1 and h[i]<h[a]]
    B += [i for i in range(a+1,b+1) if h[i]>h[f]]
    return best,(A[:best],B[:best])

def sweep_cut(h,r,inv,a,C,P):
    """Given fixed earlier candidates C and fixed opposite prefix P, maximize
    min(|A|,|B|) over later cut b>a and height threshold H. Indices zero-based;
    H in [0,n]. Return (value,b,H), or (0,-1,-1). O(n) time and space.
    """
    n=len(h); active=[False]*n; expiry=[[] for _ in range(n+1)]
    for i in C:
        if r[i]>=a+2:
            active[i]=True; expiry[r[i]].append(i)
    H=0; ac=0; bc=len(P); best=0; spec=(-1,-1)
    for b in range(a+1,n):
        if b>a+1:
            for i in expiry[b]:
                active[i]=False
                if h[i]<=H: ac-=1
        if h[b]>H: bc+=1
        while H<n and ac<bc:
            H+=1; i=inv[H]
            if active[i]: ac+=1
            if a<i<=b: bc-=1
        z=min(ac,bc)
        if z>best: best=z; spec=(b,H)
        if H>0:
            i=inv[H]
            z=min(ac-int(active[i]),bc+int(a<i<=b))
            if z>best: best=z; spec=(b,H-1)
    return best,*spec

def maximum_k4_free(h,r):
    """Exact maximum balanced biclique under the K4-free promise.
    On other graphs still returns a genuine (possibly suboptimal) witness.
    O(n^4) time, O(n) auxiliary space (excluding output)."""
    check_input(h,r); n=len(h)
    best,wit=maximum_independent_earlier(h,r)
    inv=[-1]*(n+1)
    for i,x in enumerate(h): inv[x]=i
    for a in range(n-1):
        # Opposite side has no vertices before or at a.
        C=list(range(a+1)); P=[]
        val,b,H=sweep_cut(h,r,inv,a,C,P)
        if val>best:
            best=val
            wit=([i for i in C if r[i]>=b+1 and h[i]<=H][:best],
                 [i for i in range(a+1,b+1) if h[i]>H][:best])
        # Nonempty opposite prefix with decreasing extremes.
        for f in range(a):
            for g in range(f,a):
                if h[f]<h[g]: continue
                C=[i for i in range(f) if h[i]<h[g]]
                C += [i for i in range(g+1,a+1) if h[i]>h[f]]
                P=[i for i in range(f,g+1) if h[g]<=h[i]<=h[f] and r[i]>=a+1]
                val,b,H=sweep_cut(h,r,inv,a,C,P)
                if val>best:
                    best=val
                    wit=([i for i in C if r[i]>=b+1 and h[i]<=H][:best],
                         (P+[i for i in range(a+1,b+1) if h[i]>H])[:best])
    return best,wit

def brute(h,r):
    n=len(h); full=(1<<n)-1
    adj=[sum(1<<j for j in range(n) if edge(h,r,i,j)) for i in range(n)]
    best=0; frontier=[0]*(n+1)
    for mask in range(1,1<<n):
        common=full^mask
        for i in range(n):
            if mask>>i&1: common &= adj[i]
        p,q=mask.bit_count(),common.bit_count()
        frontier[p]=max(frontier[p],q)
        best=max(best,min(p,q))
    from itertools import combinations
    k4=any(all(edge(h,r,i,j) for i,j in combinations(S,2)) for S in combinations(range(n),4))
    tri=any(all(edge(h,r,i,j) for i,j in combinations(S,2)) for S in combinations(range(n),3))
    return best,frontier,k4,tri

def valid(h,r,wit,s,t):
    A,B=wit
    return len(A)>=s and len(B)>=t and len(set(A))==len(A) and len(set(B))==len(B) and not(set(A)&set(B)) and all(edge(h,r,i,j) for i in A for j in B)

def slow_rect(h,a,b,k):
    """Independent literal old four-dimensional state enumeration, no dominance."""
    n=len(h); D=[[set() for _ in range(n+1)] for _ in range(n+1)]
    D[0][0].add((0,0))
    for i in range(n+1):
        for j in range(n+1):
            for p,q in tuple(D[i][j]):
                if i<n: D[i+1][j].add((p,q))
                if j<n: D[i][j+1].add((p,q))
                for ii in range(i+1,n+1):
                    for jj in range(j+1,n+1):
                        u=sum(a[x] and j<h[x]<=jj for x in range(i,ii))
                        v=sum(b[x] and j<h[x]<=jj for x in range(i,ii))
                        D[ii][jj].add((min(k,p+u),q));D[ii][jj].add((p,q+v))
    out=[NEG]*(k+1)
    for p,q in D[n][n]: out[p]=max(out[p],q)
    return out

def test():
    rng=Random(5414042); count=general=promised=tri_count=quota_count=0
    # All normalized diagrams through n=4; (n!)^2 diagrams at each n.
    families=[]
    for n in range(1,5):
        for h in permutations(range(1,n+1)):
            for r in product(*(range(i,n+1) for i in range(1,n+1))):
                families.append((h,r,True))
    for _ in range(600):
        n=rng.randrange(1,9); h=list(range(1,n+1));rng.shuffle(h)
        r=[rng.randrange(i,n+1) for i in range(1,n+1)]
        families.append((h,r,False))
    for h,r,exhaustive in families:
        n=len(h); z,fr,k4,tri=brute(h,r)
        v,w=maximum_k4_free(h,r); assert v<=z and valid(h,r,w,v,v),(h,r,v,z,w)
        if not k4: assert v==z,(h,r,v,z); promised+=1
        if not tri:
            v,w=maximum_independent_earlier(h,r); assert v==z and valid(h,r,w,v,v); tri_count+=1
        if exhaustive or count%9==0:
            v,w=maximum_general(h,r); assert v==z and valid(h,r,w,v,v),(h,r,v,z,w); general+=1
            for s in range(1,n):
                t=rng.randrange(1,n-s+1); w=quota(h,r,s,t)
                expect=max(fr[s:])>=t
                assert (w is not None)==expect,(h,r,s,t,w,fr)
                if w is not None: assert valid(h,r,w,s,t)
                quota_count+=1
        count+=1
    strip_count=0
    for _ in range(200):
        n=rng.randrange(0,7);h=list(range(1,n+1));rng.shuffle(h)
        a=[rng.randrange(2) for _ in h]; b=[rng.randrange(2) for _ in h]
        k=rng.randrange(n+1)
        got,recon=strip_dp(h,a,b,k,True)
        want=slow_rect(h,a,b,k); assert got==want,(h,a,b,k,got,want)
        for p,q in enumerate(got):
            if q==NEG: continue
            A,B=recon(p);assert min(k,len(A))==p and len(B)==q and not set(A)&set(B)
        strip_count+=1
    print(f'PASS diagrams={count} general={general} K4-free={promised} triangle-free={tri_count} asymmetric-quotas={quota_count} literal-strip={strip_count}')

if __name__=='__main__': test()
