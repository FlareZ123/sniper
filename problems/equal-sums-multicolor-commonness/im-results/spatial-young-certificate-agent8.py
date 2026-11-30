"""Exact interval certificate for spatially weighted Young path forms (Agent 8)."""
from fractions import Fraction as F
from itertools import combinations

def patterns(t,N):
    t=F(t);delta=t-4;out=set()
    for n,lo,hi in ((5,F(0),delta),(4,delta,F(1))):
        if lo>=hi:continue
        cut={lo,hi}
        for j in range(n):cut.update(x for i in range(N+1) if lo<(x:=i*t/N-j)<hi)
        cut.update(x for i in range(N+1) if lo<(x:=F(i,N))<hi)
        cut.update(x for i in range(N+1) if lo<(x:=t-(n-1)-F(i,N))<hi)
        b=sorted(cut)
        def idx(x):
            i=int(N*x);assert 0<=i<N
            return min(i,N-1-i)
        for a,c in zip(b,b[1:]):
            s=(a+c)/2
            out.add(tuple(idx((s+j)/t) for j in range(n))+(idx(s),idx(t-(n-1)-s)))
    return out

def all_patterns(lo,hi,N):
    ts={lo,hi}
    for n in (4,5):
        lines={(F(0),F(0)),(F(1),F(-4)),(F(0),F(1))}
        lines.update((F(i,N),F(-j)) for j in range(n) for i in range(N+1))
        lines.update((F(0),F(i,N)) for i in range(N+1))
        lines.update((F(1),F(-(n-1))-F(i,N)) for i in range(N+1))
        lines=[(a,b) for a,b in lines if min(a*lo+b,a*hi+b)<=1 and max(a*lo+b,a*hi+b)>=0]
        for (a,b),(c,d) in combinations(lines,2):
            if a==c:continue
            x=(d-b)/(a-c)
            if lo<x<hi:ts.add(x)
    ts=sorted(ts);out=set()
    for t in ts:out.update(patterns(t,N))
    for l,r in zip(ts,ts[1:]):out.update(patterns((l+r)/2,N))
    return out

def verify(lo,hi,L):
    N=2*len(L);assert N>=2 and 4<=lo<=hi<=F(9,2) and min(L)>8
    p=all_patterns(lo,hi,N);smallest=None
    for z in p:
        n=len(z)-2;c=[(L[i]-2)/lo**3 for i in z[:-2]]
        q0,q1=(1-8/L[i] for i in z[-2:]);e=(5*hi-1)/hi**3
        H=[[F(0) for _ in range(n+1)] for _ in range(n+1)]
        for i in range(n-1):
            H[i][i]+=1;H[i+1][i+1]+=1;H[i][i+1]-=1;H[i+1][i]-=1
        for i,sgn,q in ((0,1,q0),(n-1,-1,q1)):
            H[i][i]+=q;H[i][-1]+=sgn*q/2;H[-1][i]+=sgn*q/2;H[-1][-1]+=q/4
        for i in range(n):H[i][i]-=c[i]
        H[-1][-1]+=n*e-sum(c)/4
        for i in range(n+1):
            x=H[i][i]
            assert x>0,(lo,hi,z,i,x)
            smallest=x if smallest is None else min(smallest,x)
            for j in range(i+1,n+1):
                for k in range(i+1,n+1):H[j][k]-=H[j][i]*H[i][k]/x
    return len(p),smallest

ROWS=[
[411000,412500,[170540,127095,127095,127095]],
[412500,414500,[161172,161360,161360,161360,161447,120418,120418,120336,120576,138837,136797,136912,136912,136634,134635,131888]],
[414500,416500,[155657,155657,155580,155134,155134,155134,140000,125092,124984,140000,136245,136245,136245,136245,140338,124984]],
[416500,418500,[159748,159748,159748,123694,123694,123694,133602,133602]],
[418500,420500,[160926,160926,168004,160926,160926,160926,162576,125820,125820,125820,125820,127797,131178,131178,140000,132017]],
[420500,422500,[153498,120454]],
[422500,424500,[154590,120872]],
[424500,426500,[157347,157347,168993,157347,157347,157347,203459,146474,146474,129068,139834,120993,120993,131592,139844,114573]],
[426500,428500,[146772,146772,146772,104775]],
[428500,430500,[147677,147677,147677,104989]],
[430500,432500,[148892,148561,148353,105213]],
[432500,434500,[149896,149464,149193,105427]],
[434500,436500,[150901,150367,150033,105640]],
[436500,436700,[151910,151274,150875,105848]],
]
if __name__=="__main__":
    last=411000;total=0;mi=None
    for l,r,L in ROWS:
        assert l==last<r
        n,p=verify(F(l,100000),F(r,100000),[F(v,10000) for v in L])
        total+=n;mi=p if mi is None else min(mi,p);last=r
        print(F(l,100000),F(r,100000),n,"min pivot",p)
    assert last==436700 and total==734
    assert mi==F(82490437769074755290883519825113743704845,454184317669800108239363740521931699376874596)
    print("PASS:",total,"matrices, min pivot",mi)
