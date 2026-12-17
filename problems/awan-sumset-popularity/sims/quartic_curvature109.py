#!/usr/bin/env python3
"""Independent exact checks for #6612 and the three-point curvature theorem.
No external packages. The all-height proof is in the accompanying manuscript.
"""
from fractions import Fraction as F
from math import gcd, isqrt, comb
from itertools import combinations
import random


def f(x): return x**4 - 10*x*x

def level(x,y):
    z=f(x)+f(y)+18
    assert z%384==0
    return z//384


def divisors(n):
    n=abs(n); assert n
    out=[1]; p=2
    while p*p<=n:
        if n%p==0:
            powers=[]; q=1
            while n%p==0:
                n//=p; q*=p; powers.append(q)
            out += [a*b for a in out[:] for b in powers]
        p=3 if p==2 else p+2
    if n>1: out += [a*n for a in out[:]]
    return out


def collision(x,y,z,w):
    assert x>z>=w>y>=5 and all(v%2 for v in (x,y,z,w))
    assert f(x)+f(y)==f(z)+f(w)
    r,s=(x-z)//2,(w-y)//2
    m,n=(x+z)//2,(w+y)//2
    assert 0<r<s and r*m*(m*m+r*r-5)==s*n*(n*n+s*s-5)
    g,d=gcd(r,s),gcd(m,n); R,S=r//g,s//g; u,v=m//d,n//d
    A,B=R*(r*r-5),S*(s*s-5)
    K,L=R*u**3-S*v**3,B*v-A*u
    C=R*B**3-S*A**3
    assert 0<C<=2*s**10 and K and d*d*K==L and C%K==0
    U,V=(x+y)//2,(x-y)//2; Up,Vp=(z+w)//2,(z-w)//2
    t=Up-U; P=U+Up; Q=V*V-Vp*Vp; R2=V*V+Vp*Vp
    W=U*U+3*V*V-5; Wp=Up*Up+3*Vp*Vp-5; k=W-Wp
    X=8*t*P-k; M=3*k*(k*k+64*t**4-320*t*t)
    assert t>0 and k>0 and X>0 and 3*Q==t*P+k
    assert 2*X*R2==3*k*P*P+40*t*P+3*k*t*t-20*k
    assert X*(128*t*t*R2-3*k*X-6*k*k-320*t*t)==M
    if V*8<=x and M: assert x**6<20160*V**10
    return t,k


def reconstruct(t,k):
    M=3*k*(k*k+64*t**4-320*t*t)
    assert M
    out=set()
    for X in divisors(M):
        P,rem=divmod(X+k,8*t)
        if rem or P<=t or (P-t)%2: continue
        Q,rem=divmod(t*P+k,3)
        if rem: continue
        R,rem=divmod(3*k*P*P+40*t*P+3*k*t*t-20*k,2*X)
        if rem or R<Q or (R-Q)%2: continue
        v2,wp2=(R+Q)//2,(R-Q)//2
        v,wp=isqrt(v2),isqrt(wp2)
        if v*v!=v2 or wp*wp!=wp2: continue
        u,up=(P-t)//2,(P+t)//2
        row=(u+v,u-v,up+wp,up-wp)
        x,y,z,w=row
        if not (x>z>=w>y>=5 and all(j%2 for j in row)): continue
        if f(x)+f(y)!=f(z)+f(w): continue
        assert collision(*row)==(t,k)
        out.add(row)
    return out


def pell_checks():
    reduced=[]
    for b in range(-6,7):
        A=isqrt(65*b*b+40)
        if A*A==65*b*b+40 and A%5==0: reduced.append((A,b))
    assert reduced==[(25,-3),(25,3)]
    seen=[]
    for seed,expected in [((5,3),[148,42,136,148,42,136]),((21,13),[136,42,148,136,42,148])]:
        a,b=seed; residues=[]
        for i in range(24):
            assert 5*a*a-13*b*b==8
            U=(24*b*b-1)//5
            row=(U+2*a,U-2*a,U+2+2*b,U+2-2*b)
            assert collision(*row)==(2,16)
            D=level(*row[:2]); residue=D%257; residues.append(residue)
            assert pow((384*residue+16)%257,128,257)==256
            a,b=129*a+208*b,80*a+129*b
            if i==5: assert (a%257,b%257)==(seed[0]%257,seed[1]%257)
        assert residues==expected*4
        seen+=residues
    return len(seen)


