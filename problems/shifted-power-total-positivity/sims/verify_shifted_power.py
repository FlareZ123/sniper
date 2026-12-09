#!/usr/bin/env python3
"""Exact seven-transition certificate for Vishnyakova Conjecture 5.8."""
from fractions import Fraction as F

def trim(p):
    p=list(p)
    while p and p[-1]==0:
        p.pop()
    return p

def deriv(p):
    return [i*p[i] for i in range(1,len(p))]

def poly(n,c):
    p=[F(1)]
    for _ in range(n):
        q=[F(0)]*(len(p)+1)
        for k,a in enumerate(p):
            q[k]+=(k-c)*a
            q[k+1]-=(k+1)*a
        p=q
    return p

def rem(a,b):
    a=trim(a)
    while len(a)>=len(b):
        h=len(a)-len(b)
        v=a[-1]/b[-1]
        for i,x in enumerate(b):
            a[h+i]-=v*x
        a=trim(a)
    return a

def sturm(p):
    seq=[trim(p),deriv(p)]
    while True:
        t=[-a for a in rem(seq[-2],seq[-1])]
        if not t:
            return seq
        seq.append([a/abs(t[-1]) for a in t])

def val(p,x):
    s=F(0)
    for a in reversed(p):
        s=s*x+a
    return s

def sign(x):
    return (x>0)-(x<0)

def variation(s):
    s=[x for x in s if x]
    return sum(a!=b for a,b in zip(s,s[1:]))

def data(n,c):
    p=poly(n,c)
    assert val(p,0)==c**n and val(p,1)==(1+c)**n
    seq=sturm(p)
    assert [len(x)-1 for x in seq]==list(range(n,-1,-1))
    s0=[sign(val(x,F(0))) for x in seq]
    s1=[sign(val(x,F(1))) for x in seq]
    return s0,s1,variation(s0),variation(s1)

def alt(n):
    return [1 if i%2==0 else -1 for i in range(n)]

def main():
    for n,c in [(2,F(11,50)),(4,F(49,200)),(6,F(259,1000)),
                (8,F(133,500)),(10,F(27,100)),(12,F(137,500)),
                (14,F(553,2000))]:
        a,b,v,w=data(n,c)
        d,e,x,y=data(n+2,c)
        assert a==alt(n)+[-1] and b==[1]*n+[-1]
        assert d==alt(n+3) and e==[1]*(n+3)
        assert (v,w,x,y)==(n-1,1,n+2,0)
        print(n,c,(v,w),(x,y),"PASS")
    assert F(5,1)/F(12,5)**4<F(1,6)
    assert 16**2*F(2,3)**16<F(5,9)
    assert F(17,16)**2*F(2,3)<1
    print("All seven transitions and rational starting bounds PASS.")

if __name__=="__main__":
    main()
