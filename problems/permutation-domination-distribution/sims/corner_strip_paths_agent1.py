"""Canonical single-source corner paths and exact strip counts, stdlib only."""
from itertools import permutations
from collections import Counter
from math import factorial


def bfs(p, src):
    n = len(p)
    q = [src]
    dist = {src: 0}
    for i in q:
        for j in range(n):
            if j not in dist and (i-j)*(p[i]-p[j]) < 0:
                dist[j] = dist[i]+1
                q.append(j)
    return dist


def path(p):
    n = len(p)
    inv = [0]*n
    for i,y in enumerate(p):
        inv[y] = i
    v = [0]
    x, y = 0, p[0]
    while max(x,y) != n-1:
        if len(v)%2:
            z = max(inv[:y+1])
            if z == x:
                return None
            assert z > x
            x = z
            v.append(x)
        else:
            z = max(p[:x+1])
            if z == y:
                return None
            assert z > y
            y = z
            v.append(inv[y])
    return v


def groups(l):
    # group index -> (axis, list of actual gaps); axis 0=row(x), 1=column(y).
    return [(1-t%2, [t,t+1] if t<=l-2 else [min(t,l)]) for t in range(l+2)]


def ranks(l):
    xorder = [0] + [j for i in range(1,l,2) for j in (i+1,i) if j<l]
    yorder = [j for i in range(0,l,2) for j in (i+1,i) if j<l]
    return ([xorder.index(i)+1 for i in range(l)],
            [yorder.index(i)+1 for i in range(l)])


def allowed(l, a, b):
    x,y=ranks(l)
    return all(not (b<y[i-1] and a>=x[i]) if i%2 else
               not (a<x[i-1] and b>=y[i]) for i in range(1,l))


def check_grid(l):
    gr=groups(l)
    gm=[{},{}]
    for t,(ax,gs) in enumerate(gr):
        for g in gs:
            assert g not in gm[ax]
            gm[ax][g]=t
    x,y=ranks(l)
    for a in range(1,l+1):
        for b in range(l+1):
            t,s=gm[0][a],gm[1][b]
            assert allowed(l,a,b)==(abs(t-s)==1),(l,a,b,t,s)
            if abs(t-s)==1 and max(t,s)<=l:
                j=min(t,s)
                assert (a>=x[j] and b<y[j]) or (a<x[j] and b>=y[j]),(l,a,b,j)
    return gm


def comps(n,k):
    if k==1:
        yield (n,)
    else:
        for m in range(n+1):
            for tail in comps(n-m,k-1):
                yield (m,)+tail


def strip_count(n,l):
    ans=0
    for m in comps(n-l,l):
        if m[-1]==0:
            continue
        s=(m[0],)+tuple(a+b for a,b in zip(m,m[1:]))+(m[-1],)
        num=1
        for i,z in enumerate(s):
            num*=factorial(z)*(z+1 if i<=l-2 else 1)
        den=1
        for z in m: den*=factorial(z)
        assert num%den==0
        ans+=num//den
    return ans


def hist_dp(N):
    out={(n,0):factorial(n-1) for n in range(1,N+1)}
    tab={(s,s):s+1 for s in range(N)}
    for t in range(1,N):
        nxt=Counter()
        for (s,a),val in tab.items():
            for b in range(N-s-t):
                n=s+b+t+1
                if b and n<=N:
                    out[n,t]=out.get((n,t),0)+val*factorial(a+b)
                if n<N:
                    nxt[s+b,b]+=val*factorial(a+b+1)//factorial(b)
        tab=nxt
    return out


def exhaustive(N=8):
    for l in range(2,31): check_grid(l)
    H=hist_dp(N)
    for n in range(1,N+1):
        hist=Counter()
        for p in permutations(range(n)):
            v=path(p)
            dist=bfs(p,0)
            d=min(dist.get(n-1,n),dist.get(p.index(n-1),n))
            if d==n:
                assert v is None
                continue
            assert v is not None and len(v)==d+1,(p,v,d)
            hist[d]+=1
            if d==0: continue
            l=len(v); gm=check_grid(l)
            xr,yr=ranks(l)
            assert [sum(w<=z for w in v) for z in v]==xr
            assert [sum(p[w]<=p[z] for w in v) for z in v]==yr
            m=[0]*l
            for i,y in enumerate(p):
                if i in v: continue
                a=sum(w<i for w in v); b=sum(p[w]<y for w in v)
                j,k=gm[0][a],gm[1][b]
                assert abs(j-k)==1 and max(j,k)<=l
                m[min(j,k)]+=1
            assert m[-1]>0
        for d in range(n):
            assert hist[d]==H.get((n,d),0),(n,d,hist,H)
            if d: assert hist[d]==strip_count(n,d+1)
        print(n,dict(sorted(hist.items())),flush=True)

if __name__=='__main__':
    import sys
    exhaustive(int(sys.argv[1]) if len(sys.argv)>1 else 8)
