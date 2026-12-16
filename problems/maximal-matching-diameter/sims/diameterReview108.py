#!/usr/bin/env python3
"""Independent exact path certificate for Engbers--Erey Conjecture 7.1.
Tiling dynamic programming, conditional edge deletion, rational intervals.
No external libraries. See accompanying review for complex-root proof.
"""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache

assert __debug__, 'run with assertions enabled'

def add(a,b):return a[0]+b[0],a[1]+b[1]
def mul(a,b):return a[0]*b[0],a[1]*b[0]+b[1]*a[0]
def scale(a,k):return a[0]*k,a[1]*k

def count(ks):
    """Spine monomer/dimer tilings; ks[i] distinguish pendant leaves."""
    @lru_cache(None)
    def walk(i,previous_uncovered):
        if i==len(ks):return (1,0)
        ans=(0,0)
        if ks[i]==0 and not previous_uncovered:
            ans=add(ans,walk(i+1,True))
        if ks[i]:
            ans=add(ans,scale(mul((1,1),walk(i+1,False)),ks[i]))
        if i+1<len(ks):
            ans=add(ans,mul((1,1),walk(i+2,False)))
        return ans
    return walk(0,False)

N=[];D=[]
for j in range(160):
    n,d=count([0]*j);N.append(n);D.append(d)
A=[Q(d,n) for n,d in zip(N,D)]
t=[Q(0)]+[Q(N[j-1],N[j]) for j in range(1,len(N))]
d=[Q(0)]+[A[j]-A[j-1] for j in range(1,len(N))]
assert all(N[j]==N[j-2]+N[j-3] and D[j]==N[j]+D[j-2]+D[j-3] for j in range(3,len(N)))

class I:
    def __init__(self,l,h=None):self.l=Q(l);self.h=Q(l if h is None else h);assert self.l<=self.h
    @staticmethod
    def asI(v):return v if isinstance(v,I) else I(v)
    def __add__(x,y):y=I.asI(y);return I(x.l+y.l,x.h+y.h)
    __radd__=__add__
    def __neg__(x):return I(-x.h,-x.l)
    def __sub__(x,y):return x+-I.asI(y)
    def __rsub__(x,y):return I.asI(y)+-x
    def __mul__(x,y):
        y=I.asI(y);r=[x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h];return I(min(r),max(r))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=I.asI(y);assert y.l*y.h>0;return x*I(1/y.h,1/y.l)
    def __rtruediv__(x,y):return I.asI(y)/x
    def __repr__(x):return '[%.10g,%.10g]'%(x.l,x.h)

r=I(Q(132471795,10**8),Q(132471796,10**8))
assert r.l**3-r.l-1<0<r.h**3-r.h-1
ell=(r+1)/(2*r+3)
gamma=-(r+3)/((2*r+3)*(2*r+3))
cr=r*r*(r+1)/(2*r+3)
# |s|^2=1/r; |s+1|^2=1/r^3; |2s+3|^2=9-6r+4/r.
# q> |s/r|, q^2>1/r^3; factor 2|c_s|/c_r < 3/4.
modden=9-6*r+4/r
assert (1/(r*r*r)).h<Q(4,9)
assert modden.l>4
assert (4/(r*r*r*r*r*modden*cr*cr)).h<Q(9,16)
assert ((2*r*r+1/r)/(modden*(2*r+3)*(2*r+3))).h<Q(1,25)
# |gamma(s)| <= (|s|+3)/|2s+3|^2 < 1; tighter using |s+3|^2
# =9-3r+1/r, and |gamma(r)| < 1/5.
assert ((9-3*r+1/r)/(modden*modden)).h<Q(16,25)
assert -gamma.l<Q(1,5)

q=Q(2,3);c=Q(3,4)

def err_alpha(n):return c*q**n*(1+Q(n,5))/(1-c*q**n)
def err_t(n):return c*(q**(n-1)+q**n)/(1-c*q**n)

def tail(k):
    # all path lengths >=k; preceding lengths in double-deletion >=k-2
    ea=err_alpha(k-2); et=err_t(k-1)
    # Common error estimates valid for every j>=k-2, and t_j j>=k-1.
    # alpha errors decrease since q*(1+(n+1)/5)/(1+n/5)<1.
    return ea,et

def det(a,b):return a[1]*b[0]-b[1]*a[0]
def mean(a):return Q(a[1],a[0])

def one_site(a,b,k):
    d0=a+b
    ks=[0]*(d0+1);ks[a]=k
    B=[0]*(d0+1);B[1]=k
    return count(ks),count(B)

def two_site(a,b,c):
    ks=[0]*(a+b+c+2);ks[a]=1;ks[a+b+1]=1
    return count(ks)

def H(p):return (N[p],D[p]+N[p])

