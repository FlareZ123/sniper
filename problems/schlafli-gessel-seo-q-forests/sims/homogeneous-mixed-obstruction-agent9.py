#!/usr/bin/env python3
"""Exact diagnostics for homogeneous Newton mixed-row obstruction.

No third-party packages. Analytic family proved in accompanying note.
"""
from math import comb, factorial
from fractions import Fraction


def mul(a,b,D):
    z=[0]*(D+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:D+1-i]):
                z[i+j]+=x*y
    return z


def qpow(n,D):
    return [comb(n,j) if j<=n else 0 for j in range(D+1)]


def rows(d,b,D):
    """All coefficients of J_{d,b} in N basis, modulo r^(D+1)."""
    row=[[0]*(D+1) for _ in range(d+2*b+1)]
    row[d][0]=1
    for h in range(d,d+b):
        new=[[0]*(D+1) for _ in row]
        for v,a in enumerate(row):
            if not any(a):
                continue
            diagonal=[x-y for x,y in zip(qpow(2*v,D),qpow(h,D))]
            rise=[x+y for x,y in zip(qpow(v,D),qpow(v+1,D))]
            for w,f in ((v,diagonal),(v+1,rise),(v+2,[1]+[0]*D)):
                if w>=len(new):
                    assert not any(mul(a,f,D))
                    continue
                for j,x in enumerate(mul(a,f,D)):
                    new[w][j]+=x
        row=new
    return row


def falling(d,j):
    return factorial(d)//factorial(d-j) if 0<=j<=d else 0


def matching_lead(d,b,v):
    k=v-d
    z=d+b-v
    if k<0 or z<0:
        return 0
    return 2**k*sum(comb(b,z-p)*falling(d,z-p)*comb(k+p,2*p)*factorial(2*p)//(2**p*factorial(p))
                    for p in range(min(k,z)+1))


def numeric_row(d,b,q):
    row={d:1}
    for h in range(d,d+b):
        new={}
        for v,a in row.items():
            for w,f in ((v,q**(2*v)-q**h),(v+1,q**v+q**(v+1)),(v+2,1)):
                new[w]=new.get(w,0)+a*f
        row=new
    return row


def det3(a):
    return sum(a[0][j]*(a[1][(j+1)%3]*a[2][(j+2)%3]-a[1][(j+2)%3]*a[2][(j+1)%3]) for j in range(3))


def main():
    count=0
    for d in range(8):
        for b in range(9):
            row=rows(d,b,b)
            for v in range(max(d,(d+b+1)//2),d+b+1):
                z=d+b-v
                assert all(x==0 for x in row[v][:z])
                assert row[v][z]==matching_lead(d,b,v)>0
                count+=1
    print('matching-leading checks',count)
    for v in range(6,13):
        D=2*v-4
        a=rows(v,v-2,D);b=rows(0,2*v-1,D)
        det=[x-y for x,y in zip(mul(a[v],b[v+1],D),mul(a[v+1],b[v],D))]
        expected=Fraction(factorial(v),2)*Fraction(2*factorial(2*v-1),factorial(v-1))*(Fraction(2*(v-1),3)-Fraction((v-2)*(v+5),12))
        assert all(x==0 for x in det[:D]) and det[D]==expected<0
        print('infinite-family v=',v,'degree',D,'coefficient',det[D])
    for q,expected in [(1,2560),(2,-427367686080),(3,-53082429309804741120)]:
        mat=[[numeric_row(d,b,q).get(v,0) for v in (5,6,7)] for d,b in ((0,4),(1,4),(3,3))]
        assert det3(mat)==expected
        print('ordered 3-minor at q=',q,':',expected)
    a=rows(6,4,8);b=rows(3,8,8)
    c=[x-y for x,y in zip(mul(a[6],b[7],8),mul(a[7],b[6],8))]
    assert c==[0]*8+[-1814400]
    print('ordered 2-minor with d2=3:',c[-1])
    print('PASS')


if __name__=='__main__':
    main()
