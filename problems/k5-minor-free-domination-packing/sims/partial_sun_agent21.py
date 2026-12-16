#!/usr/bin/env python3
"""Exact local diagnostic for the partial-sun interval certificate. No LP solver."""
from itertools import combinations
from collections import Counter

def arcs(n, P):
    a = [2-((P >> i)&1) for i in range(n)]
    E = []
    for i in range(n):
        E.append((i,1,1,-1))
        c = min((i,(i+1)%n),key=lambda j:a[j])
        E.append((i,2,a[c],c))
        E.append((i,3,a[(i+1)%n],(i+1)%n))
    return E

def potential(n,E,p6):
    es = E+[(i,-1,0,-1) for i in range(n)]
    d = [0]*n
    for _ in range(n):
        changed = False
        for i,k,c,_ in es:
            j = (i+k)%n
            v = d[i]+6*c-((i+k)//n)*p6
            if v < d[j]:
                d[j] = v; changed = True
        if not changed:
            return [d[(i+1)%n]-d[i]+(p6 if i==n-1 else 0) for i in range(n)]
    return None

def optimum(n,E):
    grid = sorted({6*k//w for w in (1,2,3) for k in range(n*w+1)})
    lo,hi=0,len(grid)
    while lo+1<hi:
        m=(lo+hi)//2
        if potential(n,E,grid[m]) is not None:lo=m
        else:hi=m
    p=grid[lo];x=potential(n,E,p)
    assert sum(x)==p and all(0<=v<=6 for v in x)
    return p,x

def cells(e,n):
    return {(e[0]+k)%n for k in range(e[1])}

def tight_cycle(n,E,x):
    by=[[] for _ in range(n)]
    for e in E:
        if sum(x[j] for j in cells(e,n))==6*e[2]:by[e[0]].append(e)
    state=[0]*n;path=[];stack=[]
    def dfs(v):
        state[v]=1;stack.append(v)
        for e in by[v]:
            w=(v+e[1])%n
            if state[w]==1:return path[stack.index(w):]+[e]
            if state[w]==0:
                path.append(e);ans=dfs(w)
                if ans:return ans
                path.pop()
        stack.pop();state[v]=2
    for v in range(n):
        if not state[v]:
            c=dfs(v)
            if c:return c
    raise AssertionError('no tight forward cycle')

def exact_optima(n,P,pre):
    m=(1<<n)-1
    L=max(F.bit_count() for F,cov,tc in pre if not tc[2] and not (tc[1]&P))
    W=min(2*F.bit_count()-(F&P).bit_count()+(m^cov).bit_count() for F,cov,tc in pre)
    return W,L

def precompute(n):
    N=[(1<<i)|(1<<((i-1)%n))|(1<<((i+1)%n)) for i in range(n)]
    out=[]
    for F in range(1<<n):
        cov=0;t2=t3=0
        for i in range(n):
            if F>>i&1:cov|=N[i]
            k=(F&N[i]).bit_count()
            if k>=2:t2|=1<<i
            if k==3:t3|=1<<i
        out.append((F,cov,(0,t2,t3)))
    return out

def half_certificate(n,P,x,C):
    H=[i for i in range(n) if x[i]==3];r=len(H)
    assert r>=3 and r%2
    E=[]
    for i,h in enumerate(H):
        hh=H[(i+1)%r]
        e=[e for e in C if {h,hh}<=cells(e,n)]
        assert len(e)==1
        E.append(e[0])
    G=[(H[(i+1)%r]-H[i])%n for i in range(r)]
    assert all(g in (1,2) for g in G)
    def gap(i):return (H[i]+1)%n
    def partner(i):
        extra=[t for t in cells(E[i],n) if t not in H]
        if not extra:return None
        t=extra[0]
        q=[j for j in range(r) if j!=i and t in cells(E[j],n)]
        assert len(q)<=1
        return q[0] if q else None
    mono=[i for i in range(r) if partner(i) is None]
    assert len(mono)%2
    if any(E[i][2]==1 for i in mono):
        i=next(i for i in mono if E[i][2]==1)
        c=E[i][3];assert P>>c&1
        third=({(c-1)%n,c,(c+1)%n}-cells(E[i],n)).pop()
        assert x[third]==0
        j=next(j for j in ((i-1)%r,(i+1)%r) if G[j]==2 and gap(j)==third)
        assert E[j][2]==1
        seam=i if j==(i-1)%r else j
    else:
        i=mono[0]
        assert E[i][2]==2
        for _ in range(r):
            j=(i+1)%r
            if E[j][2]==1:seam=j;break
            k=(i+2)%r
            assert G[i]==2 and G[j]==1 and G[k]==2 and partner(j)==k
            start=gap(i);center=H[j]
            assert x[start]==6 and not (P>>center&1)
            E[j]=(start,3,2,center)
            assert partner(k) is None
            i=k
        else:raise AssertionError('no cheap edge')
    left=(seam-1)%r;right=seam
    assert cells(E[left],n)&cells(E[right],n)=={H[seam]}
    chosen=[E[(seam+1+2*j)%r] for j in range((r-1)//2)]
    used=set().union(*(cells(e,n) for e in chosen))
    assert all(x[t] or t in used for t in range(n))
    F={e[3] for e in chosen};assert len(F)==len(chosen) and -1 not in F
    actual=set().union(*({(c-1)%n,c,(c+1)%n} for c in F))
    un=set(range(n))-actual
    leaves={n+t for t in range(n) if P>>t&1 and t not in F}
    U=un|leaves
    cost=2*len(F)+len(U)
    assert cost==P.bit_count()+(sum(x)+5)//6
    def witness(e):
        if e[2]==1:return n+e[3]
        return next(t for t in cells(e,n) if x[t]==6)
    T={H[seam],witness(E[left]),witness(E[right])}
    assert len(T)==3 and T<=U
    N=[{(i-1)%n,i,(i+1)%n}|({n+i} if P>>i&1 else set()) for i in range(n)]
    assert all(len(T&row)<=2 for row in N)
    assert sum(any({i,j}<=row for row in N) for i,j in combinations(T,2))>=2

def canonical(n,P):
    return P==min(((P<<i)|(P>>(n-i)))&((1<<n)-1) for i in range(n))

def main():
    stats=Counter()
    for n in range(7,15):
        pre=precompute(n);local=Counter()
        for P in range(1<<n):
            if not canonical(n,P):continue
            E=arcs(n,P);p,x=optimum(n,E);W,L=exact_optima(n,P,pre)
            assert L==p//6 and W==(p+5)//6,(n,P,p,W,L)
            local['patterns']+=1
            if P in (0,(1<<n)-1):local['constant']+=1;continue
            if p%6:
                assert p%6==3,(n,P,p)
                C=tight_cycle(n,E,x)
                assert sum(e[1] for e in C)==2*n
                half_certificate(n,P,x,C);local['half-gap certificates']+=1
            else:local['zero-gap']+=1
        print(n,dict(local),flush=True);stats.update(local)
    print('PASS',dict(stats))

if __name__=='__main__':main()
