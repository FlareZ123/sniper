"""Independent exact checks, no third-party packages. Not the asymptotic proof."""
from math import isqrt, prod

def prime_sieve(n):
    a=bytearray(b'\x01')*(n+1); a[:2]=b'\0\0'
    for i in range(2,isqrt(n)+1):
        if a[i]: a[i*i::i]=b'\0'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if a[i]]

def next_primes(start, count):
    trial=prime_sieve(isqrt(start+1000000)+1)
    out=[]
    for n in range(start|1,start+1000000,2):
        if all(n%p for p in trial if p*p<=n):
            out.append(n)
            if len(out)==count: return out
    raise AssertionError('window exhausted')

def prefixes(ps):
    N=1+prod(ps); s=N.bit_length()-1
    return [N>>(s-i+1) for i in range(s+1)]

def first_bad(ps):
    bs=prefixes(ps)
    for p in ps:
        seen={}
        for j,b in enumerate(bs):
            r=b%p
            for u in ((r-1)%p,r,(r+1)%p):
                for i in seen.get(u,[]):
                    if (i,j) not in ((0,1),(1,2)): return p,i,j,bs[i]%p,r
            seen.setdefault(r,[]).append(j)
    return None

def ceil_cuberoot(n):
    a=0;b=n
    while b-a>1:
        m=(a+b)//2
        if m**3>=n:b=m
        else:a=m
    return b

def test_finite():
    cases=0;bad=0; regimes=[0,0,0]; max_ratio=0
    for p in (67,127,257,509,1009,2039):
        for Y in (p,2*p,p*p):
            for i in range(1,(2*Y).bit_length()):
                A=1<<i
                for j in range(1,(2*A*Y).bit_length()):
                    T=1<<j;B=A*T
                    # Independent enumerate near-endpoint preimages by modular inverse,
                    # not a floating-point interval or prime-product sampler.
                    D=(3*B-1)//p
                    if D==0: continue
                    inv=pow(T-1,-1,B)
                    # B can greatly exceed Y; if B>2AY and A<p/6 the proof
                    # excludes it. For large A use direct enumeration on Q if cheaper.
                    if 2*D+1<=Y//2:
                        residues={ (r*inv)%B for r in range(D+1) }
                        residues.update(((-r)*inv)%B for r in range(1,D+1))
                        qs=(q for v in residues for q in range(v,Y+1,B) if q>0 and q&1)
                    elif Y<=10000:
                        qs=(q for q in range(1,Y+1,2) if min(q*(T-1)%B,(-q*(T-1))%B)<=D)
                    else:
                        # Interval enumeration, exact rational endpoints, O(Y/A).
                        from itertools import chain
                        c=T-1
                        lo=lambda m:max(1,(m*B-D+c-1)//c)
                        hi=lambda m:min(Y,(m*B+D)//c)
                        qs=chain.from_iterable(range(lo(m)|1,hi(m)+1,2) for m in range(Y*c//B+2))
                    n=0
                    for Q in qs:
                        if A>2*Q:continue
                        r=Q*(T-1)%B
                        assert p*min(r,B-r)<3*B
                        if B>Y and 6*A<p:
                            v=Q%A;u=Q//A
                            assert p*abs(v*(T-1)-u*A)<3*B
                            assert B<=2*A*Y
                        n+=1
                        dd=(p*Q+1)//A-(p*Q+1)//B
                        bad+=dd>=2 and dd%p in (0,1,p-1)
                    if Y>=p*p:
                        assert n*p<=100*Y, (p,Y,A,T,n)
                    else:
                        assert n<=300*ceil_cuberoot(p), (p,Y,A,T,n)
                    regimes[0 if B<=Y else 1 if 6*A>=p else 2]+=1
                    cases+=1
    print('finite cases:',cases,'branch counts:',regimes,'bad-prefix occurrences (necessary-filtered):',bad)

if __name__=='__main__':
    ps=next_primes(12811987,80);bs=prefixes(ps);p=12812123
    assert p in ps and ps[-1]==12813373 and len(bs)==1889
    assert (bs[22]%p,bs[852]%p)==(3873739,3873740)
    print('Example 18 exact violating residues:',p,22,852,bs[22]%p,bs[852]%p)
    ps=next_primes(100000000003,256)
    assert ps[-1]==100000006193
    assert first_bad(ps) is None
    print('256 consecutive primes verified:',ps[0],ps[-1])
    test_finite()
