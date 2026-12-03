from functools import lru_cache
from math import isqrt
S=10000
S2=S*S

def ceildiv(a,b):return -(-a//b)

def types(targets,L,R):
    qhi=R*R
    maxk=ceildiv(R,S)
    t=[]
    for a in range(1,maxk+targets[0]-9):
        for b in range(1,maxk+targets[1]-9):
            d=a+b
            if d*S2>=qhi:continue
            ly=S*max(0,a-targets[0]+9,b-targets[1]+9)
            u2=min(a*a*S2,b*b*S2,qhi,ceildiv(9*d*(qhi-d*S2)*S2,4*qhi-3*d*S2))
            if u2<=ly*ly:continue
            uy=isqrt(u2-1)+1
            t.append((a,b,ly,u2,uy))
    return t

@lru_cache(None)
def comps(n,k):
    if k==1:return ((n,),)
    if k==0:return ((),) if n==0 else ()
    return tuple((i,)+c for i in range(n+1) for c in comps(n-i,k-1))

def profiles(n,targets,L,R,mean=False):
    ts=types(targets,L,R)
    if not ts:return []
    qlo=L*L;qhi=R*R
    if n==10:lo_num,lo_den,hi_num,hi_den=5,1,8,1
    else:lo_num,lo_den,hi_num,hi_den=119,25,37,4
    vals=[]
    for a,b,ly,u2,uy in ts:
        mmax=(a*S-L)*(uy if a*S>=L else ly)
        mmin=(a*S-R)*(ly if a*S>=R else uy)
        vals.append((a,b,a*a,b*b,ly*ly,u2,mmin,mmax))
    res=[]
    for c in comps(n,len(ts)):
        if mean:
            # Every true profile has max a >= nu. Intervals are open below.
            if L%S==0 and R>L:
                if not any(count and a*S>L for count,(a,*_) in zip(c,ts)):continue
            elif not any(count and a*S>=L for count,(a,*_) in zip(c,ts)):continue
        a,b,aa,bb,l2,u2,mmin,mmax=(sum(x*v[i] for x,v in zip(c,vals)) for i in range(8))
        if targets==(10,10) and a!=b:continue
        if u2<9*qlo or l2>9*qhi:continue
        if (a+b)*S2*lo_den<lo_num*qlo or (a+b)*S2*hi_den>hi_num*qhi:continue
        if aa*S2>targets[0]*qhi or bb*S2>targets[1]*qhi:continue
        if mean and (mmin>0 or mmax<0):continue
        res.append((a,b,tuple((t[0],t[1],x) for t,x in zip(ts,c) if x)))
    return res

def check(L,R):
    p=profiles(10,(10,11),L,R,True); q=profiles(11,(10,10),L,R)
    return [x for x in p if any(y[0]==x[1] for y in q)]

if __name__ == "__main__":
    survivors = []
    for L in range(14000, 41000, 100):
        R = L + 100
        if check(L, R):
            survivors.append((L, R))
    # The intervals are (L/S,R/S], with conservative closed bounds.
    # All endpoints except 1.4 are covered by the preceding interval.
    assert survivors == [(L, L+100) for L in range(28900, 30000, 100)], survivors
    print("270 rational interval tests PASS; surviving cover: (2.89,3.00]")
