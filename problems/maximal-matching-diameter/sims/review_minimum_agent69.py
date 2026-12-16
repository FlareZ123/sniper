"""Independent exact certificate for the Engbers--Erey minimum review.
Python >=3.10, standard library only.  No numerical floating point.
"""
from fractions import Fraction as Q
from itertools import product

# A pair (count, sum of sizes).  Multiply forest classes, or add disjoint classes.
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def mul(x,y): return (x[0]*y[0],x[0]*y[1]+y[0]*x[1])
def shift(x,j=1): return (x[0],x[1]+j*x[0])
def mean(x): return Q(x[1],x[0])
def det(x,y): return x[1]*y[0]-x[0]*y[1]

def paths(n):
    p=[(1,0),(1,0),(1,1)]
    for i in range(3,n+1): p.append(shift(add(p[i-2],p[i-3])))
    return p

# Literal choices of the two forced-covered support vertices.
# l,r count deleted outer-path vertices, m counts deleted middle-path vertices.
# j is number of forced matching edges. Each state occurs once.
def states(b):
    if b==0:
        yield 0,0,0,1
        for l,r in product(range(2),repeat=2): yield l,0,r,2
    else:
        for (l,x),(r,y) in product(((0,0),(1,0),(0,1)),repeat=2):
            if x+y<=b: yield l,x+y,r,2

def two(a,b,c):
    ans=(0,0)
    for l,m,r,j in states(b):
        ans=add(ans,shift(mul(mul(P[a-l],P[b-m]),P[c-r]),j))
    return ans

def caterpillar(ks):
    # Transfer with last spine vertex matched to its leaf, predecessor, or uncovered.
    a=(ks[0],ks[0]); f=add(a,(int(ks[0]==0),0)); prev=(1,0)
    for k in ks[1:]:
        aa=shift(add((k*f[0],k*f[1]),prev))
        prev,f,a=f,add(aa,a if k==0 else (0,0)),aa
    return f

# Independently enumerate matchings for tiny literal graphs, to check the recurrence.
def brute(edges,n):
    out=[0,0]
    def go(i,covered,k):
        if i==len(edges):
            if all(covered & mask for mask in edges): out[0]+=1;out[1]+=k
            return
        go(i+1,covered,k)
        if not covered & edges[i]: go(i+1,covered|edges[i],k+1)
    go(0,0,0)
    return tuple(out)

def literal(ks):
    n=len(ks); edges=[(1<<i)|(1<<(i+1)) for i in range(n-1)]
    for i,k in enumerate(ks):
        for _ in range(k): edges.append((1<<i)|(1<<n)); n+=1
    return brute(edges,n)

class I:
    def __init__(self,l,h=None):
        if isinstance(l,I): self.l,self.h=l.l,l.h
        else: self.l,self.h=Q(l),Q(l if h is None else h)
        assert self.l<=self.h
    def __add__(a,b):
        b=I(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-I(b)
    def __rsub__(a,b):return I(b)+-a
    def __mul__(a,b):
        b=I(b);v=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b); assert b.l>0 or b.h<0
        return a*I(1/b.h,1/b.l)
    def __rtruediv__(a,b):return I(b)/a
    def __repr__(a):return f'[{a.l},{a.h}]'

# Different cutoff/error from the authors' certificate. All large indices are
# represented by the same root-derived intervals; cancellation is done symbolically.
C=35; E=Q(1,1000); q=Q(2,3)
P=paths(3*C+5)
A=[mean(p) for p in P]
T=[None]+[Q(P[j-1][0],P[j][0]) for j in range(1,len(P))]
D=[None]+[A[j]-A[j-1] for j in range(1,len(P))]
r=I(Q(132471795,10**8),Q(132471796,10**8))
assert r.l**3-r.l-1<0<r.h**3-r.h-1
assert r.l**3>Q(9,4)
ell=(r+1)/(2*r+3)
gamma=2*ell+r/(2*r+3)-1-2*r*ell/(2*r+3)
cr=r*r*(r+1)/(2*r+3)
assert cr.l>Q(1,2) and 0<ell.l<ell.h<1 and -1<gamma.l<gamma.h<1
# Alpha bound for j>=C-1, ratio for j>=C; monotone error envelopes.
j=C-1
assert 4*q**j*(7+2*j)/(1-4*q**j)<E
assert q*Q(9+2*j,7+2*j)<1
j=C
assert 4*(q**(j-1)+q**j)/(1-4*q**j)<E
largeT=1/r+I(-E,E);largeD=ell+I(-2*E,2*E)

def tau(j): return largeT if j is None else I(T[j])
def delta(j): return largeD if j is None else I(D[j])
def total_gap(xs,offset):
    # sum alpha_j minus alpha_(sum j + offset), if any j is large.
    # None denotes an unbounded actual integer >= C (outer) or C+1 (middle).
    m=xs.count(None); assert m
    return sum((I(A[j])-j*ell for j in xs if j is not None),I(0))+(m-1)*gamma-offset*ell+I(-(m+1)*E,(m+1)*E)

