from math import prod
from itertools import product

def layers(sides, T):
    n, *m = sorted(sides, reverse=True)
    d=len(sides); A=prod(m); R=T-1; H=0; used=0
    lo, hi=0, 2*A+1
    while hi-lo>1:
        x=(hi+lo)//2
        if x**d>=2**d*A: hi=x
        else: lo=x
    R0=hi
    while R>=R0:
        Q=prod((a+R-1)//R for a in m)
        assert Q<=R//2
        q=next(q for q in range(1,Q+1)
               if q>=prod((a+2*(R-q+1))//(2*(R-q+1)+1) for a in m))
        L=2*(R-q+1)+1
        assert q==prod((a+L-1)//L for a in m)
        loss=sum((2*r+1)**d-L**d for r in range(R-q+1,R+1))
        assert 0<=loss<=2*d*6**(d-1)*A*q
        H+=L; used+=q; R-=q
    assert used+R+1==T
    S=sum((2*r+1)**d for r in range(T))
    assert S<=prod(a+2*T for a in m)*H+(2*d*6**(d-1)+6**d)*A*T
    return H

if __name__=='__main__':
    cases=0
    for d in range(1,6):
        for sides in product(range(2,12),repeat=min(d,3)):
            if tuple(sorted(sides))!=sides: continue
            sides=sides+(sides[-1],)*max(0,d-3)
            for T in range(1,min(sides)+1):
                layers(sides,T); cases+=1
    for d in range(2,7):
        for n in (30,50,100,200,500,1000):
            T=1
            while sum((2*r+1)**d for r in range(T))<n**d: T+=1
            low=T
            while T<=n and layers((n,)*d,T)<n: T+=1
            if T<=n: print(d,n,low,T)
    print('finite layer inequalities checked:',cases)
