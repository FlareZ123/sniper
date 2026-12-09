"""Exact integer replay of the odd social frontier's Boolean exchange lemma."""
from functools import lru_cache
from random import Random
from math import prod, comb

@lru_cache(None)
def downsets(d):
    if d==0: return (0,1)
    H=1<<(d-1);prev=downsets(d-1)
    return tuple(a|(b<<H) for a in prev for b in prev if a&b==b)

@lru_cache(None)
def data(d):
    D=1<<d; M=D//2; full=D-1
    dis=[(a,b) for a in range(D) for b in range(a+1,D) if a&b==0 and a|b!=full]
    pair=lambda a:min(a,full^a)
    comp=sorted(set(tuple(sorted((pair(a),pair(b)))) for a,b in dis))
    fs=[]
    if d<=5:
        for mask in downsets(d):
            F=[a for a in range(D) if mask>>a&1]
            if any(mask>>(full^a)&1 for a in F):continue
            U=[a for a in range(D) if not mask>>a&1 and not mask>>(full^a)&1]
            if any(a!=b and a&b==a for a in U for b in U):fs.append(F)
    return dis,comp,fs

def costs(a,b):
    d=len(a);D=1<<d
    return [prod(b[i] if x>>i&1 else a[i] for i in range(d)) for x in range(D)]

def check(a,b,enumerate_relaxed=True):
    d=len(a);D=1<<d;M=D//2;full=D-1
    dis,comp,fs=data(d);c=costs(a,b);h=[max(c[i],c[full^i]) for i in range(M)];H=sum(h)
    optimum=[-1]*(M-1)
    for i,j in comp:
        s=h[i]+h[j];other=sorted(h[l] for l in range(M) if l!=i and l!=j)
        optimum[M-2]=max(optimum[M-2],H-s)
        for z,v in enumerate(other):
            s+=v;k=M-3-z
            optimum[k]=max(optimum[k],H-s)
    if enumerate_relaxed:
        upper=[-1]*(M-1)
        for x,y in dis:
            h2=h[:];h2[min(x,full^x)]=c[full^x];h2[min(y,full^y)]=c[full^y]
            s=0;upper[0]=0
            for k,v in enumerate(sorted(h2,reverse=True)[:M-2],1):
                s+=v;upper[k]=max(upper[k],s)
        assert optimum==upper,(a,b,optimum,upper)
    if fs:
        brute=[-1]*(M-1)
        for F in fs:
            if len(F)<=M-2:brute[len(F)]=max(brute[len(F)],sum(c[x] for x in F))
        assert optimum==brute,(a,b,optimum,brute)
    return optimum,h,c

def replay():
    rng=Random(31999);cases=0;dimensions=0
    for d,n in [(2,20),(3,50),(4,80),(5,30),(6,12),(7,3)]:
        for t in range(n):
            b=[rng.randrange(2,20) for _ in range(d)]
            a=[v+rng.randrange(0,20) for v in b]
            if t%5==0:a=[v+1 for v in b]
            opt,h,c=check(a,b)
            cases+=1;dimensions+=len(opt)
        print('d',d,'cases',n,'sizes each',len(opt),'PASS')
    uniform=0
    for d in range(2,9):
        for a,b in [(4,3),(5,2),(3,2),(5,5)]:
            opt,h,c=check([a]*d,[b]*d,enumerate_relaxed=d<=5)
            M=(1<<d)//2;H=sum(h);ascending=sorted(h)
            for k,v in enumerate(opt):
                m=M-k;W=H-sum(ascending[:m]);penalty=0
                if a>b and d%2==0 and k>0 and 2<=m<=comb(d,d//2)//2:
                    j=d//2;penalty=(a-b)*a**j*b**(j-1)
                assert v==W-penalty,(d,a,b,k,v,W,penalty)
                uniform+=1
    print('TOTAL arbitrary-weight vectors',cases,'size instances',dimensions,'uniform sizes',uniform,'PASS')
    opt,_,_=check([4]*4,[3]*4)
    assert opt[6]==1120
    print('Example (4,2,1)^4, t=3: lonely optimum 1120, total 1123 PASS')

if __name__=='__main__':replay()
