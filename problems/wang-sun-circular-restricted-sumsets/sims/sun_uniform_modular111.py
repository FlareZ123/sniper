#!/usr/bin/env python3
"""Exact all-prime common-root checker without factoring integer resultants.
Every division has a unit leading coefficient. A nonunit triggers a split
m = d * (m/d), whose factors cover every prime divisor, even with repetitions.
"""
import math,sys,itertools,time
import sympy as S
from sun_uniform_pair111 import strip_poly,strip_int,equations
from sun_uniform_block111 import block_eqs,n4_eqs
from sun_uniform_common111 import t,z
sys.set_int_max_str_digits(0)

class Split(Exception):
    def __init__(self,d): self.d=d

def trim(a):
    while a and not a[-1]:a.pop()
    return a

def reduce_poly(a,m):return trim([x%m for x in a])

def invert(x,m):
    d=math.gcd(x,m)
    if d!=1:
        assert 1<d<m,(x,m,d)
        raise Split(d)
    return pow(x,-1,m)

def monic(a,m):
    if not a:return []
    k=invert(a[-1],m)
    return [(x*k)%m for x in a]

def divmod_poly(a,b,m):
    a=a[:];q=[0]*max(0,len(a)-len(b)+1)
    if not b:raise ZeroDivisionError
    k=invert(b[-1],m)
    while len(a)>=len(b):
        i=len(a)-len(b);c=a[-1]*k%m;q[i]=c
        for j,x in enumerate(b):a[i+j]=(a[i+j]-c*x)%m
        trim(a)
    return trim(q),a

def gcd_poly(a,b,m):
    while b:a,b=b,divmod_poly(a,b,m)[1]
    return monic(a,m)

def modular_check(polys,m,bound):
    """Return unresolved branches; [] excludes all high odd-order roots."""
    if m==1:return []
    try:
        g=[]
        for p in polys:
            h=reduce_poly(p,m)
            if not h:continue
            g=gcd_poly(g,h,m)
            if len(g)==1:return []
        if not g:return [(m,[])]
        for h in [[0,1]]+[[-1]+[0]*(j-1)+[1] for j in range(1,bound+1)]:
            h=reduce_poly(h,m)
            while len(g)>1:
                d=gcd_poly(g,h,m)
                if len(d)<=1:break
                g,rem=divmod_poly(g,d,m);assert not rem
        if m==42443 and len(g)==2:
            assert all(m%d for d in range(2,math.isqrt(m)+1))
            root=(-g[0]*pow(g[1],-1,m))%m
            odd=m-1
            while odd%2==0:odd//=2
            if pow(root,odd,m)!=1:
                print("odd order excluded",m,root,flush=True);return []
        return [] if len(g)<=1 else [(m,g)]
    except Split as e:
        return modular_check(polys,e.d,bound)+modular_check(polys,m//e.d,bound)

def coefficients(p):return list(reversed([int(x) for x in p.all_coeffs()]))

def check(r,kind='pair'):
    start=time.time()
    es=equations(r,limit=20) if kind=='pair' else (block_eqs(r,3,limit=30) if kind=='block' else n4_eqs(r,limit=24))
    if kind=='block':es.sort(key=lambda p:(p.degree(t)+p.degree(z),len(p.terms())))
    rs=[]; G=0; raw=[]; unresolved=[]
    for i,j in itertools.combinations(range(len(es)),2):
        h=S.resultant(es[i].as_expr(),es[j].as_expr(),t)
        if h==0:continue
        p=strip_poly(h,r,(z,))
        if p.LC()<0:p=-p
        if p.degree()==0:
            assert strip_int(p.LC(),4*r)==1
            print('PASS',kind,r,'constant projection',i,j,'seconds',time.time()-start,flush=True);return
        if p in rs:continue
        print('projection',len(rs),i,j,'degree',p.degree(),flush=True)
        if G==0 or G.bit_length()>640:
            for k,q in enumerate(rs):
                h2=int(p.resultant(q))
                if h2:
                    G=strip_int(math.gcd(G,abs(h2)),4*r)
                    print('integer resultant',len(rs),k,'remainder digits',len(str(G)),flush=True)
                    if G.bit_length()<=640:break
        rs.append(p);raw.append(coefficients(p))
        if G==1:
            print('PASS',kind,r,'smooth gcd','seconds',time.time()-start,flush=True);return
        if G and G.bit_length()<=640:
            unresolved=modular_check(raw,G,4*r)
            print('modular branches',[(str(m),len(g)-1) for m,g in unresolved][:20],flush=True)
            if not unresolved:
                print('PASS',kind,r,'modular root exclusion','seconds',time.time()-start,'modulus',G,flush=True);return
            G=math.lcm(*(m for m,g in unresolved))
    print('FAIL',kind,r,'unresolved',unresolved,'modulus',G,flush=True);raise SystemExit(1)

if __name__=='__main__':check(int(sys.argv[1]),sys.argv[2] if len(sys.argv)>2 else 'pair')
