from fractions import Fraction as F
from random import Random

def dot(x,y):
    return x[0]*y[0]+x[1]*y[1]

def solve(x,y,a,b):
    det=x[0]*y[1]-x[1]*y[0]
    if not det:
        raise ZeroDivisionError('singular two-vector system')
    return ((a*y[1]-x[1]*b)/det,(x[0]*b-a*y[0])/det)

def complete(A):
    n=len(A)
    assert n>=5 and all(len(row)==3 for row in A)
    a=[[F(x) for x in row] for row in A]
    u=[None]*n; v=[None]*n
    v[0]=(F(1),F(0)); v[1]=(F(0),F(1))
    lam=a[n-2][0]/a[n-2][2]
    if not lam: raise ZeroDivisionError('zero proportionality')
    v[n-2]=(lam,F(0))
    for i in range(n-5):
        u[i]=solve(v[i],v[i+1],a[i][0],a[i][1])
        v[i+2]=(F(1),(a[i][2]-u[i][0])/u[i][1])
    i=n-5; j=n-4
    u[i]=solve(v[i],v[i+1],a[i][0],a[i][1])
    u[j]=solve(v[j],v[j+2],a[j][0],a[j][2])
    v[n-3]=solve(u[i],u[j],a[i][2],a[j][1])
    i=n-3; j=n-1
    u[i]=solve(v[i],v[i+1],a[i][0],a[i][1])
    u[j]=solve(v[0],v[1],a[j][1],a[j][2])
    v[n-1]=solve(u[i],u[j],a[i][2],a[j][0])
    u[n-2]=solve(v[0],v[n-1],a[n-2][2],a[n-2][1])
    assert all(dot(u[i],v[(i+k)%n])==a[i][k] for i in range(n) for k in range(3))
    return u,v

def witness(n):
    v=[(1,0),(0,1)]+[(1,j) for j in range(2,n)]
    v[n-2]=(1,0)
    u=[(1,i+1) for i in range(n)]
    return [[dot(u[i],v[(i+k)%n]) for k in range(3)] for i in range(n)],u,v

if __name__=='__main__':
    rng=Random(471204)
    cases=passed=singular=0
    for n in range(5,101):
        a,uu,vv=witness(n)
        u,v=complete(a)
        assert u==uu and v==vv
        for _ in range(25):
            a=[[rng.randint(-1000,1000) for _ in range(3)] for _ in range(n)]
            cases+=1
            try:
                complete(a)
                passed+=1
            except ZeroDivisionError:
                singular+=1
    print('96 exact constructed witnesses; random cases:',cases,'successful:',passed,'outside chosen chart:',singular)
