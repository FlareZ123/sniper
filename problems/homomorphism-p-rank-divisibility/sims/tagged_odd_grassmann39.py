"""Finite diagnostic of the homogeneous characteristic-p Grassmann sum lemma.

Enumerates every RREF basis of Gr(2,j)(F_p) and every Pluecker monomial of
positive degree b(p-1), 1<=b<j, in the indicated small dimensions.
NumPy is used only for exact small-integer arithmetic.
"""
from itertools import combinations,product
from math import comb
import numpy as np


def plane_coordinates(p,j):
    edges=list(combinations(range(j),2))
    rows=[]
    for i,k in edges:
        slots=[(0,t) for t in range(i+1,j) if t!=k]+[(1,t) for t in range(k+1,j)]
        for vals in product(range(p),repeat=len(slots)):
            y=[0]*j;z=[0]*j
            y[i]=1;z[k]=1
            for (r,t),v in zip(slots,vals):
                (y if r==0 else z)[t]=v
            rows.append([(y[a]*z[b]-y[b]*z[a])%p for a,b in edges])
    assert len(rows)==((p**j-1)*(p**j-p))//((p**2-1)*(p**2-p))
    return np.array(rows,dtype=np.int64).T


def exponents(total,n):
    if n==1:
        yield (total,)
        return
    for a in range(total+1):
        for b in exponents(total-a,n-1):
            yield (a,)+b


def check(p,j):
    coords=plane_coordinates(p,j)
    maxdeg=(j-1)*(p-1)
    pw=np.stack([powarray(coords,k,p) for k in range(maxdeg+1)])
    count=0
    for b in range(1,j):
        deg=b*(p-1)
        for exps in exponents(deg,len(coords)):
            v=np.ones(coords.shape[1],dtype=np.int64)
            for i,k in enumerate(exps):
                if k: v=(v*pw[k,i])%p
            assert int(v.sum())%p==0,(p,j,b,exps,int(v.sum()))
            count+=1
    assert count==sum(comb(b*(p-1)+len(coords)-1,len(coords)-1) for b in range(1,j))
    print('Grassmann',p,j,'planes',coords.shape[1],'monomials',count,'PASS',flush=True)
    return count


def powarray(a,k,p):
    if k==0: return np.ones_like(a)
    # Reduce positive exponents while keeping the zero base zero.
    return a**(1+(k-1)%(p-1))%p

if __name__=='__main__':
    print('TOTAL',sum(check(p,j) for p,j in [(3,3),(3,4),(3,5),(5,3),(5,4),(7,3)]))
