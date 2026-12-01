"""Exact replay of boundary no-go and finite Hausdorff certificates. Python 3."""
from math import comb
from fractions import Fraction
import sys

def conditional(c, N):
    p = [[1]]
    for n in range(N):
        row = [0]*(n+2)
        for k, v in enumerate(p[-1]):
            rising = 1
            for j in range(k+1, -1, -1):
                row[j] += ((c+2)*(n+1)-k)*v*comb(k+1,j)*rising
                rising *= c+k+1-j
        p.append(row)
    return p

def counts(N):
    f = [1]
    a = [1]
    for j in range(1,N+1):
        g = [(5*j-h)*v for h,v in enumerate(f)]
        e = [0]*(j+1)
        s0 = s1 = s2 = 0
        for k in range(j,-1,-1):
            h = k-1
            if h >= 0:
                v = g[h]
                s0 += v
                s1 += h*v
                s2 += h*h*v
            z = (k+1)*(s2+(5-2*k)*s1+(k-3)*(k-2)*s0)
            assert z >= 0 and z%2 == 0
            e[k] = z//2
        f = e
        a.append(sum(f))
    return a

def icbrt(n, hi):
    lo = 0
    while hi-lo>1:
        m = (lo+hi)//2
        if m**3 <= n:
            lo = m
        else:
            hi = m
    return lo

def lower_bound():
    M,S = 10000,10**10
    s = sum(icbrt(i*(M-i)*S**3//M**2,S+1) for i in range(1,M))
    assert s**3*10**6 > 148867*(M*S)**3

def certify(cur, start=0):
    """cur consists of floors or negatives of floors, scaled by a common P."""
    total = 0
    for k in range(len(cur)):
        if k >= start:
            err = 0 if k == 0 else 1 << (k-1)
            assert min(cur)>err, (k,min(cur),err)
            total += len(cur)
        cur = [u-v for u,v in zip(cur,cur[1:])]
    return total

def main(N):
    p=conditional(3,4)
    assert p==[[1],[15,5],[990,420,45],[150210,71190,11145,585],[40860720,20728620,3874140,319950,9945]]
    x=1079
    q=sum(Fraction((-1)**n*comb(4,n)*sum(v*x**k for k,v in enumerate(row))*x**(4-n),row[-1]) for n,row in enumerate(p))
    assert q==Fraction(-25642862,663)
    lower_bound()
    a=counts(N)
    assert a[:min(N+1,6)]==[1,25,2100,373500,114435000,53727381000][:min(N+1,6)]
    P=1 << (3*N+128)
    phi=[0]+[-(P*j*(4*j+1)*a[j-1]//a[j]) for j in range(1,N+1)]
    nphi=certify(phi,1)
    fact=[1]
    for k in range(1,5*N+7):
        fact.append(fact[-1]*k)
    compact=[]
    un=vn=1
    for n in range(N+1):
        compact.append(P*30*a[n]*vn//((fact[5*n+6]//fact[3*n+4])*un))
        un*=148867
        vn*=10**6
    nc=certify(compact)
    assert nphi==N*(N+1)//2 and nc==(N+1)*(N+2)//2
    print("PASS",N,"phi",nphi,"compact",nc,"boundary",q)

if __name__=="__main__":
    main(int(sys.argv[1]) if len(sys.argv)>1 else 1000)
