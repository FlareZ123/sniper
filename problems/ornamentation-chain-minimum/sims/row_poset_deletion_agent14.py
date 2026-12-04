#!/usr/bin/env python3
"""Independent exact diagnostic of arbitrary row-poset sorted deletion cuts.
The analytic coupling proves all sizes; this is not a proof by census.
Run with Python 3 (stdlib only).
"""
from itertools import product
from functools import lru_cache

def poset_diagnostic(k,h):
    pairs=[(i,j) for i in range(k) for j in range(i+1,k)]
    checked=0
    for mask in range(1<<len(pairs)):
        edges=tuple(e for t,e in enumerate(pairs) if mask>>t&1)
        @lru_cache(None)
        def f(c):
            if any(c[i]<c[j] for i,j in edges):return 0
            if not any(c):return 1
            ans=0
            for i,a in enumerate(c):
                if a:
                    v=list(c);v[i]-=1;ans+=f(tuple(v))
            return ans
        for c in product(range(h+1),repeat=k):
            v=f(c)
            if not v or not any(c):continue
            weights=[]
            for i,a in enumerate(c):
                z=list(c);z[i]-=1;weights.append(f(tuple(z)) if a else 0)
            assert sum(weights)==v
            rows=sorted(range(k),key=lambda i:-c[i]);R=sum(c)
            for t in range(1,k):
                if c[rows[t-1]]==c[rows[t]]:continue
                lhs=R*sum(weights[i] for i in rows[:t]);rhs=v*sum(c[i] for i in rows[:t]);assert lhs<=rhs,(edges,c,t)
                checked+=1
    return checked

if __name__=='__main__':
    expected=[(2,8,108),(3,6,2058),(4,5,45075),(5,3,325128)]
    for k,h,n in expected:
        actual=poset_diagnostic(k,h)
        assert actual==n
        print('PASS arbitrary DAG cuts',k,h,actual,flush=True)
