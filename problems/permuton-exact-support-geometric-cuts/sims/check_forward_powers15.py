"""Independent exact finite diagnostics for bounded forward powers (Agent 15)."""
from itertools import product
from random import Random

def push(T, a):
    z = [0]*len(T)
    for i, v in enumerate(a): z[T[i]] += v
    return tuple(z)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def meet(a,b): return tuple(min(x,y) for x,y in zip(a,b))
def sub(a,b):
    assert all(x>=y for x,y in zip(a,b))
    return tuple(x-y for x,y in zip(a,b))
def powers(T,d):
    t=tuple(range(len(T))); res=[]
    for j in range(d):
        t=tuple(T[i] for i in t); res.append(t)
    return res

def age_ledger(T,F,p,d):
    b=[(0,)*len(T)]
    for _ in range(d): b.append(meet(F,add(p,push(T,b[-1]))))
    return b, [sub(b[i+1],b[i]) for i in range(d)]

def solve(T,mu,d):
    W=(0,)*len(T); w=mu
    for _ in range(d): W=add(W,w); w=push(T,w)
    F=W; steps=0
    while True:
        p=meet(mu,F)
        b,q=age_ledger(T,F,p,d)
        G=meet(push(T,F),b[-1])
        assert all(g<=f for g,f in zip(G,F))
        if G==F: break
        F=G; steps+=1
        assert steps<=sum(W)
    assert push(T,F)==F and b[-1]==F and q[0]==p
    assert all(all(x<=y for x,y in zip(q[i+1],push(T,q[i]))) for i in range(d-1))
    # Lift integer age masses through fibers, rather than RN splitting.
    a=[q[-1]]
    for i in range(d-2,-1,-1):
        remain=list(q[i]); lifted=[]
        for arr in a:
            need=list(arr); lift=[0]*len(T)
            for x,y in enumerate(T):
                k=min(remain[x],need[y]); remain[x]-=k; need[y]-=k; lift[x]=k
            assert not any(need)
            lifted.append(tuple(lift))
        a=[tuple(remain)]+lifted
    assert tuple(map(sum,zip(*a)))==p
    incoming=[0]*len(T)
    for j,t in enumerate(powers(T,d)):
        for x,y in enumerate(t): incoming[y]+=a[j][x]
    assert tuple(incoming)==p
    return F,p,steps

# Independent min-cost full-marginal transport on D union R.
def independent(T,mu,d,reward_edge=None):
    n=len(T); N=2*n+2; s=2*n; t=s+1; g=[[] for _ in range(N)]
    def arc(x,y,cap,cost):
        g[x].append([y,cap,cost,len(g[y])]); g[y].append([x,0,-cost,len(g[x])-1])
    total=sum(mu); pp=powers(T,d)
    for x,c in enumerate(mu):
        arc(s,x,c,0); arc(n+x,t,c,0)
        R={p[x] for p in pp}
        for y in R|{x}:
            good=(y in R) if reward_edge is None else ((x,y)==reward_edge)
            arc(x,n+y,total,int(not good))
    sent=cost=0
    while sent<total:
        dist=[10**9]*N; prev=[None]*N; dist[s]=0
        for _ in range(N-1):
            change=False
            for u,ds in enumerate(dist):
                if ds==10**9: continue
                for i,(v,c,w,r) in enumerate(g[u]):
                    if c and ds+w<dist[v]:
                        dist[v]=ds+w;prev[v]=(u,i);change=True
            if not change:break
        assert prev[t] is not None
        v=t; aug=total-sent
        while v!=s:
            u,i=prev[v];aug=min(aug,g[u][i][1]);v=u
        v=t
        while v!=s:
            u,i=prev[v];w,cap,c,rev=g[u][i];g[u][i][1]-=aug;g[v][rev][1]+=aug;v=u
        sent+=aug;cost+=aug*dist[t]
    return total-cost

def run():
    rng=Random(1520261211); count=branch=greatest=0; maxsteps=0
    for n in range(1,5):
        for T in product(range(n),repeat=n):
            for mu in product(range(3),repeat=n):
                for d in range(1,5):
                    F,p,steps=solve(T,mu,d);maxsteps=max(maxsteps,steps)
                    assert sum(p)==independent(T,mu,d),(T,mu,d,F,p)
                    count+=1
                    # Check all submarginal caps on n<=3: achievable p iff solving
                    # with cap p fills it, independently from transport.
                    if n<=3:
                        for target in product(*(range(v+1) for v in mu)):
                            Ft,pt,_=solve(T,target,d)
                            assert (pt==target)==(independent(T,target,d)==sum(target))
                            assert all(x<=y for x,y in zip(pt,p));greatest+=1
                    if n<=3 or rng.random()<0.015:
                        for j,t in enumerate(powers(T,d),1):
                            for x,y in enumerate(t):
                                expect=p[x]>0 and p[y]>0
                                # A diagonal counted as a branch is checked as an R edge.
                                assert (independent(T,mu,d,(x,y))>0)==expect,(T,mu,d,F,p,x,y)
                                branch+=1
    for _ in range(1000):
        n=rng.randrange(1,14);T=tuple(rng.randrange(n) for _ in range(n));mu=tuple(rng.randrange(12) for _ in range(n));d=rng.randrange(1,10)
        F,p,steps=solve(T,mu,d);maxsteps=max(maxsteps,steps)
        assert sum(p)==independent(T,mu,d);count+=1
        for t in powers(T,d):
            x=rng.randrange(n);y=t[x]
            assert (independent(T,mu,d,(x,y))>0)==(p[x]>0 and p[y]>0);branch+=1
    # Explicit transient influx shows invariant window meet alone fails.
    T=(1,1);mu=(3,0);d=2
    assert solve(T,mu,d)[:2]==((0,0),(0,0))
    print('PASS exact flow instances',count,'submarginal comparisons',greatest,
          'branch positivity comparisons',branch,'max outer deletions',maxsteps)
if __name__=='__main__':run()
