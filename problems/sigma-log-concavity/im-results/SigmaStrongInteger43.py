#!/usr/bin/env python3
"""Independent exact replay of A105's strong subcubic profile certificate.
Source data: SigmaStrongDual105.json, Git blob c377e808a954a4828fdb7330fcfc23a362cf5f53.
Different profile enumeration (b0,b3), integer-only component bound, and
integer weighted moments. Fraction is only used for the final global rates.
"""
from math import comb
from fractions import Fraction as Q
from hashlib import sha1
from pathlib import Path
import json, sys

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def profiles(k,t):
    for b0 in range(k+1):
        for b3 in range(k-b0+1):
            b2=3*t-(k-b0-b3)-3*b3
            b1=k-b0-b3-b2
            if b1>=0 and b2>=0:
                yield b0,b1,b2,b3

def lower(k,t,b):
    b0,b1,b2,b3=b; r=k-t
    assert sum(b)==k and sum(i*v for i,v in enumerate(b))==3*t
    if r==0:return 1<<k
    N=max(0,r-2*b1,k-7*t);S=min(3*b0,3*N,b0*N)
    a,h=divmod(S,N) if N else (0,0)
    total=0
    for u in range(b0+1):
        D=C(b0,u)
        if b1+u==0:
            total+=D*(1<<r);continue
        IN=(N-h)*C(b0-a,u)+h*C(b0-a-1,u)
        QN=max(0,b0-4*b1)*C(b0-7,u-1) if u else 0
        M=IN+max(D,QN)
        j=M//D
        # Integer tangent to 2^C: sum 2^C >= 2^j*(D+sum C-jD).
        jensen=(1<<j)*(D+M-j*D)
        rank=(1<<max(1,r-b1-2*u))*D
        total+=max(rank,jensen)
    return total<<b3

def weighted_moments(k,t,tc):
    D=C(k,t)
    p0=k*C(k-3,t);p3=k*C(k-3,t-3)
    p00=p0+2*sum(tc[i]*C(k-6+i,t) for i in range(4))
    p33=p3+2*sum(tc[i]*C(k-6+i,t-6+i) for i in range(4))
    p03=2*tc[0]*C(k-6,t-3)
    return D,p0,p3,p00,p03,p33

def lower_affine(k,dual):
    assert len(dual)==k+1
    count=0; base=[0,0,0]
    for t,a in enumerate(dual):
        assert len(a)==6 and all(type(x)==int for x in a)
        for b in profiles(k,t):
            b0,b1,b2,b3=b
            f=(1,b0,b3,b0*b0,b0*b3,b3*b3)
            assert sum(x*y for x,y in zip(a,f))<=lower(k,t,b), (k,t,b,a)
            count+=1
        # t0=binom(k,2)-3k+t2+2t3; t1=3k-2t2-3t3.
        for p,(t2,t3) in enumerate(((0,0),(1,0),(0,1))):
            tc=(C(k,2)-3*k+t2+2*t3,3*k-2*t2-3*t3,t2,t3)
            base[p]+=sum(x*y for x,y in zip(a,weighted_moments(k,t,tc)))
    return (base[0],base[1]-base[0],base[2]-base[0]), count

f11,f12,f22,f23=Q(1023,1000),Q(77,76),Q(10071,10000),Q(237,236)
f,g,h,s=Q(1021,1000),Q(201,200),Q(1079,1000),Q(41,40)
B=Q(256,243)/f23**3; A=Q(27,16)*f23
B0=Q(104018,100000); C0=Q(53,50)
p=min((f23/f12)**2,f23/f11)
assert h*f23**2*p*(f23/f22)**2>=C0
C6cubed=Q(33,32)**2*(f23/f12)**6*(f23/f22)**3
assert 0<C6cubed<1 and B**2*C6cubed>B0**2
assert min(B0,A,C0,s)>1
assert B0**56>9 and B0**30*A**2>=9 and B0**16*A**3>=9 and B0**3*A**4>=9

def check(k,dual):
    (a,b,c),pcount=lower_affine(k,dual);n=2*k;m=3*k
    gcount=refined=def2=0; branches=[0]*3
    # Different loop order: count right-neighborhood triples first.
    for t3 in range(k+1):
        for t2 in range((m-3*t3)//2+1):
            s4=t2+3*t3;P=max(0,a+b*t2+c*t3)
            for c4 in range((4*s4+2)//3,min(m,4*t2+6*t3)+1):
                gcount+=1
                e=4*s4-c4
                assert e>=0
                rate=B0**n*C0**c4*s**e
                U1=4**(2*n)*(Q(3,4)*f12)**(2*m)*(f/f12)**(2*c4)*g**(2*e)*(f11/f12)**min(c4,2*(m-c4))
                test3=(rate>=9,P**6>=27*420**k,P**4>=9*U1)
                if any(test3):branches[test3.index(True)]+=1
                else:
                    for c6 in range(m-c4+1):
                        refined+=1
                        z=min(2*c4+c6,2*(m-c4-c6))
                        U2=4**(2*n)*(Q(3,4)*f23)**(2*m)*(f/f23)**(2*c4)*g**(2*e)*(f12/f23)**(2*c6)*(f22/f23)**z/p**c4
                        R9=(B**n*C0**c4*s**e*(f23/f12)**(2*c6)*(f23/f22)**(z-2*c4))**9
                        R9*=Q(33,32)**(6*c6+2*(max(0,c6-n) if not c4 else 0))
                        assert P**4>=9*U2 or R9>=9**9, (k,t2,t3,c4,c6)
                if k<=14:
                    def2+=1
                    assert rate>=16 or P**6>=64*420**k or P**4>=16*U1 or B0**n*A**2*C0**max(0,c4-8)>=9,(k,t2,t3,c4)
    print(k,'local',pcount,'global',gcount,'three branches',branches,'refined',refined,'def2',def2)
    return pcount,gcount,refined,def2

if __name__=='__main__':
    data=Path(sys.argv[1] if len(sys.argv)>1 else 'SigmaStrongDual105.json').read_bytes()
    pin=sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
    assert pin=='c377e808a954a4828fdb7330fcfc23a362cf5f53',pin
    D=json.loads(data); assert set(D)==set(map(str,range(11,28)))
    totals=[0]*4
    for k in range(11,28):
        for i,v in enumerate(check(k,D[str(k)])):totals[i]+=v
    print('PASS: independent integer component, weighted moment, and exact global profile certificate; totals',totals)
