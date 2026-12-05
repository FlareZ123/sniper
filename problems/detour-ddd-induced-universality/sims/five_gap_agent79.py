#!/usr/bin/env python3
"""Exact finite tables and weighted-gap diagnostics for Agent79's five-gap host.

All arithmetic is integer. The all-order proof uses only the fixed local
tables; small-host diagnostics are supplementary. No external dependencies.
"""
from functools import lru_cache
from itertools import combinations, product
import random

K = 10
Q, A, B = 10, 11, 12
Z = tuple(range(11))
FA = (0,1,2,3,2,1,5,4,3,2,2)
FB = (4,5,3,4,4,4,3,2,1,0,4)
PLUS = (1,1,0,0,2,1,3,2,1,0,0)
MINUS0 = (0,1,1,2,0,0,1,1,2,3,0)
MINUS1 = (0,1,1,2,0,0,1,1,2,2,0)
MINUSB = (0,1,1,2,0,0,1,1,2,1,0)
E = (0,1,1,1,0,0,1,1,2,1,0)
FL = (1,1,0,0,1,1,2,2,1,0,0)
FR = (0,1,1,1,0,0,1,1,2,1,0)
M = (
(-1,0,1,2,0,0,1,1,2,1,0),
(0,-1,0,1,1,1,2,2,2,1,1),
(1,0,-1,0,2,1,3,0,1,0,0),
(2,1,0,-1,1,1,3,1,1,0,0),
(0,1,2,1,-1,0,1,1,2,2,0),
(0,1,1,1,0,-1,0,1,2,1,0),
(1,2,3,3,1,0,-1,0,1,2,1),
(1,2,0,1,1,1,0,-1,0,1,1),
(2,2,1,1,2,2,1,0,-1,0,1),
(1,1,0,0,2,1,2,1,0,-1,0),
(0,1,0,0,0,0,1,1,1,0,-1),
)

def require(cond, label):
    if not cond:
        raise AssertionError(label)

def adjacency(n, edges):
    adj = [dict() for _ in range(n)]
    for x,y,b in edges:
        adj[x][y] = adj[y][x] = max(b,adj[x].get(y,-1))
    return adj

def path_dp(adj, forbid=None):
    @lru_cache(None)
    def dp(mask,v,t):
        if v == t:
            return 1
        return max((1+b+dp(mask|1<<w,w,t)
                    for w,b in adj[v].items()
                    if w != forbid and not mask>>w&1),default=-100000)
    return dp

def gap_edges(g):
    L,R = g,g+1
    if g == 5:
        return [(i,(i+1)%5) for i in range(5)]+[(L,1),(L,4),(R,0)]
    if g%2 == 0:
        k=g//2
        return [(a,b) for a in list(range(k))+[L]
                for b in list(range(k,g))+[R] if (a,b)!=(L,R)]
    require(g>=7,'odd gap size')
    return [(i,(i+1)%g) for i in range(g)]+[
        (L if i%2==0 else R,i) for i in range(g-2)]

def check_weak():
    g=5; L,R=5,6
    wantL=(0,1,0,0,1); wantR=(4,0,1,1,0)
    for edge in (False,True):
        es=gap_edges(g)+([(L,R)] if edge else [])
        adj=adjacency(7,[(a,b,0) for a,b in es])
        da,db=path_dp(adj,R),path_dp(adj,L)
        require(tuple(6-da(1<<w,w,L) for w in range(g))==wantL,'weak L')
        require(tuple(6-db(1<<w,w,R) for w in range(g))==wantR,'weak R')
        full=path_dp(adj)
        require(full(1<<L,L,R)==7,'G1')
        for w in range(g):
            good=L if wantL[w]==0 else R
            require(full(1<<w,w,good)<7,('G3',edge,w))
    print('PASS weak C5 gap: both terminal-edge choices, G1, ten local costs and G3')

def special_edges(n):
    return [(i,i+1) for i in range(K-1)]+[(A,0),(B,K-1),
        (Q,3),(Q,4),(1,6)]+[(Q,v) for v in range(A,n)]

def deficits(n,t,starts,mandatory=(),optional=(),forbid=None):
    adj=adjacency(n,[(a,b,0) for a,b in special_edges(n)+list(optional)]
                  +[(a,b,100) for a,b in mandatory])
    dp=path_dp(adj,forbid)
    ans=tuple(n-int(forbid is not None)+100*len(mandatory)-dp(1<<w,w,t)
              for w in starts)
    require(all(0<=x<100 for x in ans),('mandatory feasibility',ans))
    return ans

