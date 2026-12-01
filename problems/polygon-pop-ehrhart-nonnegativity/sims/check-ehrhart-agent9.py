"""Exact certificate for published Question 6.4, Python 3 standard library."""
from fractions import Fraction
from math import comb, factorial, lcm

def trace_power(m,n):
    a=[[int(i==j) for j in range(m)] for i in range(m)]
    for _ in range(n):
        b=[]
        for row in a:
            weighted=0
            tail=sum(row)
            nxt=[]
            for i,v in enumerate(row,1):
                weighted+=i*v
                tail-=v
                nxt.append(weighted+i*tail)
            b.append(nxt)
        a=b
    return sum(a[i][i] for i in range(m))

def trace_newton(m,n):
    e=[1]+[comb(m+j,2*j) if j<=m else 0 for j in range(1,n+1)]
    p=[0]*(n+1)
    for i in range(1,n+1):
        p[i]=sum((-1)**(j-1)*e[j]*p[i-j] for j in range(1,i))+(-1)**(i-1)*i*e[i]
    return p[n]

def differences(n):
    d=2*n+2
    a=b=0
    row=[]
    for k in range(d+1):
        tr=trace_power(k+1,n)
        assert tr==trace_newton(k+1,n)
        a+=tr
        b+=a
        row.append(b)
    dif=[]
    while row:
        dif.append(row[0])
        row=[v-u for u,v in zip(row,row[1:])]
    return dif

def coefficients(n,dif):
    d=2*n+2
    f=factorial(d)
    out=[0]*(d+1)
    poly=[1]
    for j,c in enumerate(dif):
        scale=c*(f//factorial(j))
        for k,b in enumerate(poly):
            out[k]+=scale*b
        if j<d:
            poly=[-j*poly[0]]+[poly[k-1]-j*poly[k] for k in range(1,len(poly))]+[poly[-1]]
    return [Fraction(c,f) for c in out]

def main():
    for n in range(3,14):
        dif=differences(n)
        co=coefficients(n,dif)
        L=lcm(*range(1,2*n+3))
        S=sum((-1)**(j-1)*dif[j]*(L//j) for j in range(1,2*n+3))
        assert Fraction(S,L)==co[1]
        bad=[i for i,c in enumerate(co) if c<=0]
        print(n, 'linear', co[1], 'nonpositive indices',bad)
        if n<13:
            assert not bad
        else:
            assert bad==[1]
            assert (L,S)==(80313433200,-679077742525)
            assert co[1]==Fraction(-298495711,35302608)
            print('D_0,...,D_28:',dif)

if __name__=='__main__':
    main()
