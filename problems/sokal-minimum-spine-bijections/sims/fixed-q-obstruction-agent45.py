#!/usr/bin/env python3
"""Exact signed polynomial packing and Bernstein certificates, stdlib only."""
from math import comb,factorial,lcm
from fractions import Fraction


def moments(N,R,Z,q):
    g=[0]+[sum(q**j for j in range(i)) for i in range(1,N+1)]
    states=[{(0,0):1}]+[{} for _ in range(N)];rows=[states[0]]
    for n in range(N):
        new=[{} for _ in range(N+1)]
        for i,s in enumerate(states):
            if not s:continue
            for p in range(min(i,Z)+1):
                c=comb(i,p)
                for h in range(min(i-p,R)+1):
                    dest=new[i+1-p-h]
                    for (r,z),w in s.items():
                        if r+h<=R and z+p<=Z:
                            e=(r+h,z+p);dest[e]=dest.get(e,0)+c*w
                    c*=g[i-p-h]
        total={}
        for s in new:
            for e,c in s.items():total[e]=total.get(e,0)+c
        rows.append(total);states=new
    return rows


def det(M,I,J,R,Z):
    k=len(I);dp={0:{(0,0):1}}
    for i in range(k):
        nxt={}
        for mask,c in dp.items():
            for j in range(k):
                if mask>>j&1:continue
                sign=(-1)**((mask>>(j+1)).bit_count())
                d=nxt.setdefault(mask|(1<<j),{})
                for (r,z),w in c.items():
                    for (h,p),b in M[I[i]+J[j]].items():
                        if r+h<=R and z+p<=Z:
                            e=(r+h,z+p);d[e]=d.get(e,0)+sign*w*b
        dp={m:{e:v for e,v in c.items() if v} for m,c in nxt.items()}
    return dp[(1<<k)-1]


def polynomial(k,x,s=0,z=1):
    N=s+2*k-2;D=k*(k-1)+k*s;R=D-x-z
    m=moments(N,R,z,1)
    bound=factorial(k)*max(sum(row.values()) for row in m)**k
    B=1<<(bound.bit_length()+2)
    m=moments(N,R,z,B)
    v=det(m,list(range(k)),list(range(s,s+k)),R,z).get((R,z),0)
    out=[]
    while v:
        v,c=divmod(v,B)
        if c>B//2:c-=B;v+=1
        assert abs(c)<=bound
        out.append(c)
    return out


def bernstein(P,l,r):
    d=len(P)-1;D=lcm(l.denominator,r.denominator)
    L=l.numerator*(D//l.denominator);R=r.numerator*(D//r.denominator)
    LP=[L**i for i in range(d+1)];DP=[D**i for i in range(d+1)]
    W=[(R-L)**i for i in range(d+1)]
    A=[W[j]*sum(P[k]*comb(k,j)*LP[k-j]*DP[d-k] for k in range(j,d+1))
       for j in range(d+1)]
    f=[factorial(i) for i in range(d+1)]
    B=[sum(A[j]*comb(i,j)*f[j]*f[d-j] for j in range(i+1))
       for i in range(d+1)]
    return B


def test():
    specs=[(4,6,'0','9/20',12),(5,10,'9/20','27/50',31),
           (7,18,'27/50','16/25',116),(8,23,'16/25','2/3',189)]
    total=0;last=Fraction(0)
    for k,x,l,r,d in specs:
        l,r=Fraction(l),Fraction(r)
        assert l==last;last=r
        P=polynomial(k,x)
        assert len(P)==d+1
        if k==5:
            assert sum(Fraction(c,2**i) for i,c in enumerate(P))==Fraction(-516932955,2147483648)
        B=bernstein(P,l,r)
        assert all(b<0 for b in B),(k,x,l,r)
        total+=len(B)
        print(k,x,l,r,'degree',d,'negative Bernstein',len(B),flush=True)
    assert last==Fraction(2,3)
    print('PASS',total,'strictly negative exact Bernstein coefficients')


if __name__=='__main__':test()
