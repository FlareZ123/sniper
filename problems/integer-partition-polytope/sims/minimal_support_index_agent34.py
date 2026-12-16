"""Exact diagnostics for sharp support and modular index theorem."""
from itertools import combinations, product
from math import gcd, isqrt, prod

def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))

def params(k):
    ts=[]
    n=2*k*k+1
    while len(ts)<k-1:
        if prime(n):
            ts.append(n)
        n+=1
    return ts, [(t+k-1)//k for t in ts]

def model(ts, ms):
    P=prod(ts)
    ws=[P//t for t in ts]
    ws.append(P-sum(m*w for m,w in zip(ms,ws)))
    assert ws[-1]>0 and len(set(ws))==len(ws)
    x=tuple(ms)+(1,)
    pure=[tuple(t if j==i else 0 for j in range(len(ts)))+(0,)
          for i,t in enumerate(ts)]
    hs=[h for h in range(1,P//ws[-1]+1)
        if sum(h*m//t for t,m in zip(ts,ms))==h-1]
    mixed=[tuple(h*m%t for t,m in zip(ts,ms))+(h,) for h in hs]
    assert hs[0]==1 and mixed[0]==x
    for y in pure+mixed:
        assert sum(a*b for a,b in zip(ws,y))==P
    if len(hs)>1:
        h=hs[1]
        factors=[h*m//t for t,m in zip(ts,ms)]
        assert sum(factors)==h-1
        z=mixed[1]
        assert all(z[j]+sum(f*y[j] for f,y in zip(factors,pure))==h*x[j]
                   for j in range(len(x)))
        index=1+sum(f>0 for f in factors)
    else:
        index=None
    return P,ws,x,pure+mixed,index

def enumerate_fiber(ws,n):
    if len(ws)==1:
        if n%ws[0]==0:
            yield (n//ws[0],)
        return
    for a in range(n//ws[0]+1):
        for rest in enumerate_fiber(ws[1:],n-a*ws[0]):
            yield (a,)+rest

def main():
    for k in range(2,81):
        ts,ms=params(k)
        P,ws,x,ys,index=model(ts,ms)
        assert len(ys)==k+1 and index==k
        assert all(sum(y[j] for y in ys if y!=x)==k*x[j] for j in range(k))
    cases=0
    for d in (1,2,3):
        for ts in combinations(range(2,10),d):
            if any(gcd(a,b)>1 for a,b in combinations(ts,2)):
                continue
            P=prod(ts)
            for ms in product(*(range(1,t) for t in ts)):
                ws=[P//t for t in ts]
                z=P-sum(m*w for m,w in zip(ms,ws))
                if z<=0 or z in ws:
                    continue
                P,ws,x,ys,index=model(ts,ms)
                assert set(ys)==set(enumerate_fiber(ws,P))
                cases+=1
    print("PASS k=2..80; independently enumerated modular fibers:",cases)

if __name__=="__main__":
    main()
