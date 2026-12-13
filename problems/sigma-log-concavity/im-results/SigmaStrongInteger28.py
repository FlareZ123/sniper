#!/usr/bin/env python3
"""Independent scaled-integer checker for A105's frozen dual certificate."""
from math import comb
from fractions import Fraction as F
import json,sys
def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0
def profile(k,t,b0,b3):
    b2=3*t-k+b0-2*b3
    return (b0,k-b0-b2-b3,b2,b3)
def lower(k,t,b):
    b0,b1,b2,b3=b; r=k-t
    if r==0: return 2**k
    N=max(0,r-2*b1,k-7*t); S=min(3*b0,3*N,b0*N)
    a,h=divmod(S,N) if N else (0,0)
    z=0
    for u in range(b0+1):
        D=choose(b0,u)
        if b1+u==0:
            z+=D*2**r; continue
        I=(N-h)*choose(b0-a,u)+h*choose(b0-a-1,u)
        Q=max(0,b0-4*b1)*choose(b0-7,u-1) if u else 0
        X=I+max(D,Q); j=X//D
        z+=max(D*2**max(1,r-b1-2*u), 2**j*(D+X-j*D))
    return z*2**b3
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def feat(b0,b3): return [1,b0,b3,b0*b0,b0*b3,b3*b3]
def moments(k,t,t2,t3):
    t1=3*k-2*t2-3*t3; t0=choose(k,2)-t1-t2-t3
    p=[t0,t1,t2,t3]
    x=k*choose(k-3,t); y=k*choose(k-3,t-3)
    xx=x+2*sum(p[i]*choose(k-6+i,t) for i in range(4))
    yy=y+2*sum(p[i]*choose(k-6+i,t-6+i) for i in range(4))
    xy=2*t0*choose(k-6,t-3)
    return [choose(k,t),x,y,xx,xy,yy]
def get_dual_rows(data,k):
    # Frozen data is keyed by k, with t indexing its rows.
    rows=data[str(k)]
    if isinstance(rows,dict): rows=[rows[str(t)] for t in range(k+1)]
    assert len(rows)==k+1 and all(len(r)==6 and all(type(x)==int for x in r) for r in rows)
    return rows
def check(data):
    f11,f12,f22,f23=F(1023,1000),F(77,76),F(10071,10000),F(237,236)
    f,g,h,s=F(1021,1000),F(201,200),F(1079,1000),F(41,40)
    B,A=F(256,243)/f23**3,F(27,16)*f23
    penalty=min((f23/f12)**2,f23/f11)
    C0,B0=F(53,50),F(104018,100000)
    assert h*f23**2*penalty*(f23/f22)**2>=C0
    c6cube=F(33,32)**2*(f23/f12)**6*(f23/f22)**3
    assert c6cube<1 and B**2*c6cube>B0**2
    assert B0>1 and A>1 and B0**56>9
    assert B0**3*A**4>=9 and B0**16*A**3>=9 and B0**30*A**2>=9
    dual_count=profiles=refined=def2_count=0
    for k in range(11,28):
        rows=get_dual_rows(data,k)
        for t in range(k+1):
            for b0 in range(k+1):
                for b3 in range(k-b0+1):
                    b=profile(k,t,b0,b3)
                    if min(b)<0: continue
                    assert dot(rows[t],feat(b0,b3))<=lower(k,t,b),(k,t,b)
                    dual_count+=1
        def total(t2,t3): return sum(dot(rows[t],moments(k,t,t2,t3)) for t in range(k+1))
        l0=total(0,0); l2=total(1,0)-l0; l3=total(0,1)-l0
        print(k,l0,l2,l3)
        n,m=2*k,3*k; rr=0
        for t2 in range(m//2+1):
            for t3 in range((m-2*t2)//3+1):
                s4=t2+3*t3; P=max(0,l0+l2*t2+l3*t3)
                for c4 in range((4*s4+2)//3,min(m,4*t2+6*t3)+1):
                    profiles+=1
                    rate=B0**n*C0**c4*s**(4*s4-c4)
                    U1=4**(2*n)*(3*f12/4)**(2*m)*(f/f12)**(2*c4)*g**(2*(4*s4-c4))*(f11/f12)**min(c4,2*(m-c4))
                    def pass_gate(x):
                        return rate>=x*x or P**6>=x**3*420**k or P**4>=x*x*U1
                    if not pass_gate(3):
                        for c6 in range(m-c4+1):
                            rr+=1
                            b22twice=min(2*c4+c6,2*(m-c4-c6))
                            U2=4**(2*n)*(3*f23/4)**(2*m)*(f/f23)**(2*c4)*g**(2*(4*s4-c4))*(f12/f23)**(2*c6)*(f22/f23)**b22twice/penalty**c4
                            Q=B**n*C0**c4*s**(4*s4-c4)*(f23/f12)**(2*c6)*(f23/f22)**(b22twice-2*c4)
                            e=6*c6+(2*max(0,c6-n) if c4==0 else 0)
                            assert P**4>=9*U2 or Q**9*F(33,32)**e>=9**9,(k,t2,t3,c4,c6)
                    if k<=14:
                        def2_count+=1
                        assert pass_gate(4) or B0**n*A**2*C0**max(0,c4-8)>=9
        refined+=rr
        print("refined",rr)
    print("PASS",dual_count,profiles,refined,def2_count)
    assert (dual_count,profiles,refined,def2_count)==(10234,94089,593,5839)
if __name__=="__main__":
    with open(sys.argv[1] if len(sys.argv)>1 else "SigmaStrongDual105.json") as f: check(json.load(f))