def two_tail(a,b,c):
    gap=total_gap([a,b,c],0)
    ans=I(0)
    # b=None means b>=C+1, hence b-1>=C and at least two inward edges fit.
    for l,m,rr,j in states(2 if b is None else b):
        w=I(1);g=gap+j-1
        if l: w=w*tau(a);g=g-delta(a)
        if rr: w=w*tau(c);g=g-delta(c)
        if m: w=w*tau(b);g=g-delta(b)
        if m==2:
            bm=None if b is None else b-1
            w=w*tau(bm);g=g-delta(bm)
        ans=ans+w*g
    return ans

# For single site let k=1+x. Difference of means has positive denominator.
# Use direct cross determinants of affine counts/size sums for each x coefficient.
def single_finite(a,b):
    p=a+b-1; x=shift(mul(P[a],P[b]))
    y=shift(add(mul(P[a-1],P[b]),mul(P[a],P[b-1])))
    u=shift(P[p]);v=shift(P[p-1]);
    # poly for internal: X*x+(X+Y); broom: U*x+(2U+V).
    c=add(x,y);d=add(add(u,u),v)
    return det(x,u),det(x,d)+det(c,u),det(c,d)

def single_tail(a,b):
    L=total_gap([a,b],-1)
    ta,tb=tau(a),tau(b);da,db=delta(a),delta(b)
    tp,dp=largeT,largeD # p>=C+1, since both arms>=2
    # Normalized weighted classes. For x=k-1, internal (x+1,ta,tb),
    # broom (x+2,tp); pairwise differences of class means.
    aa=[(I(1),I(0),1),(ta,-da,0),(tb,-db,0)]
    bb=[(I(2),I(0),1),(tp,-dp,0)]
    # Constant term and linear term, plus leading term L.
    const=I(0);lin=I(0)
    for wa,ga,ia in aa:
        for wb,gb,ib in bb:
            g=L+ga-gb
            const=const+wa*wb*g
            if ia: lin=lin+wb*g
            if ib: lin=lin+wa*g
    return L,lin,const

def main():
    n=0
    for s in range(1,7):
        for ks in product(range(3),repeat=s):
            if sum(ks)+s>11:continue
            assert caterpillar(ks)==literal(ks),ks;n+=1
    print('literal spine recurrence cases',n)
    n=0
    for a in range(2,C):
        for b in range(2,C):
            x,y,z=single_finite(a,b);assert x>=0 and y>=0 and z>0,(a,b,x,y,z);n+=1
    print('single finite',n)
    n=0
    for a in [*range(2,C),None]:
        x,y,z=single_tail(a,None)
        assert x.l>=0 and y.l>=0 and z.l>0,(a,x,y,z);n+=1
    print('single unbounded',n)
    n=0;min_gap=None
    for a in range(1,C):
        for c in range(a,C):
            for b in range(C+1):
                if a+b+c<8 or a==c==1:continue
                g=mean(two(a,b,c))-1-A[a+b+c]
                assert g>0,(a,b,c,g);n+=1
                if min_gap is None or g<min_gap[0]:min_gap=(g,(a,b,c))
    print('two finite',n,'min',min_gap)
    n=0;mingap=None
    for a in [*range(1,C),None]:
        for c in [*range(1,C),None]:
            if a is None and c is not None:continue
            if a is not None and c is not None and a>c:continue
            if a==c==1:continue
            for b in [*range(C+1),None]:
                if None not in (a,b,c):continue
                g=two_tail(a,b,c)
                assert g.l>0,(a,b,c,g);n+=1
                if mingap is None or g.l<mingap[0]:mingap=(g.l,(a,b,c))
    print('two unbounded',n,'normalized numerator lower bound >',int(mingap[0]*10000),'/10000 at',mingap[1])
    short=[];n=0
    for p in range(2,8):
        for a in range(1,p):
            for c in range(a,p-a+1):
                if a==c==1:continue
                b=p-a-c
                if b<0:continue
                g=mean(two(a,b,c))-1-A[p];n+=1
                # Explicit graph cross-check including unbounded proof's exceptional case.
                ks=[0]*(p+2);ks[a]+=1;ks[a+b+1]+=1
                assert two(a,b,c)==literal(ks)
                if g<0:short.append((p+1,a,b,c,g))
    assert short==[(8,1,2,4,Q(-1,45))],short
    print('short',n,'negative',short)
    base=[0]*9;base[1]=base[4]=1
    broom=base.copy();broom[1]=2;broom[4]=0
    assert mean(literal(base))-mean(literal(broom))==Q(16,171)
    vals=[]
    for i in range(1,8):
        ks=base.copy();ks[i]+=1
        f=literal(ks);assert f==caterpillar(ks)
        g=mean(f)-1-A[7];assert g>0;vals.append(g)
    print('exception third-leaf gaps',vals)
    print('PASS independent all-range certificate')

if __name__=='__main__':main()
