#!/usr/bin/env python3
"""Exact construction/checker for delayed-distribution Q27 counterexamples.
No external dependencies. The all-permutation conclusion is analytic; this
script verifies the explicit cycle witness and representative invariance.
"""
from collections import Counter
from math import factorial
from random import Random
from itertools import product


def multinomial(counts):
    z = factorial(sum(counts))
    for c in counts:
        z //= factorial(c)
    return z


def lex_rank(word, counts):
    counts = list(counts)
    result = 0
    for a in word:
        assert counts[a] > 0
        for b in range(a):
            if counts[b]:
                counts[b] -= 1
                result += multinomial(counts)
                counts[b] += 1
        counts[a] -= 1
    assert not any(counts)
    return result


def lex_unrank(rank, counts):
    counts = list(counts)
    assert 0 <= rank < multinomial(counts)
    result = []
    while sum(counts):
        for b in range(len(counts)):
            if counts[b]:
                counts[b] -= 1
                size = multinomial(counts)
                if rank < size:
                    result.append(b)
                    break
                rank -= size
                counts[b] += 1
        else:
            raise AssertionError('unrank')
    assert rank == 0
    return result


def params(k):
    assert k >= 3
    b = 3*k
    M = multinomial([2]*(k-1))
    L = factorial(k)*M - 1
    window = 5*b + 1
    D = window + 1
    return b, M, L, window, D


def marker_pairs(w):
    return {i for i in range(1,len(w)-2)
            if max(w[i-1],w[i+2]) < min(w[i],w[i+1])}


def types(w,k,markers=None):
    b, M, L, _, _ = params(k)
    if markers is None:
        markers=marker_pairs(w)
    result={}
    for i in sorted(markers):
        ps=[i+3*j for j in range(k)]
        if not all(p in markers for p in ps):
            continue
        dummies=sorted((w[p+off],j) for j,p in enumerate(ps[1:]) for off in (0,1))
        if min(w[i],w[i+1]) <= dummies[-1][0]:
            continue
        gs=[w[p-1] for p in ps]
        code_g=[sum(y<x for y in gs) for x in gs]
        code_d=[j for _,j in dummies]
        t=lex_rank(code_g,[1]*k)*M+lex_rank(code_d,[2]*(k-1))
        if t < L:
            result[i]=t
    return result


def graph(w,k):
    b, _, L, _, _=params(k)
    marks=marker_pairs(w)
    ts=types(w,k,marks)
    edges={}
    for i,t in ts.items():
        lo,hi=i-2*b-1,i+3*b-1
        if not (0 <= lo < hi < len(w)):
            continue
        if lo+1 not in marks or hi-2 not in marks or w[lo] < w[hi]:
            continue
        dests=[j for j in (i-2*b,i-b,i+b,i+2*b) if ts.get(j,-1)==(t+1)%L]
        if dests:
            edges[i]=min(dests)
    return marks,ts,edges


def inv(w):
    return sum(a>b for i,a in enumerate(w) for b in w[i+1:])


def direct_transform(w,k):
    marks,ts,edges=graph(w,k)
    v=list(w)
    for i,j in edges.items():
        if w[j]>w[j+1]:
            v[i],v[i+1]=v[i+1],v[i]
    return v


def local_c(window,k):
    """Coefficient for one contiguous pattern of length window."""
    b,_,_,size,_=params(k)
    assert len(window)==size
    _,_,edges=graph(window,k)
    i=2*b+1
    coeff=int(window[0]>window[-1])
    if i in edges:
        j=edges[i]
        if window[j]>window[j+1]:
            coeff += 1-2*int(window[i]>window[i+1])
    assert coeff in (0,1,2)
    return coeff


def expression(w,k):
    """Evaluate the nonnegative open D-expression by its pair partition."""
    *_,size,D=params(k)
    total=0
    for i,a in enumerate(w):
        for j in range(i+1,len(w)):
            if j-i==size-1:
                total+=local_c(w[i:j+1],k)
            else:
                total+=int(a>w[j])
    return total


def zigzag(L):
    out=[]
    lo,hi=0,L-1
    while lo<=hi:
        out.append(lo)
        lo+=1
        if lo<=hi:
            out.append(hi)
            hi-=1
    return out


