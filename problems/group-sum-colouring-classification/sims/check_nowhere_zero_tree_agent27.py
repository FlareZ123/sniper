#!/usr/bin/env python3
"""Exact diagnostics for nowhere-zero sum-colouring tree detection.
Independent modular elimination on the edge-variable constraint matrix.
No external dependencies. Run: python3 check_nowhere_zero_tree.py
"""
from itertools import product
from functools import lru_cache


def canonical(n, edges):
    g=[[] for _ in range(n)]
    for u,v in edges: g[u].append(v); g[v].append(u)
    def rooted(u,p): return '('+''.join(sorted(rooted(v,u) for v in g[u] if v!=p))+')'
    return min(rooted(u,-1) for u in range(n))


def trees_upto(N):
    ts=[()]
    for n in range(1,N+1):
        yield n,ts
        new={}
        for T in ts:
            for i in range(n):
                E=T+((i,n),)
                new.setdefault(canonical(n+1,E),E)
        ts=list(new.values())


def matrix(n,E):
    # Row (u,v) = weight(u) - weight(v), exact signed coefficients.
    return [[int(u in f)-int(v in f) for f in E] for u,v in E]


def val(x,p,K):
    if not x:return K
    z=0
    while x%p==0:x//=p;z+=1
    return z


def smith_mod(B,nc,p,K):
    """Exponents of diagonal over Z/(p**K), via unit row/column operations.
    Return one exponent per input variable, including K for zero diagonals.
    """
    mod=p**K; a=[[x%mod for x in row] for row in B]; nr=len(a); out=[]
    for k in range(min(nr,nc)):
        v,i,j=min((val(a[i][j],p,K),i,j) for i in range(k,nr) for j in range(k,nc))
        if v==K:break
        a[k],a[i]=a[i],a[k]
        for row in a:row[k],row[j]=row[j],row[k]
        q=p**v; u=pow(a[k][k]//q,-1,mod)
        a[k]=[(x*u)%mod for x in a[k]]
        assert a[k][k]==q
        for i in range(k+1,nr):
            assert a[i][k]%q==0
            b=a[i][k]//q
            if b:a[i]=[(x-b*y)%mod for x,y in zip(a[i],a[k])]
        # Column operations clear pivot row, leaving the trailing block unchanged.
        assert all(a[k][j]%q==0 for j in range(k+1,nc))
        out.append(v)
    return out+[K]*(nc-len(out))


def cell_size(b,D=None):
    x=1 if D is None else (b+D-4)//(D-2)
    return b+2*x


def cost(p,k,D=None):
    if p>=3 or D==3:return (cell_size(p,D)+1)*k-1
    if D==4:return 9*(k//2)+5*(k%2)-1
    if D is not None and 5<=D<=8:return 7*(k//2)+5*(k%2)-1
    if k==1:return 4
    return (7*k//2)-1 if k%2==0 else (7*k-1)//2


def parts(p,k,D=None):
    if p>=3 or D==3 or k==1:return [1]*k
    if D is not None and D<=8:return [2]*(k//2)+[1]*(k%2)
    return [2]*(k//2) if k%2==0 else [3]+[2]*((k-3)//2)


def witness(p,k,D=None):
    E=[];stars=[];n=0
    for w in parts(p,k,D):
        b=p**w; x=(cell_size(b,D)-b)//2
        centers=list(range(n,n+x));n+=x
        deg=[0]*x
        for i in range(x-1):
            E.extend(((centers[i],n),(n,centers[i+1])));n+=1
            deg[i]+=1;deg[i+1]+=1
        # All minority degrees >=3, sum = 2x+b-1.
        targets=[3]*x;extra=b-1-x
        for i in range(x):
            t=extra if D is None else min(extra,D-3)
            targets[i]+=t;extra-=t
        assert extra==0
        L=[]
        for i in range(x):
            for _ in range(targets[i]-deg[i]):
                E.append((centers[i],n));L.append(n);n+=1
        assert len(L)>=2
        stars.append(L)
    connectors=[]
    for L,R in zip(stars,stars[1:]):
        connectors.append((len(E),len(E)+1))
        E.extend(((L[-1],n),(n,R[0])));n+=1
    assert n==cost(p,k,D)
    if D is not None:assert max(sum(v in e for e in E) for v in range(n))<=D
    return n,tuple(E),connectors


def difference(n,E,p,k):
    # H=C_(p^k)^2, K=C_(p^(k-1)) x C_(p^(k+1)).
    e=len(E);D=matrix(n,E); total=0; relevant=0
    masks=[[i for i in range(e) if m>>i&1] for m in range(1<<e)]
    for A in masks:
        for F in masks:
            B=[[D[i][j] for j in A] for i in F]
            vs=smith_mod(B,len(A),p,k+1)
            if k not in vs:continue
            h_exp=2*sum(min(v,k) for v in vs)
            l_exp=sum(min(v,k-1)+min(v,k+1) for v in vs)
            assert h_exp>l_exp
            delta=p**h_exp-p**l_exp
            sign=(-1)**(e-len(A)+len(F));total+=sign*delta;relevant+=1
            if n==cost(p,k):
                assert sign==(-1)**e and len(A)==len(F)
                assert vs.count(k)==1 and all(v in (0,k) for v in vs)
    return total,relevant


def direct_count(n,E,moduli):
    h=1
    for m in moduli:h*=m
    H=list(product(*(range(m) for m in moduli)));zero=(0,)*len(moduli)
    g=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E):g[u].append(i);g[v].append(i)
    ans=0
    for a in product(H[1:],repeat=len(E)):
        s=[tuple(sum(a[i][j] for i in es)%m for j,m in enumerate(moduli)) for es in g]
        ans+=all(s[u]!=s[v] for u,v in E)
    return ans


def main():
    # Validate composition minimum independently by shortest-path recurrence.
    costs=0
    for D in (None,3,4,5,6,7,8,9,10,20,100):
        for p in (2,3,5,7,11,101):
            dp=[0]
            for k in range(1,31):
                dp.append(min(dp[k-w]+cell_size(p**w,D)+1 for w in range(1,k+1)))
                assert dp[k]-1==cost(p,k,D);costs+=1
    tested=0;captests=0
    # Every unlabeled tree <=7, and all chosen prime-power pairs.
    for n,ts in trees_upto(7):
        for E in ts:
            degree=max(sum(v in e for e in E) for v in range(n))
            for p,k in ((2,1),(2,2),(2,3),(3,1),(3,2),(5,1)):
                d,r=difference(n,E,p,k);tested+=1
                if n<cost(p,k):assert d==r==0,(n,E,p,k,d,r)
                if n==cost(p,k):assert d==(-1)**(n-1)*r*(p**(2*k)-p**(2*k-1))
                for D in range(max(3,degree),8):
                    if n<cost(p,k,D):assert d==r==0
                    if n==cost(p,k,D):assert d==(-1)**(n-1)*r*(p**(2*k)-p**(2*k-1))
                    captests+=1
                if (p,k)==(2,1) and n>=3:
                    assert d==direct_count(n,E,(2,2))-direct_count(n,E,(1,4))
                if (p,k)==(3,1) and 3<=n<=5:
                    assert d==direct_count(n,E,(3,3))-direct_count(n,E,(1,9))
    # For larger sharp witnesses, use direct edge-matrix modular elimination
    # on the only possible equality patterns (omit one edge per connector).
    # The proof, not this limited diagnostic, establishes exhaustive scope.
    checks=0
    for D in (None,3,4,5,8,9,12):
        for p in (2,3,5,7):
            for k in range(1,8):
                n,E,C=witness(p,k,D);Dmat=matrix(n,E);e=len(E)
                if n>100:continue
                for b in (0,1) if C else (0,):
                    A=[i for i in range(e) if i not in {x[b] for x in C}]
                    F=[i for i in range(e) if i not in {x[1-b] for x in C}]
                    B=[[Dmat[i][j] for j in A] for i in F]
                    vs=smith_mod(B,len(A),p,k+1)
                    assert vs.count(k)==1 and all(v in (0,k) for v in vs),(p,k,vs)
                    checks+=1
    print(f'PASS: {costs} cost values; {tested} all-tree/group-pair checks through n=7, {captests} degree-cap checks; {checks} sharp-witness edge-matrix checks; direct small-group counts agree.')

if __name__=='__main__':main()
