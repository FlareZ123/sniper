from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from top_gap_fair126 import states, physical
from tilt_checker126 import tokens, child

@lru_cache(None)
def moves(h):
    out=tuple((child(h,v),s) for v,s in tokens(h))
    assert Counter(out)==Counter(physical(h,g) for g in range(2*len(h)+1))
    return out

def pairs(m):
    for h in states(m):
        c=Counter(h)
        for a,k in c.items():
            for d in range(1,k+1):
                cc=c.copy();cc[a]-=d;cc[a+1]+=d
                t=tuple(sorted(cc.elements()))
                if any(x>i for i,x in enumerate(t,1)):continue
                w=a+sum(x<=a for x in t)
                yield h,t,a,d,w

def classify(maxm=8):
    nc=nr=ne=ng=0
    for m in range(1,maxm+1):
        for h,t,a,d,w in pairs(m):
            nc+=1;u=w+d;bd=h[-1]!=t[-1]
            assert not bd or (h[-1],t[-1])==(a,a+1)
            for r,((x,i),(y,j)) in enumerate(zip(moves(h),moves(t)),1):
                nr+=1
                diff=Counter(x)-Counter(y); rev=Counter(y)-Counter(x)
                if r<=w:
                    w1,d1=w+2,d-int(bd);ne+=1
                elif r<=u:
                    w1,d1=w,d+2-int(bd);ng+=1
                else:w1,d1=w,d
                assert (diff==Counter({a:d1}) and rev==Counter({a+1:d1})) if d1 else (not diff and not rev)
                assert a+sum(v<=a for v in y)==w1
                assert i-j==int(bd and r==u)
    print('discrepancy pairs',nc,'paired ranks',nr,'low',ne,'middle',ng,'PASS',flush=True)

def ratio(w,C=F(1,3),A=1):return 1+C/(w-A)
def J(w,C,A):return w*(1-1/(ratio(w,C,A)*ratio(w+1,C,A)))
def K(w,C,A):return w*(1-1/ratio(w,C,A))
def potential(w,d,C=F(1,3),A=1):
    z=F(1)
    for i in range(w,w+d):z*=ratio(i,C,A)
    return z

def profiles():
    cnt=0
    for p in (F(101,100),F(11,10),F(5,4),F(9,7),F(2),F(5),F(10)):
        C=7*(p-1)/6 if p<=F(9,7) else max(F(1),2*(p-1))
        A=1 if p<=F(9,7) else (2*C+1).__ceil__()
        w0=2 if A==1 else A+(4*(C+1)).__ceil__()
        for w in range(w0,w0+250):
            assert J(w,C,A)>=J(w+1,C,A)
            assert K(w,C,A)>=K(w+1,C,A)
            assert J(w,C,A)-K(w+1,C,A)>=p-1
            for d in (1,2,5,11):
                z=potential(w,d,C,A)
                assert w*potential(w+2,d,C,A)+d*potential(w,d+2,C,A)<=(w+d)*z
                assert w*potential(w+2,d-1,C,A)+(d+p-1)*potential(w,d+1,C,A)<=(w+d)*z
                cnt+=1
    print('rational profile/potential comparisons',cnt,'PASS',flush=True)

@lru_cache(None)
def Z(h,r,q):
    if r==0:return F(1)
    return sum(q**i*Z(x,r-1,q) for x,i in moves(h))

@lru_cache(None)
def mixedZ(h,t,r,q,p):
    if r==0:return F(1)
    if h==t:return Z(t,r,q)
    return sum(q**j*p**(i-j)*mixedZ(x,y,r-1,q,p) for (x,i),(y,j) in zip(moves(h),moves(t)))

def momentcheck():
    cnt=0
    for q in (F(1),F(5,4),F(2),F(8)):
        p=F(9,7)
        for m in range(2,7):
            for h,t,a,d,w in pairs(m):
                r=8-m
                assert mixedZ(h,t,r,q,p)<=potential(w,d)*Z(t,r,q)
                cnt+=1
        Z.cache_clear();mixedZ.cache_clear()
    print('exact tilted common-rank moment comparisons',cnt,'PASS',flush=True)

if __name__=='__main__':classify();profiles();momentcheck()
