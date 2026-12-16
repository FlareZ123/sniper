#!/usr/bin/env python3
"""Independent exact all-order maximal-matching certificate."""
from fractions import Fraction as F
from itertools import product
from dataclasses import dataclass

@dataclass(frozen=True)
class I:
    lo:F
    hi:F
    def __init__(self,a,b=None):
        if isinstance(a,I):a,b=a.lo,a.hi
        object.__setattr__(self,'lo',F(a));object.__setattr__(self,'hi',F(a if b is None else b));assert self.lo<=self.hi
    def __add__(a,b):
        b=I(b);return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-I(b)
    def __rsub__(a,b):return I(b)+-a
    def __mul__(a,b):
        b=I(b);t=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi];return I(min(t),max(t))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b);assert b.lo>0 or b.hi<0;return a*I(1/b.hi,1/b.lo)
    def __rtruediv__(a,b):return I(b)/a
    def __pow__(a,n):
        if n<0:return 1/(a**(-n))
        x=I(1)
        for _ in range(n):x=x*a
        return x

J=14
r=I(F(132471795,10**8),F(132471796,10**8))
assert r.lo**3-r.lo-1<0<r.hi**3-r.hi-1
c=r**2*(r+1)/(2*r+3)
ell=(r+1)/(2*r+3)
gamma=-(r+3)/(2*r+3)**2
D=9-6*r+4/r
assert D.lo>4
# |s|^2=1/r, |2s+3|^2=D, |s+1|^2=1/r^3.
assert (4/(r**5*D*c**2)).hi<F(49,100)
assert ((1/r+2*r**2)/(D*(2*r+3)**2)).hi<F(1,25)
assert ((4/D)-gamma).hi<F(6,5)
assert (1/r**3).hi<F(4,9)
e=F(7,10)*F(2,3)**J
eps=e*(F(6,5)+F(J,5))/(1-e)
print('root bounds',float(c.lo),float(ell.lo),float(gamma.lo),'tail J',J,'e',float(e),'eps',float(eps),flush=True)
N=[1,1,1];T=[0,0,1]
for j in range(3,200):
    N.append(N[j-2]+N[j-3]);T.append(T[j-2]+T[j-3]+N[-1])
alpha=[F(t,n) for t,n in zip(T,N)]
# A_j=N_j/r^j, beta_j=alpha_j-j ell.  None means >=J.
A=[I(N[j])/r**j for j in range(200)]
B=[I(alpha[j])-j*ell for j in range(200)]
Ainf=c*I(1-e,1+e);Binf=gamma+I(-eps,eps)

def a(j):return Ainf if j is None else A[j]
def b(j):return Binf if j is None else B[j]
def sh(j,k):return None if j is None else j+k
def sm(*js):return None if any(j is None for j in js) else sum(js)

def path_checks():
    for typ in (1,2):
        lo=0 if typ==1 else 3
        cnt=tail=0;worst=None
        for x,y in product(list(range(lo,J))+[None],repeat=2):
            z=sh(sm(x,y),1 if typ==1 else -2)
            if x is not None and y is not None:
                gap=alpha[z]-alpha[x]-alpha[y]+(0 if typ==1 else 1)
                eq=typ==1 and (x,y) in ((0,0),(0,2),(2,0),(2,2))
                assert gap==0 if eq else gap>0,(typ,x,y,gap)
                cnt+=1
            else:
                gap=((ell if typ==1 else 1-2*ell)+b(z)-b(x)-b(y)).lo
                assert gap>0,(typ,x,y,float(gap))
                tail+=1;worst=gap if worst is None else min(worst,gap)
        print('path',typ,cnt,tail,'tail min',float(worst),flush=True)

# Enumerate center-covering edges independently, at the symbolic skeleton.
# A term is (weight, number of selected edges, residual path lengths, core
# vertices consumed).  The latter is constant even for infinite lengths.
def two_leaf_terms(L,R,M):
    if M=='same':
        # choose one of the two leaf edges or an adjacent core edge
        return [(2,1,(L,R),1),(1,1,(sh(L,-1),R),2),(1,1,(L,sh(R,-1)),2)]
    out=[]
    # Adjacent centers can share one edge; the other choices are disjoint.
    if M==0:
        out.append((1,1,(L,R),2))
        for left,right in product((False,True),repeat=2):
            out.append((1,2,(sh(L,-int(left)),sh(R,-int(right))),2+left+right))
    else:
        # independently select exterior, middle, or leaf at each center.
        for left,right in product(('ext','mid','leaf'),repeat=2):
            mm=int(left=='mid')+int(right=='mid')
            if M is not None and M<mm:continue
            ll=int(left=='ext');rr=int(right=='ext')
            out.append((1,2,(sh(L,-ll),sh(M,-mm),sh(R,-rr)),2+mm+ll+rr))
    return out

def prod(xs):
    t=1
    for x in xs:t=t*x
    return t

