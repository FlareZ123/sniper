#!/usr/bin/env python3
"""Exact replay of the early-window loss injection for MO515934, n=3,k=2.
The theorem is analytic for all r. This finite checker tests the mapping,
monomial preservation, target validity, injectivity, and integer weights.
"""
from math import factorial
from collections import Counter
import sys

def compositions(T):
    for i in range(T+1):
        for j in range(T-i+1):
            yield (i,j,T-i-j)

def check(r,T):
    R=r+1;D=T-2*R
    assert 1<=D<=r-4
    f=[factorial(i) for i in range(T+1)]
    W={x:f[T]//(f[x[0]]*f[x[1]]*f[x[2]]) for x in compositions(T)}
    positive=[(x,tuple(i for i in range(3) if x[i]>=R)) for x in W if sum(u>=R for u in x)==2]
    losing=[]
    for y in W:
        for j in range(3):
            others=[i for i in range(3) if i!=j]
            for i in others:
                k=3-i-j
                if y[j]<r and y[i]==y[j]+1 and y[k]<=y[j]:
                    losing.append((y,j,i))
    seen=set();counts=Counter()
    for x,P in positive:
        l=3-sum(P)
        for m in P:
            for y,j,i in losing:
                X=list(x);Y=list(y);J=j
                if i!=l:
                    h=i;e=x[h]-R;case=1 if j==l else 2
                    X[h]-=e;X[l]+=e;Y[h]+=e;Y[l]-=e
                else:
                    assert j in P
                    h=j;e=x[h]-R
                    if e==0:case=3
                    else:
                        case=4;J=3-j-l
                        X[h]-=e;X[l]+=e;Y[h]+=e+1;Y[l]-=e;Y[J]-=1
                X=tuple(X);Y=tuple(Y)
                assert min(X+Y)>=0 and sum(X)==sum(Y)==T
                assert tuple(k for k in range(3) if X[k]>=R)==P and X[h]==R
                assert Y[J]<r and Y[J]<max(Y[k] for k in range(3) if k!=J)
                assert min(Y[k] for k in range(3) if k!=J)<=r
                assert all(x[k]+y[k]+(k==m)+(k==j)==X[k]+Y[k]+(k==m)+(k==J) for k in range(3))
                assert W[X]*W[Y]*R>=W[x]*W[y]*y[i]
                target=(X,Y,m,J,h)
                assert target not in seen,(r,T,x,y,m,j,i,target)
                seen.add(target);counts[case]+=1
    return counts

def main():
    hi=int(sys.argv[1]) if len(sys.argv)>1 else 30
    total=Counter();pairs=0
    for r in range(5,hi+1):
        for t in range(2*r+2,3*r-2):
            total.update(check(r,t+1));pairs+=1
        print(f'r={r} cases={pairs} images={sum(total.values())}',flush=True)
    print('PASS',pairs,sum(total.values()),dict(sorted(total.items())))
if __name__=='__main__':main()
