#!/usr/bin/env python3
"""Exact local-torus regression and isolated-level certificate; stdlib only."""
from math import comb, gcd, prod, isqrt
from fractions import Fraction

CERT = {3: [2, {2: 1}], 5: [2, {2: 2}], 7: [3, {2: 1, 3: 1}], 11: [2, {2: 1, 5: 1}], 13: [2, {2: 2, 3: 1}], 17: [3, {2: 4}], 19: [2, {2: 1, 3: 2}], 23: [5, {2: 1, 11: 1}], 41: [6, {2: 3, 5: 1}], 73: [5, {2: 3, 3: 2}], 97: [5, {2: 5, 3: 1}], 101: [2, {2: 2, 5: 2}], 109: [6, {2: 2, 3: 3}], 113: [3, {2: 4, 7: 1}], 127: [3, {2: 1, 3: 2, 7: 1}], 137: [3, {2: 3, 17: 1}], 157: [5, {2: 2, 3: 1, 13: 1}], 163: [2, {2: 1, 3: 4}], 227: [2, {2: 1, 113: 1}], 389: [2, {2: 2, 97: 1}], 443: [2, {2: 1, 13: 1, 17: 1}], 521: [3, {2: 3, 5: 1, 13: 1}], 881: [3, {2: 4, 5: 1, 11: 1}], 887: [5, {2: 1, 443: 1}], 1091: [2, {2: 1, 5: 1, 109: 1}], 2269: [2, {2: 2, 3: 4, 7: 1}], 6547: [2, {2: 1, 3: 1, 1091: 1}], 9001: [7, {2: 3, 3: 2, 5: 3}], 26189: [2, {2: 2, 6547: 1}], 31327: [6, {2: 1, 3: 1, 23: 1, 227: 1}], 52379: [2, {2: 1, 26189: 1}], 56171: [2, {2: 1, 5: 1, 41: 1, 137: 1}], 104759: [7, {2: 1, 52379: 1}], 122147: [2, {2: 1, 157: 1, 389: 1}], 225299: [2, {2: 1, 127: 1, 887: 1}], 238967: [5, {2: 1, 7: 1, 13: 2, 101: 1}], 252029: [2, {2: 2, 7: 1, 9001: 1}], 1252681: [14, {2: 3, 3: 1, 5: 1, 11: 1, 13: 1, 73: 1}], 498007229: [2, {2: 2, 521: 1, 238967: 1}], 2207223923: [2, {2: 1, 881: 1, 1252681: 1}], 24635364839: [7, {2: 1, 7: 1, 31327: 1, 56171: 1}], 302788395233: [3, {2: 5, 19: 1, 498007229: 1}], 924906283798229: [2, {2: 2, 104759: 1, 2207223923: 1}]}

