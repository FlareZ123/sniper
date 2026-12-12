#!/usr/bin/env python3
"""Exact CRT determinant reconstruction and resultant certificate. Run from any directory.
Requires C++17 and GMP development headers. No nonstandard Python packages.
"""
from pathlib import Path
from math import factorial, isqrt, gcd
from hashlib import sha256
from tempfile import TemporaryDirectory
from subprocess import check_output, DEVNULL, run

C = 14988387633294898846248416184785329682333752545872402193259746473481959110434031545716232445170548362798342760528273081635967084906945879586717948072580598805813985447360788191259774018967684983576471508800931596301099613974282703443959810294964694518707036641604872363801104891080173449157946889
D=1364; B=factorial(37)*39**31*32**6

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def nextprime(p):
    p+=1
    while not prime(p): p+=1
    return p

def trim(a):
    while a and not a[-1]: a.pop()
    return a

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)

def divmonic(a,b):
    assert b[-1]==1; a=a[:];q=[0]*(len(a)-len(b)+1)
    for i in range(len(q)-1,-1,-1):
        q[i]=a[i+len(b)-1]
        for j,x in enumerate(b):a[i+j]-=q[i]*x
    assert not any(a)
    return trim(q)

def reciprocal(a):
    assert a==a[::-1] and len(a)%2==1
    n=(len(a)-1)//2;out=[0]*(n+1);out[0]=a[n];P=[2];Q=[0,1]
    for k in range(1,n+1):
        for j,c in enumerate(Q):out[j]+=c*a[n+k]
        T=[0]+Q
        for j,c in enumerate(P):T[j]-=c
        P,Q=Q,T
    return trim(out)

def rem(a,b,p):
    a=trim([x%p for x in a]);b=trim([x%p for x in b]);inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        i=len(a)-len(b);q=a[-1]*inv%p
        for j,x in enumerate(b):a[i+j]=(a[i+j]-q*x)%p
        trim(a)
    return a

def pgcd(a,b,p):
    a,b=trim([x%p for x in a]),trim([x%p for x in b])
    while b:a,b=b,rem(a,b,p)
    return [x*pow(a[-1],-1,p)%p for x in a] if a else []

def modres(a,b,p):
    a,b=trim([x%p for x in a]),trim([x%p for x in b]);z=1
    while len(b)>1:
        m,n=len(a)-1,len(b)-1
        r=rem(a,b,p)
        if not r:return 0
        z=z*pow(b[-1],m-(len(r)-1),p)*(-1 if m*n%2 else 1)%p
        a,b=b,r
    return z*pow(b[0],len(a)-1,p)%p if b else 0

def evalp(a,x,p):
    y=0
    for c in reversed(a):y=(y*x+c)%p
    return y

