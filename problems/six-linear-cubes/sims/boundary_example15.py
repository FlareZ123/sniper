from math import isqrt
from collections import defaultdict

A=1; B=18; c=(1,9,12,15)
alpha=(1,18,-1,-9,-12,-15)
assert A**3+B**3==sum(w**3 for w in c)
Y=B**3*2668
assert Y==15559776 and 162*310**2>Y and 2*310**3>3*Y
def possibilities(m,w):
    h=isqrt(m*m//w)
    r=(w*m)%B
    return range(-h+(r+h)%B,h+1,B)
def sols(m):
    d=defaultdict(list)
    a,b,e,f=map(lambda w:possibilities(m,w),c)
    for i in a:
        for j in b:
            q=i*i+9*j*j
            if q<=m*m: d[i+81*j,q].append((i,j))
    for k in e:
        for l in f:
            q=12*k*k+15*l*l
            if q<=m*m:
                for i,j in d.get((m-144*k-225*l,m*m-q),[]):
                    num=-m**3+i**3+j**3+k**3+l**3
                    assert num%B**3==0
                    N=num//B**3
                    bb=(0,m,*((z-w*m)//B for z,w in zip((i,j,k,l),c)))
                    assert sum(a*a*b for a,b in zip(alpha,bb))==0
                    assert sum(a*b*b for a,b in zip(alpha,bb))==0
                    assert sum(b**3 for b in bb)==N
                    yield N,bb
solutions=[(N,bb) for m in range(1,310) for N,bb in sols(m) if N and abs(N)<=2668]
assert sorted(N for N,bb in solutions)==sorted([-210,-227,-344,-379,-775,-1036,-1547,-1197,-1680,-1512,-1816,-2385,-2653,-2668])
assert [(N,bb) for N,bb in solutions if N%9 in (4,5)]==[(-2668,(0,254,-9,-124,-172,-211))]
print("PASS: 309 normalized slices, 14 nonzero bounded solutions, unique exceptional witness up to sign")
