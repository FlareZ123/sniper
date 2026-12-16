"""Exact degree/eccentricity optimization in connected n-vertex graphs
with k bridges. For edge-monotone costs, saturate each bridge-deleted
component to a clique. General optimization inside the clique-bridge class.
All DP states are rooted; costs only count vertices in the state.
"""
from functools import lru_cache
from fractions import Fraction

def bridge_extrema(n, cost, want_shapes=False):
    """Return dict k -> (min,max), over clique-bridge graphs of order n.

    cost(d,e) arbitrary; d>=1,e>=1. Only for the edge-monotone DEI
    direction does this also give extrema over *all* connected graphs.
    Recurrence works with exact rational or numerical costs.  n>=2.
    """
    if n < 2: raise ValueError('n>=2 required')
    def plus(*xs):
        if any(x is None for x in xs): return None
        return (sum(x[0] for x in xs),sum(x[1] for x in xs))
    def best(old,new):
        if old is None:return new
        if new is None:return old
        return min(old[0],new[0]),max(old[1],new[1])
    def valid(s,k,h,e):
        return 1<=s<=n and 0<=k<s and 0<=h<s and 0<=e<n and h+e<n
    @lru_cache(None)
    def C(s,k,h,e,p):
        # Rooted graph with root clique, one (p=1) or zero (p=0) parent bridge.
        if not valid(s,k,h,e): return None
        out=A(s,k,h,e,p)
        for m in range(3,s+1):
            c=m-1
            for M in range(h):
                for R in range(h+1):
                    if max(R,1+M)!=h:continue
                    er=max(e,1+M)
                    common=1+max(e,R,M)
                    for sr in range(R+1,s-c+1):
                        for kr in range(min(k,sr-1)+1):
                            root=A(sr,kr,R,er,c+p)
                            if root is None:continue
                            S,K=s-sr,k-kr
                            out=best(out,plus(root,F(1,S,K,c,M,common,2,c)))
                            # Exactly one tallest mate, second highest L<M.
                            for L in range(M):
                                et=1+max(e,R,L)
                                for st in range(M+1,S-c+2):
                                    for kt in range(min(K,st-1)+1):
                                        top=A(st,kt,M,et,c)
                                        if top is None:continue
                                        other=F(1,S-st,K-kt,c-1,L,common,1,c)
                                        out=best(out,plus(root,top,other))
        return out
    @lru_cache(None)
    def A(s,k,h,e,b):
        # Anchor vertex plus child bridge subgraphs. b is external degree.
        if not valid(s,k,h,e) or not 0<=b<n: return None
        if s==1:
            if k!=0 or h!=0 or b<1 or e<1:return None
            v=cost(b,e);return v,v
        if k<1 or h<1:return None
        out=None
        def add(d,sub):
            nonlocal out
            if sub is None or d>=n:return
            v=cost(d,max(h,e));out=best(out,plus((v,v),sub))
        add(b+1,C(s-1,k-1,h-1,e+1,1))
        common=1+max(e,h)
        for t in range(2,min(k,s-1,n-b-1)+1):
            add(b+t,F(0,s-1,k-t,t,h-1,common,2,1))
            for L in range(h-1):
                et=1+max(e,L+1)
                for st in range(h,s-t+1):
                    for kt in range(min(k-t,st-1)+1):
                        top=C(st,kt,h-1,et,1)
                        if top is None:continue
                        other=F(0,s-1-st,k-t-kt,t-1,L,common,1,1)
                        add(b+t,plus(top,other))
        return out
    @lru_cache(None)
    def F(kind,S,K,t,H,e,z,b):
        # Ordered sequence with total size/bridge count, capped height H,
        # at least z of height H.  kind 0 uses C, kind 1 uses A.
        if t==0:return (0,0) if S==K==z==0 else None
        if S<t or K<0 or K>S-t or z>t or H<0 or e>=n:return None
        out=None
        for h in range(min(H,n-e-1,S-t)+1):
            nz=max(0,z-(h==H))
            for s in range(h+1,S-t+2):
                for k in range(min(K,s-1)+1):
                    v=C(s,k,h,e,1) if kind==0 else A(s,k,h,e,b)
                    if v is None:continue
                    out=best(out,plus(v,F(kind,S-s,K-k,t-1,H,e,nz,b)))
        return out
    ans={}
    for k in range(n):
        val=None
        for h in range(1,n):val=best(val,C(n,k,h,0,0))
        if val is not None:ans[k]=val
    return ans

if __name__=='__main__':
    import networkx as nx
    from time import perf_counter
    ref={}
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G):continue
        k=len(list(nx.bridges(G)))
        ecc=nx.eccentricity(G); deg=dict(G.degree())
        for a,b in [(-1,1),(-2,3),(-4,1),(1,-1),(2,-2),(.5,-1),(.1,-.01)]:
            num=Fraction if isinstance(a,int) and isinstance(b,int) else float
            v=sum(num(deg[x])**a*num(ecc[x])**b for x in G)
            key=n,k,a,b
            if key not in ref:ref[key]=v
            elif a<0:ref[key]=min(ref[key],v)
            else:ref[key]=max(ref[key],v)
    cnt=0;t0=perf_counter()
    for n in range(2,8):
        for a,b in [(-1,1),(-2,3),(-4,1),(1,-1),(2,-2),(.5,-1),(.1,-.01)]:
            num=Fraction if isinstance(a,int) and isinstance(b,int) else float
            ans=bridge_extrema(n,lambda d,e:num(d)**a*num(e)**b)
            assert set(ans)=={k for (nn,k,aa,bb) in ref if (nn,aa,bb)==(n,a,b)},(n,a,b,ans)
            for k,(lo,hi) in ans.items():
                v=lo if a<0 else hi;exp=ref[n,k,a,b]
                assert (v==exp if num==Fraction else abs(v-exp)<1e-10),(n,k,a,b,v,exp)
                cnt+=1
        print(n,cnt,'PASS',round(perf_counter()-t0,3),flush=True)
