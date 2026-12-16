"""Exact independent replay, not an inference of full uniform regression."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
from math import comb, prod
from fractions import Fraction


def C(n,k): return comb(n,k) if 0 <= k <= n else 0

def tree(a): return 1 if a == 1 else a**(a-2)

def forests(n,q):
    m=n-q
    for p in product(range(n),repeat=m):
        paths=[]
        for v in range(q,n):
            mask=0; u=v
            while u>=q and not (mask>>(u-q)&1):
                mask |= 1<<(u-q); u=p[u-q]
            if u>=q: break
            paths.append((mask,u))
        if len(paths)==m: yield p,paths


def witness_probability(N,q,l,a,h,g):
    if a-1>l-h: return Fraction(0)
    H=N-q-l; B=(q-1)*N+a*H
    return (Fraction(C(l-h,a-1), C(l,a-1)*(N-a)**h*N**g)
            * (1+Fraction(h*N+g*(N-a),B)))


def literal_witnesses():
    counts=0; comparisons=0
    for N in range(3,8):
        for q in range(2,min(N,4)+1):
            m=N-q; fs=list(forests(N,q))
            for E in range(1<<m):
                l=E.bit_count(); masses=Counter(); W=defaultdict(Counter)
                for p,paths in fs:
                    a=1+sum(r==0 and mask&E==mask for mask,r in paths)
                    masses[a]+=1
                    for P in range(1,1<<m):
                        ids=[i for i in range(m) if P>>i&1]
                        if any(paths[i][1]==0 or paths[i][0]&P!=paths[i][0] for i in ids): continue
                        key=tuple((i,p[i]) for i in ids)
                        W[key][a]+=1
                for key,rows in W.items():
                    h=sum(E>>i&1 for i,_ in key); g=len(key)-h
                    prev=Fraction(1)
                    for a in range(1,l+2):
                        prob=Fraction(rows[a],masses[a])
                        assert prob==witness_probability(N,q,l,a,h,g)
                        assert prob<=prev
                        if a>1 and prob>0: assert prob<prev
                        prev=prob; comparisons+=1
                counts+=len(fs)
    return counts,comparisons


@lru_cache(None)
def det(n00,n10,n01,n11,N,a,b):
    factors=[(N,n00),(N-a,n10),(N-b,n01),(N-a-b,n11)]
    P=prod(x**k for x,k in factors if k)
    return P-sum(k*(P//x) for x,k in factors if k)

def joint(N,q,l,f,u):
    n00=N-q-l-f+u; n10=l-u; n01=f-u; n11=u
    J=[[0]*(f+1) for _ in range(l+1)]
    for i in range(l+1):
        for j in range(f+1):
            if i+j>N-q: continue
            v=0
            for x in range(max(0,i-n10),min(i,n11)+1):
                k=C(n11,x)*C(n10,i-x)
                for y in range(max(0,j-n01),min(j,n11-x)+1):
                    v+=k*C(n11-x,y)*C(n01,j-y)*det(n00,n10-i+x,n01-j+y,n11-x-y,N,i+1,j+1)
            J[i][j]=v*tree(i+1)*tree(j+1)
    assert sum(map(sum,J))==q*N**(N-q-1)
    return J


def uniform_tail_census():
    cases=comparisons=0
    for N in range(3,17):
        for q in range(2,min(N-1,5)+1):
            m=N-q
            for l in range(1,m+1):
                for f in range(1,m+1):
                    for u in range(max(0,l+f-m),min(l,f)+1):
                        J=joint(N,q,l,f,u); T=list(map(sum,J)); cases+=1
                        for i in range(l):
                            for j in range(1,f+1):
                                assert sum(J[i][j:])*T[i+1]>=sum(J[i+1][j:])*T[i]
                                comparisons+=1
        det.cache_clear()
    J=joint(5,2,2,2,2)
    assert J==[[6,6,12],[6,8,0],[12,0,0]] and J[0][0]*J[1][1]>J[0][1]*J[1][0]
    return cases,comparisons


def weighted_counterexample():
    weights=[2,1,3,1]; Z=Counter(); T=Counter()
    for p,paths in forests(4,2):
        a=1+sum(r==0 for mask,r in paths); w=prod(weights[x] for x in p)
        Z[a]+=w
        if p[1]==1: T[a]+=w
    assert (Z[1],T[1],Z[2],T[2])==(5,2,4,2)
    assert T[1]*Z[2]<T[2]*Z[1]

if __name__=='__main__':
    weighted_counterexample()
    print('literal forest/context pairs, exact witness comparisons:',literal_witnesses())
    print('uniform joint type cases, conditional-tail comparisons:',uniform_tail_census())
    print('PASS: weighted regression counterexample and uniform RR2 failure; uniform tails finite only')
