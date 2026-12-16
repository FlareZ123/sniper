#!/usr/bin/env python3
"""Independent recurrence identity and prime-power period certificate.
Requires SymPy for symbolic check; modular diagnostics are integer-only.
"""
from math import comb, factorial
from functools import lru_cache
import sympy as sp

n,j,r=sp.symbols('n j r')
def recurrence_check(cs,r,d):
    R=sp.Poly(sum(c*(-1)**i*(n-i)*sp.prod(n-j-r-k for k in range(i))*sp.prod(n+j-l for l in range(i+1,d+1)) for i,c in enumerate(cs)),j)
    def L(P):
        return sp.Poly(-(n-j-r)*(n+j-d)*P.subs(j,j+1)/2-(2*j-1)*P,j)
    # Triangular polynomial solution over Q(n,r).
    P=sp.S(0)
    for q in reversed(range(d-1)):
        v=sp.cancel(2*(R-L(P)).nth(q+2));P+=v*j**q
    assert all(sp.cancel(x)==0 for x in (R-L(P)).all_coeffs())
    assert sp.cancel(P.subs(j,0))==0
    return sp.factor(P)


def symbolic():
    h=n-r;x=n+h
    C3=[-2*h*(2*h-1)/(n*(x-3)*(x-2)*(x-1)),
       (h**3+2*h**2*n-h**2+h*n**2-13*h*n+12*h+6*n-6)/((n-1)*(x-4)*(x-3)*(x-1)),
       (h**2*n-3*h**2+2*h*n**2-5*h*n+3*h+n**3-14*n**2+39*n-30)/((n-2)*(x-5)*(x-3)*(x-2)),
       2*(2*n-5)/((x-5)*(x-4)*(x-3))]
    C4=[3*(2111*n-8303)*(n-4)*(2*n-9)**2,
       -(n-3)*(25332*n**4-377236*n**3+1898681*n**2-3320738*n+484000),
       -2*(n-4)*(12140*n**4-118152*n**3+337063*n**2-377436*n+225720),
       1052*n**5-40656*n**4+266063*n**3-549153*n**2+49850*n+655200,
       (263*n+640)*(n-3)*(2*n-7)**2]
    C5a=[4*(210968408*n**2-1603518486*n+2343057493),
       -843873632*n**3-4039256254*n**2+144382575631*n-553812368850,
       10453330198*n**3-175111274403*n**2+798927275864*n-639098546595,
       10059264970*n**3-98879552663*n**2+170576803994*n-134993524720,
       470894110*n**3-5178116941*n**2+108179055193*n-215961878286,
       1708832970*n**3-29554327949*n**2+137453332457*n-152801514054,
       3*(569610990*n**2-3742686463*n+4740040723)]
    C5b=[(241*n-1066)*(2*n-11)*(n-5)**2,
       -482*n**5+10099*n**4-79756*n**3+285961*n**2-426904*n+149292,
       -(2*n-9)*(n-3)*(248*n**3-2229*n**2+5065*n-7134),
       -14*n**5-49*n**4-619*n**3+13174*n**2-51690*n+61248,
       -(n-3)*(n-4)*(7*n-87)*(2*n-7)]
    assert recurrence_check(C3,r,3)==2*j
    for rr,dd,cc in [(4,4,C4),(5,6,C5a),(5,4,C5b)]:
        P=recurrence_check(cc,rr,dd)
        print('symbolic recurrence',rr,dd,'PASS',str(P))
    print('uniform recurrence PASS')


def C(a,b):
    if b<0:return 0
    if a<0:return (-1)**b*comb(-a+b-1,b)
    return comb(a,b) if a>=b else 0

def bmod(n,r,mod):
    # Extend the source's positive-n formula with the 2 convention at n=0.
    v=0;f=1;j=0
    while j<=n and f%mod:
        v+=(1-2*(j%2))*f*(C(n+j,2*j)+C(n+j-1,2*j))*C(n-j,r)
        j+=1;f=f*j%mod
    return v%mod


def period_diagnostics():
    count=0
    for p in (3,5,7,11,13,17,19):
        for r in range(p**2):
            L=1
            for e in (1,2,3):
                mod=p**e;H=p**(e+L-1)
                # Existence of a witness for failure of the smaller period.
                a=(p-1)//2
                # The residues predicted by the proof suffice; no period census needed.
                candidates=[a+p*t for t in range(p)] if r<p or r//p<p-1 else [r%p+p*t for t in range(p)]
                if p==3 and r>=p:candidates=list(range(p**2))
                if e==1 and r>=p:candidates=[r-p]
                witness=False
                for v in candidates:
                    n=v+p**(e+L)*((r-v+p**(e+L)-1)//p**(e+L)+1)
                    x=bmod(n,r,mod)
                    assert (bmod(n+p*H,r,mod)-x)%mod==0
                    if (bmod(n+H,r,mod)-x)%mod:witness=True
                assert witness,(p,r,e)
                count+=1
    # Higher top digit cases, including all possible small remainders for 3.
    for p,Ls in [(3,(2,3)),(5,(2,)),(7,(2,))]:
        for L in Ls:
            for b in range(p**L):
                for a in range(1,p):
                    r=a*p**L+b
                    for e in (1,2):
                        mod=p**e;H=p**(e+L-1)
                        candidates=[r-p**L] if e==1 else []
                        if e==2:
                            vs=[b] if b>=p-1 else [(p-1)//2+p*t for t in range(1,p)]
                            candidates=[v+p**L*t for v in vs for t in range(p)]
                        witness=False
                        for v in candidates:
                            n=v+p*H*((r-v+p*H-1)//(p*H)+1)
                            x=bmod(n,r,mod)
                            assert (bmod(n+p*H,r,mod)-x)%mod==0
                            if (bmod(n+H,r,mod)-x)%mod:witness=True
                        assert witness,(p,r,e)
                        count+=1
    print('odd-prime period witnesses and upper shifts PASS',count)
    for r in range(3,9):
        n=next(n for n in range(9,18) if (bmod(n+9,r,9)-bmod(n,r,9))%9)
        print('p=3, r=',r,'n=',n,'s=2 normalized difference=',(bmod(n+9,r,9)-bmod(n,r,9))%9//3)


def two_period_diagnostics():
    count=0
    for r in range(32):
        L=max(1,r.bit_length()-1)
        for e in range(1,6):
            if r==0:t=1 if e==1 else e+1
            elif r%2==0:t=e+L
            else:t=0 if e==1 else e+L-1
            H=2**t;mod=2**e
            vals=[bmod(n,r,mod) for n in range(r+1,r+1+2*H)]
            assert vals[:H]==vals[H:],(r,e,H)
            assert H==1 or vals[:H//2]!=vals[H//2:H],(r,e,H)
            if r%2 and e==2:
                for n,v in zip(range(r+1,r+1+2*H),vals):
                    assert v==2*int(n%4==r%4 and (n&r)==r),(r,n,v)
            count+=1
    print('2-adic exact-period diagnostics PASS',count)

if __name__=='__main__':
    import sys
    if '--period-only' not in sys.argv:symbolic()
    period_diagnostics()
    two_period_diagnostics()
