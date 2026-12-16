#!/usr/bin/env python3
"""Independent exact regression for the all-excess Kneser curvature formula.

No third-party dependencies. The theorem is analytical, not inferred from the
finite diagnostic. Run with python3 (do not use -O: assertions are checks).
"""
from collections import deque
from fractions import Fraction
from itertools import combinations
from math import comb
import random


def ceildiv(x, t):
    return -(-x // t)


def distance(s, m, t):
    return min(2 * ceildiv(m, t), 2 * ceildiv(s, t) + 1)


def data(k, t, s):
    m = k - s
    p, q = ceildiv(s, t), ceildiv(m, t)
    e, f = t * p - s, t * q - m
    return m, p, q, e, t - f, list(range(min(t, m) + 1))


def weight(k, t, s, i):
    return comb(k - s, i) * comb(s + t, t - i)


def direct_blocks(k, t, s):
    m, p, q, e, b, indices = data(k, t, s)
    d = distance(s, m, t)
    rad = [distance(m-i, s+i, t)-d for i in indices]
    w = [weight(k, t, s, i) for i in indices]
    mat = []
    for i in indices:
        row = []
        for j in indices:
            lo, hi = max(-s, i+j-t), min(i, j)
            assert lo <= hi
            dd = min(distance(s+u, m-u, t) for u in range(lo, hi+1))
            row.append(max(0, d+rad[i]+rad[j]-dd))
        mat.append(row)
    return w, rad, mat


def weights_and_rad(k, t, s):
    m,p,q,e,b,indices = data(k,t,s)
    delta=q-p
    w=[comb(s+t,t)]
    for i in indices[:-1]:
        num=w[-1]*(m-i)*(t-i)
        den=(i+1)*(s+i+1)
        val,rem=divmod(num,den)
        assert rem==0
        w.append(val)
    if delta < 0:
        rad = [-1 if i >= b else 1 for i in indices]
    elif delta == 0:
        rad = [-1 if i >= b else 0 if i <= e else 1 for i in indices]
    elif delta == 1:
        rad = [-1 if i <= e else 0 if i >= b else 1 for i in indices]
    else:
        rad = [-1 if i <= e else 1 for i in indices]
    return w,rad


def analytic_blocks(k, t, s):
    m, p, q, e, b, indices = data(k, t, s)
    delta = q-p
    c = t+e
    w,rad=weights_and_rad(k,t,s)
    mat = []
    for i in indices:
        row = []
        for j in indices:
            a, z = rad[i], rad[j]
            if min(a, z) < 0:
                x = 0
            elif delta < 0:
                x = 2
            elif delta == 0:
                x = 2 if a == z == 1 else 1 if a != z else int(i+j <= e)
            elif delta == 1:
                x = (1+int(i+j <= c) if a == z == 1 else
                     int(i+j <= c) if a != z else 1)
            else:
                x = 2 if i+j <= c else int(delta == 2 and min(i,j) >= b)
            row.append(x)
        mat.append(row)
    return w, rad, mat


def prefix(w):
    f = [0]
    for x in w:
        f.append(f[-1] + x)
    return f


def ferrers(w, lo, hi, c):
    """Maximum capacitated cardinality on both identical type sides, i+j<=c."""
    if lo > hi:
        return 0
    f = prefix(w[lo:hi+1])
    ell = len(f)-1
    clamp = lambda j: max(0,min(ell,j))
    # All-left cover and cut at the first unchosen left type.
    return min(f[ell], *(f[a-lo] + f[clamp(c-a-lo+1)] for a in range(lo,hi+1)))


def formula(k, t, s):
    """Returns integer matching savings and exact rational LLY curvature."""
    m,p,q,e,b,indices = data(k,t,s)
    delta = q-p
    h = indices[-1]
    w, rad = weights_and_rad(k,t,s)
    g = sum(x for x,r in zip(w,rad) if r==-1)
    plus = sum(x for x,r in zip(w,rad) if r==1)
    stars = sum(x for x,r in zip(w,rad) if r==0)
    if delta < 0:
        opt = 2*plus
    elif delta == 0:
        opt = 2*plus+ferrers(w,0,min(h,e,b-1),e)
    elif delta == 1:
        opt = stars+plus+ferrers(w,e+1,min(h,b-1),t+e)
    elif delta >= 3:
        opt = 2*ferrers(w,e+1,h,t+e)
    else:
        assert h==t
        f = prefix(w[e+1:t+1])
        ell = len(f)-1
        hh = max(0,b-e-1)
        assert 0<=hh<ell
        def cut(a):
            return max(0,ell-1-a)
        # q=2 on first a indices, q>=1 on first z>=a indices.
        # Scan z>=a suffix minima of the ordinary threshold cost.
        best = None
        suffix = None
        for a in range(ell,-1,-1):
            cc = cut(a)
            cur = f[a]+f[cc]
            suffix = cur if suffix is None else min(suffix,cur)
            term = f[a]+f[cc]+f[ell]-f[max(hh,cc)]+suffix
            best = term if best is None else min(best,term)
        opt = best
    v = comb(k+t,t)
    d = distance(s,m,t)
    assert sum(w)==v
    return opt, Fraction(2*(g-plus)+opt,v*d)


def max_savings(weights_l, weights_r, mat):
    """Independent exact max-weight capacitated matching via residual paths."""
    nl,nr=len(weights_l),len(weights_r)
    source,sink=nl+nr,nl+nr+1
    graph=[[] for _ in range(sink+1)]
    def add(a,b,cap,cost):
        graph[a].append([b,len(graph[b]),cap,cost])
        graph[b].append([a,len(graph[a])-1,0,-cost])
    for i,c in enumerate(weights_l): add(source,i,c,0)
    for j,c in enumerate(weights_r): add(nl+j,sink,c,0)
    inf=sum(weights_l)+sum(weights_r)+1
    for i in range(nl):
        for j in range(nr):
            if mat[i][j]>0: add(i,nl+j,inf,-mat[i][j])
    cost=0
    while True:
        ds=[None]*len(graph);ds[source]=0
        prev=[None]*len(graph)
        for _ in range(len(graph)-1):
            change=False
            for u,edges in enumerate(graph):
                if ds[u] is None:continue
                for idx,(v,rev,cap,c) in enumerate(edges):
                    if cap and (ds[v] is None or ds[v]>ds[u]+c):
                        ds[v]=ds[u]+c;prev[v]=(u,idx);change=True
            if not change:break
        if ds[sink] is None or ds[sink]>=0:return -cost
        v=sink;amount=inf;path=[]
        while v!=source:
            u,idx=prev[v];path.append((u,idx));amount=min(amount,graph[u][idx][2]);v=u
            assert len(path)<len(graph)
        for u,idx in path:
            v,rev,cap,c=graph[u][idx]
            graph[u][idx][2]-=amount;graph[v][rev][2]+=amount
        cost+=amount*ds[sink]


def literal(k,t,s):
    n=2*k+t
    vertices=[sum(1<<j for j in z) for z in combinations(range(n),k)]
    adj=[[j for j,b in enumerate(vertices) if not a&b] for a in vertices]
    a=vertices.index((1<<k)-1)
    b=vertices.index(((1<<s)-1) | (((1<<(k-s))-1)<<k))
    def bfs(x):
        d=[-1]*len(vertices);d[x]=0;queue=deque([x])
        while queue:
            u=queue.popleft()
            for v in adj[u]:
                if d[v]<0:d[v]=d[u]+1;queue.append(v)
        assert -1 not in d
        return d
    da,db=bfs(a),bfs(b);D=da[b];left,right=adj[a],adj[b]
    mat=[]
    for u in left:
        du=bfs(u)
        mat.append([max(0,db[u]+da[v]-D-du[v]) for v in right])
    val=max_savings([1]*len(left),[1]*len(right),mat)
    radial=sum(D-db[u] for u in left)+sum(D-da[v] for v in right)
    assert formula(k,t,s)==(val,Fraction(radial+val,len(left)*D)),(k,t,s)


def near_triple(k,s):
    t=k-1;m=k-s
    if s==0:
        C=t;start=1
        v=comb(k+t,t)
        M=2*sum(weight(k,t,s,i) for i in range(start,(C+1)//2))
        if C%2==0 and C//2>=start:M+=weight(k,t,s,C//2)
        return Fraction(3-v+M,v)
    C=m-1
    M=2*sum(weight(k,t,s,i) for i in range((C+1)//2))
    if C%2==0:M+=weight(k,t,s,C//2)
    return Fraction(2*weight(k,t,s,m)+M,2*comb(k+t,t))


def run():
    blocks=0;flows=0;near=0;small=0;pair=0
    for k in range(1,19):
        for t in range(1,2*k+3):
            for s in range(k):
                a=direct_blocks(k,t,s);b=analytic_blocks(k,t,s)
                assert a==b,(k,t,s,a,b)
                blocks+=1
                w,rad,mat=a
                opt,curv=formula(k,t,s)
                assert opt==max_savings(w,w,mat),(k,t,s,opt)
                flows+=1
                if t<=2 and 2*k+1<=2*k+t<=3*k-2:
                    assert all(r!=0 for r in rad) or all(r!=1 or mat[i][i]==2 for i,r in enumerate(rad))
                    # Layer -1,0,1 matching; actual block cardinalities checked.
                    S=[i for i,r in enumerate(rad) if r==0 and any(rad[j]==0 and mat[i][j] for j in range(len(w)))]
                    Z=[i for i,r in enumerate(rad) if r==1 and any(rad[j]==1 and mat[i][j]==2 for j in range(len(w)))]
                    H=[i for i,r in enumerate(rad) if r==1 and i not in Z and any(rad[j]==1 and j not in Z and mat[i][j]==1 for j in range(len(w)))]
                    tame=all(max_savings([w[i] for i in L],[w[i] for i in L],[[int(mat[i][j]==c) for j in L] for i in L])==sum(w[i] for i in L) for L,c in [(S,1),(Z,2),(H,1)])
                    assert tame==(t==1 or not (s%2==1 and k==2*s+1)),(k,t,s)
                    pair+=1
    for k in range(2,151):
        for s in range(k):
            assert near_triple(k,s)==formula(k,k-1,s)[1],(k,s)
            near+=1
    for k in range(1,6):
        for t in range(1,11-2*k):
            for s in range(k):
                literal(k,t,s);small+=1
    rng=random.Random(8261)
    for _ in range(250):
        k=rng.randrange(2,81);t=rng.randrange(1,2*k+1);s=rng.randrange(k)
        w,rad,mat=analytic_blocks(k,t,s)
        assert (w,rad,mat)==direct_blocks(k,t,s)
        assert formula(k,t,s)[0]==max_savings(w,w,mat)
        blocks+=1;flows+=1
    print(f'PASS {blocks} exact block matrices / {flows} exact quotient residual-flow comparisons / {near} n=3k-1 closed formulas / {small} literal BFS and matching pair orbits / {pair} independent t<=2 layer classifications')


if __name__=='__main__':run()
