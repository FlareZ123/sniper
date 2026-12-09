"""Exact certificate for ordinary KG(n,4), n=11..19.
NumPy proposes vectors only; all accepting inequalities are integer arithmetic.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb, prod
import numpy as np


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def vertices(n):
    return [sum(1 << i for i in s) for s in combinations(range(n), 4)]


def cells(n, comp):
    groups = defaultdict(list)
    for i in range(n):
        groups[sum(((x >> i) & 1) << j for j, x in enumerate(comp))].append(i)
    return list(groups.values())


def type_of(x, cs):
    return tuple(sum((x >> i) & 1 for i in c) for c in cs)


def posdef(A):
    # Exact rational symmetric Schur complements (Sylvester/LDL).
    A = [[Q(x) for x in row] for row in A]
    assert all(A[i][j] == A[j][i] for i in range(len(A)) for j in range(len(A)))
    for k in range(len(A)):
        d = A[k][k]
        assert d > 0
        for i in range(k+1, len(A)):
            for j in range(k+1, len(A)):
                A[i][j] -= A[i][k]*A[k][j]/d


def edge_psd(n, D, mu):
    """Prove A_R+D I >= mu I on common nonneighbors of an edge."""
    ms = (4, 4, n-8)
    ts = [p for p in product(*(range(m+1) for m in ms))
          if sum(p) == 4 and p[0] and p[1]]
    count = 0
    for js in product(*(range(m//2+1) for m in ms)):
        ps = [p for p in ts if all(j <= min(a, m-a) for j,a,m in zip(js,p,ms))]
        if not ps:
            continue
        w = [prod(C(m-2*j,a-j) for m,j,a in zip(ms,js,p)) for p in ps]
        B = [[w[i]*(prod((-1)**j*C(m-a-j,b-j)
                for m,a,b,j in zip(ms,p,q,js)) + (D-mu if p==q else 0))
              for q in ps] for i,p in enumerate(ps)]
        posdef(B)
        count += 1
    return count


def quotient(n, vs, comp):
    cs = cells(n, comp)
    ms = tuple(map(len, cs))
    types = sorted({type_of(x,cs) for x in vs if all(x&y for y in comp)})
    w = [prod(C(m,a) for m,a in zip(ms,p)) for p in types]
    A = [[prod(C(m-a,b) for m,a,b in zip(ms,p,q)) for q in types] for p in types]
    assert all(w[i]*A[i][j] == w[j]*A[j][i]
               for i in range(len(w)) for j in range(len(w)))
    return w,A


def upper(n, vs, comp, D, mu):
    """Exact rational upper bound on 1^T(A_R+D I)^(-1)1."""
    w,A = quotient(n,vs,comp)
    if not w:
        return Q(0)
    # Untrusted numerical proposal y=z/K, verified by residual inequality.
    P = [[a+(D if i==j else 0) for j,a in enumerate(row)] for i,row in enumerate(A)]
    K=10**7
    z = [int(round(float(x)*K)) for x in np.linalg.solve(np.array(P,dtype=float),np.ones(len(w)))]
    pz = [sum(a*b for a,b in zip(row,z)) for row in P]
    return (Q(2*sum(a*b for a,b in zip(w,z)),K)
            - Q(sum(a*b*c for a,b,c in zip(w,z,pz)),K*K)
            + Q(sum(a*(K-b)**2 for a,b in zip(w,pz)),K*K)/mu)


@lru_cache(None)
def coordinate_permutations(m):
    return [tuple(sum(((j >> p[i]) & 1) << i for i in range(m)) for j in range(1<<m))
            for p in permutations(range(m))]


def canonical(n, comp):
    m=len(comp)
    cnt=[0]*(1<<m)
    for i in range(n):
        cnt[sum(((x>>i)&1)<<j for j,x in enumerate(comp))]+=1
    return min(tuple(cnt[i] for i in p) for p in coordinate_permutations(m))


def critical():
    n=11; vs=vertices(n); D=18; mu=Q(1,10)
    print('n=11 exact positive definite blocks:',edge_psd(n,D,mu),flush=True)
    for m in range(2,7):
        # C is chosen to have maximum average degree (not maximum size).
        target=121-m; smax=Q(2*(m*m//4),m); pending=[(15,240)]
        for ell in range(2,m+1):
            bad=[]; largest=Q(0)
            for comp in pending:
                s=Q(2*sum(x&y==0 for x,y in combinations(comp,2)),m) if ell==m else smax
                value=(D+s)*upper(n,vs,comp,D,mu)
                largest=max(largest,value)
                if value>=target:
                    bad.append(comp)
            print('size',m,'prefix',ell,'tested',len(pending),'unexcluded',len(bad),
                  'upper rounded up', (largest*1000).__ceil__(), '/1000',flush=True)
            if not bad:
                break
            assert ell<m, ('failed component',bad[0])
            seen=set(); pending=[]
            for comp in bad:
                cs=cells(n,comp); local=set()
                for x in vs:
                    if x in comp or all(x&y for y in comp): continue
                    typ=type_of(x,cs)
                    if typ in local: continue
                    local.add(typ)
                    nxt=comp+(x,); key=canonical(n,nxt)
                    if key not in seen:
                        seen.add(key); pending.append(nxt)


def upper_orders():
    for n in range(11,20):
        N=C(n,4); alpha=C(n-1,3); M=N-alpha; d=C(n-4,4); g=d-C(n-6,2)
        q0=next(q for q in range(2,N//2+1) if g*q*(N-q)>=M*N)
        q=q0
        while q>2:
            s=q-1; e=s*s//4 if n==11 else C(s,2)
            if d*s-2*e<M: break
            q-=1
        if n==11:
            assert q==7
            continue
        if n==12:
            D=29; mu=Q(1,10)
            print('n=12 exact positive definite blocks:',edge_psd(n,D,mu))
        else:
            D=C(n-5,3)+1; mu=Q(1)
        value=(D+q-2)*upper(n,vertices(n),(15,240),D,mu)
        assert value<alpha-q+2, (n,q,value)
        print('n',n,'egg size',q,'upper rounded up',(value*1000).__ceil__(),'/1000','target',alpha-q+2)


if __name__=='__main__':
    critical()
    upper_orders()
    print('All exact certificate inequalities passed.')
