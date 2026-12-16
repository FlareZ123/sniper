"""Agent75: exact finite exceptions for the rainbow circuit theorem.
Run with Python 3; no dependencies, no randomized search.
"""
from functools import reduce
from operator import xor

ROWS = [
(2,3,7,[1,2,3]),
(4,3,19,[15,11,4]),
(4,5,19,[7,12,15,13,9]),
(6,3,67,[5,26,31]),
(6,7,67,[28,12,4,27,57,18,36]),
(8,3,285,[110,254,144]),
(8,5,285,[132,203,205,201,75]),
(9,7,529,[457,48,196,488,446,263,108]),
(10,3,1033,[326,628,818]),
(10,11,1033,[5,630,1019,883,425,693,894,263,585,840,671]),
(12,3,4179,[3599,2676,1147]),
(12,5,4179,[1703,3221,2837,535,816]),
(12,7,4179,[554,1555,56,1500,1095,3704,3042]),
(12,9,4179,[3182,3007,2586,2674,195,1659,1334,1411,436]),
(12,13,4179,[3729,990,3363,1154,1565,2970,963,4057,1541,1121,156,3760,2363]),
(14,3,16427,[11320,14525,5253]),
(15,7,32771,[24960,18442,2836,1936,19799,113,26664]),
(16,3,65581,[62701,19375,48962]),
(16,5,65581,[61783,8145,11286,44510,28494]),
(16,15,65581,[25615,39637,33147,47630,15585,44018,53791,45599,29595,2136,18039,56012,36981,8684,25693]),
(16,17,65581,[52759,1642,61239,14252,14299,38571,6022,48360,33309,64577,33842,45127,60200,7970,14629,17371,56869]),
(18,3,262183,[19740,76177,91277]),
(18,7,262183,[151122,41609,136958,53548,120600,161345,232016]),
(18,9,262183,[185207,132694,91645,44595,88625,4937,121667,191549,221417]),
(18,19,262183,[229687,108237,137020,161751,155885,110040,133414,82378,252646,146941,52459,210147,153291,198144,160807,61829,43768,157392,115866]),
]

def mul(a,b,f,r):
    c=0
    while b:
        if b&1:c^=a
        b>>=1; a<<=1
        if a>>r:a^=f
    return c

def powers(r,f):
    N=(1<<r)-1
    assert (1<<r)<f<(1<<(r+1)) and f&1
    logs=[-1]*(N+1)
    x=1
    for j in range(N):
        assert 1<=x<=N and logs[x]==-1
        logs[x]=j
        x=mul(x,2,f,r)
    assert x==1 and min(logs[1:])>=0
    return logs

def rank(xs):
    piv={}
    for x in xs:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    return len(piv)

def main():
    needed={(r,d) for r in range(2,20) for d in range(3,r+2) if ((1<<r)-1)%d==0}
    assert len(ROWS)==len(needed)==25
    assert {(r,d) for r,d,_,_ in ROWS}==needed
    cache={}
    for r,d,f,B in ROWS:
        if (r,f) not in cache:cache[r,f]=powers(r,f)
        log=cache[r,f]
        assert len(B)==d and len(set(B))==d and all(0<x<(1<<r) for x in B)
        assert sorted(log[x]%d for x in B)==list(range(d))
        assert reduce(xor,B,0)==0 and rank(B)==d-1
        print("PASS",r,d,f)
    # Exact r=20 analytic threshold bases (monotonic continuation in proof)
    q=1<<20;s=1<<10
    assert 5*q*s*20**2 < 2*(q-1)**2
    assert 50*s*20 < q-1
    assert s>=48*21
    assert 216*64*21**3 < 125*q
    print("All 25 finite exceptions and threshold constants PASS")
if __name__=="__main__":main()
