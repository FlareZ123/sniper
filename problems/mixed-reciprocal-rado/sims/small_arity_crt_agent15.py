"""Exact replay of small-arity CRT constructions (standard library)."""
from fractions import Fraction
from math import gcd,lcm
from random import Random

def crt(a,A,b,B):
    g=gcd(A,B)
    assert (b-a)%g==0
    z=((b-a)//g*pow(A//g,-1,B//g))%(B//g) if B//g>1 else 0
    L=lcm(A,B); x=(a+A*z)%L
    return x or L

def fifth_root(n):
    lo,hi=0,1
    while hi**5<=n:hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if m**5<=n:lo=m
        else:hi=m
    return lo

def bound(n,coeff):
    x=fifth_root(n**4)
    return coeff*(x+(x**5<n**4))

def check_pair(n,y,S,d,e,s):
    assert 0<s<n
    assert 0<d<e<=y*n+S
    assert Fraction(s,d)+Fraction(n-s,e)==Fraction(1,y)

def k2(n,t,S=None):
    u=t+2
    assert t>=7 and t%30==3
    if n%2:
        A=2*t*(t-2);B=2*u*(u-1)
        assert gcd(A,B)==2
        x=crt(2*(u-1)*n,B,(t-2)*n-1,A)
        assert (x+1)%(t-2)==0 and x%(2*(u-1))==0
        j=(x+1)//(t-2);z=x//(2*(u-1))
        assert j%2==1 and (n-j)%t==0 and (n-z)%u==0
        h=(n-j)//t;m=2*h+j
        d1,e1,s1=2*m,t*m,j
        h=(n-z)//u;m=h+z
        d2,e2,s2=2*m,2*u*m,z
    else:
        A=2*t*(t-4);B=4*u*(u-1)
        assert gcd(A,B)==2
        j0=(n*pow(2,-1,t))%t
        if j0%2==0:j0+=t
        x=crt(4*(u-1)*(n//2),B,(t-4)*j0-1,A)
        assert (x+1)%(t-4)==0 and x%(4*(u-1))==0
        j=(x+1)//(t-4);z=x//(4*(u-1))
        assert j%2==1 and (n-2*j)%t==0 and (n//2-z)%u==0
        h=(n-2*j)//t;m=2*h+j
        d1,e1,s1=4*m,t*m,2*j
        h=(n//2-z)//u;m=h+z
        d2,e2,s2=4*m,4*u*m,2*z
    assert e1==e2+1==2*n+x+1
    assert 0<x<=lcm(A,B)<=4*t*t*u*u
    assert max(s1,s2)<=8*t*u*u+2
    assert max(d1,d2)*t<=8*n+16*t*t*u*u+4*t
    if S is None:S=8*n//t+16*t*u*u+4+4*t*t*u*u+1
    for d,e,s in [(d1,e1,s1),(d2,e2,s2)]:
        check_pair(n,2,S,d,e,s)
        assert d%4==2*(n%2) and d<=S and d<2*n
    return (d1,e1,s1),(d2,e2,s2)

def k3_caseIII(n,t,S=None):
    assert n%2==0 and t>=5 and t%30==5
    u=t+2
    A=t*(t-3);B=u*(u-3)
    assert gcd(A,B)==2
    x=crt((u-3)*n,B,(t-3)*n-2,A)
    assert (x+2)%(t-3)==0 and x%(u-3)==0
    j=(x+2)//(t-3);z=x//(u-3)
    assert (n-j)%t==0 and (n-z)%u==0
    h=(n-j)//t;m=3*h+j
    d1,e1,s1=3*m,t*m,j
    h=(n-z)//u;m=3*h+z
    d2,e2,s2=3*m,u*m,z
    assert e1==e2+2==3*n+x+2
    assert u<=2*t and 0<x<=lcm(A,B)<=2*t**4
    assert max(j,z)<=t*u*u+1
    assert 2*max(d1,d2)*t<=18*n+6*t*t*u*u+6*t
    if S is None:S=18*n//t+6*t*u*u+6+t*t*u*u+2
    for d,e,s in [(d1,e1,s1),(d2,e2,s2)]:
        check_pair(n,3,S,d,e,s)
        assert d%3==0 and 2*d<=S and 2*d<3*n
    return (d1,e1,s1),(d2,e2,s2)

def k3_caseIV(n):
    assert n%2==0 and n>=50000
    t,u=9,13;A=t*(t-2);B=u*(u-2)
    assert gcd(A,B)==1
    x=crt((u-2)*n,B,(t-2)*n-2,A)
    assert (x+2)%(t-2)==0 and x%(u-2)==0
    j=(x+2)//(t-2);z=x//(u-2)
    h=(n-j)//t;m=2*h+j
    d1,e1,s1=2*m,t*m,j
    h=(n-z)//u;m=2*h+z
    d2,e2,s2=2*m,u*m,z
    assert e1==e2+2==2*n+x+2 and e1<=3*n
    for d,e,s in [(d1,e1,s1),(d2,e2,s2)]:
        check_pair(n,2,n,d,e,s)
        assert d%2==0 and 2*d<=n
    return (d1,e1,s1),(d2,e2,s2)

def main():
    count=0
    for t in (33,63,93,123):
        P=2*t*(t+2)
        n0=1000000*t**3
        for r in range(P):
            n=n0+r
            k2(n,t);count+=1
    count3=0
    for t in (35,65,95,125):
        P=2*t*(t+2);n0=1000000*t**3
        for r in range(0,P,2):
            k3_caseIII(n0+r,t);count3+=1
    count4=0
    for r in range(2*9*13):
        n=100000+r
        if n%2==0:k3_caseIV(n);count4+=1
    rng=Random(154)
    samples=[60**5,60**5+1,61**5-1,61**5]
    for x in range(60,300):samples.extend((x**5-1,x**5,x**5+1))
    samples=[n for n in samples if n>=60**5]+[rng.randrange(60**5,10**40) for _ in range(2000)]
    for n in samples:
        x=fifth_root(n);t=x-(x-3)%30
        assert 2*t>=x and t>=33
        k2(n,t,bound(n,20))
        if n%2==0:
            t=x-(x-5)%30
            assert 2*t>=x and t>=35
            k3_caseIII(n,t,bound(n,40));k3_caseIV(n)
    print('PASS',count,'k=2 fixed-parameter residues;',count3,'k=3 case III residues;',count4,'k=3 case IV residues;',len(samples),'power-law samples')

if __name__=='__main__':main()
