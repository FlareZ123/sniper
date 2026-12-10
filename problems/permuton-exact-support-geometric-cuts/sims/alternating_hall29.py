#!/usr/bin/env python3
"""Independent exact finite regression for alternating Hall height theorem."""
from itertools import product

def distributions(total, caps):
    if not caps:
        if total == 0: yield ()
        return
    for a in range(min(total, caps[0])+1):
        for b in distributions(total-a, caps[1:]): yield (a,)+b

def plans(R, mu, nu):
    n=len(mu)
    def rec(i, rem, rows):
        if i==n:
            if not any(rem): yield tuple(rows)
            return
        cap=tuple(b if r>=0 else 0 for b,r in zip(rem,R[i]))
        for row in distributions(mu[i], cap):
            yield from rec(i+1, tuple(b-a for b,a in zip(rem,row)), rows+[row])
    yield from rec(0,nu,[])

def objective(R,F):
    return sum(a*r for row,f in zip(R,F) for r,a in zip(row,f) if r>=0)

def hall(R,mu,nu,H,K):
    best=None
    for a in product(range(H+1),repeat=len(mu)):
        b=[min((a[i]-R[i][j] for i in range(len(mu)) if R[i][j]>=0),default=H) for j in range(len(nu))]
        v=sum(x*y for x,y in zip(mu,a))-sum(x*y for x,y in zip(nu,b))
        if best is None or v<best: best=v
    return best

def graph(R,F,S=None):
    n=len(R); m=len(R[0]); adj=[[] for _ in range(n+m)]
    for i in range(n):
        for j in range(m):
            r=R[i][j]
            if r>=0: adj[i].append((n+j,r))
            if F[i][j]>0: adj[n+j].append((i,-r-(0 if S is None else S[i,j])))
    return adj

def simple_budgets(adj,n,K):
    def dfs(v,seen):
        best=0 if v<n else -10**9
        for w,r in adj[v]:
            if not (seen>>w)&1:
                best=max(best,r+dfs(w,seen|(1<<w)))
        return best
    return [max(0 if i<n else -K,dfs(i,1<<i)) for i in range(len(adj))]

def allwalk_bounded(adj,n,H):
    N=len(adj); v=[0]*n+[-10**9]*(N-n)
    for _ in range(N):
        u=[max([v[i]]+[r+v[j] for j,r in adj[i] if v[j]>-10**8]) for i in range(N)]
        if u==v: return max(v[:n])<=H
        v=u
    return False

def penalty_value(R,F,H,K):
    E=[(i,j) for i in range(len(R)) for j in range(len(R[0])) if F[i][j]>0]
    best=None
    for vals in product(range(H+K+1),repeat=len(E)):
        cost=sum(F[i][j]*p for (i,j),p in zip(E,vals))
        if best is not None and cost>=best: continue
        if allwalk_bounded(graph(R,F,dict(zip(E,vals))),len(R),H): best=cost
    return best

def main():
    cases=heights=references=penalties=0
    for n,m,mu,nu in [(2,2,(1,1),(1,1)),(2,2,(1,2),(2,1)),(2,3,(1,2),(1,1,1)),(3,2,(1,1,1),(1,2)),(3,3,(1,1,1),(1,1,1))]:
        alphabet=(-1,0,1,2) if n*m<=6 else (-1,0,1)
        K=max(alphabet); bound=K*min(n-1,m)
        for values in product(alphabet,repeat=n*m):
            R=tuple(tuple(values[i*m:(i+1)*m]) for i in range(n))
            fs=list(plans(R,mu,nu))
            if not fs: continue
            cases+=1
            C=max(objective(R,F) for F in fs)
            hs=[hall(R,mu,nu,H,K) for H in range(bound+2)]
            assert hs[-1]==C and all(x>=C for x in hs)
            assert all(x>=y for x,y in zip(hs,hs[1:]))
            assert all(x+z>=2*y for x,y,z in zip(hs,hs[1:],hs[2:]))
            assert all(x!=y or x==C for x,y in zip(hs,hs[1:]))
            saturation=hs.index(C)
            for F in fs:
                references+=1; val=objective(R,F)
                D=simple_budgets(graph(R,F),n,K)
                if val==C:
                    assert max(D[:n])==saturation
                    assert allwalk_bounded(graph(R,F),n,saturation)
                for H,h in enumerate(hs):
                    heights+=1
                    tail=sum(nu[j]*min(max(0,max(row[j] for row in R)),max(0,D[n+j]+max(0,max(row[j] for row in R))-H)) for j in range(m))
                    assert 0<=h-C<=tail, (R,F,H,h,C,D,tail)
                    if n*m<=4:
                        pv=penalty_value(R,F,H,K); penalties+=1
                        assert h==val+pv,(R,F,H,h,val,pv)
        print('shape',n,m,'masses',mu,nu,'cumulative cases',cases,flush=True)
    sharp=0
    for k in range(1,6):
        for K in range(1,4):
            R=tuple(tuple(K if i==j else 0 if i==j+1 else -1 for j in range(k)) for i in range(k+1))
            mu=(1,)*(k+1);nu=(2,)+(1,)*(k-1)
            F=list(plans(R,mu,nu));assert len(F)==1
            D=simple_budgets(graph(R,F[0]),k+1,K)
            assert max(D[:k+1])==k*K
            for H in range(k*K+2):
                a=tuple(max(0,min(H,k*K)-K*i) for i in range(k+1))
                b=[min(a[i]-R[i][j] for i in range(k+1) if R[i][j]>=0) for j in range(k)]
                expected=K+max(0,k*K-H)
                assert sum(a)-sum(x*y for x,y in zip(nu,b))==expected
                if (H+1)**(k+1)<=100000: assert hall(R,mu,nu,H,K)==expected
                sharp+=1
    print('PASS',cases,'feasible matrices;',references,'references;',heights,'height/tail checks;',penalties,'exact penalty minimizations;',sharp,'sharp chain witness checks')

if __name__=='__main__': main()
