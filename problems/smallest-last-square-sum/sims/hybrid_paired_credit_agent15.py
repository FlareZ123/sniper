"""Exact finite diagnostics for the hybrid paired packing-credit theorem.
Python 3 standard library only. Proof is in the companion manuscript.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
import random

EPS=Q(103,42840); C=Q(32027,42840); ETA=Q(1,60)

@lru_cache(None)
def f(x, mode=0):
    if mode:
        return max(Q(0), Q(5,2)*x-Q(3,2), 3*x-Q(13,6),4*x-4,5*x-Q(25,4),6*x-9-ETA)
    return max([Q(0), Q(5,2)*x-Q(3,2), 3*x-Q(13,6)] +
               [j*x-Q(j*j,4) for j in range(4,max(5,int(2*x)+3))])

@lru_cache(None)
def alpha(a,b,mode=0):
    if a>=b:return Q(0)
    return sum(max(Q(0),min(b,Q(j,2))-max(a,Q(j,2)-Q(1,4)))/(2*j)
               for j in (range(5,6) if mode else range(5,max(6,int(2*b)+3))))

@lru_cache(None)
def h(a,b,mode=0):
    if a>=b:return Q(0)
    return alpha(a,b,mode)+(0 if mode else 2*EPS*(f(b)-f(a)))

def weight(r,loads,mode=0):
    t=Q(r)-Q(1,4)
    if mode:
        assert r==3
        return Q(1,10)+sum(h(x,t,1) for x in loads)
    return min(Q(2),sum(h(x,t) for x in loads),1+sum(h(x,t-1) for x in loads))

def cost(r):return Q(r*(2*r*r+1),3)
def delta(r,mode=0):return Q(3,4)*cost(r)-2*r*f(Q(r,2),mode)

def arithmetic():
    assert C==Q(3,4)-EPS
    for r in range(3,13):
        x=Q(r,2); t=Q(r)-Q(1,4); R=2*r*h(x,t); R1=2*r*h(x,t-1)
        z=weight(r,[x]*(2*r))
        print('r',r,'debit',delta(r)-EPS*cost(r),'credit',z,'R',R,'1+R1',1+R1)
        assert z>=delta(r)-EPS*cost(r)
        assert EPS*(2*r-1)+Q(1,8*(2*r-1))<=Q(1,4)
    assert EPS>=Q(3,4*(2*13*13+1))
    for d in range(5,301):
        x=Q(d,2); p=Q(d-1,2)+Q(1,2*d)
        L=d-Q(1,2)+Q(1,2*(d-1)); L0=d-Q(1,2)+Q(1,4*(d-1))
        assert (f(x)-f(p))/(x-p)==L
        assert alpha(p,x)==Q(1,8*d)
        assert (f(x)-f(p)-h(p,x))/(x-p)==L0-2*EPS*L
        assert 2*f(x)+(L0-2*EPS*L)*(d-1)>=C*(d*d+(d-1)**2)
    assert weight(3,[Q(3,2)]*6,1)==Q(1,4)
    for r in range(4,7): assert (r-3)**2+ETA>=delta(r,1)
    for d in (5,6):
        x=Q(d,2); p=Q(d-1,2)+Q(1,2*d)
        assert 2*f(x,1)+(f(x,1)-f(p,1)-h(p,x,1))/(x-p)*(d-1)>=Q(3,4)*(d*d+(d-1)**2)
    print('arithmetic PASS')

def diagnostics(adj):
    n=len(adj); N=(1<<n)-1
    def bits(S):
        while S:
            b=S&-S; yield b.bit_length()-1; S-=b
    @lru_cache(None)
    def edges(S):
        return sum((adj[v]&S).bit_count() for v in bits(S))//2
    @lru_cache(None)
    def components(S):
        ans=[]
        while S:
            T=S&-S; old=0
            while T!=old:
                old=T
                for v in bits(T): T|=adj[v]&S
            ans.append(T); S^=T
        return tuple(ans)
    @lru_cache(None)
    def opt(S):
        return min(((adj[v]&S).bit_count()**2+opt(S^(1<<v)) for v in bits(S)), default=0)
    @lru_cache(None)
    def greedy(S):
        if not S:return 0
        d=min((adj[v]&S).bit_count() for v in bits(S))
        return d*d+max(greedy(S^(1<<v)) for v in bits(S) if (adj[v]&S).bit_count()==d)
    @lru_cache(None)
    def loads(S):
        if not S:return ()
        m=edges(S); best=None; W=0; T=S
        while T:
            a=Q(m-edges(S^T),T.bit_count())
            if best is None or a<best: best=a; W=T
            elif a==best: W|=T
            T=(T-1)&S
        return tuple(sorted([(v,best) for v in bits(W)]+list(loads(S^W))))
    @lru_cache(None)
    def blocks(S):
        ans=[]
        for r in range(3,min(12,S.bit_count()//2)+1):
            for vs in combinations(bits(S),2*r):
                B=sum(1<<v for v in vs)
                if all((adj[v]&B).bit_count()==r for v in vs):
                    # In a triangle-free graph, Mantel equality gives K_{r,r}.
                    ans.append((B,r))
        return tuple(ans)
    @lru_cache(None)
    def psi(S,mode):
        ls=dict(loads(S)); total=sum(f(x,mode) for x in ls.values())
        total+=Q(1,2)*sum(sum((adj[v]&T).bit_count()==2 for v in bits(T))>=4 for T in components(S))
        bs=[(B,weight(r,[ls[v] for v in bits(B)],mode)) for B,r in blocks(S) if not mode or r==3]
        @lru_cache(None)
        def pack(U):
            if not U:return Q(0)
            b=U&-U; best=pack(U^b)
            for B,w in bs:
                if B&b and B&U==B:best=max(best,w+pack(U^B))
            return best
        return total+pack(S)
    def core(S):
        cost=0
        while S:
            v=next((v for v in bits(S) if (adj[v]&S).bit_count()<2),None)
            if v is None:break
            cost+=(adj[v]&S).bit_count()**2; S^=1<<v
        return S,cost
    assert C*greedy(N)<=opt(N)
    @lru_cache(None)
    def mad6(S):
        T=S
        while T:
            if 2*edges(T)>6*T.bit_count():return False
            T=(T-1)&S
        return True
    if mad6(N):assert Q(3,4)*greedy(N)<=opt(N)
    count=[0,0,0,0]
    for S in range(1,1<<n):
        if len(components(S))!=1:continue
        ds={v:(adj[v]&S).bit_count() for v in bits(S)}; d=min(ds.values())
        if d<2:continue
        for mode,c in [(0,C)]+([(1,Q(3,4))] if mad6(S) else []):
            p=psi(S,mode);assert p<=opt(S),(S,p,opt(S),adj,mode)
            rs=[r for B,r in blocks(S) if B==S]
            if rs or all(x==2 for x in ds.values()) or (d in (3,4) and all(x==d for x in ds.values()) and len(ds)<=(8 if d==3 else 12)):
                extra=delta(rs[0],1) if mode and rs and rs[0]>=4 else 0
                assert p+extra>=c*greedy(S),(S,p,extra,c*greedy(S),adj,mode)
                continue
            for v in ds:
                if ds[v]!=d:continue
                ws=[w for w in bits(adj[v]&S) if ds[w]==d] if d>=5 else []
                if ws:
                    for w in ws:
                        T=S^(1<<v)^(1<<w)
                        assert min(dict(loads(T)).values())>=Q(d-1,2)+Q(1,2*d)
                        assert p-psi(T,mode)>=c*(d*d+(d-1)**2),(S,v,w,p,psi(T,mode),adj,mode)
                        count[2+mode]+=1
                else:
                    T,l=core(S^(1<<v))
                    assert p-psi(T,mode)>=c*(d*d+l),(S,v,p,psi(T,mode),d,l,adj,mode)
                    count[mode]+=1
    return count

def graph(n,es):
    adj=[0]*n
    for u,v in es:adj[u]|=1<<v;adj[v]|=1<<u
    assert all(not(adj[u]&adj[v]) for u in range(n) for v in range(u) if adj[u]>>v&1)
    return adj

def main():
    arithmetic(); rng=random.Random(1518596); graphs=0; checked=[0]*4
    cases=[]
    for a in range(2,7):
        for b in range(a,7):cases.append(graph(a+b,[(u,v) for u in range(a) for v in range(a,a+b)]))
    for n in range(4,13):cases.append(graph(n,[(i,(i+1)%n) for i in range(n)]))
    for k in (2,3):
        n=5*k-1; es=[(4*j+i,4*j+(i+1)%4) for j in range(k) for i in range(4)]
        es += [(4*j+2,4*k+j) for j in range(k-1)]+[(4*k+j,4*(j+1)) for j in range(k-1)]
        cases.append(graph(n,es))
    for _ in range(80):
        n=rng.randrange(5,11); adj=[0]*n; es=list(combinations(range(n),2));rng.shuffle(es)
        p=rng.choice([.35,.55,.8,1.0])
        for u,v in es:
            if rng.random()<p and not(adj[u]&adj[v]):adj[u]|=1<<v;adj[v]|=1<<u
        cases.append(adj)
    for _ in range(45):
        a=rng.randrange(3,6);b=rng.randrange(3,6);p=rng.choice([.4,.65,.9]);cases.append(graph(a+b,[(u,v) for u in range(a) for v in range(a,a+b) if rng.random()<p]))
    for a,b in [(2,8),(3,7),(4,8),(5,7),(3,9),(2,9)]:cases.append(graph(a+b,[(u,v) for u in range(a) for v in range(a,a+b)]))
    for k in (1,2):cases.append(graph(12,[(i,6+j) for i in range(6) for j in range(6) if (j-i)%6 not in range(k)]))
    for adj in cases:
        for j,c in enumerate(diagnostics(tuple(adj))):checked[j]+=c
        graphs+=1
        if graphs%20==0:print("progress",graphs,checked,flush=True)
    print('graphs',graphs,'single general/mad6, pair general/mad6',checked,'PASS')
if __name__=='__main__':main()
