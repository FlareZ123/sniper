"""Exact direct-capacity certificate for the 8-row endpoint at m=23.
No optimization solver, floating arithmetic, or prior cap-envelope lemmas.
"""
from itertools import product
D=46
U=(2,14,22,0,0,0,1,7)
V=(0,0,0,2,6,32,5,1)
A=(91,615,991,101,275,1407,252,344)
N=len(A)
K=87
R=67
PURE=tuple(tuple(D*(i==j) for i in range(N)) for j in range(N))
GENS=PURE+(U,V)

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))

def capacity(a):
    if min(a)<0:return -1
    S=min(x//u for x,u in zip(a,U) if u)
    T=min(x//v for x,v in zip(a,V) if v)
    best=0
    arg=None
    for s,t in product(range(S+1),range(T+1)):
        rem=tuple(x-s*u-t*v for x,u,v in zip(a,U,V))
        if min(rem)<0:continue
        c=s+t+sum(x//D for x in rem)
        if c>best:best,arg=c,(s,t)
    return best,arg

def verify():
    assert sum(U)==sum(V)==D
    assert sum(A)-D*K+1==75
    zeros=[(s,t) for s,t in product(range(2*23),repeat=2)
           if all((s*u+t*v)%D==0 for u,v in zip(U,V))]
    assert zeros==[(0,0),(23,23)]
    assert all(46*u%D==0 and 46*v%D==0 for u,v in zip(U,V))
    assert max(s+t for s,t in product(range(46),repeat=2) if s<23 or t<23)==R
    units=tuple(tuple(int(i==j) for i in range(N)) for j in range(N))
    c=capacity(A); assert c[0]==K-1
    print('capacity(a)',c,'defect',sum(A)-D*K+1,'R',R)
    aug=[capacity(add(A,e)) for e in units]
    assert all(x[0]==K for x in aug)
    print('augmentation capacities and attaining counts',aug)
    blockers=[]
    for i,g in enumerate(GENS):
        p=sub(A,g)
        assert min(p)>=0
        results=[capacity(add(p,e)) for e in units]
        j=next(j for j,x in enumerate(results) if x[0]<K-1)
        blockers.append((i,j,results[j][0]))
    assert len(blockers)==10
    print('generator, obstructing coordinate, capacity:',blockers)
    return blockers

if __name__=='__main__':verify()
