"""Exact degree-seven witnesses. Coefficients in ascending degree order.

For q=8 use z^3=z+1; q=9 use z^2=-1. Enumerate all monic
trial divisors of degree <=3 and all normalized determinant pairs.
"""
from itertools import product
WITNESSES = [(7,4,1,[1,0,0,0,5,3,6,1]),(8,6,1,[3,0,2,6,3,3,7,1]),(9,4,4,[7,7,4,2,1,6,1,1]),(11,0,5,[2,3,7,10,0,4,4,1]),(13,9,10,[3,5,4,9,2,5,2,1]),(17,10,14,[10,13,11,5,3,8,14,1])]

def check(q,u,w,p):
    if q==8:
        add=lambda a,b:a^b
        neg=lambda a:a
        def mul(a,b):
            c=0
            while b:
                if b&1:c^=a
                b>>=1;a<<=1
                if a&8:a^=11
            return c
    elif q==9:
        add=lambda a,b:(a+b)%3+3*((a//3+b//3)%3)
        neg=lambda a:(-a)%3+3*((- (a//3))%3)
        def mul(a,b):
            x,y=a%3,a//3;z,t=b%3,b//3
            return (x*z-y*t)%3+3*((x*t+y*z)%3)
    else:
        add=lambda a,b:(a+b)%q
        neg=lambda a:(-a)%q
        mul=lambda a,b:a*b%q
    A=[[add(a,b) for b in range(q)] for a in range(q)]
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    S=[[add(a,neg(b)) for b in range(q)] for a in range(q)]
    a=lambda x,y:A[x][y];m=lambda x,y:M[x][y];s=lambda x,y:S[x][y]
    for d in range(q):
        assert a(m(a(d,u),a(d,u)),a(d,1))!=0 and a(m(d,d),d)!=w
    for k in (1,2,3):
        for g in product(range(q),repeat=k):
            rem=p[:]
            for i in range(7,k-1,-1):
                b=rem[i]
                for j in range(k):rem[i-k+j]=s(rem[i-k+j],m(b,g[j]))
            assert any(rem[:k]), (q,g)
    for c,C,e,b in product(range(q),repeat=4):
        E=s(a(a(e,C),1),p[6])
        if s(s(m(a(C,1),e),m(a(c,u),E)),1)!=p[5]:continue
        B=a(a(a(p[4],C),u),m(w,E))
        AA=a(a(s(a(s(p[3],c),m(u,C)),m(B,e)),w),m(b,E))
        aa=s(s(m(B,c),m(b,C)),p[1])
        if s(s(s(m(AA,e),m(w,C)),b),m(aa,E))!=p[2]:continue
        assert s(m(AA,c),m(aa,C))!=p[0],(q,c,C,e,b)
    print(f'q={q}: PASS ({q**4} pairs; {q+q**2+q**3} trial divisors)')
if __name__=='__main__':
    for row in WITNESSES:check(*row)
