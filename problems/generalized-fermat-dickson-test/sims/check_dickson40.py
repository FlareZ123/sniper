#!/usr/bin/env python3
"""Independent exact matrix-trace census; no imported author code or CAS."""
from collections import Counter
from math import gcd, prod, isqrt


def prime_factors(n):
    out = []
    p = 2
    while p*p <= n:
        if n%p:
            p += 1 if p==2 else 2
            continue
        e = 0
        while n%p==0:
            n//=p; e+=1
        out.append((p,e))
    if n>1: out.append((n,1))
    return out


def mm(A,B,N):
    a,b,c,d=A; e,f,g,h=B
    return ((a*e+b*g)%N,(a*f+b*h)%N,(c*e+d*g)%N,(c*f+d*h)%N)


def trace(k,a,N):
    A=(a%N,-1%N,1,0); B=(1,0,0,1)
    while k:
        if k&1: B=mm(B,A,N)
        k//=2
        if k: A=mm(A,A,N)
    return (B[0]+B[3])%N


def slow(k,a,N):
    u,v=2%N,a%N
    for _ in range(k):u,v=v,(a*v-u)%N
    return u


def source(b,n,a):
    N=b**(2**n)+1
    S=slow(b//2,slow(b//2,a,N),N)
    out=[S]
    for _ in range(2**n-2):
        S=slow(b,S,N);out.append(S)
    return out


def v2(k):return (k&-k).bit_length()-1


def vp(k,q):
    s=0
    while k%q==0:k//=q;s+=1
    return s


def expected(N,k,fs):
    H=v2(k)+2; P=1<<H; odd=k>>(H-2)
    ct=1; sign=1; eps=1
    for q,e in fs:
        sig=1 if (q-1)%P==0 else -1 if (q+1)%P==0 else 0
        if not sig:return 0,None
        ct *= (P//4)*gcd(odd,q-sig)*q**min(vp(k,q),e-1)
        if v2(q-sig)==H and e%2:sign=-sign
        eps*=sig**e
    assert eps==(1 if N%4==1 else -1)
    assert sign==(1 if N%(2*P)==eps%(2*P) else -1)
    return ct,(eps*sign,sign)


def signs(a,fs,squares):
    ans=[]
    for z in (a-2,a+2):
        p=1
        for q,e in fs:
            r=z%q
            if not r:p=0;break
            if e%2 and r not in squares[q]:p=-p
        ans.append(p)
    return tuple(ans)


def all_sign_counts(N,fs):
    T=prod(q**(e-1)*(q-2) for q,e in fs)
    K=prod(q**(e-1)*((q-2) if e%2==0 else -1) for q,e in fs)
    eps=1 if N%4==1 else -1
    return {(s,t):(T+(s*eps+t+s*t)*K)//4 for s in (-1,1) for t in (-1,1)}


def census(N,ks,verbose=False):
    fs=prime_factors(N)
    sq={q:{i*i%q for i in range(q)} for q,e in fs}
    js=[signs(a,fs,sq) for a in range(N)]
    sc=Counter(x for x in js if 0 not in x)
    assert all(sc[x]==n for x,n in all_sign_counts(N,fs).items()),(N,sc)
    out={}
    for k in ks:
        ct,j=expected(N,k,fs)
        actual=[a for a in range(N) if trace(k,a,N)==0]
        assert len(actual)==ct,(N,k,fs,ct,actual)
        assert all(js[a]==j for a in actual),(N,k,j,actual)
        out[k]=actual
    if verbose:print('census',N,fs,[(k,len(v)) for k,v in out.items()],flush=True)
    return out


def main():
    assert source(18,2,7579)==[7579,18820,0]
    N=18**4+1; fs=prime_factors(N)
    assert fs==[(113,1),(929,1)]
    r=census(N,[(N-1)//4],True)[(N-1)//4]
    assert r==[7579,10388,16575,18411,34542,36378,42565,44445,60532,62412,68599,70435,86566,88402,94589,97398]
    assert all_sign_counts(N,fs)[(-1,-1)]==25724
    count=0; tests=0
    for N in range(3,202,2):
        ks=range(1,81)
        census(N,ks)
        count+=len(ks); tests+=N*len(ks)
    for N in (243,343,625,729,945,1225,1331,2187):
        ks=[1,2,3,4,5,7,9,11,15,21,25,27,45,49,81,125,147,243,343,625]
        census(N,ks,True)
        count+=len(ks);tests+=N*len(ks)
    print('GENERAL COUNT PASS',count,tests,'literal Dickson values',flush=True)
    checks=0
    for N in (3,17,113,929,104977):
        for a in range(-10,30):
            for k in range(50):
                assert slow(k,a,N)==trace(k,a,N);checks+=1
    print('MATRIX/RECURRENCE PASS',checks,flush=True)
    for c in range(1,301,2):
        b=2*c*c; N=b**4+1; a=c*(b-1)*(b+1)**2
        z=c*(b**3-b);w=c*(b*b-1)
        assert (z*w-1)%N==(z*z-b)%N==0
        assert (a**4-4*a*a+2)%N==0
        assert trace((N-1)//4,a,N)==0
        # No factorization required for explicit signs: Euclidean Jacobi below.
        assert jacobi(a-2,N)==jacobi(a+2,N)==-1
    print('EXPLICIT FAMILY PASS',150,flush=True)
    for b in range(2,20,2):
        N=b**4+1;fs=prime_factors(N);k=(N-1)//4
        ct,sg=expected(N,k,fs)
        print('n=2',b,N,fs,ct,flush=True)
        if b<18 and len(fs)>1:assert ct==0
    print('MINIMUM n=2 composite accepted base PASS')


def jacobi(a,N):
    a%=N;j=1
    while a:
        t=v2(a)
        a>>=t
        if t%2 and N%8 in (3,5):j=-j
        if a%4==N%4==3:j=-j
        a,N=N%a,a
    return j if N==1 else 0

if __name__=='__main__':main()
