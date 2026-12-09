#!/usr/bin/env python3
"""Exact diagnostics/certificates for dense and higher-minimum-degree detection.
No external modules. The finite s<=13 modular table is certified exhaustively.
"""
from math import comb, factorial, gcd, isqrt, prod
from functools import lru_cache

@lru_cache(None)
def stirling(n,k):
    if n==k:return 1
    if not k or k>n:return 0
    return k*stirling(n-1,k)+stirling(n-1,k-1)

@lru_cache(None)
def linear(a,b):
    if a>b:return linear(b,a)
    if not a:return int(b==1)
    return sum(stirling(a,u)*(-1)**(u-1)*factorial(u-1)*(-u)**b for u in range(1,a+1))

@lru_cache(None)
def W(h,d,a,b):
    if a>b:return W(h,d,b,a)
    if not a:return int(not b) if d!=1 else h**b
    val=0
    for r in range(1,a+1):
        for s in range(b+1):
            if (r!=s if d==0 else (r-s)%d):continue
            c=linear(r,s)
            if c:val+=comb(a-1,r-1)*comb(b,s)*h*c*W(h,d,a-r,b-s)
    return val

def coefficient(m,d,h):
    v=W(h,d,m,m)-W(h,0,m,m)
    assert v%h**2==0
    return v//h**2

def partitions(n,m=None):
    if not n:yield ();return
    if m is None:m=n
    for a in range(min(n,m),0,-1):
        for b in partitions(n-a,a):yield (a,)+b

def torsion(p,part,d):
    k=0
    while d%p==0:k+=1;d//=p
    return p**sum(min(a,k) for a in part)

def near(j,h):
    m=j+3;n=m-1
    return m*m*n*(2**n-1-n*h),m*m

def C(r):
    return sum(comb(r,x)**2*linear(x,x+1)*linear(r-x,r-x+1) for x in range(1,r))

def small_prime(p):
    return p>=2 and (p==2 or p%2==1 and all(p%d for d in range(3,isqrt(p)+1,2)))

LARGE=1757553611228852614049
FACTORS={1:[],2:[7],3:[5,23],4:[7,17,29],5:[7,101,233],6:[11467387],7:[5,23,9537673],8:[7,11,29,89,694523],9:[11,73,647,42559471],10:[7,13,4280897,11278721],11:[5,5,7,13,641,637003,1141739],12:[37,773,2297,4653012665083],13:[59,LARGE]}

def table_certificate():
    fs=[2]*5+[19,47,71,53503,210143,77047]
    assert prod(fs)==LARGE-1 and all(small_prime(q) for q in set(fs))
    assert pow(3,LARGE-1,LARGE)==1
    assert all(gcd(pow(3,(LARGE-1)//q,LARGE)-1,LARGE)==1 for q in set(fs))
    count=0
    for s,fs in FACTORS.items():
        assert prod(fs)==abs(linear(s,s+1))
        assert all(p==LARGE or small_prime(p) for p in set(fs))
        for p in set(fs):
            z=sum(stirling(s,u)*(-1)**(u-1)*factorial(u-1)*pow(-u,s+p,p*p) for u in range(1,s+1))%(p*p)
            assert z!=0,(s,p,z)
            count+=1
    return count

def ceildiv(a,b):return (a+b-1)//b

def windows(j,s,D):
    x=max(s,ceildiv(s*j,D-s));y=x+j
    l=[(i+1)*y//x-i*y//x for i in range(x)]
    assert sum(l)==y and min(l)>=1
    assert all(s<=sum(l[(i-t)%x] for t in range(s))<=D for i in range(x))
    return x,l

def differences(p,a,d):
    ps=list(partitions(a));k=1
    while p**k<d:k+=1
    ds=set()
    for i,A in enumerate(ps):
        for B in ps[:i]:
            if all(torsion(p,A,p**l)==torsion(p,B,p**l) for l in range(1,k)):
                z=torsion(p,A,d)-torsion(p,B,d)
                if z:ds.update([z,-z])
    return ds

def main():
    count=0
    for j in range(2,25):
        for h in [4,9,16,25,36,49,100,j*j,2**(j+2)]:
            m=j+3;a,b=near(j,h)
            assert coefficient(m,j,h)==a
            assert coefficient(m,j+1,h)==b
            count+=2
    print('near-dense coefficients',count)
    count=0
    for p in [3,5,7,11,13,17,19,23,29,31]:
        for k in [1,2]:
            j=p**k
            if j>50:continue
            for r in range(2,min(p,8)):
                assert coefficient(j+r,j,j*j)%p==C(r)%p
                count+=1
    print('modular residues',count)
    count=0
    for p in [2,3,5,7]:
        for a in range(2,7):
            ps=list(partitions(a))
            for i,A in enumerate(ps):
                for B in ps[:i]:
                    j=min(p**k for k in range(1,a+1) if torsion(p,A,p**k)!=torsion(p,B,p**k))
                    x,y=near(j,p**a)
                    assert x*(torsion(p,A,j)-torsion(p,B,j))!=0
                    count+=1
    print('prime-primary near cases',count)
    count=0
    for p,q,j in [(2,3,2),(3,2,3),(2,5,4),(7,2,7),(2,3,8),(2,17,16)]:
        for a in range(2,9):
            for b in range(2,9):
                x,y=near(j,p**a*q**b)
                for d in differences(p,a,j):
                    for e in differences(q,b,j+1):
                        assert x*d+y*e!=0
                        count+=1
    print('adjacent primary differences',count)
    print('certified s<=13 prime residues',table_certificate())
    count=0
    for j in range(2,101):
        for s in range(2,min(j+3,14)):
            for D in range(s+1,min(j+s+2,30)):
                windows(j,s,D);count+=1
    print('cyclic-window degree constructions',count)
    count=0
    # Direct IE for the smallest invariant orbit graphs; all other graphs use
    # the analytic cyclic-orbit proof, not finite search.
    for p,s,l in [(3,2,2),(3,3,2),(5,2,1)]:
        x=p;n=x*(1+l)
        E=[((i+t)%x,x+i*l+a) for i in range(x) for a in range(l) for t in range(s)]
        c=0
        for m in range(1<<len(E)):
            if m.bit_count()<n-1:continue
            par=list(range(n))
            def find(u):
                while par[u]!=u:u=par[u]
                return u
            for k,(u,v) in enumerate(E):
                if m>>k&1:par[find(u)]=find(v)
            if len({find(u) for u in range(n)})==1:c+=(-1)**m.bit_count()
        assert c%p==((-1)**l*(1-min(s,p)**l))%p
        count+=1
    print('direct cyclic orbit checks',count)

if __name__=='__main__':main()