def check_special():
    require(deficits(13,B,Z,forbid=A)==FA,'FA')
    require(deficits(13,A,Z,forbid=B)==FB,'FB')
    require(max(FA+FB)<=5,'endpoint threshold')
    require(all(a!=b and 5+e>max(a,b) for a,b,e in zip(FA,FB,E)),
            'special row injection')
    plus,minus=[],[]
    for O in (A,B):
        T=B if O==A else A
        for single,ab,xt in product((False,True),repeat=3):
            if single and xt:
                continue
            n,t,x=(14,13,O) if single else (15,14,13)
            mand=[(T,t)] if single else [(O,x),(T,t)]
            opt=([(A,B)] if ab else [])+([(x,T)] if xt else [])
            got=deficits(n,t,Z,mand,opt)
            want=PLUS if O==A else (MINUSB if single else MINUS1 if ab or xt else MINUS0)
            require(got==want,('selected cut',O,single,ab,xt,got))
            (plus if O==A else minus).append(got)
    for p,m in product(plus,minus):
        require(tuple(min(x,y+1) for x,y in zip(m,p))==E,'offset')
    L,R=13,14
    mand=[(B,L),(A,R)]
    options=[(A,B),(A,L),(B,R),(L,R)]
    for mask in range(16):
        opt=[e for i,e in enumerate(options) if mask>>i&1]
        dl,dr=(deficits(15,t,Z,mand,opt) for t in (L,R))
        require(tuple(min(x,y+1) for x,y in zip(dl,dr))==FL,('FL',mask))
        require(tuple(min(x+1,y) for x,y in zip(dl,dr))==FR,('FR',mask))
    require(max(FL+FR)<=2,'cross threshold')
    for t in Z:
        got=deficits(13,t,[w for w in Z if w!=t],[(A,B)])
        require(got==tuple(M[w][t] for w in Z if w!=t),('pair',t))
    require(max(map(max,M))<5,'pair threshold')
    def val(w,t):
        if t==A:return FA[w]
        if t==B:return FB[w]
        if t==L:return FL[w]
        if t==R:return FR[w]
        return M[w][t]
    included={A,B,L,R}
    seq=[(0,A,R),(1,A,L),(5,A,L),(7,B,L),(8,B,L),(9,B,L),
         (10,L,R),(2,0,5),(3,1,5),(4,0,5),(6,0,8)]
    for w,x,y in seq:
        require(w not in included and x!=y and x in included and y in included
                and val(w,x)==val(w,y),('forcing',w,x,y))
        included.add(w)
    require(set(Z)<=included,'closure')
    print('PASS 22 endpoint, 132 cut, 36 offset combinations, 352 cross, 110 pair entries and 11 forcing ties')

def gap_options(g,terminal_edge):
    """For each internal start, exact max internal count for each exit state."""
    L,R=g,g+1
    es=gap_edges(g)+([(L,R)] if terminal_edge else [])
    adj=adjacency(g+2,[(a,b,0) for a,b in es])
    out=[]
    for w in range(g):
        best={}
        @lru_cache(None)
        def dfs(mask,v):
            if v in (L,R):
                key=(v==R,bool(mask>>(L if v==R else R)&1))
                best[key]=max(best.get(key,0),(mask&((1<<g)-1)).bit_count())
            for y in adj[v]:
                if not mask>>y&1:
                    dfs(mask|1<<y,y)
        dfs(1<<w,w)
        out.append(best)
    return out

def check_host(m,H):
    """Contract nonstarting gaps to exact weighted traversal edges."""
    n=A+m; S=list(range(A,n)); gs=list(range(5,m+4)); N=n+sum(gs)
    require(N==(m*m+9*m+14)//2,'order')
    gaps=[(S[i],S[(i+1)%m]) for i in range(1,m)]
    base=[(x,y,0) for x,y in special_edges(n)]+[(S[x],S[y],0) for x,y in H]
    def global_dp(skip=-1):
        adj=adjacency(n,base+[(x,y,g) for j,((x,y),g) in enumerate(zip(gaps,gs))
                              if j!=skip])
        return path_dp(adj)
    dp=global_dp()
    rows=0
    for w in Z:
        got=tuple(N-dp(1<<w,w,t) for t in S)
        want=(FA[w],FB[w],*(t+3+E[w] for t in range(2,m)))
        require(got==want and len(set(got))==m,('special',m,H,w,got,want))
        rows+=1
    for j,((l,r),g) in enumerate(zip(gaps,gs)):
        i=j+1
        dp=global_dp(j)
        opts=gap_options(g,tuple(sorted((i,(i+1)%m))) in H)
        for w,oo in enumerate(opts):
            goodL=int(oo.get((False,False),-1)==g)
            bad=g-oo[(bool(goodL),False)]
            got=[]
            for t in S:
                mx=-100000
                for (right,both),count in oo.items():
                    v=r if right else l
                    u=l if right else r
                    if both and u==t:
                        continue
                    mx=max(mx,count+int(both)+dp((1<<v)|((1<<u) if both else 0),v,t))
                got.append(N-mx)
            want=[]
            for t in range(m):
                if t==i: val=bad if goodL else 0
                elif t==(i+1)%m: val=0 if goodL else bad
                elif t==0: val=3-goodL
                elif t==1: val=4+goodL
                else: val=t+3+goodL
                want.append(val)
            require(got==want and len(set(got))==m,('ordinary',m,H,i,w,got,want))
            rows+=1
    return rows

def diagnostic():
    rng=random.Random(79)
    count=rows=0
    for m in (3,4,5,6):
        ee=list(combinations(range(m),2))
        masks=range(1<<len(ee)) if m<=4 else [0,(1<<len(ee))-1]+[
            rng.randrange(1<<len(ee)) for _ in range(8)]
        for mask in masks:
            H={e for i,e in enumerate(ee) if mask>>i&1}
            rows+=check_host(m,H)
            count+=1
    print('PASS',count,'hosts,',rows,'outside rows, exact contracted path DP')

if __name__=='__main__':
    check_weak()
    check_special()
    diagnostic()
