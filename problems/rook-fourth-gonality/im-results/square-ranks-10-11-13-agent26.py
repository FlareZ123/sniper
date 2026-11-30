"""Finite symbolic reduction for square rank 10, 11, 13 obstructions."""
from itertools import combinations_with_replacement
CATS=[(0,0),(12,-12),(12,0),(22,-18),(24,-12),(24,0),
      (33,-24),(36,-24),(36,-12)]
TARGETS={10:(3,1),11:(2,2),13:(1,3)}
EXCEPT={10:{(7,3,1),(7,4),(6,4,1),(7,4,1)},
        11:{(7,4,1),(6,4,2)},13:{(7,5,2),(6,4,3,1)}}
def patterns(pmax):
    for p in range(1,pmax+1):
        for a in combinations_with_replacement(range(1,10),p):
            yield a[::-1]
def affine_bound(a):
    z=[]
    for i,c in enumerate(a):
        A,B=CATS[c-1]; v=(A+12*i,B)
        z.append(max(z[-1],v) if z else v)
    p=len(a); A,B=z[-1]
    return A,B-(p-1)*A+sum(x for x,y in z[:-1]),-(p-1)*B+sum(y for x,y in z[:-1])
def exact_bound(a,n):
    lo=[0,n-1,n,n+(5*n-9+5)//6,2*n-1,2*n,
        2*n+(3*n-8+3)//4,3*n-2,3*n-1]
    z=[]
    for i,c in enumerate(a):
        v=lo[c-1]+i*n
        z.append(max(z[-1],v) if z else v)
    return sum(z)+(n-len(a))*z[-1]
for r,(j,k) in TARGETS.items():
    count=0
    for a in patterns(4):
        if sum(a)<=r or a in EXCEPT[r]: continue
        A,B,C=affine_bound(a); A-=36; B+=12*j; C+=12*k
        assert A>=0 and 20*A+B>=0 and 100*A+10*B+C>0,(r,a,A,B,C)
        count+=1
    small=0
    for n in (8,9):
        for a in patterns(5):
            if sum(a)<=r or a in EXCEPT[r]: continue
            assert exact_bound(a,n)>3*n*n-j*n-k,(r,n,a)
            small+=1
    print(r,"unbounded polynomial checks:",count,"small-width checks:",small)
