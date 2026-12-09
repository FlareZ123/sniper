"""Exact certificate and independent finite diagnostics for excursion-orbit-agent51.md.
Run Python 3 (stdlib only). Finite diagnostics do not replace the proof.
"""
from fractions import Fraction as F
from itertools import permutations, product
from math import factorial, isqrt
from functools import lru_cache

ROWS = [
 (0,21,1000,1000),(21,23,1000,1091),(23,25,1000,1120),
 (25,28,1000,1143),(28,31,1000,1176),(31,35,1000,1201),
 (35,40,1000,1228),(40,46,1000,1254),(46,52,1000,1277),
 (52,57,1000,1296),(57,61,1000,1308),(61,64,981,1314),
 (64,66,903,1319),(66,68,830,1320),(68,70,760,1322),
 (70,71,727,1326),(71,72,694,1327),(72,73,662,1328),
 (73,75,601,1326),(75,77,542,1329),(77,80,458,1330),
 (80,85,330,1332),(85,85,0,1338)]

def certificate():
    z=F(3,5); d=10**6; start=0
    for i,(lo,hi,gm,xx) in enumerate(ROWS):
        assert lo==start and (lo<hi or i==len(ROWS)-1)
        start=hi
        p,g,x=F(hi,200),F(gm,1000),F(xx,1000)
        assert 0<=g<=1 and 0<=p<=F(1,2) and g*p<=F(1,3)
        assert 1<=x<1/z
        k=g*(1-p-p/(1-g*p)); assert k>=0
        y=1/sum((k**j/factorial(j) for j in range(9)),F(0))
        s=1-z*x
        t=F(isqrt(s.numerator*d*d//s.denominator),d)
        up=F(632456,d)
        assert 0<t and t*t<=s and up*up>=1-z
        G=up/(t+(1-y)*z*x/2)
        assert G**125 < F(243,250)**1000 * x**(3*lo)
    assert ROWS[-1][:3]==(85,85,0)
    print('Exact rational upper-bound certificates:',len(ROWS),'PASS')

def stirling(n):
    if n==0:
        yield ()
    else:
        for w in stirling(n-1):
            for i in range(len(w)+1):
                yield w[:i]+(n,n)+w[i:]

def parking(w):
    used=set(); disp=[]; pos=[]
    for v in w:
        j=v
        while j in used: j+=1
        used.add(j); disp.append(j-v); pos.append(j)
    return tuple(disp),tuple(pos)

def prefix(w,m,r):
    j=0; reds=[]; active=set(); low=0
    while j<len(w):
        v=w[j]
        if v<=m:
            low+=1
            if low==r: break
            assert not active
        elif v in active:
            active.remove(v)
        else:
            if not active and j+1<len(w) and w[j+1]==v:
                reds.append(v)
            active.add(v)
        j+=1
    assert not active
    return j,reds

def scan(w,n):
    c=[0]*(n+2); u=[0]*(n+2); occ=[0]*(n+2)
    for v in w: c[v]+=1
    for j in range(1,n+2):
        occ[j]=int(u[j-1]+c[j]>0)
        u[j]=max(0,u[j-1]+c[j]-1)
    return c,u,occ

def orbit_diagnostic():
    prefixes=new=orbits=perms=0
    for n in range(2,7):
        for w in stirling(n):
            d,_=parking(w)
            for m in range(1,n):
                for r in range(1,2*m+2):
                    end,reds=prefix(w,m,r)
                    c,u,occ=scan(w[:end],2*n+2)
                    good=[v for v in reds if v<n and u[v-1]==0 and c[v+1]==0]
                    prefixes+=1
                    if any(occ[v-1] or occ[v+2] for v in good): new+=1
                    if not good: continue
                    _,pos=parking(w[:end])
                    for v in good:
                        assert sorted(pos[j] for j in range(end) if w[j]==v)==[v,v+1]
                    if len(good)<2: continue
                    orbits+=1
                    for perm in permutations(good):
                        mp=dict(zip(good,perm)); ww=tuple(mp.get(v,v) if j<end else v for j,v in enumerate(w))
                        for v in range(1,n+1):
                            a,b=[j for j,x in enumerate(ww) if x==v]
                            assert all(x>v for x in ww[a+1:b])
                        assert parking(ww)[0]==d
                        perms+=1
    print('Primitive pair diagnostic:',prefixes,'prefixes,',new,'beyond two-free-neighbor criterion,',orbits,'nontrivial orbits,',perms,'permutations PASS')

def weighted_diagnostic():
    cases=0
    for p,r,e,g in product((F(1,8),F(1,4),F(2,5)),(F(1,16),F(1,8)),(F(1,3),F(2,3)),(F(1,2),F(3,4))):
        assert r<=p and g*p<=F(1,3)
        a=1-p; delta=(1-e)*r; U=1/(1-g*delta); lam=p*U+a/U
        assert 0<lam<=1
        @lru_cache(None)
        def dp(n,c,pending):
            if n==0: return F(1)
            return (a*(e if pending else 1)*dp(n-1,max(0,c-1),False)
                    +(p-r)*dp(n-1,c+1,False)+r*dp(n-1,c+1,c==0))
        for h,c in product(range(9),range(5)):
            direct=F(0)
            # Exact direct weighted enumeration, independently of DP transitions.
            if h<=5:
                for w in product(range(3),repeat=h):
                    u=c; count=0; prev=False; prob=F(1)
                    for col in w:
                        prob*=(a,p-r,r)[col]
                        if prev and col==0: count+=1
                        prev=(u==0 and col==2)
                        u=max(0,u+(1 if col else -1))
                    direct+=prob*e**count
                assert direct==dp(h,c,False)
            assert dp(h,c,False)<=2/e*lam**h*U**c
            cases+=1
    print('Weighted excursion diagnostic:',cases,'exact DP bounds, direct enumeration for h<=5 PASS')

if __name__=='__main__':
    certificate()
    orbit_diagnostic()
    weighted_diagnostic()