def derivative_checks():
    checks=0
    for H in (10,11,17,50,100,1000,10**9):
        e=F(1,H*H)
        for j in range(101):
            v=F(7,8)+F(j,800)
            p=8*v**4-20*e*v*v+(1-5*e)**2
            dp=32*v**3-40*e*v; ddp=96*v*v-40*e; dddp=192*v
            A=25*e*e-20*e+2; B=8*v**4-(1-5*e)**2
            num=4*p*p*dddp-6*p*dp*ddp+3*dp**3
            assert num==-384*v*A*B
            assert 5<=p<=9 and F(9,5)<=A<=2 and F(18,5)<=B<=8
            # Compare squared positive magnitudes, without sqrt roundoff.
            assert 30**2*p**5 < (27*48*v*A*B)**2 < 500**2*p**5
            if j==100:
                sqrtp=3-5*e
                g2=-176+27*(2*p*ddp-dp*dp)/(4*sqrtp**3)
                assert g2==-100*e*(27+18*e-85*e*e)/(3-5*e)**3
                assert -110*e<=g2<0
            checks+=1
    return checks


def g_interval(U,H,scale=10**30):
    # L=(H^2-5)^2, exact rational interval for g(U), H integer.
    P=8*U**4-20*U*U+(H*H-5)**2
    q=isqrt(P*scale*scale)
    base=90-88*U*U
    return F(base)+F(27*q,scale),F(base)+F(27*(q+1),scale)


def determinant_checks():
    rng=random.Random(109); count=0
    for H in (24,100,1000,10**6,10**12):
        for _ in range(300):
            us=sorted(rng.sample(range((7*H+7)//8,H+1),3))
            u,v,w=us; coeff=(w-v,-(w-u),v-u)
            gs=[g_interval(j,H) for j in us]
            lo=sum(c*(p[0] if c>0 else p[1]) for c,p in zip(coeff,gs))
            hi=sum(c*(p[1] if c>0 else p[0]) for c,p in zip(coeff,gs))
            prod=(v-u)*(w-v)*(w-u); z=H-u
            assert lo>0 and hi<=F(prod,2)*(F(110,H*H)+F(500*z,H))
            count+=1
    return count


def main():
    # Independent algebra and resultant reconstruction, finite exact box.
    assert divisors(360)==list(dict.fromkeys(divisors(360))) and len(divisors(360))==24
    got=set(); boxes=0
    for t in range(1,21):
        for k in range(1,101):
            if k*k+64*t**4-320*t*t==0: continue
            got |= reconstruct(t,k); boxes+=1
    assert got=={(33,11,31,23)},got
    print('nonexceptional exact parameter boxes:',boxes,'collisions:',sorted(got))
    print('Pell orbit levels:',pell_checks())
    print('exact derivative checks:',derivative_checks())
    print('exact interval determinant checks:',determinant_checks())
    # Exhaustive finite catalogue in a modest independent range, including diagonal.
    groups={}; pairs=0; collisions=0
    for x in range(5,602,2):
        for y in range(5,x+1,2):
            D=level(x,y); U=(x+y)//2; V=(x-y)//2
            for z,w in groups.get(D,[]):
                assert x>z>=w>y
                collision(x,y,z,w); collisions+=1
            groups.setdefault(D,[]).append((x,y)); pairs+=1
            # H0 = sqrt(sqrt(L)+5). Check U<=H0<=x exactly.
            L=192*D+16
            assert (U*U-5)**2<=L<=(x*x-5)**2
    assert all(len(g)<=2 for g in groups.values())
    print('literal catalogue:',pairs,'pairs,',collisions,'collisions')
    print('PASS')

if __name__=='__main__': main()
