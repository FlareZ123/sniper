#!/usr/bin/env python3
"""Exact coefficient recurrence; independent literal tests for 1^d 2...m."""
from itertools import product, combinations
from functools import lru_cache
from math import comb, factorial


def poly_dp(N, m=3, d=2):
    """Exponential-basis strict-path polynomials for all resource tuples."""
    L = m-1
    zero = (0,)*(N+1)

    @lru_cache(None)
    def state(g):
        sums = []
        for i in range(L):
            if not g[i]:
                sums.append(zero)
                continue
            h = list(g)
            h[i] -= 1
            if i+1 < L:
                h[i+1] += 1
            f, A = state(tuple(h))
            v = tuple(x+y for x,y in zip(f,A[i]))
            if i+1 == L:
                v = tuple(sum(comb(j,r)*v[j-r] for r in range(min(j,d-1)+1))
                          for j in range(N+1))
            sums.append(v)
        f = (1,)+tuple(sum(a[j] for a in sums) for j in range(N))
        return f, tuple(sums)

    return state


def word_rows(N,m=3,d=2):
    state = poly_dp(N,m,d)
    L = m-1
    rows=[]
    for k in range(N+1):
        if k<L:
            rows.append([k**n for n in range(N+1)])
        else:
            f,_=state((k-L,)+(0,)*(L-1))
            rows.append([sum(comb(n,j)*L**(n-j)*f[j] for j in range(n+1))
                         for n in range(N+1)])
    return rows


def packed_rows(W):
    N=len(W)-1
    return [[sum((-1)**(k-j)*comb(k,j)*W[j][n] for j in range(k+1))
             for k in range(n+1)] for n in range(N+1)]


def literal(w,m,d):
    target=(1,)*d+tuple(range(2,m+1))
    for I in combinations(range(len(w)),len(target)):
        v=tuple(w[i] for i in I)
        std={a:i+1 for i,a in enumerate(sorted(set(v)))}
        if tuple(std[a] for a in v)==target:
            return False
    return True


def reverse_dfa(w,k,m,d):
    # Independent concrete threshold computation, without aggregated DP.
    if k<m:return True
    p=tuple(range(m,1,-1))+(1,)*d
    seen=set()
    states=[set() for _ in range(len(p))]
    for x in reversed(w):
        for j in range(len(p)-1,0,-1):
            for v in tuple(states[j-1]):
                t=v+(x,)
                std={a:i+1 for i,a in enumerate(sorted(set(t)))}
                prefix=p[:j+1]
                stdp={a:i+1 for i,a in enumerate(sorted(set(prefix)))}
                if tuple(std[a] for a in t)==tuple(stdp[a] for a in prefix):
                    if j+1==len(p):return False
                    states[j].add(t)
        states[0].add((x,))
    return True


def lumped_rows(N,k,m,d):
    # Time-forward histogram transitions, separate from the polynomial recursion.
    L=m-1
    if k<L:return [k**n for n in range(N+1)]
    start=((k-L,)+(0,)*(L-1),(0,)*d)
    states={start:1}; out=[1]
    for _ in range(N):
        nxt={}
        def add(key,v):nxt[key]=nxt.get(key,0)+v
        for (g,c),v in states.items():
            add((g,c),L*v)
            for i,a in enumerate(g):
                for j in range(1,a+1):
                    gg=list(g);cc=list(c);gg[i]-=j
                    if i+1<L:gg[i+1]+=j
                    else:cc[d-1]+=j
                    add((tuple(gg),tuple(cc)),v)
            for j in range(1,d):
                if c[j]:
                    cc=list(c);cc[j]-=1;cc[j-1]+=1
                    add((g,tuple(cc)),v*c[j])
        states=nxt;out.append(sum(states.values()))
    return out


def main():
    literal_tests=0; row_tests=0
    for m in range(2,5):
        for d in range(1,4):
            W=word_rows(16,m,d)
            for k in range(1,9):
                assert W[k]==lumped_rows(16,k,m,d),(m,d,k)
                row_tests+=len(W[k])
            for k in range(1,5):
                for n in range(7):
                    count=0
                    for w in product(range(k),repeat=n):
                        b=literal(w,m,d)
                        count+=b
                        if n<=5:assert reverse_dfa(w,k,m,d)==b
                        literal_tests+=1
                    assert count==W[k][n],(m,d,k,n,count,W[k][n])
    C=packed_rows(word_rows(50)); A=[sum(c) for c in C]
    assert A[:13]==[1,1,3,13,74,514,4170,38484,396964,4518480,56197976,757709480,11002965256]
    assert all(min(c)>=0 for c in C)
    s=poly_dp(30)
    assert [s((k,0))[0][3*k] for k in range(1,11)]==[1,7,106,2575,87595,3864040,210455470,13681123135,1035588754375,89575852312675]
    print('PASS',literal_tests,'literal hosts;',row_tests,'independent histogram coefficients; packed n<=50; leading A213863 H<=10')
    print('n=50 packed total',A[50], 'normalized',A[50]/factorial(50))

if __name__=='__main__':main()
