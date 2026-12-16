"""Exact finite diagnostics for the triangle-free packing-credit theorem.
Python 3 standard library only. Proof is in the companion manuscript.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
import random

EPS=Q(1,204)
C=Q(38,51)

def f(x):
    # Only finitely many tangents can win: the largest slope is near 2*x.
    return max([Q(0), Q(5,2)*x-Q(3,2), 3*x-Q(13,6)] +
               [j*x-Q(j*j,4) for j in range(4,max(5,int(2*x)+3))])

def arithmetic():
    assert C==Q(3,4)-EPS
    for k in range(0,200): assert f(Q(k))==k*k
    for d in range(5,300): assert f(Q(d,2))==Q(d*d,4)
    for r in range(3,9):
        x=Q(r,2); t=Q(r)-Q(1,4)
        z=min(Q(1),2*EPS*(2*r)*(f(t)-f(x)))
        cost=Q(r*(2*r*r+1),3)
        assert 2*r*f(x)+z>=C*cost
        assert EPS*(2*r-1)<=Q(1,4)
    for r in range(9,300):
        assert 2*r*f(Q(r,2))>=C*Q(r*(2*r*r+1),3)
    # Enumerate arithmetic possibilities in the sharpened low-load lemma.
    actual=[]
    for d in (3,4):
        for q in range(1,d+1):
            for e in range(q):
                for w in range(q+d-1,3*(q-e)):
                    lo=(d*w-q+e+1)//2
                    # W's incident edge count is at most Mantel internal + boundary.
                    hi=min(w*w//4+e, (Q(3*d-1,6)*w).__ceil__()-1)
                    if lo<=hi: actual.append((d,q,e,w,lo,hi))
    assert actual==[(3,3,0,5,6,6),(3,3,0,7,9,9),
                    (4,4,0,7,12,12),(4,4,0,8,14,14),
                    (4,4,0,9,16,16),(4,4,0,10,18,18),
                    (4,4,0,11,20,20)]
    print('arithmetic PASS', actual)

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
        for r in range(3,min(8,S.bit_count()//2)+1):
            for vs in combinations(bits(S),2*r):
                B=sum(1<<v for v in vs)
                if all((adj[v]&B).bit_count()==r for v in vs):
                    # In a triangle-free graph, Mantel equality gives K_{r,r}.
                    ans.append((B,r))
        return tuple(ans)
    @lru_cache(None)
    def psi(S,eps):
        ls=dict(loads(S)); total=sum(f(x) for x in ls.values())
        total+=Q(1,2)*sum(sum((adj[v]&T).bit_count()==2 for v in bits(T))>=4 for T in components(S))
        bs=[(B,min(Q(1),2*eps*sum(max(Q(0),f(Q(r)-Q(1,4))-f(ls[v])) for v in bits(B)))) for B,r in blocks(S)]
        @lru_cache(None)
        def pack(i,U):
            if i==len(bs):return Q(0)
            B,w=bs[i]; best=pack(i+1,U)
            if not (B&U): best=max(best,w+pack(i+1,U|B))
            return best
        return total+pack(0,0)
    def core(S):
        cost=0
        while S:
            v=next((v for v in bits(S) if (adj[v]&S).bit_count()<2),None)
            if v is None:break
            cost+=(adj[v]&S).bit_count()**2; S^=1<<v
        return S,cost
    K,lc=core(N); assert opt(N)==opt(K)+lc and greedy(N)==greedy(K)+lc
    assert 4*opt(N)>=0
    assert C*greedy(N)<=opt(N)
    if not blocks(N):assert Q(3,4)*greedy(N)<=opt(N)
    checked=0
    # Every connected induced nonempty 2-core and every permitted first choice.
    for S in range(1,1<<n):
        if len(components(S))!=1:continue
        d=min((adj[v]&S).bit_count() for v in bits(S))
        if d<2:continue
        eps=EPS; c=C
        for eps,c in [(EPS,C)]+([] if blocks(S) else [(Q(0),Q(3,4))]):
            p=psi(S,eps); assert p<=opt(S),(S,p,opt(S),adj)
            # Terminal exceptions use the direct all-order bound.
            if (all((adj[v]&S).bit_count()==2 for v in bits(S)) or
                (d in (3,4) and all((adj[v]&S).bit_count()==d for v in bits(S)) and S.bit_count()<=(8 if d==3 else 12)) or
                any(B==S for B,r in blocks(S))):
                assert p>=c*greedy(S),(S,p,c*greedy(S),adj)
                continue
            for v in bits(S):
                if (adj[v]&S).bit_count()!=d:continue
                T,l=core(S^(1<<v))
                assert p-psi(T,eps)>=c*(d*d+l),(S,v,p,psi(T,eps),d,l,adj)
                checked+=1
    return checked

def graph(n,es):
    adj=[0]*n
    for u,v in es:adj[u]|=1<<v;adj[v]|=1<<u
    assert all(not(adj[u]&adj[v]) for u in range(n) for v in range(u) if adj[u]>>v&1)
    return adj

def main():
    arithmetic(); rng=random.Random(151859); graphs=0; checked=0
    cases=[]
    for a in range(2,7):
        for b in range(a,7):cases.append(graph(a+b,[(u,v) for u in range(a) for v in range(a,a+b)]))
    for n in range(4,13):cases.append(graph(n,[(i,(i+1)%n) for i in range(n)]))
    for k in (2,3):
        n=5*k-1; es=[(4*j+i,4*j+(i+1)%4) for j in range(k) for i in range(4)]
        es += [(4*j+2,4*k+j) for j in range(k-1)]+[(4*k+j,4*(j+1)) for j in range(k-1)]
        cases.append(graph(n,es))
    for _ in range(180):
        n=rng.randrange(5,11); adj=[0]*n; es=list(combinations(range(n),2));rng.shuffle(es)
        p=rng.choice([.35,.55,.8,1.0])
        for u,v in es:
            if rng.random()<p and not(adj[u]&adj[v]):adj[u]|=1<<v;adj[v]|=1<<u
        cases.append(adj)
    for _ in range(100):
        a=rng.randrange(3,6);b=rng.randrange(3,6);p=rng.choice([.4,.65,.9]);cases.append(graph(a+b,[(u,v) for u in range(a) for v in range(a,a+b) if rng.random()<p]))
    for adj in cases:
        checked+=diagnostics(tuple(adj));graphs+=1
    print('graphs',graphs,'connected-core legal batch comparisons',checked,'PASS')
if __name__=='__main__':main()
