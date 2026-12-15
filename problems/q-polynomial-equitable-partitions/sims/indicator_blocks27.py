"""Exact diagnostics for local indicator designs and first-block triple partitions.

Enumerates labeled regular graphs of orders 2..6 and normalized perfect-matching
or complementary-matching triple spreads of orders 6,9,12. Also tests explicit
K_{m,m}, K_{m,m,m}, rook graph, and KG(6,2) examples. All filtration and moment
checks are rational; finite diagnostics are not the universal proof.
"""
from fractions import Fraction as F
from itertools import combinations, permutations, product


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def orth(v,basis):
    v=list(map(F,v))
    for u in basis:
        c=dot(v,u)/dot(u,u)
        if c: v=[a-c*b for a,b in zip(v,u)]
    return v


def independent(vs):
    B=[]
    for v in vs:
        u=orth(v,B)
        if any(u): B.append(u)
    return B


def nullspace(M,n):
    M=[list(map(F,row)) for row in M]; piv=[]; h=0
    for j in range(n):
        i=next((i for i in range(h,len(M)) if M[i][j]),None)
        if i is None: continue
        M[h],M[i]=M[i],M[h]
        a=M[h][j]; M[h]=[x/a for x in M[h]]
        for i in range(len(M)):
            if i==h or not M[i][j]: continue
            a=M[i][j]; M[i]=[x-a*y for x,y in zip(M[i],M[h])]
        piv.append(j); h+=1
    B=[]
    for j in range(n):
        if j in piv: continue
        v=[F(0)]*n; v[j]=1
        for i,k in enumerate(piv): v[k]=-M[i][j]
        B.append(v)
    return B


def connected(R):
    seen={0}; todo=[0]
    while todo:
        for v in R[todo.pop()]-seen: seen.add(v); todo.append(v)
    return len(seen)==len(R)


def full_q(R,theta):
    n=len(R); k=len(R[0]); one=[F(1)]*n
    if theta==k: return None
    V=nullspace([[int(j in R[i])-(theta if i==j else 0) for j in range(n)] for i in range(n)],n)
    if not V: return None
    B=[one]+independent(V); F1=B[:]; eig=[F(k),F(theta)]
    while len(B)<n:
        old=B[:]; grade=[]
        for f in old:
            for v in V:
                u=orth([x*y for x,y in zip(f,v)],B)
                if any(u): B.append(u); grade.append(u)
        if not grade: return None
        t=None
        for u in grade:
            Au=[sum(u[j] for j in R[i]) for i in range(n)]
            i=next(i for i in range(n) if u[i]); q=Au[i]/u[i]
            if any(Au[j]!=q*u[j] for j in range(n)) or (t is not None and q!=t): return None
            t=q
        if t in eig: return None
        eig.append(t)
    return F1,eig


def kpart(R):
    n=len(R); groups={frozenset(set(range(n))-r) for r in R}
    return all(set(S)==set(range(n))-R[u] for S in groups for u in S)


def indicators(R):
    n=len(R); k=len(R[0]); D={}
    for s in range(2,n):
        for tup in combinations(range(n),s):
            S=set(tup); a={len(R[u]&S) for u in S}; b={len(R[u]&S) for u in set(range(n))-S}
            if len(a)==len(b)==1:
                a=next(iter(a)); b=next(iter(b)); t=a-b
                if t!=k: D.setdefault(t,[]).append((tup,a,b))
    return D


def local_check(R,S,a,b,F1,eig):
    n=len(R); s=len(S); k=len(R[0]); c=k-a
    assert 0<b<s and eig[1]==a-b
    if s==2:
        assert a==1 and eig[2]==-k and n==2*k and kpart(R)
    if a not in (0,s-1): return
    # C^T C has constant diagonal c and off-diagonal counts of common
    # outside neighbors. Test the equivalence with local affine independence.
    O=set(range(n))-set(S)
    pair={len(R[u]&R[v]&O) for u,v in combinations(S,2)}
    local_rank=len(independent([[v[i] for i in S] for v in F1]))
    assert (len(pair)==1)==(local_rank==s)
    if len(pair)==1:
        eta=F(c*(s-b),s-1); rho=F(-1 if a else 0)
        assert (eig[1]-rho)*(eig[2]-rho)==-eta
        assert next(iter(pair))==F(c*(b-1),s-1)