def main():
    src=Path(__file__).resolve().parent
    with TemporaryDirectory() as tmp:
        t=Path(tmp); exe=t/'elim'; res=t/'res'
        run(['g++','-O3','-std=c++17',str(src/'pair-elim15.cpp'),'-o',str(exe)],check=True)
        run(['g++','-O3','-std=c++17',str(src/'pair-resultant15.cpp'),'-lgmpxx','-lgmp','-o',str(res)],check=True)
        def residue(p):
            lines=check_output([str(exe),str(p)],stderr=DEVNULL,text=True).splitlines()
            assert len(lines)==4
            out=[]
            for label,l in zip(('R','S0','S1'),lines[1:]):
                k,n,*a=l.split();a=list(map(int,a));assert k==label and len(a)==int(n)+1
                out.append(a+[0]*(D+1-len(a)))
            return out
        mod=1;p=1000000;polys=[[0]*(D+1) for _ in range(3)];count=0
        while mod<=2*B:
            p=nextprime(p); vals=residue(p);z=pow(mod,-1,p)
            for a,b in zip(polys,vals):
                for i in range(D+1):a[i]+=mod*((b[i]-a[i])*z%p)
            mod*=p;count+=1
            print('CRT',p,'bits',mod.bit_length(),flush=True)
        for a in polys:
            for i,v in enumerate(a):
                if v>mod//2:a[i]-=mod
                assert abs(a[i])<=B
            trim(a)
        assert count==17 and mod>2*B and [len(a)-1 for a in polys]==[1178,1144,1143]
        p=nextprime(p); assert all([v%p for v in a]+[0]*(D+1-len(a))==b for a,b in zip(polys,residue(p)))
        factor=[1]
        for _ in range(6):factor=mul(factor,[1]*8)
        q=[divmonic(a,factor) for a in polys]
        assert q[2][:2]==[0,0]
        q[2]=divmonic(q[2][2:],[1,1])
        A=[reciprocal(a) for a in q];P,Q,U=A
        assert [len(a)-1 for a in A]==[568,551,549] and [a[-1] for a in A]==[1,1,-3]
        for i,a in enumerate(A):(t/f'poly{i}').write_text(str(len(a))+'\n'+'\n'.join(map(str,a))+'\n')
        N=[]
        for i in (1,2):
            n=abs(int(check_output([str(res),str(t/'poly0'),str(t/f'poly{i}')],stderr=DEVNULL,text=True)))
            # Compare absolute sign by using the squared modular resultant at independent primes.
            for pp in (10007,10009,10037):assert n*n%pp==modres(P,A[i],pp)**2%pp
            N.append(n)
        assert N[0]==8000*N[1]
        assert sha256(str(N[1]).encode()).hexdigest()=='969355aa618caec8585331bb195ba5ffb6842d9eb6a69d5a277554eb1c5d078b'
        assert N[1]==2**498*5**405*41**12*41113**12*C**12
        assert all(C%p for p in (2,5,41,41113)) and C<2**981
        # All primes through 12*10^6, exactly sieved. No residual factor is omitted.
        lim=12000000; sieve=bytearray(b'\x01')*(lim+1);sieve[:2]=b'\0\0'
        for p in range(2,isqrt(lim)+1):
            if sieve[p]:sieve[p*p::p]=b'\0'*((lim-p*p)//p+1)
        assert all(C%p for p in range(2,lim+1) if sieve[p])
        assert 12000000**42>2**981 and max(498,405,12)<12*42
        assert prime(41113)
        # gcd(P,U) over special residue characteristics. Exact modular arithmetic.
        assert pgcd(P,U,2)==[0]*52+[1]
        expect=[1]
        for f,e in (([2,1],10),([0,1],19),([-2,0,1],19)):
            for _ in range(e):expect=mul(expect,f)
        assert pgcd(P,U,5)==[c%5 for c in expect]
        expect=[1]
        for x in (-5,-15,-18,15,13,7):expect=mul(expect,[-x,1])
        assert pgcd(P,U,41)==[c%41 for c in expect]
        rr=[1]
        for x in (-5,-15,-18,15,13,7):rr=mul(rr,[1,-x,1])
        assert not rem([-1]+[0]*39+[1],rr,41)
        p=41113;expect=[1]
        for f in ([12021,1],[19132,1],[14393,-18750,1],[-7926,-2009,1]):expect=mul(expect,f)
        assert pgcd(P,U,p)==[c%p for c in expect]
        u,v,W=5996,23552,23408
        T=[v,u]+[0]*5+[1,1];H=[-W]+[0]*38+[1,1];R=[17182,14921,7975,14118,1]
        assert pgcd(T,H,p)==R
        # Two irreducible quadratic factors, exact product and discriminants.
        a,b=[18196,20216,1],[10173,-6098,1]
        assert [c%p for c in mul(a,b)]==R
        assert all(pow((f[1]**2-4*f[0])%p,(p-1)//2,p)==p-1 for f in (a,b))
        rT,rH=rem(T,R,p*p),rem(H,R,p*p)
        assert all(c%p==0 for c in rT+rH)
        dT=[i*T[i] for i in range(1,len(T))];dH=[i*H[i] for i in range(1,len(H))]
        lhs=mul(dT,[c//p for c in rH]);rhs=mul(dH,[c//p for c in rT])
        a=[(lhs[i] if i<len(lhs) else 0)-(rhs[i] if i<len(rhs) else 0) for i in range(max(len(lhs),len(rhs)))]
        assert rem(mul([0,1,1],a),R,p)==[20988,10851,40728,28940]
        print('PASS: exact degrees, CRT, integer resultants, all-prime h>=42 obstruction, special characteristics, new 41113 witness and lift obstruction.')

if __name__=='__main__':main()
