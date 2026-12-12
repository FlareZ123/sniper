#!/usr/bin/env python3
"""Independent exact computation of the A15/A24 pair resultant and rank.
Requires C++17; no third party Python dependencies. No probabilistic tests.
"""
from pathlib import Path
from math import gcd,isqrt,factorial,prod
from subprocess import check_output,run
from tempfile import TemporaryDirectory
from hashlib import sha256
from time import monotonic

C=14988387633294898846248416184785329682333752545872402193259746473481959110434031545716232445170548362798342760528273081635967084906945879586717948072580598805813985447360788191259774018967684983576471508800931596301099613974282703443959810294964694518707036641604872363801104891080173449157946889
D=1364
B=factorial(37)*39**31*32**6

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def nextprime(p):
    p+=1
    while not prime(p):p+=1
    return p

def trim(a):
    while a and not a[-1]:a.pop()
    return a

def mul(a,b):
    r=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):r[i+j]+=x*y
    return trim(r)

def divide(a,b,M=0):
    a=a[:];q=[0]*max(0,len(a)-len(b)+1)
    if M:
        a=[x%M for x in a];b=[x%M for x in b];il=pow(b[-1],-1,M)
    else:
        assert b[-1]==1;il=1
    while len(a)>=len(b):
        j=len(a)-len(b);v=a[-1]*il
        if M:v%=M
        q[j]=v
        for i,x in enumerate(b):
            a[i+j]-=v*x
            if M:a[i+j]%=M
        trim(a)
    return trim(q),a

def divide_exact(a,b):
    q,r=divide(a,b);assert not r;return q

def convert_reciprocal(a):
    assert len(a)%2==1 and a==a[::-1]
    n=(len(a)-1)//2
    c=[0]*(n+1);c[0]=a[n];t0=[2];t1=[0,1]
    for k in range(1,n+1):
        for j,v in enumerate(t1):c[j]+=a[n+k]*v
        t2=[0]+t1
        for j,v in enumerate(t0):t2[j]-=v
        t0,t1=t1,t2
    return trim(c)

def reconstruct(exe):
    mod=1;p=10**9;polys=[[0]*(D+1) for _ in range(2)];primes=[]
    while mod<=2*B:
        p=nextprime(p);primes.append(p);inv=pow(mod,-1,p)
        rows=[list(map(int,l.split())) for l in check_output([str(exe),'interp',str(p)],text=True).splitlines()]
        assert len(rows)==2 and all(len(a)==D+1 for a in rows)
        for a,b in zip(polys,rows):
            for i,v in enumerate(b):a[i]+=mod*((v-a[i])*inv%p)
        mod*=p
    for a in polys:
        for i,v in enumerate(a):
            if v>mod//2:a[i]-=mod
            assert abs(a[i])<=B
        trim(a)
    print('determinants reconstructed exactly:',len(primes),'primes,',mod.bit_length(),'bits',flush=True)
    assert mod>2*B and [len(a)-1 for a in polys]==[1178,1143]
    # Extra pointwise polynomial check at an independent prime.
    p=nextprime(p);rows=[list(map(int,l.split())) for l in check_output([str(exe),'interp',str(p)],text=True).splitlines()]
    assert all([x%p for x in a]+[0]*(D+1-len(a))==b for a,b in zip(polys,rows))
    f=[1]
    for _ in range(6):f=mul(f,[1]*8)
    R,S=[divide_exact(a,f) for a in polys]
    assert S[:2]==[0,0]
    P=convert_reciprocal(R);U=convert_reciprocal(divide_exact(S[2:],[1,1]))
    assert [len(P)-1,len(U)-1]==[568,549] and (P[-1],U[-1])==(1,-3)
    return P,U

def unit_gcd(P,U,M):
    a,b=trim([x%M for x in P]),trim([x%M for x in U]);n=0
    while b:
        assert gcd(b[-1],M)==1,(len(b)-1,M)
        a,b=b,divide(a,b,M)[1];n+=1
    assert gcd(a[-1],M)==1
    return [x*pow(a[-1],-1,M)%M for x in a],n

def rank_certificates(P,U):
    G,n=unit_gcd(P,U,C);assert len(G)==7 and n==541
    # The field algorithm for bad primes: polynomial leading coefficients
    # are units; reduction commutes with every step and field extension.
    assert unit_gcd(P,U,2)[0]==[0]*52+[1]
    exp=[1]
    for factor,e in (([2,1],10),([0,1],19),([-2,0,1],19)):
        for _ in range(e):exp=mul(exp,factor)
    assert unit_gcd(P,U,5)[0]==[x%5 for x in exp]
    exp=[1];rr=[1]
    for z in (-5,-15,-18,15,13,7):
        exp=mul(exp,[-z,1]);rr=mul(rr,[1,-z,1])
    assert unit_gcd(P,U,41)[0]==[x%41 for x in exp]
    assert not divide([-1]+[0]*39+[1],rr,41)[1]
    assert len(unit_gcd(P,U,41113)[0])==7
    print('PASS: independent unit gcd rank over C and all exceptional primes',flush=True)


def writepoly(path,a):path.write_text(str(len(a))+'\n'+'\n'.join(map(str,a))+'\n')

def norm_check(exe,P,U,td):
    writepoly(td/'P',P);writepoly(td/'U',U)
    # Hadamard bound on the integer Sylvester determinant, using exact
    # ceilings of the Euclidean norms. Degree fixed because P monic, U lead -3.
    bp=isqrt(sum(x*x for x in P))+1;bu=isqrt(sum(x*x for x in U))+1
    H=bp**(len(U)-1)*bu**(len(P)-1)
    target=2**498*5**405*41**12*41113**12*C**12
    assert 0<target<=H
    print('Hadamard bits',H.bit_length(),'target bits',target.bit_length(),flush=True)
    count=(2*H).bit_length()//29+2 # every chosen prime > 2^29
    rows=check_output([str(exe),'resultants',str(td/'P'),str(td/'U'),str(10**9+1001),str(count)],text=True).splitlines()
    mod=1;sign=None;prev=10**9+1001
    for line in rows:
        p,z=map(int,line.split());assert p>prev and p>2**29;prev=p
        # C++ checks primality by trial division; independently validate each
        # prime by deterministic trial division in Python as well.
        assert prime(p)
        t=target%p
        if sign is None and t:
            sign=1 if z==t else -1
        assert z==(target*(sign or 1))%p
        mod*=p
        if mod>2*H:break
    assert mod>2*H and sign in (-1,1)
    print('PASS: exact resultant sign',sign,'product bits',mod.bit_length(),'primes used',rows.index(line)+1,flush=True)
    return sign


def main():
    src=Path(__file__).resolve().parent
    with TemporaryDirectory() as tmp:
        td=Path(tmp);exe=td/'pair35'
        run(['g++','-O3','-std=c++17',str(src/'pair35.cpp'),'-o',str(exe)],check=True)
        P,U=reconstruct(exe)
        rank_certificates(P,U)
        sign=norm_check(exe,P,U,td)
        assert sign
        print('PASS: pair resultant and rank independently certified.',flush=True)

if __name__=='__main__':main()
