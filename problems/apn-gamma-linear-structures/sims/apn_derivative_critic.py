from itertools import combinations
from functools import reduce
from operator import xor

# Irreducible binary polynomials for degrees 3 through 8.
POLYS={3:0b1011,4:0b10011,5:0b100101,6:0b1000011,7:0b10000011,8:0b100011011}

def mul(a,b,n):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a>>n: a^=POLYS[n]
    return z

def power(a,d,n):
    z=1
    while d:
        if d&1: z=mul(z,a,n)
        a=mul(a,a,n); d>>=1
    return z

def fwht(v):
    v=v[:]; k=1
    while k<len(v):
        for i in range(0,len(v),2*k):
            for j in range(i,i+k):
                x,y=v[j],v[j+k]; v[j],v[j+k]=x+y,x-y
        k*=2
    return v

def check(n,d):
    N=1<<n; M=N*N
    S=[(x<<n)|power(x,d,n) for x in range(N)]
    D={a^b for a,b in combinations(S,2)}
    assert len(D)==N*(N-1)//2 and 0 not in D
    sigma=reduce(xor,S,0); assert sigma>>n==0
    v=[int(x in D) for x in range(M)]
    A=fwht(v); corr=fwht([a*a for a in A]); assert all(c%M==0 for c in corr)
    mins={False:M,True:M}; tested=0
    for h in range(1,M):
        inside=h in D
        w=2*(len(D)-corr[h]//M)
        assert w%12==(4 if inside and n%2==0 else 8 if n%2 else 0)
        if n%2:
            bound=5*N-8 if inside else (7*N if h==sigma else 4*N)
        elif not sigma: bound=7*N-12 if inside else 6*N
        elif h==sigma: bound=8*N-8
        else:
            t=1<<(n//2)
            bound=4*N-4+(4*t-12)*int(inside)+(4*t-4)*int((h^sigma) in D)
        assert w>=bound,(n,d,h,w,bound)
        mins[inside]=min(mins[inside],w); tested+=1
    # Direct edge decomposition and summation, on all shifts for n<=5.
    leaves=0
    if n<=5:
        for h in range(1,M):
            bad=[(a,b) for a,b in combinations(S,2) if (a^b^h) not in D]
            deg={a:[] for a in S}
            for a,b in bad: deg[a].append(b); deg[b].append(a)
            assert 2*len(bad)==2*(len(D)-corr[h]//M)
            if h in D:
                endpoints=next((a,b) for a,b in combinations(S,2) if a^b==h)
                T=set(S)-set(endpoints); tau=sigma^h
                assert all(len(deg[a])==1 for a in endpoints)
            else: T=set(S); tau=sigma
            for a in T:
                z=deg[a]; k=(len(T)-1-len(z))//3
                assert (len(T)-1-len(z))%3==0
                assert reduce(xor,z,0)==(tau ^ a ^ ((a^h) if k%2 else 0))
            leaves+=1
    print(f'n={n} exponent={d}: sigma={sigma}, shifts={tested}, min outside={mins[False]}, min inside={mins[True]}, direct leaves={leaves}')
    return tested,leaves

if __name__=='__main__':
    totals=[0,0]
    for n in POLYS:
        for d in [3]+([(1<<n)-2] if n%2 else []):
            t=check(n,d); totals=[a+b for a,b in zip(totals,t)]
    print('PASS:',*totals)
