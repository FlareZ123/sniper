"""Exact Q(alpha) arithmetic and constructive near-matchings for the 4-offset example.
alpha**3+alpha**2+alpha=1. Comparisons are certified by rational root isolation.
"""
from dataclasses import dataclass
from fractions import Fraction as F
from functools import total_ordering, lru_cache

@lru_cache(None)
def sign(a,b,c):
    if a==b==c==0:return 0
    lo,hi=F(1,2),F(3,5)
    while True:
        lower=a+min(b*lo,b*hi)+min(c*lo*lo,c*hi*hi)
        upper=a+max(b*lo,b*hi)+max(c*lo*lo,c*hi*hi)
        if lower>0:return 1
        if upper<0:return -1
        m=(lo+hi)/2
        if m*m*m+m*m+m<1:lo=m
        else:hi=m

@total_ordering
@dataclass(frozen=True)
class Q:
    a:F=F(0);b:F=F(0);c:F=F(0)
    def __add__(s,t):
        if not isinstance(t,Q):t=Q(F(t))
        return Q(s.a+t.a,s.b+t.b,s.c+t.c)
    __radd__=__add__
    def __neg__(s):return Q(-s.a,-s.b,-s.c)
    def __sub__(s,t):return s+-t if isinstance(t,Q) else s+(-F(t))
    def __rsub__(s,t):return -s+t
    def __mul__(s,t):
        if not isinstance(t,Q):return Q(s.a*t,s.b*t,s.c*t)
        a,b,c=s.a,s.b,s.c;d,e,f=t.a,t.b,t.c
        # alpha^3=1-alpha-alpha^2, alpha^4=2alpha-1
        h=b*f+c*e;i=c*f
        return Q(a*d+h-i,a*e+b*d-h+2*i,a*f+b*e+c*d-h)
    __rmul__=__mul__
    def __truediv__(s,t):return Q(s.a/t,s.b/t,s.c/t)
    def __lt__(s,t):
        if not isinstance(t,Q):t=Q(F(t))
        z=s-t
        return sign(z.a,z.b,z.c)<0
    def __eq__(s,t):
        if not isinstance(t,Q):t=Q(F(t))
        return (s.a,s.b,s.c)==(t.a,t.b,t.c)
    def __float__(s):
        al=0.5436890126920764
        return float(s.a)+float(s.b)*al+float(s.c)*al*al

zero=Q();one=Q(F(1));alpha=Q(F(0),F(1));p=alpha*alpha;q=p*alpha;r=alpha;d=p+q+r
assert d==one
# A piecewise translation represented by triples (left,right,offset).
def merge(A):
    A=sorted(A);out=[]
    for l,r,s in A:
        if not l<r:continue
        if out and out[-1][1]==l and out[-1][2]==s:out[-1]=(out[-1][0],r,s)
        else:out.append((l,r,s))
    return out

def compose(A,B): # A after B, B injective piecewise translation
    A=sorted(A);R=sorted((l+s,r+s,s) for l,r,s in B);out=[];i=j=0
    while i<len(A) and j<len(R):
        l,r,t=A[i];a,b,s=R[j];x=max(l,a);y=min(r,b)
        if x<y:out.append((x-s,y-s,s+t))
        if r<=b:i+=1
        if b<=r:j+=1
    return merge(out)

def apply(A,x):
    for l,r,s in A:
        if l<=x<r:return x+s
    raise ValueError(x)

def wrap(l,r,s,L=one):
    # piece with image possibly wrapping once in either direction
    out=[]
    for k in (-1,0,1):
        t=s-k*L;ll=max(l,-t);rr=min(r,L-t)
        if ll<rr:out.append((ll,rr,t))
    return out

def inv(A):return sorted((l+s,r+s,-s) for l,r,s in A)

def union_intervals(I):
    out=[]
    for l,r in sorted(I):
        if not l<r:continue
        if out and l<=out[-1][1]:out[-1]=(out[-1][0],max(r,out[-1][1]))
        else:out.append((l,r))
    return out

def image_intervals(A,I):return union_intervals((max(l,ll)+s,min(r,rr)+s) for l,r,s in A for ll,rr in I if max(l,ll)<min(r,rr))

def contains(I,x):return any(l<=x<r for l,r in I)

def length(I):return sum((r-l for l,r in I),zero)

U=[(zero,one/2,one/2),(one/2,one,-one/2)]
V=[];l=zero
for z in (r,p,q):
    V.extend([(l,l+z/2,z/2),(l+z/2,l+z,-z/2)]);l+=z
T=compose(U,V)

def markers(eps):
    I=[(zero,eps)];M=union_intervals(I+image_intervals(V,I))
    # Compute first hit by successively taking preimages of M; partition
    # carries first-hit time. Stop only when all points are covered.
    remaining=[(zero,one,zero)];H=[];power=[(zero,one,zero)];R=0
    while remaining:
        nxt=[]
        for l,r,s in remaining:
            cuts=sorted({l,r}|{x-s for m,n in M for x in (m,n) if l<x-s<r})
            for x,y in zip(cuts,cuts[1:]):
                if contains(M,x+s):H.append((x,y,s,R))
                else:nxt.append((x,y,s))
        if not nxt:break
        remaining=compose(T,nxt);R+=1
        if R>100000:raise RuntimeError('marker coverage not established')
    # H tuples: x+offset is the endpoint at even distance 2R.
    HU=[]
    for l,r,s,j in H:
        for a,b,t in U:
            ll=max(a,l-t);rr=min(b,r-t)
            if ll<rr:HU.append((ll,rr,s+t,j))
    H.sort();HU.sort();out=[];i=j=0
    while i<len(H) and j<len(HU):
        l,r,s,k=H[i];a,b,t,m=HU[j];ll=max(l,a);rr=min(r,b)
        if ll<rr:
            assert s!=t
            out.append((ll,rr,1 if s<t else -1))
        if r<=b:i+=1
        if b<=r:j+=1
    return merge(out),M,R