def construct(k,codes):
    b,M,L,_,_=params(k)
    N=len(codes)
    G=N*k+1
    DD=2*(k-1)*N
    w=[]
    for m,t in enumerate(codes):
        assert 0<=t<=L
        p=lex_unrank(t//M,[1]*k)
        q=lex_unrank(t%M,[2]*(k-1))
        g=[2+(N-1-m)*k+x for x in p]
        dummy=[[] for _ in range(k-1)]
        for rank,j in enumerate(q):
            dummy[j].append(G+1+2*(k-1)*m+rank)
        leader=[G+DD+1+2*m,G+DD+2+2*m]
        for h,pair in enumerate([leader]+dummy):
            w.extend([g[h]]+pair)
    w.append(1)
    assert sorted(w)==list(range(1,len(w)+1))
    return w


def cycles(edges):
    done=set()
    result=[]
    for i in edges:
        path=[]
        seen={}
        j=i
        while j in edges and j not in done and j not in seen:
            seen[j]=len(path)
            path.append(j)
            j=edges[j]
        if j in seen:
            result.append(path[seen[j]:])
        done.update(path)
    return result


def check_fiber(w,k,rng,reps):
    marks,ts,edges=graph(w,k)
    assert all(j-i>=3 for i,j in zip(sorted(marks),sorted(marks)[1:]))
    for _ in range(reps):
        v=list(w)
        for i in marks:
            if rng.randrange(2):
                v[i],v[i+1]=v[i+1],v[i]
        assert graph(v,k)==(marks,ts,edges)
        image=direct_transform(v,k)
        delta=sum((1-2*int(v[i]>v[i+1]))*int(v[j]>v[j+1]) for i,j in edges.items())
        assert inv(image)==inv(v)+delta==expression(v,k)


def check_graph_polynomials(rng):
    """For a small arbitrary functional graph, compare exact enumerated fiber
    histograms to the cycle-product formula. Polynomial coefficients integer."""
    from math import comb
    def mul(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): c[i+j]+=x*y
        return c
    for m in range(1,11):
        for _ in range(20):
            e={}
            for i in range(m):
                js=[j for j in range(m) if j!=i]+[-1]
                j=rng.choice(js)
                if j>=0: e[i]=j
            c=cycles(e)
            h=Counter(sum(x[i]^(x[e[i]] if i in e else 0) for i in range(m)) for x in product((0,1),repeat=m))
            nc=m-sum(map(len,c))
            poly=[comb(nc,j) for j in range(nc+1)]
            for t in map(len,c):
                poly=mul(poly,[comb(t,j)*(1+(-1)**j) for j in range(t+1)])
            assert [h[i] for i in range(m+1)]==poly


def main():
    rng=Random(17027)
    k=3
    b,M,L,size,D=params(k)
    assert 3*L>=2*D-1
    order=zigzag(L)
    where={t:i for i,t in enumerate(order)}
    assert set(where)==set(range(L))
    assert all(abs(where[t]-where[(t+1)%L]) in (1,2) for t in range(L))
    w=construct(k,[L,L]+order+[L,L])
    marks,ts,edges=graph(w,k)
    c=cycles(edges)
    assert len(c)==1 and len(c[0])==L
    assert len(edges)==L and len(ts)==L and len(marks)==k*(L+4)
    assert set(ts.values())==set(range(L))
    check_fiber(w,k,rng,40)
    # Other fibers, including repeated type choices and missing boundary context.
    for _ in range(20):
        v=construct(k,[rng.randrange(L+1) for _ in range(rng.randrange(6,14))])
        check_fiber(v,k,rng,4)
    check_graph_polynomials(rng)
    print('k=%d, D=%d, cycle length=%d, all lengths <=%d pass' %(k,D,L,3*L))
    print('witness order=%d, markers=%d, edges=%d, cycle=%d' %(len(w),len(marks),len(edges),len(c[0])))
    print('PASS: cycle witness, nonnegative coefficients, fiber invariance, exact graph histograms')


if __name__=='__main__':
    main()
