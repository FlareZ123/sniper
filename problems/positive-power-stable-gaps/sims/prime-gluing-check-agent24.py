from math import gcd, isqrt
from heapq import heappush, heappop
from functools import reduce

def primes():
    yield 2
    q=3
    while True:
        if all(q%d for d in range(3,isqrt(q)+1,2)):
            yield q
        q+=2

def val(n,p):
    v=0
    while n%p==0: n//=p; v+=1
    return v

def forced(k):
    ans={2:2 if k%2 else 2**(val(k,2)+2)}
    for p in primes():
        if p>k+1: break
        if p>2 and k%(p-1)==0: ans[p]=p**(val(k,p)+1)
    return ans

def fg(gens):
    a=min(gens)
    dist=[None]*a; dist[0]=0; heap=[(0,0)]
    while heap:
        d,r=heappop(heap)
        if dist[r]!=d: continue
        for g in gens:
            rr=(r+g)%a; dd=d+g
            if dist[rr] is None or dd<dist[rr]:
                dist[rr]=dd; heappush(heap,(dd,rr))
    assert all(x is not None for x in dist)
    return max(dist)-a, (sum(dist)-a*(a-1)//2)//a

def complete_generators(k,divide=lambda q:1):
    gs=[]; d=0; cap=None
    for q in primes():
        raw=q**k-1; den=divide(q)
        assert raw%den==0
        v=raw//den
        # Above k+1 all primes have the same divisor, hence v increases.
        if cap is not None and v>cap and q>k+1: break
        gs.append(v); d=gcd(d,v)
        if d==1:
            candidate=(min(gs)-1)*max(gs)
            cap=candidate if cap is None else min(cap,candidate)
    return sorted(set(gs))

def check(k):
    ds=forced(k); D=reduce(lambda x,y:x*y,ds.values(),1)
    P=lambda p:p**k-1
    W=sum((d-1)*P(p) for p,d in ds.items())
    orig=complete_generators(k)
    core=complete_generators(k,lambda q:D//ds.get(q,1))
    F,G=fg(orig); f,g=fg(core)
    assert F==W+D*f
    assert 2*G==W-D+1+2*D*g
    assert 2*G-F-1==D*(2*g-f-1)
    print(k,F,G,D,f,g,flush=True)
    if k+1 in ds and k+1>2:
        p=k+1; m=(p+1)//2
        assert reduce(gcd,(b**k-1 for b in range(2,m+1)))==p
        H=[(b**k-1)//p for b in range(2,p)]
        fh,gh=fg(H)
        assert F==(p-1)*P(p)+p*fh
        assert 2*G==(p-1)*(P(p)-1)+2*p*gh
        assert fh+1 <= ((2**k-1)//p)*((m**k-1)//p)
        print(' prime-subsequence',p,'core',fh,gh,'defect',2*G-F-1,flush=True)

if __name__=='__main__':
    for k in range(2,17): check(k)
