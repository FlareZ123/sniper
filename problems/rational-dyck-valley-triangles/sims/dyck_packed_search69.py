#!/usr/bin/env python3
"""Exact packed h-triangle recurrence and full-row growing-defect census.
All coefficients and root isolations are exact (SymPy rational intervals).
"""
from math import comb
from collections import Counter
from time import monotonic
import sympy as sp

BOXES=[(60,36),(90,36),(100,60),(70,50),(175,50),(105,60),(140,60),
       (120,70),(168,70),(150,90),(225,90),(150,80),(180,84)]

def packed_h(B,A):
    if B<A:A,B=B,A
    W=A+B+((A+1)*(B+1)).bit_length()+5
    stride=(A+1)*W
    h=[0]*(A+1);h[0]=1;ch=h.copy()
    for x in range(1,B+1):
        nh=[0]*(A+1);ph=0
        for y in range(1,A+1):
            if y>=2:ph+=h[y-2]
            if (x==B and y==A) or (x<B and y<A and A*x<=B*y):
                off=ph+ch[y-1]-h[y-1]
                assert off>=0
                if (x,y)!=(B,A):off<<=W
                nh[y]=(h[y-1]+off)<<stride
        for y in range(1,A+1):ch[y]+=nh[y]
        h=nh
    mask=(1<<W)-1; z=h[A]>>stride
    rows=[]
    for i in range(A):
        a=[]
        for j in range(A+1):
            a.append(z&mask);z>>=W
        while a and not a[-1]:a.pop()
        rows.append(a)
    assert z==0
    return rows

def direct(B,A):
    if B<A:A,B=B,A
    h=[Counter() for _ in range(A+1)];h[0][(0,0)]=1;ch=[v.copy() for v in h]
    for x in range(1,B+1):
        nh=[Counter() for _ in range(A+1)];ph=Counter()
        for y in range(1,A+1):
            if y>=2:ph.update(h[y-2])
            if (x==B and y==A) or (x<B and y<A and A*x<=B*y):
                off=ph+(ch[y-1]-h[y-1]);mark=(x,y)!=(B,A)
                nh[y]=Counter({(i+1,j):v for (i,j),v in h[y-1].items()})+Counter({(i+1,j+mark):v for (i,j),v in off.items()})
        for y in range(1,A+1):ch[y].update(nh[y])
        h=nh
    rows=[]
    for i in range(A):
        p=[h[A][i+1,j] for j in range(A+1)]
        while p and not p[-1]:p.pop()
        rows.append(p)
    return rows

def reduced(p):
    while p and not p[0]:p=p[1:]
    return p

def newton(p):
    d=len(p)-1
    for k in range(1,d):
        if p[k]**2*k*(d-k)<p[k-1]*p[k+1]*(k+1)*(d-k+1):return k
    return None

def pf3(p):
    def c(k):return p[k] if 0<=k<len(p) else 0
    for k in range(len(p)):
        a,b,d,e,f=c(k),c(k-1),c(k+1),c(k-2),c(k+2)
        det=a*a*a-2*a*b*d+b*b*f+e*d*d-e*a*f
        if det<0:return k,det
    return None

def isolate(p):
    x=sp.Symbol('x');q=sp.Poly.from_list(p[::-1],x)
    roots=q.intervals()
    return sum(mult for _,mult in roots),roots

def witness():
    R=packed_h(20,8)
    ps=[reduced(R[8-e-1]) for e in [1,2]]
    assert ps==[[6,186,1400,3568,3270,894],[5,144,1021,2326,1511]]
    x=sp.Symbol('x')
    for p,expected in zip(ps,[2,3]):
        q=sp.Poly.from_list([(-1)**k*v for k,v in enumerate(p)][::-1],x)
        assert q.count_roots(0,sp.Rational(5,12))==expected
        assert q.count_roots(0,sp.oo)==q.degree()
    print('PASS exact adjacent-defect noninterlacing witness')

def main():
    for A in range(2,16):
        for B in range(A,21):assert packed_h(B,A)==direct(B,A),(B,A)
    for A in range(2,10):
        assert packed_h(2*A,A)[A-1]==[comb(A,k)*comb(A,k+1)//A for k in range(A)]
    print('PASS small dictionary crosschecks',flush=True)
    witness()
    total=roots=0
    for B,A in BOXES:
        t=monotonic();R=packed_h(B,A);q=0;z=0
        for i,p0 in enumerate(R):
            p=reduced(p0);d=len(p)-1
            if d<2:continue
            assert not newton(p) and not pf3(p),(B,A,i)
            count,iv=isolate(p)
            assert count==d and len(iv)==d,(B,A,i,d,count,len(iv),p)
            q+=1;z+=d
        total+=q;roots+=z
        print('PASS',B,A,q,z,'seconds',round(monotonic()-t,2),flush=True)
    print('TOTAL',total,'polynomials',roots,'simple negative roots')
    assert (total,roots)==(797,27102)

if __name__=='__main__':main()