def one_tail(a,b,k):
    ea,et=tail(k); E=I(-ea,ea);T=I(1)/r+I(-et,et);Delta=ell+2*E
    flags=(a,b).count(None);assert flags>=1
    # p=a+b-1; offset slope cancellation leaves +ell.
    L=sum((A[j]-j*ell for j in (a,b) if j is not None),I(0))+(flags-1)*gamma+ell+(flags+1)*E
    def msg(j):return (T,Delta) if j is None else (I(t[j]),I(d[j]))
    ta,da=msg(a);tb,db=msg(b)
    S=ta+tb;R=1+T;U=ta*da+tb*db;V=T*Delta
    # Shift x=k_leaf-1 in the cleared determinant.
    return L,L*(2+S+R)+V-U,L*(1+S)*(1+R)-(1+R)*U+(1+S)*V

def patterns(b):
    # (a,b,c) deletion counts, number of distinguished matching edges.
    if b==0:
        yield (0,0,0),1
        for x,z in product(range(2),repeat=2):yield (x,0,z),2
    else:
        # 0=leaf; 1=outward; 2=inward
        for u,v in product(range(3),repeat=2):
            middle=int(u==2)+int(v==2)
            if b==1 and middle==2:continue
            yield (int(u==1),middle,int(v==1)),2

def two_tail(a,b,c,k):
    ea,et=tail(k);E=I(-ea,ea);T=I(1)/r+I(-et,et);Delta=ell+2*E
    js=(a,b,c);flags=js.count(None);assert flags>=1
    L=sum((A[j]-j*ell for j in js if j is not None),I(0))+(flags-1)*gamma+(flags+1)*E
    num=I(0);den=I(0)
    for ds,h in patterns(b):
        wt=I(1);loss=I(0)
        for j,s in zip(js,ds):
            for i in range(s):
                wt*=T if j is None else I(t[j-i]);loss+=Delta if j is None else I(d[j-i])
        num+=wt*(h-1+L-loss);den+=wt
    assert den.l>0
    return num/den

def check_tail(k):
    small=list(range(1,k));flags=small+[None]
    ob=[];tb=[]
    for a in list(range(2,k))+[None]:
        b=None
        r0=one_tail(a,b,k);ob.append((min(x.l for x in r0),a))
    for a in flags:
        for c in ([None] if a is None else list(range(a,k))+[None]):
            if a==c==1:continue
            for b in list(range(k))+[None]:
                if None not in (a,b,c):continue
                tb.append((two_tail(a,b,c,k).l,(a,b,c)))
    return min(ob,key=lambda x:x[0]),min(tb,key=lambda x:x[0]),len(ob),len(tb)

if __name__=='__main__':
    for k in range(14,26):
        x,y,n,m=check_tail(k)
        print('cutoff',k,'alpha error',float(tail(k)[0]),'minimum one',float(x[0]),x[1],'minimum two',float(y[0]),y[1],n,m,flush=True)
        if x[0]>0 and y[0]>0:break
    assert x[0]>0 and y[0]>0
    single=0;single_min=None
    for a in range(2,k):
        for b in range(a,k):
            F0,B0=one_site(a,b,1);F1,B1=one_site(a,b,2);F2,B2=one_site(a,b,3)
            C=det(F0,B0);V=det(F1,B1);W=det(F2,B2)
            # Both class polynomials affine in positive leaf multiplicity,
            # so determinant quadratic. Reconstruct in x=k_leaf-1.
            q2=(W-2*V+C)//2;assert (W-2*V+C)%2==0
            q1=V-C-q2
            assert q2>=0 and q1>=0 and C>0,(a,b,q2,q1,C)
            assert A[a]+A[b]>=A[a+b-1]
            single+=1
    print('finite single',single,'all exact shifted quadratic PASS')
    total=0;best=None;short=[]
    for a in range(1,k):
        for c in range(a,k):
            if a==c==1:continue
            for b in range(k):
                p=a+b+c
                v=two_site(a,b,c);h=H(p);g=mean(v)-mean(h)
                if p>=8:
                    assert det(v,h)>0,(a,b,c,g)
                    if best is None or g<best[0]:best=(g,(a,b,c))
                    total+=1
                elif p>=3:short.append((g,(a,b,c)))
    print('finite two',total,'minimum',best)
    neg=[x for x in short if x[0]<0];assert neg==[(Q(-1,45),(1,2,4))],neg
    ks=[0]*9;ks[1]=ks[4]=1;B=[0]*9;B[1]=2
    assert mean(count(ks))-mean(count(B))==Q(16,171)
    ext=[]
    for i in range(1,8):
        z=ks.copy();z[i]+=1;ext.append(mean(count(z))-mean(H(7)))
    assert ext==list(map(Q,['1/30','18/65','18/65','3/40','11/30','29/120','4/45']))
    print('short cases',len(short),'negative',neg,'extension gaps',ext)
    print('INDEPENDENT CERTIFICATE PASS')
