#!/usr/bin/env python3
"""Exact all-orders Erdős denominator companion (Agent 36, 2026-12-14).
Standard library only. Run python3 erdos_all_orders_certificate.py.
Finite checks complement the analytic proof: n>=100 is NOT sampled.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product, permutations
from math import gcd, prod, lcm
from functools import lru_cache


def primitive(n, arms):
    T=2*n-4
    return (sum(arms)==T and min(arms)>0 and
            all(gcd(x,T+1)==1 for x in arms) and
            all(gcd(2*x+1,2*y+1)==1 for x,y in combinations(arms,2)) and
            not (n%2 and all(x%3==2 for x in arms)))


def sorted_triples(n):
    T=2*n-4
    for r in range((T-3)//3,0,-1):
        for s in range((T-r-1)//2,r,-1):
            yield (r,s,T-r-s)


def mixed_h(n, arms):
    a=n-2
    P=[0,1]; F=[0,1]
    for _ in range(2,max(arms)+2):
        P.append(a*P[-1]-P[-2]); F.append(F[-1]+P[-1])
    p=[P[x] for x in arms]; z=[P[x]+P[x+1] for x in arms]
    b=[F[x]+F[x-1]-sum(F[y-1] for y in arms) for x in arms]
    d=prod(z)-sum(p[i]*z[(i+1)%3]*z[(i+2)%3] for i in range(3))
    t=[b[i]*(z[j]*z[k]-p[j]*z[k]-p[k]*z[j])+b[j]*p[j]*z[k]+b[k]*p[k]*z[j]
       for i,j,k in [(0,1,2),(1,2,0),(2,0,1)]]
    W=sum(F[x]*t[i]-d*sum(F[:x]) for i,x in enumerate(arms))
    h=(a*n+1)*d+a*W
    return h,gcd(d,*t)


def best_witness(n):
    arms=next(l for l in sorted_triples(n) if primitive(n,l))
    h,g=mixed_h(n,arms)
    assert g==1
    return arms,h


def trace12(n,S):
    return (Q(4)-Q(8,n)+Q(3,n*n),
            Q(12,n)+Q(S-42,n*n)+Q(36-2*S,n**3)+Q(9,n**4))


def trace3(n,S,E,R):
    m=2*n-3
    W1=8*n-24+S; W2=32*n+8*S-144+R
    return (Q(40*n+9*S-144+E,n**3)-Q(3*W2,n**4)
            +Q(3*m*W1,n**5)-Q(m**3,n**6))


def trace4(n,S,R,U,C3,C4):
    m=2*n-3
    W1=8*n-24+S; W2=32*n+8*S-144+R
    W3=128*n+48*S-768+8*R+U
    B4=140*n-582+31*S+2*R+48*C3+8*C4
    return (Q(B4,n**4)-Q(4*W3,n**5)+Q(4*m*W2+2*W1*W1,n**6)
            -Q(4*m*m*W1,n**7)+Q(m**4,n**8))


def log_series_lower(z,k=12):
    assert 0<=z<1
    return 2*sum((z**(2*j+1)/ (2*j+1) for j in range(k)),Q(0))


def log_series_upper(z,k=12):
    return log_series_lower(z,k)+2*z**(2*k+1)/((2*k+1)*(1-z*z))


def witness_loss_upper(n,h):
    r=Q(64*h,n**(2*n-2))
    assert r>=1
    z=(r-1)/(r+1)
    return 6*log_series_upper(Q(1,3))-log_series_lower(z)


def moment_loss_lower(prefix,q,last=20):
    # prefix is t_1,...,t_q (q>=2), exact or valid simultaneous lower moments.
    # For q=3 in the S>=12 comparison the ratio monotonicity is checked separately.
    assert len(prefix)==q and all(t>0 for t in prefix)
    ratio=prefix[-1]/prefix[-2]
    assert 0<ratio<1
    return (sum((t/(i+1) for i,t in enumerate(prefix[:-1])),Q(0))
            +sum((prefix[-1]*ratio**(j-q)/j for j in range(q,last+1)),Q(0)))


def profile_C(n):
    # k=#arms >=2; b=#arms >=3, in each of two stars. Total lengths T.
    T=2*n-4
    for k1,k2 in product(range(4),repeat=2):
        for b1,b2 in product(range(k1+1),range(k2+1)):
            if 6+k1+k2+b1+b2>T: continue
            if b1+b2==0 and 6+k1+k2!=T: continue
            yield 4+2*(k1+k2),8+k1*k1+k2*k2+k1+k2+2*(b1+b2)


def threshold(n,q):
    k=2*n-3;kap=Q(n-1,n);omega=Q(n-2,n)
    U=n**(2*n-2)*kap**(2*k)
    assert q>U/2 and n*kap*kap>2
    assert q>(n-1)**(2*n-4)
    assert q>n**(2*n-2)*kap**(2*n)*omega**(n-2)


def all_large_finite():
    profiles=0
    for n in range(8,100):
        arms,h=best_witness(n)
        if n<18:threshold(n,h)
        W=witness_loss_upper(n,h)
        t1,t2=trace12(n,12)
        t3=trace3(n,12,-18,12) # R<=4S+2E; E>=-18
        beta=trace12(n,13)[1]-t2
        alpha=trace3(n,13,-18,16)-t3
        assert alpha>0 and beta>0 and alpha*t2>=beta*t3
        assert moment_loss_lower([t1,t2,t3],3)>W,('S>=12',n)
        t1,t2=trace12(n,10)
        for R,U in profile_C(n):
            t3=trace3(n,10,-6,R)
            t4=trace4(n,10,R,U,2,0)
            assert moment_loss_lower([t1,t2,t3,t4],4)>W,('C',n,R,U)
            profiles+=1
        if n<13:
            assert all(mixed_h(n,l)[0]<h for l in sorted_triples(n) if l!=arms and primitive(n,l))
    print('PASS n=8..99: 92 S>=12 bounds,',profiles,'type-C profile bounds, 5 small lex comparisons, 10 threshold checks')


def graph_from_edges(v,edges):
    A=[[] for _ in range(v)]
    for x,y in edges: A[x].append(y); A[y].append(x)
    return A


def tree_key(v,edges):
    A=graph_from_edges(v,edges)
    def root(x,p): return '('+''.join(sorted(root(y,x) for y in A[x] if y!=p))+')'
    return min(root(x,-1) for x in range(v))


@lru_cache(None)
def trees(v):
    if v==1:return ((),)
    D={}
    for old in trees(v-1):
        for x in range(v-1):
            edges=old+((x,v-1),)
            D.setdefault(tree_key(v,edges),edges)
    return tuple(D.values())


def bipartition(v,edges):
    A=graph_from_edges(v,edges); col=[-1]*v;col[0]=0;stack=[0]
    while stack:
        x=stack.pop()
        for y in A[x]:
            if col[y]<0:col[y]=1-col[x];stack.append(y)
            else:assert col[y]!=col[x]
    assert min(col)>=0
    return tuple(col)


def balanced_forest_missing(n):
    # All three-component forests, represented up to row and column permutations.
    # All component bipartition orientations are tried. Repetitions are harmless.
    for v1 in range(1,2*n-1):
        for v2 in range(v1,2*n-v1):
            v3=2*n-v1-v2
            if v3<v2:continue
            vs=(v1,v2,v3)
            for ts in product(*(trees(v) for v in vs)):
                color=[bipartition(v,t) for v,t in zip(vs,ts)]
                for flips in product((0,1),repeat=3):
                    if sum(sum(c^f for c in cs) for cs,f in zip(color,flips))!=n:continue
                    rows=[0]*n; ri=ci=0
                    for v,t,cs,f in zip(vs,ts,color,flips):
                        lab=[]
                        for c in cs:
                            if c^f:lab.append(ci);ci+=1
                            else:lab.append(ri);ri+=1
                        for x,y in t:
                            if cs[x]^f:x,y=y,x
                            rows[lab[x]]|=1<<lab[y]
                    assert ri==ci==n
                    yield tuple(rows)


def components(A):
    remain=set(range(len(A)))
    while remain:
        x=min(remain);remain.remove(x); C=[x]
        for z in C:
            for y in A[z]:
                if y in remain:remain.remove(y);C.append(y)
        yield C


def bareiss_solve(A,b):
    """Integer SPD matrix; returns det and det*A^{-1}b using exact Bareiss."""
    N=len(A);M=[r[:]+[x] for r,x in zip(A,b)];prev=1
    for k in range(N-1):
        pivot=M[k][k];assert pivot>0
        for i in range(k+1,N):
            for j in range(k+1,N+1):
                v=M[i][j]*pivot-M[i][k]*M[k][j]
                assert v%prev==0
                M[i][j]=v//prev
            M[i][k]=0
        prev=pivot
    d=M[-1][-2];assert d>0
    x=[0]*N
    for i in range(N-1,-1,-1):
        v=d*M[i][-1]-sum(M[i][j]*x[j] for j in range(i+1,N))
        assert v%M[i][i]==0
        x[i]=v//M[i][i]
    assert all(sum(a*y for a,y in zip(r,x))==d*z for r,z in zip(A,b))
    return d,x


def additive_matrix(n,rows):
    """Return exact common-denominator numerator matrix, or None if no positive
    additive solution with unit margins. Disconnected components handled exactly."""
    edges=[(i,n+j) for i,r in enumerate(rows) for j in range(n) if r>>j&1]
    A=graph_from_edges(2*n,edges); E=[[Q(0)]*n for _ in range(n)]
    for C in components(A):
        if sum(x<n for x in C)*2!=len(C):return None
        if len(C)<2:return None
        V=C[:-1]
        M=[[len(A[x]) if x==y else -int(y in A[x]) for y in V] for x in V]
        b=[1 if x<n else -1 for x in V]
        d,z=bareiss_solve(M,b);pot=dict(zip(C,z+[0]))
        for i in C:
            if i>=n:continue
            for j in A[i]:
                w=pot[i]-pot[j]
                if w<=0:return None
                E[i][j-n]=Q(w,d)
    assert all(sum(row)==1 for row in E)
    assert all(sum(E[i][j] for i in range(n))==1 for j in range(n))
    d=lcm(*(x.denominator for row in E for x in row))
    Z=[[int(x*d) for x in row] for row in E]
    assert gcd(d,*(x for row in Z for x in row))==1
    return d,Z


def is_erdos(n,d,Z):
    # ||E||^2 = max permutation sum iff scaled integer equality holds.
    return sum(x*x for row in Z for x in row)==d*max(sum(Z[i][j] for i,j in enumerate(p)) for p in permutations(range(n)))


def small_exact():
    results=[]
    for n in range(1,5):
        best=0; checked=0; best_rows=None
        for rows in combinations_with_replacement(range(1,1<<n),n):
            A=additive_matrix(n,rows)
            if A is None:continue
            d,Z=A;checked+=1
            if d>best and is_erdos(n,d,Z):best=d;best_rows=rows
        assert best_rows is not None
        print('small exhaustive',n,'positive additive supports',checked,'D_n',best,'support row masks',best_rows)
        results.append(best)
    for n in range(5,8):
        arms,q=best_witness(n)
        # Show m=2n-3 and lcd=tau for every maximizer, exactly as A23/A36.
        threshold(n,q)
        # The lower witness is established by actual support evaluation below.
        best=0;checked=0;best_rows=None;nonerdos_upper=0
        seen=set()
        for missing in balanced_forest_missing(n):
            rows=tuple(sorted(((1<<n)-1)^r for r in missing))
            if rows in seen:continue
            seen.add(rows)
            A=additive_matrix(n,rows)
            if A is None:continue
            d,Z=A;checked+=1
            nonerdos_upper=max(nonerdos_upper,d)
            if d>best and is_erdos(n,d,Z):best=d;best_rows=rows
        assert best==q
        print('small forest exhaustive',n,'positive additive supports',checked,'D_n',best,'support row masks',best_rows,'mixed witness',q,'additive upper',nonerdos_upper)
        results.append(best)
    assert [len(trees(i)) for i in range(1,13)]==[1,1,1,2,3,6,11,23,47,106,235,551]
    assert results==[1,2,5,43,10226,1499473,331963304]
    print('PASS small orders:',results)
    return results


if __name__=='__main__':
    all_large_finite()
    small_exact()
