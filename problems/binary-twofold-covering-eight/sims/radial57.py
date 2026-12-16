"""Complete finite radial-profile enumeration, not an optimization solver."""
from math import comb
from functools import lru_cache
V=tuple(comb(9,d) for d in range(5))
R=tuple(tuple((d if j==d-1 else 0)+(9-d if j==min(d+1,4) else 0) for j in range(5)) for d in range(5))
@lru_cache(None)
def comp(n,caps):
    if len(caps)==1:return ((n,),) if 0<=n<=caps[0] else ()
    return tuple((x,)+a for x in range(max(0,n-sum(caps[1:])),min(n,caps[0])+1) for a in comp(n-x,caps[1:]))
B=[tuple(sum(R[d][j] for j in range(5) if S>>j&1) for d in range(5)) for S in range(1,32)]
def profiles(hist,m2):
    n1,n2,n3,n4=hist
    for m3 in range(0,56-m2):
        m=(1,6,m2,m3,55-m2-m3)
        if m[4]<0:continue
        e=tuple(sum(m[j]*R[j][d] for j in range(5))-2*V[d] for d in range(5))
        if any(x<0 for x in e):continue
        for a4 in comp(n4-1,tuple(x//4 for x in e[1:])):
            r3=tuple(e[d]-4*a4[d-1] for d in range(1,5))
            for a3 in comp(n3,tuple(x//3 for x in r3)):
                r2=tuple(r3[d]-3*a3[d] for d in range(4))
                for a2 in comp(n2,tuple(x//2 for x in r2)):
                    a1=tuple(r2[d]-2*a2[d] for d in range(4))
                    if sum(a1)!=n1:continue
                    h=((0,)+a1,(0,)+a2,(0,)+a3,(1,)+a4)
                    if any(sum(h[j][d] for j in range(4))>V[d] for d in range(5)):continue
                    odd=tuple(h[0][d]+h[2][d] for d in range(5))
                    if any((m[d]-sum(R[j][d]*odd[j] for j in range(5)))%2 for d in range(5)):continue
                    if any(sum(m[j] for j in range(5) if S>>j&1)>sum(min(3,b[d])*h[0][d]+min(5,b[d])*h[2][d] for d in range(5)) for S,b in enumerate(B,1)):continue
                    yield m,h
if __name__=='__main__':
 from cover62_agent57 import ALLOC
 for a,(h,o) in ALLOC.items():print(a,[len(list(profiles(h,m))) for m in (5,6,7,8)])
