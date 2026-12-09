#!/usr/bin/env python3
from fractions import Fraction as F
from math import comb, factorial

NUMS=[69334763,59412016,70235073,33383607,-39308141,68045599,-496294217,1156728012,-1824619364,1791205168,-917670749,186764899]
A=[F(n,10**8) for n in NUMS]
D=3*(len(A)-1)+1

def mul(a,b):
    out=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def marginal(a):
    d=len(a)-1
    p=[F(0)]*(2*d+2)
    for i,ai in enumerate(a):
        for j,aj in enumerate(a):
            v=ai*aj
            p[i+j+1]+=v*F(factorial(i)*factorial(j),2*factorial(i+j+1))
            for k in range(j+1):
                b=i+k+1
                for l in range(b+1):
                    p[j-k+l]+=v*comb(j,k)*F((-1)**l*comb(b,l),b)
    return mul(a,p)

def bernstein(a,lo=F(0),hi=F(1)):
    n=len(a)-1
    power=[sum(a[k]*comb(k,i)*lo**(k-i)*(hi-lo)**i for k in range(i,n+1)) for i in range(n+1)]
    return [sum(power[i]*F(comb(k,i),comb(n,i)) for i in range(k+1)) for k in range(n+1)]

def bound(a,lo=F(0),hi=F(1),parts=1):
    b=[v for j in range(parts) for v in bernstein(a,lo+(hi-lo)*F(j,parts),lo+(hi-lo)*F(j+1,parts))]
    return min(b),max(b)

def outside(a):
    p=[F(0)]*(2*len(a))
    for i,ai in enumerate(a):
        for j,aj in enumerate(a):
            v=ai*aj
            for k in range(j+1):
                b=i+k+1
                c=v*F((-1)**k*comb(j,k),2*b)
                for l in range(j-k+1):
                    p[l]+=c*comb(j-k,l)
                    p[l+b]-=c*comb(j-k,l)
    return p
def main():
    p=marginal(A); dp=[i*p[i] for i in range(1,len(p))]
    assert len(p)==35 and abs(sum(p)-1)<F(1,500000)
    lo,hi=bound(dp,parts=4); assert -F(1,100000)<lo and hi<F(1,100000)
    l0,h0=bound(A); assert l0>F(2,3) and h0<2
    l1,h1=bound(A,F(9,20),F(1,2)); assert l1>F(11,10)
    l2,h2=bound(A,F(9,10),F(1));l3,h3=bound(A,F(0),F(1,20));assert l2>F(155,100) and h3<F(73,100) and F(155,100)>F(21,10)*F(73,100)
    a1=[i*A[i] for i in range(1,len(A))]; assert bound(a1)[0]>F(1,30)
    out=outside(A); assert bound([i*out[i] for i in range(1,len(out))])[1]<0
    assert out[0]==sum(p)/sum(A) and sum(out)==0
    assert p[0]/A[0]<F(3,2) and out[0]>F(3,5)
    delta=F(1,50000); eps=F(1,100);l=F(1,20)
    error=4*delta**2+F(4,3)*(eps**2+2*eps*delta)*l*l
    gain=eps*l*l/F(42)
    gap=gain-error
    assert gap==F(1133,4375000000) and gap>F(1,5000000)
    print('PASS: all exact polynomial, monotonicity and entropy-gap checks; gap =',gap)

if __name__=='__main__':main()
