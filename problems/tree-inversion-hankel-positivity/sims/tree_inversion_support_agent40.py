#!/usr/bin/env python3
"""Independent exact parking-count recurrence and arbitrary Hankel minor support checks."""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import factorial, prod

def add(a,b):
    z=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    while len(z)>1 and z[-1]==0:z.pop()
    return z

def mul(a,b):
    z=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:z[i+j]+=x*y
    return z

def normalized(n):
    d={0:[F(1)]}
    for i in range(1,n+1):
        e={}
        for h,p in d.items():
            for k in range(max(0,h-1),n-i+1):
                gamma=k-h+1
                z=[F(0)]*k+[c/factorial(gamma) for c in p]
                e[k]=add(e.get(k,[F(0)]),z)
        d=e
    return d[0]

def det(I,J,a):
    r=len(I); ans=[F(0)]
    for perm in permutations(range(r)):
        sign=(-1)**sum(perm[u]>perm[v] for u in range(r) for v in range(u+1,r))
        z=[F(sign)]
        for i,j in zip(I,(J[p] for p in perm)):z=mul(z,a[i+j])
        ans=add(ans,z)
    return ans

def prediction(I,J):
    r=len(I)
    lo=sum((r-a-1)*(i+j+1) for a,(i,j) in enumerate(zip(I,J)))
    hi=sum((i+j)*(i+j-1)//2 for i,j in zip(I,J))
    lead=F(1,prod(factorial(i+j) for i,j in zip(I,J)))
    den=factorial(r)**(I[0]+J[0])
    for a in range(r-1):
        m=r-a-1
        den*=factorial(m)**(I[a+1]-I[a]+J[a+1]-J[a]-1)*factorial(m+1)
    return lo,hi,F(1,den),lead

def main():
    a=[normalized(n) for n in range(13)]
    assert a[:4]==[[F(1)],[F(1)],[F(1),F(1,2)],[F(1),F(1),F(1,2),F(1,6)]]
    total=0
    for r in range(1,5):
        rows=list(combinations(range(6 if r<4 else 5),r))
        for ii,I in enumerate(rows):
            for J in rows[ii:]:
                d=det(I,J,a); L,U,cL,cU=prediction(I,J)
                assert len(d)==U+1 and all(c==0 for c in d[:L]) and all(c>0 for c in d[L:]),(I,J,L,U,d)
                assert d[L]==cL and d[U]==cU,(I,J,d[L],cL,d[U],cU)
                total+=1
    print(f'{total} arbitrary-gap normalized minors: full support and both exact endpoint coefficients PASS')
    print('principal order 3:',det((0,1,2),(0,1,2),a))
if __name__=='__main__':main()
