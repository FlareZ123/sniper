"""Finite diagnostics only for the all-order Schur-basis theorem."""
from gt6_badprime_edge82 import BitRows
import itertools as it
import numpy as np

def parts(n,k,m=1):
    if k==0:
        if n==0:yield ()
    else:
        for a in range(m,n//k+1):
            for b in parts(n-a,k-1,a):yield (a,)+b

def q(n,k):return sum(1 for j in range(k+1) for _ in parts(n,j)) if n>=0 else 0
E=list(it.combinations(range(6),2))

def check(n,p,star):
    ps=list(parts(n,5));index={x:i for i,x in enumerate(ps)}
    R=BitRows(p,len(ps))
    for a in parts(n,6):
        c={e:index[tuple(sorted([a[e[0]]+a[e[1]]]+[a[j] for j in range(6) if j not in e]))] for e in E}
        def edge(i,j):return c[tuple(sorted((i,j)))]
        def addrow(items):
            row=np.zeros(len(ps),dtype=np.int16)
            for i,s in items:row[i]+=s
            R.insert(R.encode(row%p))
        if star:
            for j in range(1,6):
                addrow([(edge(0,i),1) for i in range(1,6)]+[(edge(j,i),-1) for i in range(6) if i!=j])
        else:
            for i,j,k,l in it.combinations(range(6),4):
                addrow([(edge(i,j),1),(edge(k,l),1),(edge(i,k),-1),(edge(j,l),-1)])
                addrow([(edge(i,j),1),(edge(k,l),1),(edge(i,l),-1),(edge(j,k),-1)])
    expected=q(n-5,2)+(q(n-9,3) if star else 0)
    assert len(ps)-len(R.B)==expected,(n,p,star,len(ps)-len(R.B),expected)

if __name__=='__main__':
    for n in range(6,29):
        for p in (2,3,5):check(n,p,False)
        check(n,2,True)
    print('PASS 92 finite scalar rank checks, n=6..28, no extrapolation')
