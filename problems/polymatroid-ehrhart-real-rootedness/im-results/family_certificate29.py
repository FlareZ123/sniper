"""Exact polynomial certificates for (3,b,b+39), b>=561. Python 3, stdlib only."""
from math import comb, factorial as f
from functools import lru_cache

L=f(18)*(f(73)//f(37))

def add(a,b):
    n=max(len(a),len(b));r=[0]*n
    for i,v in enumerate(a):r[i]+=v
    for i,v in enumerate(b):r[i]+=v
    return tuple(r)

def scale(c,a):return tuple(c*v for v in a)
def mul(a,b):
    if not a or not b:return ()
    r=[0]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b):r[i+j]+=v*w
    return tuple(r)

@lru_cache(None)
def power(a,k):
    if k==0:return (1,)
    return mul(power(a,k-1),a)

@lru_cache(None)
def fall(u,v,offset,k):
    if k==0:return (1,)
    return mul(fall(u,v,offset,k-1),add(u,scale(-(offset+k-1),v)))

@lru_cache(None)
def U(u,v,k):
    r=()
    for e in range(2):
        for a in range(4):
            for s in range(a,k+1):
                l=s-a;m=2*k-s+e
                if k+e>l+3:continue
                w=comb(3,a)*(f(18)//f(l))*(f(73)//f(36+m))
                assert l+m<=2*k+1 and f(18)%f(l)==0 and f(73)%f(36+m)==0
                q=mul(mul(fall(u,v,3,l),fall(u,v,0,m)),power(v,2*k+1-l-m))
                r=add(r,scale(w,q))
    return r

def cert(u,v,z):
    N=len(z); lin=scale(L,add(u,scale(37,v)));q=mul(lin,power(u,2))
    a=[(1,)]+[scale((-1)**k,mul(U(u,v,k),power(lin,k-1))) for k in range(1,2*N+1)]
    m=[()]
    for k in range(1,2*N+1):
        p=scale(-k,a[k])
        for i in range(1,k):p=add(p,scale(-1,mul(a[i],m[k-i])))
        m.append(p)
    p=()
    for i,zi in enumerate(z,1):
        for j,zj in enumerate(z,1):p=add(p,scale(zi*zj*342**(i+j),mul(m[i+j],power(q,2*N-i-j))))
    return p

pieces=[
(564,656,[-25,1579,-27650,203055,-698357,1014887,-5569,-1422102,1000000]),
(657,845,[-3129,106995,-981985,3484581,-4912985,1642096,1000000]),
(846,1536,[-241,15357,-196141,885726,-1607429,1000000]),
(1537,3986,[4715,-106454,570608,-827055,-377717,1000000]),
(3986,None,[2883,-80542,554306,-1323217,1000000])]

for lo,hi,z in pieces:
    u=(lo,hi) if hi is not None else (lo,1)
    v=(1,1) if hi is not None else (1,0)
    p=cert(u,v,z)
    assert len(p)==6*len(z)+1 and p[0]<0 and p[-1]<0 and all(c<=0 for c in p)
    print(lo,hi,'degree',len(p)-1,'strictly negative coefficients',sum(c<0 for c in p), 'max bit length',max(abs(c).bit_length() for c in p))

def tail(d,k):
    j=d-k;c=d+36;ans=0
    for e in (0,1):
        for r in range(min(3,k)+1):
            for l in range(max(0,k+e-3),min(d-3,k-r)+1):
                v=2*j-e-(d-r-l)
                if 3-r+e<=j and 0<=v<=c:ans+=comb(3,r)*comb(d-3,l)*comb(c,v)
    return ans

# Exact independent consistency checks against the unscaled subset coefficient formula.
for d in (564,656,657,845,846,1536,1537,3986,4000):
    H=comb(d+37,d)
    for k in range(1,19):
        assert U((d,),(1,),k)[0]*H==L*(d+37)*tail(d,k)
print('all nine independent parameter checks PASS')
