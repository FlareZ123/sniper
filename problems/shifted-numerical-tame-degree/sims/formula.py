from math import gcd
from heapq import heappush,heappop
from functools import reduce,lru_cache


def data(offsets):
    assert offsets[0]==0 and all(x<y for x,y in zip(offsets,offsets[1:]))
    d=reduce(gcd,offsets); c=tuple(x//d for x in offsets); C=c[-1]
    A=C*(C-1);B=2*d+2*C+5;K=C*(C+2*d+4)
    H=C*(B+2*d+5)+K; Q=H+A+C*(B+2*d)+3*d+10
    # shortest deficit paths, secondary cost number of edges
    ds=[(10**30,10**30)]*C;ds[0]=(0,0);pq=[(0,0,0)]
    while pq:
        u,v,j=heappop(pq)
        if ds[j]!=(u,v):continue
        for x in c[1:]:
            jj=(j+x)%C;z=(u+C-x,v+1)
            if z<ds[jj]:ds[jj]=z;heappush(pq,(*z,jj))
    delta=[x for x,y in ds]
    assert all(y<=C-1 for x,y in ds)
    return d,c,C,A,B,K,H,Q,delta

@lru_cache(None)
def coin(weights,limit):
    a=bytearray(limit+1);a[0]=1
    for w in weights:
        for i in range(w,limit+1):
            if a[i-w]:a[i]=1
    return a

def intercept(offsets,r):
    d,c,C,A,B,K,H,Q,delta=data(offsets)
    assert 0<=r<C
    Hset=coin(c[1:],H)
    best=None;wit=None
    for v in range(-2*d,B+1):
        for sig in [0,1]:
            base=0 if sig==0 else len(c)-1
            for w in range(K+1 if sig==0 else C*B+K+1):
                kap=w if sig==0 else C*v-r-w
                def feasible(p,s):
                    off=kap-s
                    opt=[]
                    if 0<=off<=H and Hset[off]:opt.append(-sig)
                    x=r+off; num=x+delta[x%C]
                    assert num%C==0
                    if num//C<=v-p-d*(1-sig):opt.append(1-sig)
                    return opt
                for j in range(len(c)):
                    if j==base:continue
                    opt=feasible(1,c[j])
                    if not opt or feasible(2,c[j]+c[base]):continue
                    allowed=tuple((c[i] if sig==0 else C-c[i]) for i in range(len(c)) if i not in (base,j) and not feasible(2,c[j]+c[i]))
                    if not coin(allowed,w)[w]:continue
                    val=max(v,v-d*max(opt))
                    if best is None or val>best:best=val;wit=(v,sig,w,j,max(opt),allowed)
    assert best is not None,(offsets,r)
    return best,wit

def tame_eventual(n,offsets,strict=True):
    d,c,C,A,B,K,H,Q,delta=data(tuple(offsets));q,r=divmod(n,C)
    assert gcd(n,d)==1
    if strict:assert q>=Q,(n,C*Q)
    v,w=intercept(tuple(offsets),r)
    return q+v,w

if __name__=='__main__':
    import sys
    off=tuple(map(int,sys.argv[1:]))
    d,c,C,A,B,K,H,Q,delta=data(off)
    print('threshold',C*Q,'C',C,'d',d,'delta',delta)
    for r in range(C):
        if gcd(r,gcd(C,d))!=1:continue
        v,w=intercept(off,r);print(r,v,w,flush=True)
