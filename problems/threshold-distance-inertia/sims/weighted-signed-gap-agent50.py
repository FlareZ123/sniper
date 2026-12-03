"""Exact diagnostics for constant-weight signed corner and sharp one-negative caps."""
from fractions import Fraction as Q
from itertools import product

def C(j,w): return (w**j-1)//(w-1)

def det(d,w):
    p,q=1,0
    for a in d:p,q=a*p-w*q,p
    return p

def inertia(d,w):
    i=r=p=z=0;x=Q(0)
    while i<len(d):
        y=d[i]-x
        if y:
            r+=y<0;p+=y>0;x=w/y;i+=1
        elif i+1<len(d):
            r+=1;p+=1;x=Q(0);i+=2
        else:z+=1;i+=1
    return p,r,z

def corner(d,w): return Q(det(d[:-1],w),det(d,w))

def negmax(j,w):
    if j==1:return Q(-1)
    if j==2:return Q(1,w+1)
    if j<=4:return Q(C(j-1,w))
    return Q(C(j,w)-w*(w*w+2))

def negword(j,w):
    if j==1:return [-1]
    if j==2:return [-1,1]
    if j<=4:return [-1,1]+[w+1]*(j-3)+[1]
    return [w+1]*(j-5)+[w*(w+1)+1,1,1,w-1,1]

def pdword(j,w):return [w+1]*(j-1)+[1] if j else []

def manyword(j,r,w):
    assert r>=1 and j>=3*r+2
    return [w+1]*(j-3*r-2)+[w*(w+1)+1]+[1,1,w*(w+1)-1]*(r-1)+[1,1,w-1,1]

def minimal(m,w,nonnegative=False):
    def ind(v):
        d=list(v);d[0]-=2;d[-1]-=2
        p,r,z=inertia(d,w)
        return p+(z if nonnegative else 0)
    L=len(m)
    if ind(m)!=L-1:return False
    for i,a in enumerate(m):
        if a>1:
            v=list(m);v[i]-=1
            if ind(v)>=L-1:return False
    return True

def cap_witness(L,i,w,nonnegative):
    left,right=i,L-i-1
    if not right or (left and left<=right):a,b=negword(left,w),pdword(right,w)
    else:a,b=pdword(left,w),negword(right,w)
    correction=w*((corner(a,w) if a else 0)+(corner(b,w) if b else 0))
    d=(correction.__ceil__() if nonnegative else correction.__floor__()+1)
    m=a+[d]+b[::-1];m[0]+=2;m[-1]+=2
    return m,correction

if __name__=='__main__':
    ncases=0
    for w in range(2,7):
        for j in range(1,7):
            for d in product(range(1,5),repeat=j-1):
                for a in range(-1,7):
                    e=(a,)+d;p,r,z=inertia(e,w)
                    if z or not r:continue
                    G=corner(e,w);assert G<=negmax(j,w),(w,e,G,negmax(j,w))
                    if j>=2*r+1:
                        U=Q(C(j,w))-Q(w*(w+2),2)*Q(w**(2*r)-1,w*w-1)
                        assert G<=U,(w,e,r,G,U)
                    ncases+=1
        for j in range(1,41):
            d=negword(j,w);assert inertia(d,w)==(j-1,1,0)
            assert corner(d,w)==negmax(j,w)
        for r in range(1,8):
            for j in range(3*r+2,3*r+15):
                d=manyword(j,r,w);G=C(j,w)-w*(w*w+2)*(w**(3*r)-1)//(w**3-1)
                assert inertia(d,w)==(j-r,r,0)
                assert corner(d,w)==G and det(d,w)==(-1)**r
        for L in range(4,26,2):
            for i in range(L):
                for nonnegative in [False,True]:
                    m,c=cap_witness(L,i,w,nonnegative)
                    assert min(m)>=1 and minimal(m,w,nonnegative),(w,L,i,nonnegative,m,c)
    print('bounded signed words:',ncases,'PASS')
    print('sharp one-negative witnesses w=2..6, j=1..40: PASS')
    print('separated r-negative witnesses w=2..6, r=1..7, 13 lengths each: PASS')
    print('sharp all-coordinate witnesses w=2..6, even L=4..24, both thresholds: PASS')
