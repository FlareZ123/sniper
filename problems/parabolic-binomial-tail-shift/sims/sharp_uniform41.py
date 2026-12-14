from fractions import Fraction as Q
from math import factorial
from functools import lru_cache

def atan_sum(x, last):
    return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(last+1))
pi4lo = 4*atan_sum(Q(1,5),11)-atan_sum(Q(1,239),12)
pi4hi = 4*atan_sum(Q(1,5),12)-atan_sum(Q(1,239),11)
assert Q(8862269,10000000)**2 < pi4lo < pi4hi < Q(8862270,10000000)**2
@lru_cache(None)
def moment_bounds(a):
    b = a/2
    x = b*b
    assert 0 <= x < 1
    p = sum(x**j/factorial(j) for j in range(9))
    eupper = p + x**9/(factorial(9)*(1-x/10))
    lo = sum((-1)**j*b**(2*j+1)/(factorial(j)*(2*j+1)) for j in range(8))
    hi = sum((-1)**j*b**(2*j+1)/(factorial(j)*(2*j+1)) for j in range(9))
    lower = [p*(Q(8862269,10000000)+lo)]
    upper = [eupper*(Q(8862270,10000000)+hi)]
    for arr in (lower,upper):
        arr.append((a*arr[0]+1)/2)
        for k in range(1,8):
            arr.append((a*arr[k]+k*arr[k-1])/2)
    return lower, upper

def outer_bound(l,r,amin=Q(1)):
    L,_ = moment_bounds(l)
    _,U = moment_bounds(r)
    w = min(r/amin,Q(1))
    S = max(Q(0), U[0] - l*L[1])
    main = Q(1,2)+(r+2*w)*S/4
    err = w*max(Q(0), -L[0]+U[2]/2+Q(2,3)*U[4]+w*max(Q(0),(r+2*w)*U[2]/2-L[1]))
    return main + err/63 + Q(1,100000)

def prod_range(a,b,c,d):
    v = [a*c,a*d,b*c,b*d]
    return min(v),max(v)

def inner_bound(l,r,m0=63,amin=Q(1),amax=Q(37,25)):
    L,_ = moment_bounds(l)
    _,U = moment_bounds(r)
    wlo=l/amax; whi=r/amin
    blo=l/2+wlo; bhi=r/2+whi
    shi=whi/m0
    cup=U[2]-L[4]/2
    kup=-L[0]+(Q(1,2)-l*l/8)*U[4]+r*U[3]/6 + cup*(whi*whi+r*whi if cup>=0 else wlo*wlo+l*wlo)
    Mlo=blo*L[2]-U[1]; Mhi=bhi*U[2]-L[1]
    n4lo,n4hi=prod_range((blo*blo-1)/2,(bhi*bhi-1)/2,L[4],U[4])
    n3lo,n3hi=prod_range(l/3-bhi,r/3-blo,L[3],U[3])
    Nlo=n4lo+n3lo; Nhi=n4hi+n3hi
    mabs=max(abs(Mlo),abs(Mhi)); nabs=max(abs(Nlo),abs(Nhi))
    rho=Q(989,1000)
    assert rho*rho <= 1-shi*bhi
    _,Uh=moment_bounds(r/rho)
    Uh=[x/rho**(k+1) for k,x in enumerate(Uh)]
    err=U[3]/2+shi*(U[4]/4+Q(4,9)*U[6])+bhi*(Uh[4]/2+Uh[6]/2+shi*(Uh[5]/3+shi*(Uh[6]/4+Q(4,9)*Uh[8])))
    return kup+shi*(mabs+whi*nabs+err)+Q(1,10000)

assert Q(3072,63**5)<Q(1,100000)
assert Q(20*120*8**5,63**7)<Q(1,10000)
alpha=Q(3,4); L,U=moment_bounds(alpha)
assert alpha*(L[0]-alpha*U[1])>Q(49,100)

for name,amax,amin,threshold in (
    ("broad",Q(37,25),Q(1),Q(347,400)),
    ("small",Q(7,5),Q(29,25),Q(9671,11600)),
):
    n=int(amax*1000)
    assert Q(n,1000)==amax
    outer=[]; inner=[]
    for j in range(n):
        l,r=Q(j,1000),Q(j+1,1000)
        if 650<=j<950:
            inner.append((inner_bound(l,r,amin=amin,amax=amax),j))
        else:
            outer.append((outer_bound(l,r,amin=amin),j))
    maxo,io=max(outer); maxi,ii=max(inner)
    assert maxo<threshold
    assert maxi<0
    print(name,"outer cells",len(outer),"worst",io,float(maxo),flush=True)
    print(name,"inner cells",len(inner),"worst",ii,float(maxi),flush=True)
    print("PASS: exact optimal uniform constant for m>=63")