def verify_sign(h,M):
    def bad(A):
        # Pull back the sign partition, then intersect in source order.
        pulled=[]
        for l,r,s in A:
            for a,b,z in h:
                ll=max(l,a-s);rr=min(r,b-s)
                if ll<rr:pulled.append((ll,rr,z))
        pulled.sort();E=[];i=j=0
        while i<len(h) and j<len(pulled):
            l,r,z=h[i];a,b,w=pulled[j];ll=max(l,a);rr=min(r,b)
            if ll<rr and z==w:E.append((ll,rr))
            if r<=b:i+=1
            if b<=r:j+=1
        return union_intervals(E)
    bu,bv=bad(U),bad(V)
    assert not bu
    assert length(union_intervals(bv+M))==length(M)
    return length(bv)


def periodic_lift(H,period,left,right,origin=zero,scale=1):
    out=[]
    k=0
    while origin+k*period>left:k-=1
    while origin+(k+1)*period<=left:k+=1
    while origin+k*period<right:
        for l,r,s in H:
            a=max(left,l+origin+k*period);b=min(right,r+origin+k*period)
            if a<b:out.append((a,b,scale*s))
        k+=1
    return merge(out)


def geometry(h):
    a=3*p+2*q+3*r;theta=p+q+2*r;c=(3*a+theta)/2;b=c-d;L=a+b+c
    X=p+q;Y=p+r;Z=q+r
    # h is on the normalized, q-rotated core. g_z is on the circle starting at J.
    hj=periodic_lift([(2*d*l,2*d*u,s) for l,u,s in h],2*d,zero,2*d,q)
    gap=[]
    for l,u,s in hj:
        ll=max(2*d,l+X+Y);rr=min(a,u+X+Y)
        if ll<rr:gap.append((ll,rr,s))
    gz=merge(hj+gap)
    g=periodic_lift(gz,a,zero,a,-c-d)
    s=merge(periodic_lift(g,a,zero,a+b)+periodic_lift(g,a,a+b,L,b+c,-1))
    A=[(zero,a,b+c),(a,a+b,-a),(a+b,L,zero)]
    B=[(zero,c,zero),(c,c+a,-d),(c+a,L,-a)]
    P=[]
    for l,u,t in s:
        for ll,rr,v in A if t==1 else B:
            x=max(l,ll);y=min(u,rr)
            if x<y:P.append((x,y,v))
    return L,A,B,merge(P)


def check_partition(I,L):
    I=sorted(I);x=zero
    for l,r in I:
        assert l==x and l<r
        x=r
    assert x==L


def column_atoms(P,L):
    events={zero:[],L:[]}
    for l,r,s in P:
        events.setdefault(l+s,[]).append((1,s));events.setdefault(r+s,[]).append((-1,s))
    cuts=sorted(events);active={}
    for l,r in zip(cuts,cuts[1:]):
        for k,s in events[l]:
            active[s]=active.get(s,0)+k
            if not active[s]:del active[s]
        yield l,r,sorted(s for s,n in active.items() for _ in range(n))

def repair(P,L):
    check_partition([(l,r) for l,r,s in P],L)
    retained=[];lost=[];missing=[]
    for l,r,candidates in column_atoms(P,L):
        assert len(candidates)<=2
        if not candidates:missing.append((l,r));continue
        # Keep the smallest incoming source coordinate (largest offset).
        s=candidates[-1];retained.append((l-s,r-s,s))
        for s in candidates[:-1]:lost.append((l-s,r-s))
    lost=union_intervals(lost);missing=union_intervals(missing)
    assert length(lost)==length(missing)
    i=j=0
    while i<len(lost) and j<len(missing):
        l,r=lost[i];a,b=missing[j];n=min(r-l,b-a)
        retained.append((l,l+n,a-l))
        if l+n==r:i+=1
        else:lost[i]=(l+n,r)
        if a+n==b:j+=1
        else:missing[j]=(a+n,b)
    assert i==len(lost) and j==len(missing)
    P2=merge(retained)
    check_partition([(l,r) for l,r,s in P2],L)
    check_partition([(l+s,r+s) for l,r,s in P2],L)
    return P2


def off_support(P,A,B):
    total=zero
    for l,r,s in P:
        good=union_intervals((max(l,a),min(r,b)) for a,b,t in A+B if t==s and max(l,a)<min(r,b))
        total+=r-l-length(good)
    return total

if __name__=='__main__':
    eps=one
    for n in range(1,10):
        eps*=alpha
        h,M,R=markers(eps)
        defect=verify_sign(h,M)
        L,A,B,P=geometry(h)
        # For this extension the only defects occur on the target interval [b,c).
        err=sum((r-l for l,r,C in column_atoms(P,L) if len(C)!=1),zero)
        assert err==d*defect
        P2=repair(P,L)
        off=off_support(P2,A,B)
        assert off<=err/2
        print('repair',n,'marker',float(length(M)),'max hit',R,'core sign pieces',len(h),'selector pieces',len(P),'bijection pieces',len(P2),'off mass',float(off)/float(L),'N*mass',len(P2)*float(off)/float(L),flush=True)
