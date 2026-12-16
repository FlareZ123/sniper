#!/usr/bin/env python3
"""Exact all-even exclusion for a^b=b^c+c^a, a>b>c>1.
Requires analytic reduction b<6000000, v2(a)=u<v=v2(b)<=22,
L=bu=cv<R=aw and pairwise coprime odd parts; see manuscript.
"""
from math import gcd
Q = 1 << 56
# Here n<300000000 has bit_length <=29; error <30*120=3600.
E = 3600

def v2(n):
    return (n & -n).bit_length() - 1

def atanh_lower(num, den):
    z = Q * num // den
    z2 = z*z//Q
    p = z
    s = 0
    for j in range(20):
        s += p//(2*j+1)
        p = p*z2//Q
    return 2*s

L2 = atanh_lower(1,3)

def log_lower(n):
    k = n.bit_length()-1
    h = 1 << k
    return k*L2 + atanh_lower(n-h,n+h)

def ceil_div(a,b):
    return (a+b-1)//b

pairs = []
near = []
modpass = []
for v in range(2,23):
    for u in range(1,v):
        r,s = v2(u),v2(v)
        u0,v0 = u >> r,v >> s
        g = gcd(u0,v0)
        w = v-s+r
        b,c = (1<<v)*(v0//g),(1<<w)*(u0//g)
        if not (1<c<b<6000000):
            continue
        assert v2(b)==v and v2(c)==w and b*u==c*v
        pairs.append((u,v,w,b,c))
        cap=2*b*b if b<7 else 2*b*(b.bit_length()+1)
        assert cap<300000000
        # Progression a=2^u mod 2^(u+1), with a>b and a*w>b*u.
        step=1<<(u+1)
        residue=1<<u
        lo=max(b+1,b*u//w+1,2*b+1 if c==2 else 0)
        lo=lo+(residue-lo)%step
        if lo>cap:continue
        n=(cap-lo)//step+1
        lc=log_lower(c)
        T=ceil_div(2*Q,b**min(b-c,3))
        def interval(a):
            z=a*lc-b*log_lower(a)
            return z-b*E,z+a*E
        left,right=0,n
        while left<right:
            mid=(left+right)//2
            _,H=interval(lo+mid*step)
            if H<=-T:
                left=mid+1
            else:
                right=mid
        # Every index smaller than left has been excluded by monotonicity.
        for i in range(left,n):
            a=lo+i*step
            L,H=interval(a)
            if L>=0:break
            if H<=-T:continue
            near.append((a,b,c,u,v,w))
            A,B,C=a>>u,b>>v,c>>w
            if gcd(A,B)>1 or gcd(A,C)>1 or gcd(B,C)>1:continue
            # After dividing out 2^(bu), check the exact normalized equation.
            k=a*w-b*u
            assert k>0
            m=1<<64
            if (pow(A,b,m)-pow(B,c,m)-pow(2,k,m)*pow(C,a,m))%m:continue
            modpass.append((a,b,c,u,v,w))
print('parameter pairs',len(pairs))
print('interval candidates',len(near),near)
print('primitive normalized modpass',len(modpass),modpass)
assert not modpass