def chi(a,p):
    z=pow(a%p,(p-1)//2,p)
    assert z in (1,p-1),(a,p,z)
    return int(z==p-1)

def theta(u,v,d,p):
    assert (u*u-d*v*v)%p==1
    return chi(-d if u%p==p-1 else 2*(1+u),p)

def val(n,p):
    assert n
    e=0
    while n%p==0:n//=p;e+=1
    return e

def unit_chi(q,p):
    q=Fraction(q)
    a,b=q.numerator,q.denominator
    va,vb=val(a,p),val(b,p)
    assert (va-vb)%2==0
    return chi((a//p**va)*pow(b//p**vb,-1,p),p)

def f(x):return x**4-10*x*x

def finite_checks():
    count=[0]*5
    for p in (3,7,11,13,17,19,23,29,31,37,41,43):
        inv5=pow(5,-1,p);inv10=pow(10,-1,p)
        for d in (-1,2):
            tor=[(u,v) for u in range(p) for v in range(p) if (u*u-d*v*v)%p==1]
            for u,v in tor:
                for a,b in tor:
                    assert theta(u*a+d*v*b,u*b+v*a,d,p)==theta(u,v,d,p)^theta(a,b,d,p)
                    count[0]+=1
        rootsG=[r for r in range(p) if (r*r+1)%p==0]
        rootsR=[r for r in range(p) if (r*r-2)%p==0]
        for x in range(p):
            for y in range(p):
                S=x*x+y*y;T=x*x-y*y;P=x*y;E=f(x)+f(y)
                if E%p==0:
                    a=theta((S-10)*inv10,T*inv10,-1,p)
                    b=theta((S-5)*inv5,P*inv5,2,p)
                    assert (a^b)==(chi(2,p)^(chi(-1,p)*int(x==y==0)))
                    count[1]+=1
                if (E+50)%p==0:
                    for r in rootsG:
                        # beta/(5r), with norm 1, independent of orientation
                        k=pow(5*r,-1,p)
                        assert theta((S-5)*k,P*k,2,p)==chi(2*(1-r)*inv5,p)
                        count[2]+=1
                if (E+25)%p==0:
                    for r in rootsR:
                        # alpha/(5/(4r)), with norm 1
                        assert theta(r*(S-10)*inv10,r*T*inv10,-1,p)==chi(r*pow(5*(1+r),-1,p),p)
                        count[3]+=1
        if p%4==3:
            for e in range(1,4):
                for a in range(1,12):
                    for b in range(1,12):
                        if a%p==b%p==0:continue
                        assert val(f(p**e*a)+f(p**e*b),p)==2*e
                        count[4]+=1
    # Previously omitted row really can be nonzero.
    x,y,z,w=33,11,31,23
    assert f(x)+f(y)==f(z)+f(w)
    s,t=(x*x+y*y-10)//8,(x*x-y*y)//8
    u,v=(z*z+w*w-10)//8,(z*z-w*w)//8
    G=1+Fraction(t-v,s+u)**2
    J=1-2*Fraction(x*y-z*w,x*x+y*y+z*z+w*w-10)**2
    assert unit_chi(G*J,11)==1
    print('finite checks: torus products, E rows, M rows, L rows, valuations',count)

def certificate():
    proved={2}
    for p,(a,fs) in sorted(CERT.items()):
        assert set(fs)<=proved and prod(q**e for q,e in fs.items())==p-1
        assert pow(a,p-1,p)==1
        assert all(gcd(pow(a,(p-1)//q,p)-1,p)==1 for q in fs)
        proved.add(p)
    D=19425267149948654720;x,y=258741,233593
    M=12*D+1;L=32*M-25;E=L-25
    B=lambda a:comb(a+4,4)
    assert B((x-5)//2)+B((y-5)//2)==D and B(146939)<D<B(146940)
    assert f(x)+f(y)==E
    G=[252029,924906283798229];R=[24635364839,302788395233]
    ef={2:1,3:1,163:1,2269:1,122147:2,225299:1}
    assert set(G+R+list(ef))<=proved
    assert prod(G)==M and prod(R)==L and prod(p**e for p,e in ef.items())==E
    assert len(set(G))==len(G) and len(set(R))==len(R)
    assert all(p%4==1 for p in G) and all(q%8 in (1,7) for q in R)
    cols=[2]+G+R
    def row(p,mask):return sum(chi(q,p)<<j for j,q in enumerate(cols) if mask>>j&1)
    old=[row(p,24) for p in G]+[row(q,6) for q in R]+[row(c,31) for c,e in ef.items() if c!=2 and (c%4==1 or e%2)]
    p=122147
    assert p%4==3 and ef[p]==2 and E<f(p)+f(3*p) and isqrt(M)**2!=M
    extra=row(p,31)
    assert old==[0,0,0,0,31,31,31,31] and extra==25
    def ker(rows):return [w for w in range(32) if all((w&r).bit_count()%2==0 for r in rows)]
    a,b=ker(old),ker(old+[extra])
    assert len(a)==16 and len(b)==8
    assert {w&6 for w in a}=={0,2,4,6} and {w&24 for w in a}=={0,8,16,24}
    assert {w&6 for w in b}=={0,6}
    print('Lucas nodes',len(proved),'old/new kernels',len(a),len(b),'Gaussian projection',sorted({w&6 for w in b}))
    print('PASS: exactly two ordered representations at D =',D)

if __name__=='__main__':
    finite_checks();certificate()