def two_leaf_checks():
    cnt=tail=0;worst=None;minfin=None
    # Larger threshold J+2 ensures every shifted symbolic length >=J.
    X=list(range(1,J+2))+[None];Y=list(range(0,J+2))+[None]+['same']
    for L,R,M in product(X,X,Y):
        # reflection L,R interchangeable, count both for explicit coverage
        m=sh(sm(L,R),1) if M=='same' else sh(sm(L,R,M),2)
        if m is not None and m<6:continue
        terms=two_leaf_terms(L,R,M)
        if m is not None:
            counts=[u*prod(N[j] for j in js) for u,t,js,k in terms]
            mean=sum(w*(t+sum(alpha[j] for j in js)) for w,(_,t,js,k) in zip(counts,terms))/sum(counts)
            gap=2+alpha[m-3]-mean
            assert gap>=0,(L,R,M,gap)
            cnt+=1;minfin=gap if minfin is None else min(minfin,gap)
        else:
            target=2-3*ell+Binf
            den=I(0);num=I(0)
            for u,t,js,k in terms:
                w=u*r**(-int(k))*prod(a(j) for j in js)
                # compute difference numerator rather than separate mean interval
                gap=target-(t-k*ell+sum(b(j) for j in js))
                den+=w;num+=w*gap
            gap=(num/den).lo
            assert gap>0,(L,R,M,float(gap))
            tail+=1;worst=gap if worst is None else min(worst,gap)
    print('two leaf',cnt,tail,'min finite',minfin,'tail min',float(worst),flush=True)

# Transfer representation: (coefficient of term, z exponent, path gap index
# shift from r, C rather than B).  Constant terms r=0 or -1 use no path.
# Each actual term is u z^t f_j B or u z^t f_j C.
def G(gap,k=0):
    j=sh(gap,k)
    if j==0:return [(1,0,0,False)]
    if j==-1:return [(1,0,0,True)]
    return [(1,0,j,False),(1,1,sh(j,-1),True)]
def zadd(terms,n=1):return [(u,t+n,j,C) for u,t,j,C in terms]
def trans_terms(kind,gap):
    if kind=='left':return G(gap)
    if kind=='mid':return zadd(G(gap)+G(gap,-1))
    if kind=='pair':
        # two consecutive singleton sites, gap r then gap 0.
        return zadd(zadd(G(gap)+G(gap,-1))+G(gap))
    if kind=='right':return [(1,1,gap,False),(1,1,sh(gap,-1),False)]
    raise ValueError(kind)

def score(kind,gap,q,delta):
    tcore,tleaf={'left':(0,0),'mid':(1,1),'pair':(2,2),'right':(1,1)}[kind]
    terms=trans_terms(kind,gap)
    if gap is not None:
        ws=[u*(q if C else 1)*N[j] for u,t,j,C in terms]
        mean=sum(w*(t+alpha[j]-(delta if C else 0)) for w,(u,t,j,C) in zip(ws,terms))/sum(ws)
        return (I(mean)-(gap+tcore)*ell-F(tleaf,2)).hi
    # all path terms are long; identify offsets using a finite sentinel
    gap0=J+2;tmp=trans_terms(kind,gap0)
    den=I(0);num=I(0)
    for (u,t,j,C),(_,_,j0,_) in zip(terms,tmp):
        if C and q==0:continue
        k=gap0-j0
        w=u*(q if C else 1)*r**(-k)*a(j)
        v=t-k*ell+b(j)-(delta if C else 0)-tcore*ell-F(tleaf,2)
        den+=w;num+=w*v
    return (num/den).hi

def transfer_checks():
    gaps=list(range(0,J+2))+[None]
    # for fixed gap and delta quotient linear fractional in q; nonincreasing delta
    cases={'p1':(F(1,2),F(1),F(1,2)), 'p2':(F(1,3),F(1,2),F(2,3)),
           'p2+':(F(0),F(1,2),F(2,3))}
    bounds={('p1','mid',False):-77,('p1','mid',True):-140,
            ('p1','left',True):11,('p1','pair',False):-320,
            ('p2','mid',False):-77,('p2','left',True):11,
            ('p2+','mid',False):89,('p2+','left',True):178}
    total=0
    for (p,kind,positive),bound in bounds.items():
        q0,q1,d=cases[p]
        scores=[score(kind,g,q,d) for g,q in product(gaps,(q0,q1)) if not positive or g!=0]
        mx=max(scores);total+=len(scores)
        assert mx<=F(bound,1000),(p,kind,positive,mx)
        print(p,kind,'pos' if positive else 'all','max',float(mx),flush=True)
    scores=[score('right',g,F(0),F(0)) for g in gaps if g!=0]
    mx=max(scores);total+=len(scores)
    assert mx<=-F(145,1000)
    print('right max',float(mx),'boxes',total,flush=True)
    v=[(1-3*ell+b(j)).lo for j in range(3,J)]+[(1-3*ell+Binf).lo]
    assert min(v)>=-F(47,100)
    print('target min all',float(min(v)),flush=True)
    # General residual, using one incoming charge per repeated site.
    a0=F(134,1000);a1=F(77,1000);penalty=F(1,3)-F(17,100)
    assert penalty>=a1 and a0+5*a1>F(47,100)
    assert -F(47,100)+F(1,2)>0
    # g=4,t<=2 uses generic bounds; t=3 only p=2, with no charge.
    for t in (1,2):assert a0+a1*(t-1)+penalty*(4-t)>F(47,100)
    assert a0+2*a1+F(1,3)>F(47,100)
    # g=t=4: either a middle pair ending in gap zero or two positive gaps.
    assert a0+a1+F(320,1000)>F(47,100)
    assert a0+a1+2*F(140,1000)>F(47,100)
    print('all residual inequalities passed',flush=True)

if __name__=='__main__':
    path_checks();two_leaf_checks();transfer_checks()
