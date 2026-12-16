#!/usr/bin/env python3
"""Exact compressed incidence replay; no floating point or random search."""
from math import comb, prod

def check(rs, a, sizes=None, M=0):
    h, r = len(rs), sum(rs)
    single = h == 1
    if single: sizes, L = [a], r+3
    else: L = r
    assert all(n > L+1 for n in sizes)
    S = sum(sizes)
    offsets = [sum(sizes[:t]) for t in range(h)]
    ls = [[i if single else rt-1+(i*(n-rt+1)+a-1)//a
           for i in range(1,a+1)] for rt,n in zip(rs,sizes)]
    bs = [sum(l)+sum(n-k for k in range(1,L+1))+(r if single else a)
          +(M*(S-sizes[0]) if not single and t==0 else 0)
          for t,(l,n) in enumerate(zip(ls,sizes))]
    ds = [[0]*h for _ in range(a+S)]
    for i in range(a):
        for t in range(h):
            ds[i][t] = ls[t][i] + (r-int(i<r) if single else
                (i+1 + (S-sizes[0])*int(i>=a-M) if t==0 else 1))
    for t,n in enumerate(sizes):
        for j in range(1,n+1):
            i=a+offsets[t]+j-1
            ds[i] = bs.copy()
            omit = sum(x>=j for x in ls[t]) + sum(n-k if j<=k else 1 for k in range(1,L+1))
            omit += r*int(j==1) if single else a
            ds[i][t] -= omit
            if t>0: ds[i][0] -= M*(S-offsets[t]-j+1)
    assert all(d>=rt for row in ds for d,rt in zip(row,rs))
    center = [prod(comb(d,rt) for d,rt in zip(row,rs)) for row in ds]
    seen=set(center); assert len(seen)==a+S, ('center collision',rs,a)
    w = [[comb(row[t]-1,rs[t]-1)*prod(comb(row[u],rs[u]) for u in range(h) if u!=t)
          for row in ds] for t in range(h)]
    for t,n in enumerate(sizes):
        A=w[t][:a]; B=w[t][a:]; B0=B[offsets[t]:offsets[t]+n]
        TB=sum(B); TA=sum(A); P=[0]
        for v in B0:P.append(P[-1]+v)
        assert all(x<y for x,y in zip(A,A[1:]))
        assert all(x<y for x,y in zip(B0,B0[1:]))
        count=total=0
        def add(v):
            nonlocal count,total
            assert v>0 and v not in seen, ('degree collision',rs,a,t,v)
            seen.add(v);count+=1;total+=v
        for i,k in enumerate(ls[t]):
            for j in range(k):add(TB-B0[j]+A[i])
        for k in range(1,L+1):
            for j in range(k,n):add(TB-P[k]-B0[j])
        if single:
            for i in range(r):add(TB-B0[0]+TA-A[i])
        else:
            Z=TB-P[-1]
            if t==0:
                for v in A: add(Z+TA);TA-=v
                omitted=0
                for b in B[n:]:
                    omitted+=b
                    for x in A[a-M:]:add(TB-omitted+x)
            else:
                for x in A:add(Z+x)
        assert count==bs[t]
        # Every literal star has exactly r_t leaves of type t.
        assert total==rs[t]*sum(center), ('incidence checksum',rs,a,t)
    assert len(seen)==a+S+sum(bs)
    print('PASS',rs,a,sizes,M,'vertices',len(seen),'leaves',bs,flush=True)
    return len(seen)

if __name__=='__main__':
    total=0
    for r in range(3,9):
        for a in (64,128,256):total+=check([r],a)
    for a in (3456,4608):total+=check([2,1],a,[a//12,a//576],24)
    for rs in ([2,2],[3,1],[2,1,1],[3,2,1]):
        a=2048; sizes=[a//8,a//64,a//256][:len(rs)]
        total+=check(rs,a,sizes,32)
    print('TOTAL',total)
