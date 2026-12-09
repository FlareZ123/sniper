#!/usr/bin/env python3
"""Exact rational certificate; floating point ONLY orders witnesses."""
from fractions import Fraction as Q
from math import log, factorial, comb
from functools import lru_cache

Clo=Q(438905609893,10**11); Chi=Q(438905609894,10**11)
e=sum(Q(2**j,factorial(j)) for j in range(23))
assert Clo < e-3 and e-3+Q(2**23,factorial(23))/(1-Q(2,24)) < Chi
A0=Q(221,1000); A1=Q(22784,100000); D0=Q(4,100); D1=Q(12,100)
q=Q(18,100)
assert 1/Clo < A1 and 1-A0*Clo < q*q
assert D0 < (1-q)**2*(Clo+2-2*q)/Chi**3
assert (1+q)**2*(Chi+2+2*q)/Clo**3 < D1
# Q>=0 in Bernstein basis on these nine intervals.
c={0:1582,1:-11544,2:21177,6:-13942,21:2744}
ends=[0,16,24,32,48,56,60,62,63,64]
for l,r in zip(ends,ends[1:]):
    p=[sum(Q(cj*comb(j,k)*l**(j-k)*(r-l)**k,64**j) for j,cj in c.items() if j>=k) for k in range(22)]
    assert all(sum(p[j]*Q(comb(k,j),comb(21,j)) for j in range(k+1))>0 for k in range(22))
assert 2*21177+21*2744<=100000 and 11544+6*13942<=100000

@lru_cache(maxsize=16384)
def unit_log(x):
    u=(x-1)/(x+1); u2=u*u; p=u; lo=Q(0)
    for j in range(12):
        lo += 2*p/(2*j+1); p*=u2
    return lo,lo+2*p/(25*(1-u2))
L2=unit_log(Q(2))
@lru_cache(maxsize=16384)
def logs(x):
    assert x>0
    k=0
    while x<1:x*=2;k-=1
    while x>2:x/=2;k+=1
    l,h=unit_log(x)
    return l+k*L2[k<0],h+k*L2[k>=0]

T=[Q(x,20) for x in [60,70,80,84,86,88,90,92,94,96,100,105,110,120]]
V=list(map(Q,[7,8,9,10,12,14,16,18,20,22,25,30,35,40,50,60]))
H={Q(1):Q(11544,100000),Q(2):Q(-21177,100000),Q(6):Q(13942,100000),Q(21):Q(-2744,100000)}

def F(a,d,t):return 1+t-a*t*t+d*t**3
def Fp(a,d,t):return 1-2*a*t+3*d*t*t

def absmax(lo,hi):return max(abs(lo),abs(hi))
# Interval helpers.
def add(A,B):return A[0]+B[0],A[1]+B[1]
def mul(c,A):return (c*A[0],c*A[1]) if c>=0 else (c*A[1],c*A[0])

def verify(box):
    al,ah,dl,dh=box; a=(al+ah)/2; d=(dl+dh)/2; da=(ah-al)/2; dd=(dh-dl)/2
    if ah<=A0:return 'trivial'
    # use floating-point solely to rank potential witnesses, never to accept a box
    af,df=float(a),float(d)
    times=set(T+V+list(H)); fs={t:1+float(t)-af*float(t)**2+df*float(t)**3 for t in times}
    if min(fs.values())<=0:
        for t in times:
            if F(al,dh,t)<1:return 'positive'
        return None
    gs={t:log(fs[t])/float(t) for t in times}
    ns={t:fs[t]*log(fs[t])-float(t)*(1-2*af*float(t)+3*df*float(t)**2) for t in T}
    cand=[(-ns[t]/float(t)**2,'growth',t,None) for t in T]
    cand += [(sum(float(c)*gs[t] for t,c in H.items())-.01582-af+float(A0),'laplace',None,None)]
    cand += [((gs[t]-gs[v]-(float(v)-float(t))*ns[t]/float(t)**2)/float(v)-af+float(A0),'entropy',t,v) for t in T for v in V]
    cand.sort(key=lambda x:x[0],reverse=True)
    # exact interval values cached per box
    cache={}
    def data(t):
        if t not in cache:
            fl,fu=F(ah,dl,t),F(al,dh,t); fc=F(a,d,t)
            if fl<=0:return None
            ll,lu=logs(fl)[0],logs(fu)[1]; lc=logs(fc)
            cache[t]=((fl,fu),(ll,lu),fc,lc)
        return cache[t]
    for _,kind,t,v in cand[:4]:
        if kind=='growth':
            info=data(t)
            if info is None:continue
            (_, _),(ll,lu),fc,lc=info
            nup=fc*lc[1]-t*Fp(a,d,t)
            nup += da*t*t*absmax(1-lu,1-ll)+dd*t**3*absmax(ll-2,lu-2)
            if nup<0:return 'growth'
        elif kind=='laplace':
            val=-Q(1582,100000)-a+A0; pa=(Q(-1),Q(-1)); pd=(Q(0),Q(0));ok=True
            for u,c in H.items():
                info=data(u)
                if info is None:ok=False;break
                (fl,fu),_,fc,lc=info
                val += mul(c/u,lc)[0]
                pa=add(pa,mul(-c*u,(1/fu,1/fl)))
                pd=add(pd,mul(c*u*u,(1/fu,1/fl)))
            if ok and val>da*absmax(*pa)+dd*absmax(*pd):return 'laplace'
        else:
            it,iv=data(t),data(v)
            if it is None or iv is None:continue
            (fl,fu),(ll,lu),fc,lc=it;(vl,vu),_,vc,lv=iv
            val=(lc[0]/t-lv[1]/v-(v-t)*(fc*lc[1]-t*Fp(a,d,t))/t**2)/v-a+A0
            pa=add(add(mul(-t,(1/fu,1/fl)),mul(v,(1/vu,1/vl))),mul(-(v-t),(1-lu,1-ll)))
            pa=add(mul(1/v,pa),(Q(-1),Q(-1)))
            pd=mul(1/v,add(add(mul(t*t,(1/fu,1/fl)),mul(-v*v,(1/vu,1/vl))),mul(-(v-t)*t,(ll-2,lu-2))))
            if val>da*absmax(*pa)+dd*absmax(*pd):return 'entropy'
    return None

def main():
    stack=[((A0,A1,D0,D1),0)]; counts={};n=0;maxdepth=0
    while stack:
        box,dep=stack.pop();n+=1;maxdepth=max(maxdepth,dep)
        result=verify(box)
        if result:
            counts[result]=counts.get(result,0)+1;continue
        assert dep<40,('unresolved',box)
        al,ah,dl,dh=box
        if (ah-al)/(A1-A0)>=(dh-dl)/(D1-D0):
            m=(al+ah)/2; parts=[(al,m,dl,dh),(m,ah,dl,dh)]
        else:
            m=(dl+dh)/2; parts=[(al,ah,dl,m),(al,ah,m,dh)]
        stack.extend((p,dep+1) for p in parts)
        if n%1000==0:print(n,len(stack),counts,maxdepth,flush=True)
    print('PASS',n,'nodes',maxdepth,'depth',counts)
if __name__=='__main__':main()