def regular_graphs(n,k):
    R=[set() for _ in range(n)]; deg=[k]*n
    def go(u):
        if u==n:
            yield [set(r) for r in R]; return
        avail=[v for v in range(u+1,n) if deg[v]>0]
        d=deg[u]
        if d<0 or d>len(avail): return
        for vs in combinations(avail,d):
            deg[u]=0
            for v in vs: deg[v]-=1; R[u].add(v); R[v].add(u)
            if all(0<=deg[v]<=n-u-2 for v in range(u+1,n)):
                yield from go(u+1)
            for v in vs: deg[v]+=1; R[u].remove(v); R[v].remove(u)
            deg[u]=d
    yield from go(0)


def triple_candidates(m):
    ps=list(permutations(range(3))); pairs=list(combinations(range(1,m),2))
    for a,b in product([0,2],[1,2]):
        for choices in product(ps,repeat=len(pairs)):
            R=[set() for _ in range(3*m)]
            def edge(u,v): R[u].add(v); R[v].add(u)
            if a:
                for i in range(m):
                    for u,v in combinations(range(3*i,3*i+3),2): edge(u,v)
            match={(0,j):(0,1,2) for j in range(1,m)}; match.update(zip(pairs,choices))
            for (i,j),p in match.items():
                for u,v in product(range(3),repeat=2):
                    if (v==p[u])==(b==1): edge(3*i+u,3*j+v)
            if connected(R): yield R,a,b


def triple_check(R,a,b,m):
    out=full_q(R,a-b)
    if out is None: return False
    F1,eig=out; assert len(eig)==3
    for i in range(m): local_check(R,tuple(range(3*i,3*i+3)),a,b,F1,eig)
    if b==1:
        assert a==2 and m in (3,5,9)
        assert eig==[m+1,1,F(-(m+1),2)]
    elif a==2:
        assert kpart(R) # complement has independent layers and is disjoint cliques
        assert eig==[2*m,0,-m]
    else:
        assert m in (3,5,9)
        assert eig==[2*m-2,-2,F(m-1,2)]
    return True


def main():
    graphs=starts=accepted=blocks=pairs=0
    for n in range(2,7):
        for k in range(1,n-1):
            if n*k%2: continue
            for R in regular_graphs(n,k):
                if not connected(R): continue
                graphs+=1
                for theta,ss in indicators(R).items():
                    starts+=1; q=full_q(R,theta)
                    if q is None: continue
                    accepted+=1; F1,eig=q
                    for S,a,b in ss:
                        local_check(R,S,a,b,F1,eig); blocks+=1; pairs+=len(S)==2
    assert pairs>0
    print(f"PASS: {graphs} connected noncomplete labeled regular graphs, {starts} rational first-grade starts, {accepted} full-Q starts, {blocks} indicator checks ({pairs} pairs)")
    cases=hits=0
    for m in (2,3,4):
        for R,a,b in triple_candidates(m):
            cases+=1; hits+=triple_check(R,a,b,m)
    # KG(6,2), partitioned into five perfect matchings of K6 by round robin.
    M=[[(5,i)]+[((i+j)%5,(i-j)%5) for j in (1,2)] for i in range(5)]
    E=[set(e) for row in M for e in row]
    R=[{j for j,f in enumerate(E) if not e&f} for e in E]
    assert triple_check(R,2,1,5)
    print(f"PASS: {cases} normalized triple-spread graphs, {hits} full-Q; KG(6,2) explicit five-layer case")
    allowed=[]
    for m in range(2,25):
        if (m+1)%2 or 8*m%(m+3): continue
        t=8*m//(m+3)
        if 6*m<=t*(t+3): allowed.append(m)
    assert allowed==[3,5,9]
    print("PASS: triple-clique parameter gate leaves m=3,5,9")


if __name__=='__main__': main()
