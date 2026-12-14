"""Independent literal invariant-subspace census versus exact recursion."""
from itertools import combinations
from collections import Counter
from nilpotent117 import dist, columns

def subspaces(n):
    for k in range(n+1):
        for piv in combinations(range(n),k):
            free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,n) if j not in piv]
            for mask in range(1<<len(free)):
                rows=[1<<p for p in piv]
                for bit,(i,j) in enumerate(free):
                    if mask>>bit&1:rows[i]|=1<<j
                yield rows

def reduce(x,rows):
    for row in rows:
        if x & (row & -row):x^=row
    return x

def rank(rows):
    basis={}
    for x in rows:
        while x:
            p=x.bit_length()-1
            if p not in basis:
                basis[p]=x
                break
            x^=basis[p]
    return len(basis)

def nilmatrix(lam):
    heights=[sum(a>i for a in lam) for i in range(lam[0])] if lam else []
    images=[]
    for h in heights:
        first=len(images)
        images.append(0)
        images.extend(1<<(first+j-1) for j in range(1,h))
    return images

def apply(images,x):
    out=0
    for i,im in enumerate(images):
        if x>>i&1:out^=im
    return out

if __name__=='__main__':
    total=0
    for n in range(8):
        spaces=list(subspaces(n))
        shapes=list(columns(n,n))
        for lam in shapes:
            images=nilmatrix(lam)
            count=Counter()
            for U in spaces:
                NU=[apply(images,u) for u in U]
                if all(reduce(x,U)==0 for x in NU):
                    count[len(U)-rank(NU)]+=1
            assert tuple(count[b] for b in range((lam[0] if lam else 0)+1))==dist(lam),(lam,count,dist(lam))
            total+=len(spaces)
        print('dimension',n,'shapes',len(shapes),'subspaces',len(spaces),'PASS',flush=True)
    print('TOTAL_LITERAL_CASES',total)
