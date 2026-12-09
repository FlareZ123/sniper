"""Exact modular minor diagnostics for the dyadic rank lower bounds."""
from itertools import product
import random
P=1000003
def rank(a):
    a=[[x%P for x in row] for row in a]
    r=0
    for c in range(len(a[0]) if a else 0):
        pivot=next((i for i in range(r,len(a)) if a[i][c]),None)
        if pivot is None: continue
        a[r],a[pivot]=a[pivot],a[r]
        v=pow(a[r][c],-1,P)
        a[r]=[(x*v)%P for x in a[r]]
        for i in range(r+1,len(a)):
            if a[i][c]:
                v=a[i][c]
                a[i]=[(x-v*y)%P for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a): break
    return r
def matrix(g):
    n=len(g); d=n//2-1
    a=[[0]*d for _ in range(2*n-1)]
    for j in range(1,d+1):
        for b in (j,n-1-j):
            for i in range(n): a[i+b][j-1]+=g[b]-g[i]
    return a
def periodic(g):
    n=len(g)
    m=n
    while m>1 and g[:m//2]==g[m//2:m]: m//=2
    return m
def lower(g):
    n=len(g); m=periodic(g)
    if n==4: return 1
    if m<n: return n//4+n//(2*m)
    if len(set(g[i]+g[i+n//2] for i in range(n//2)))==1:
        return 3*n//8
    return n//4+1
def check(g):
    assert rank(matrix(g))>=lower(g),(g, lower(g))
    m=periodic(g)
    if m<len(g):
        h=g[:m]
        def pencil(y):
            return [[(h[j]-h[(i-j)%m])*y**((j+(i-j)%m)//m) for j in range(m)] for i in range(m)]
        assert max(rank(pencil(y)) for y in (2,3,5))>=m//2+1
if __name__=='__main__':
    count=0
    for n in (4,8,16):
        for x in product(range(-1,2),repeat=n//2-1):
            if not any(x): continue
            check((0,)+x+x[::-1]+(0,)); count+=1
    rng=random.Random(20261205)
    for n in (32,64,128):
        for m in (1<<j for j in range(2,n.bit_length())):
            for _ in range(4):
                x=tuple(rng.randrange(-3,4) for _ in range(m//2-1))
                if any(x):
                    check(((0,)+x+x[::-1]+(0,))*(n//m)); count+=1
        for _ in range(12):
            t=n//2; c=rng.randrange(-3,4)
            x=(0,)+tuple(rng.randrange(-3,4) for _ in range(t//2-1))
            first=x+tuple(c-v for v in x[::-1]); g=first+first[::-1]
            if any(g): check(g); count+=1
    print('PASS:',count,'nonzero profiles; exact modular lower minors')
