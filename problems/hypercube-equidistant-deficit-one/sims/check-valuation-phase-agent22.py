#!/usr/bin/env python3
"""Exact cyclotomic arithmetic and fiber support diagnostics."""
from collections import Counter
from itertools import product
from math import comb
from random import Random

INF=10**12
def v2(x):
    return INF if x==0 else (abs(x)&-abs(x)).bit_length()-1

class Ring:
    def __init__(self,a):
        self.q=1<<a; self.d=self.q//2; self.zero=(0,)*self.d
        self.one=(1,)+(0,)*(self.d-1)
    def root(self,j):
        j%=self.q
        out=[0]*self.d; out[j%self.d]=1 if j<self.d else -1
        return tuple(out)
    def add(self,x,y): return tuple(a+b for a,b in zip(x,y))
    def scale(self,k,x): return tuple(k*a for a in x)
    def mul(self,x,y):
        z=[0]*self.d
        for i,a in enumerate(x):
            for j,b in enumerate(y):
                k=i+j; z[k%self.d]+=a*b*(1 if k<self.d else -1)
        return tuple(z)
    def val(self,x):
        return min(self.d*v2(sum(x[j]*comb(j,i)*(-1)**i for j in range(i,self.d)))+i
                   for i in range(self.d))
    def w(self,j):
        j%=self.q
        return self.d if j in (0,self.d) else 1<<v2(j)

def fwht(a):
    a=a[:]; h=1
    while h<len(a):
        for i in range(0,len(a),2*h):
            for j in range(i,i+h): a[j],a[j+h]=a[j]+a[j+h],a[j]-a[j+h]
        h*=2
    return a

def distribution(R,N,k):
    step=Counter((int(j==R.d),R.w(j)) for j in range(R.q))
    d=Counter({(0,0):1})
    for _ in range(N):
        nd=Counter()
        for (h,w),v in d.items():
            for (hh,ww),u in step.items():
                if h+hh<=k: nd[h+hh,w+ww]+=v*u
        d=nd
    return d

def check():
    rng=Random(2201517)
    root_cases=0; fibers=0; sums=0; exact_certificates=0; balanced_certificates=0; allval=0
    for a in range(1,7):
        R=Ring(a)
        for j in range(R.q):
            for sg in (-1,1):
                z=R.add(R.one,R.scale(sg,R.root(j)))
                assert z==R.zero or R.val(z)==R.w(j)
                root_cases+=1
        assert sum(R.w(j) for j in range(R.q))==R.d*(a+1)
        for _ in range(30):
            x=tuple(rng.randint(-5,5) for _ in range(R.d))
            y=tuple(rng.randint(-5,5) for _ in range(R.d))
            if any(x) and any(y): assert R.val(R.mul(x,y))==R.val(x)+R.val(y)
            allval+=1
    for a in range(1,4):
        R=Ring(a); q=R.q
        for rep in range(22):
            n=rng.randrange(4,10); k=rng.randrange(0,min(5,n//2)+1)
            rows=[[rng.choice((-1,1)) for _ in range(n)] for _ in range(k)]
            offsets=[rng.randrange(-5,6)*2+n%2 for _ in range(k)]
            v=[(1,rng.randrange(2)) for _ in range(n)]
            Gsize=2*q; logG=a+1
            vals=[]; sig=[]
            for x in range(1<<n):
                p=1
                for row,c in zip(rows,offsets):
                    p*=c+sum(row[i]*(-1 if x>>i&1 else 1) for i in range(n))
                vals.append(p)
                sig.append((x.bit_count()%q,sum(v[i][1] for i in range(n) if x>>i&1)%2))
            raw=fwht(vals); assert all(x%(1<<n)==0 for x in raw)
            coef=[x>>n for x in raw]; t=k-(k+1).bit_length()+1
            assert all(x%(1<<t)==0 for x in coef)
            assert all(c==0 for S,c in enumerate(coef) if S.bit_count()>k)
            for attempt in range(3):
                phase=[rng.randrange(q) for _ in range(n)]
                if q==4 and attempt==0:
                    phase=[(i%2)+2*rng.randrange(2) for i in range(n)]
                direct_by_char={}; low=INF
                for u,w in product(range(q),range(2)):
                    z=[(phase[i]+u+R.d*w*v[i][1])%q for i in range(n)]
                    H=sum(j==R.d for j in z); V=sum(R.w(j) for j in z)
                    direct=R.zero
                    for x in range(1<<n):
                        if vals[x]:
                            direct=R.add(direct,R.scale(vals[x],R.root(sum(z[i] for i in range(n) if x>>i&1))))
                    if H>k: assert direct==R.zero
                    else:
                        assert direct==R.zero or R.val(direct)>=R.d*t+V
                        low=min(low,R.d*t+V)
                    direct_by_char[u,w]=direct
                for g in product(range(q),range(2)):
                    T=R.zero
                    for x in range(1<<n):
                        if sig[x]==g and vals[x]:
                            T=R.add(T,R.scale(vals[x],R.root(sum(phase[i] for i in range(n) if x>>i&1))))
                    Y=R.zero
                    for u,w in product(range(q),range(2)):
                        Y=R.add(Y,R.mul(direct_by_char[u,w],R.root(-u*g[0]-R.d*w*g[1])))
                    assert Y==R.scale(Gsize,T)
                    assert T==R.zero or R.val(T)>=low-R.d*logG
                    sums+=1
            dists={N:distribution(R,N,k) for N in range(1,n+1)}
            for g in product(range(q),range(2)):
                S=[v2(vals[x]) for x in range(1<<n) if sig[x]==g and vals[x]]
                if not S: continue
                s=min(S); cnt=S.count(s); fibers+=1
                for N,dist in dists.items():
                    bad=sum(c for (h,w),c in dist.items() if w<=R.d*(s-t+logG))
                    if Gsize*bad<q**N:
                        assert cnt>=2**(n-N+1); exact_certificates+=1
                    if q==4 and R.d*t+N+N//2-R.d*logG>R.d*s:
                        assert cnt>=2**(n-N+1); balanced_certificates+=1
    R=Ring(2)
    N=140; k=35; t=k-(k+1).bit_length()+1; s=3*k; logG=6
    assert R.d*t+N+N//2-R.d*logG>R.d*s
    print(dict(root_valuations=root_cases,multiplicative_valuations=allval,
               nonempty_fibers=fibers,character_sums=sums,
               exact_joint_certificates=exact_certificates,balanced_certificates=balanced_certificates))

if __name__=='__main__': check()
