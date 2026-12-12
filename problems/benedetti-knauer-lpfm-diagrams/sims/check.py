"""Exact small-ground-set diagnostic of cyclic-interval formula and recognition.
Enumerate all full quotient chains via actual rank functions, coarsen them,
then independently enumerate every admissible flag word at the selected ranks.
No reliance on greedy pairing or Bruhat interval theory in generating chains.
"""
from itertools import permutations, product
from functools import lru_cache


def solve(n):
    E=(1<<n)-1
    ps=list(permutations(range(n)))
    full=[tuple(sum(1<<i for i,c in enumerate(p) if c<j) for j in range(n+1)) for p in ps]
    byrank=[[S for S in range(E+1) if S.bit_count()==j] for j in range(n+1)]
    @lru_cache(None)
    def gale(U,L):
        return all((U&((1<<t)-1)).bit_count()>=(L&((1<<t)-1)).bit_count() for t in range(n+1))
    @lru_cache(None)
    def rank(U,L):
        b=[B for B in byrank[U.bit_count()] if gale(U,B) and gale(B,L)]
        assert b
        return tuple(max((B&S).bit_count() for B in b) for S in range(E+1))
    @lru_cache(None)
    def quotient(K,H):
        a,b=rank(*K),rank(*H)
        d=[y-x for x,y in zip(a,b)]
        return all(d[S]<=d[S|1<<i] for S in range(E+1) for i in range(n) if not S>>i&1)
    def greedy(K,H):
        u,l=H; up,lp=K
        if (up&~u) or (lp&~l):return False
        us=[i for i in range(n) if u>>i&1]; ls=[i for i in range(n) if l>>i&1]
        a=[(i,x) for i,x in enumerate(ls) if not lp>>x&1]
        b=[(j,y) for j,y in enumerate(us) if not up>>y&1]
        return len(a)==len(b) and all(i<=j and y-x<=j-i for (i,x),(j,y) in zip(a,b))
    fullchains=[];partial=set()
    for U in full:
        for L in full:
            if not all(gale(u,l) for u,l in zip(U,L)):continue
            ks=tuple(zip(U,L))
            good=all(quotient(K,H) for K,H in zip(ks,ks[1:]))
            assert good==all(greedy(K,H) for K,H in zip(ks,ks[1:]))
            if not good:continue
            fullchains.append(ks)
            for T in range(1<<(n-1)):
                js=[0]+[j for j in range(1,n) if T>>(j-1)&1]+[n]
                partial.add(tuple(ks[j] for j in js))
    pts=0; layers=0; boundschecked=0; holes=0
    for ks in partial:
        rs=[u.bit_count() for u,l in ks]
        ds=tuple(b-a for a,b in zip(rs,rs[1:])); k=len(ds)
        R=[rank(*K) for K in ks]
        assert all(quotient(K,H) and greedy(K,H) for K,H in zip(ks,ks[1:]))
        D=[set() for _ in range(n+1)]
        for p,F in zip(ps,full):
            if not all(gale(u,F[j]) and gale(F[j],l) for (u,l),j in zip(ks,rs)):continue
            col=[next(j for j in range(k) if c<rs[j+1]) for c in p]
            v=[0]*k;D[0].add(tuple(v))
            for t,c in enumerate(col,1):v[c]+=1;D[t].add(tuple(v))
        def gamma(a,b,S):
            T=E^S;X=T;g=n+1
            while True:
                g=min(g,R[a][X]+R[b][E^X]-rs[a])
                if X==0:break
                X=(X-1)&T
            return g
        for t in range(n+1):
            S=(1<<t)-1;B=[]
            for a in range(k):
                for b in range(a+1,k+1):
                    lo=rs[b]-rs[a]-gamma(a,b,E^S)
                    hi=gamma(a,b,S)
                    assert lo==min(sum(v[a:b]) for v in D[t])
                    assert hi==max(sum(v[a:b]) for v in D[t])
                    B.append((a,b,lo,hi));boundschecked+=2
            def good(v):return all(lo<=sum(v[a:b])<=hi for a,b,lo,hi in B)
            env={v for v in product(*(range(d+1) for d in ds)) if sum(v)==t and good(v)}
            assert env==D[t],(n,ks,t,env^D[t])
            naive={v for v in product(*(range(d+1) for d in ds)) if sum(v)==t and all(lo<=sum(v[a:b])<=hi for a,b,lo,hi in B if a==0)}
            holes+=len(naive-env)
            seen={next(iter(env))};todo=list(seen)
            while todo:
                v=todo.pop()
                for i in range(k):
                    if not v[i]:continue
                    for j in range(k):
                        if i==j or v[j]==ds[j]:continue
                        w=list(v);w[i]-=1;w[j]+=1;w=tuple(w)
                        if w in env and w not in seen:seen.add(w);todo.append(w)
            assert seen==env
            pts+=len(env);layers+=1
    print('n',n,'full',len(fullchains),'partial',len(partial),'layers',layers,'points',pts,'bounds',boundschecked,'prefix-only holes',holes,flush=True)
    return len(fullchains),len(partial),layers,pts,boundschecked,holes
if __name__=='__main__':
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 5
    sums=[0]*6
    for n in range(1,N+1):sums=[a+b for a,b in zip(sums,solve(n))]
    print('TOTAL',sums,flush=True)
