"""Exhaustive signed simple graph diagnostic for parity-refined even flows."""
from itertools import combinations
from math import comb


def run(n):
    edges=list(combinations(range(n),2)); m=len(edges); size=3**m
    powers=[3**i for i in range(m)]
    cs=bytearray(size); us=bytearray(size); ms=bytearray(size)
    # State 0 absent, 1 positive, 2 negative. DSU with sign potentials.
    for mask in range(size):
        parent=list(range(n)); sign=[1]*n; bad=[False]*n
        def find(v):
            if parent[v]==v: return v,1
            u,s=find(parent[v]); sign[v]*=s; parent[v]=u
            return u,sign[v]
        code=mask; cnt=0
        for i,j in edges:
            code,a=divmod(code,3)
            if not a: continue
            cnt+=1; s=1 if a==1 else -1
            u,su=find(i); v,sv=find(j)
            if u==v:
                if su*sv!=s: bad[u]=True
            else:
                parent[u]=v; sign[u]=s*su*sv; bad[v]|=bad[u]
        cs[mask]=sum(parent[i]==i for i in range(n))
        us[mask]=sum(parent[i]==i and bad[i] for i in range(n))
        ms[mask]=cnt
    conn=[i for i in range(size) if cs[i]==1]
    # Good/bad formula follows directly by selecting the final negative
    # chord per unbalanced component and then doing signed subset inversion.
    prev=None
    series=[]
    for k in range(2,2*(m+4),2):
        g=[0]*size; b=[0]*size
        for i in range(size):
            d=ms[i]-n+cs[i]-us[i]
            count=k**d
            if us[i]:
                b[i]=g[i]=2**(us[i]-1)*count
            else: g[i]=count
        for p in powers:
            for i in range(0,size,3*p):
                for j in range(i,i+p):
                    g[j+p]-=g[j];g[j+2*p]-=g[j]
                    b[j+p]-=b[j];b[j+2*p]-=b[j]
        if prev is not None:
            assert all(g[i]>=prev[0][i] and b[i]>=prev[1][i] for i in conn)
        prev=g,b
        series.append(([g[i] for i in conn],[b[i] for i in conn]))
        if k>=6:
            for i in conn:
                code=i; valid=True; admissible=True
                for p in powers:
                    code,a=divmod(code,3)
                    if not a: continue
                    j=i-a*p
                    if cs[j]==2 and us[j]<2: valid=False
                    if cs[j]-us[j] > 1-us[i]: admissible=False
                assert bool(g[i])==admissible,(n,i,k,g[i],admissible)
                assert bool(b[i])==bool(us[i] and valid),(n,i,k,b[i],us[i],valid)
    # Recover h* from interior lattice counts using the triangular basis,
    # evaluating at l=1..d+1. h_d is the first visible coefficient.
    for j,i in enumerate(conn):
        d=ms[i]-n+1-us[i]
        for kind in (0,1):
            h=[0]*(d+1)
            for l in range(1,d+2):
                h[d+1-l]=series[l-1][kind][j]-sum(h[a]*comb(l+a-1,d) for a in range(d+2-l,d+1))
                assert h[d+1-l]>=0,(n,i,kind,l,h)
            for l in range(1,len(series)+1):
                assert sum(h[a]*comb(l+a-1,d) for a in range(d+1))==series[l-1][kind][j],(n,i,kind,l,h)
    print(f'n={n}: {size} ternary states, {len(conn)} connected graphs, {len(series)} even moduli, parity positivity and h-star PASS',flush=True)
    return len(conn)


if __name__=='__main__':
    print('TOTAL',sum(run(n) for n in range(1,6)))
