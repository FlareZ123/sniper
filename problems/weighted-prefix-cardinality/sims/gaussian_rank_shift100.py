#!/usr/bin/env python3
"""Exact rank-histogram diagnostics for Gaussian-to-dyadic transport.
No numerical Gaussian assumptions enter the replay. The analytic theorem
supplies a uniform shift; this script finds a successful shift on each test.
"""
from math import comb
import random
import argparse

EXAMPLES = [
 [(0,0),(0,2),(0,8),(0,10),(1,8),(1,10),(4,0),(4,2),(5,0),(5,3),(5,6),(9,0),(9,2)],
 [(0,1),(0,3),(0,9),(0,11),(1,8),(1,10),(4,0),(4,2),(5,0),(5,3),(5,6),(9,0),(9,2)],
 [(0,2),(0,8),(0,10),(1,0),(1,8),(1,10),(4,2),(5,0),(5,3),(5,6),(6,0),(9,2),(10,0)],
 [(0,2),(0,8),(0,10),(1,8),(1,10),(2,0),(4,2),(5,3),(5,6),(6,0),(7,0),(9,2),(11,0)]
]

def conv(x,y):
    z=[0]*(len(x)+len(y)-1)
    nz=[(j,v) for j,v in enumerate(y) if v]
    for i,u in enumerate(x):
        if u:
            for j,v in nz:z[i+j]+=u*v
    return z

def histograms(C,labels,M):
    # C consists of literal macro words. Cache commutative convolution.
    memo={():[1]}; out={}
    for w in C:
        k=len(w);s=tuple(sorted(w));x=memo[()]
        for j,c in enumerate(s):
            pre=s[:j+1]
            if pre not in memo:memo[pre]=conv(x,labels[c])
            x=memo[pre]
        if k not in out:out[k]=[0]*(k*M+1)
        for i,v in enumerate(x):out[k][i]+=v
    return out

def interval_ok(stock,demand,d):
    """All interval Hall inequalities, exact weighted arithmetic."""
    N=len(stock);S=[0];T=[0]
    for r in range(N):
        S.append(S[-1]+(stock[r]<<r));T.append(T[-1]+(demand[r]<<r))
    active=[r for r,x in enumerate(demand) if x]
    for i,u in enumerate(active):
        for v in active[i:]:
            if S[v+1]-S[max(0,u-d)] < T[v+1]-T[u]:return False
    return True

def allocate(stock,demand,d):
    """Descending demand ranks, highest eligible stock first.
    Return residual counts and number of leaves, or None on infeasibility.
    Each type's selected coins divide 2**A and have weight >=2**(A-d),
    so they partition into exact per-source bundles of at most 2**d leaves.
    """
    s=stock.copy();leaves=0
    for A in range(len(demand)-1,-1,-1):
        n=demand[A]
        if not n:continue
        rem=n<<A;used=0
        for r in range(A,max(-1,A-d-1),-1):
            take=min(s[r],rem>>r)
            s[r]-=take;rem-=take<<r;used+=take
            if not rem:break
        if rem:return None
        assert used<=n<<d
        leaves+=used
    assert all(0<=x<=y for x,y in zip(s,stock))
    assert sum((x-y)<<r for r,(x,y) in enumerate(zip(stock,s)))==sum(n<<r for r,n in enumerate(demand))
    return s,leaves

def realize(C,labels,M,check_intervals=True):
    H=histograms(C,labels,M); full=[comb(M,r) for r in range(M+1)]
    stock=[1];n=0;leaves=0;shift=[]
    for j in range(1,max(H,default=0)+1):
        stock=conv(stock,full)
        if j not in H:continue
        demand=H[j]
        n+=sum(demand)
        for d in range(j*M+1):
            z=allocate(stock,demand,d)
            if z is None:
                if check_intervals:assert not interval_ok(stock,demand,d)
                continue
            if check_intervals:assert interval_ok(stock,demand,d)
            stock,m=z;leaves+=m;shift.append(d)
            break
        else:return None
    assert leaves<=n<<max(shift,default=0)
    return max(shift,default=0),n,leaves,stock[-1]

def labels_for(M,mode,rng):
    # central band |z| <= 3: z=(3*r-2*M)/sqrt(2*M).
    a=[0]*(M+1);b=a.copy()
    for r in range(M+1):
        if r==0 or r==M or (3*r-2*M)**2>18*M:continue
        n=comb(M,r)
        if mode==0:
            x=n if 3*r<2*M else 0;y=n-x
        elif mode==1:
            x=n if 3*r>2*M else 0;y=n-x
        elif mode==2:
            x=n if r%2==0 else 0;y=n-x
        elif mode==3:
            x=(n*7)//13;y=n-x
        elif mode==4:
            x=n//101;y=n-x
        elif mode==5:
            y=n//101;x=n-y
        else:
            den=17;f=rng.randrange(den+1);g=rng.randrange(den+1-f)
            x=n*f//den;y=n*g//den
        assert 0<=x+y<=n
        a[r]=x;b[r]=y
    return {'a':a,'b':b}

def main():
    p=argparse.ArgumentParser();p.add_argument('--large',action='store_true');args=p.parse_args()
    rng=random.Random(100);cases=0;maxd=0;nonzero=0
    for M in ([4,8,16,32,64,128] if args.large else [4,8,16,32]):
        ds=[]
        for ex in EXAMPLES:
            C=['a'*i+'b'+'a'*j for i,j in ex]
            for mode in range(8):
                out=realize(C,labels_for(M,mode,rng),M)
                assert out is not None
                d,n,L,spine=out;assert spine==1
                ds.append(d);cases+=1;maxd=max(maxd,d);nonzero+=d>0
        print('M',M,'cases',len(ds),'max_shift',max(ds),'nonzero',sum(d>0 for d in ds),flush=True)
    # M=1, Cordero stock has one negative one-b coefficient at depth 12.
    # Here actual rank loss is needed; pure-axis spine is not claimed.
    for ex in EXAMPLES:
        C=['a'*i+'b'+'a'*j for i,j in ex]
        out=realize(C,{'a':[0,1],'b':[1,0]},1)
        assert out is not None and out[0]>=1
        print('literal Cordero shift',out[0],'source',out[1],'leaves',out[2],flush=True)
    # Random small integer Hall vs descending dyadic feasibility.
    for _ in range(10000):
        k=rng.randrange(1,9);d=rng.randrange(k+1)
        stock=[rng.randrange(8) for _ in range(k+1)]
        dem=[rng.randrange(5) for _ in range(k+1)]
        assert interval_ok(stock,dem,d)==(allocate(stock,dem,d) is not None)
    print('PASS',cases,'inflated cases, max_shift',maxd,'nonzero',nonzero,'; 10000 exact Hall checks',flush=True)

if __name__=='__main__':main()
