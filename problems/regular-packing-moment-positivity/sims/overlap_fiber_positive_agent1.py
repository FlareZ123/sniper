"""Exact canonical resonance-free spectral components and positivity certificate.
Only the Python standard library is needed. No floating point arithmetic.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial

H=4; C=H-1

def rising(x,k):
    p=F(1)
    for i in range(k):p*=x+i
    return p

@lru_cache(None)
def Q(j,q,m):
    if q==0:return F(1)
    if m==0 or q>C*m:return F(0)
    a=1+F(j+1,H); d=F(q,H)
    return m*sum(comb(C,r)*rising(a+m+j+q-r-1,r)*Q(j,q-r,m-1)
                 for r in range(min(C,q)+1))/(m-d)

@lru_cache(None)
def coef(j,q):
    # P(n)=sum_k coef[k]*(n+a_j)_k, via values P(-a_j-m)=Q(j,q,m).
    d=2*q
    return tuple(F((-1)**k,factorial(k))*sum((-1)**(k-i)*comb(k,i)*Q(j,q,i) for i in range(k+1)) for k in range(d+1))

def pv(j,q,n):
    a=1+F(j+1,H); cs=coef(j,q)
    p=d=rs=F(0);r=F(1)
    for i,v in enumerate(cs):
        p+=v*r;d+=v*rs
        rs=rs*(n+a+i)+r;r*=n+a+i
    return p,d

@lru_cache(None)
def diag(l):
    return F(1) if l==0 else -sum(diag(j)*pv(j,l-j,0)[0] for j in range(l))

@lru_cache(None)
def groupQ(l,r,m):
    return sum(diag(j)*rising(-m,(j-r)//H)/rising(1+F(r+1,H),(j-r)//H)*Q(j,l-j,m-(j-r)//H)
               for j in range(r,l+1,H) if (j-r)//H<=m)

# Polynomials stored as ascending rational coefficients.
def add(a,b):
    c=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    while len(c)>1 and c[-1]==0:c.pop()
    return c

def scale(a,s):return [x*s for x in a]

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    while len(c)>1 and c[-1]==0:c.pop()
    return c

def prod(*args):
    p=[F(1)]
    for a in args:p=mul(p,a)
    return p

def shift(a,s):
    return [sum(a[j]*comb(j,i)*s**(j-i) for j in range(i,len(a))) for i in range(len(a))]

def peval(a,x):
    r=F(0)
    for c in reversed(a):r=r*x+c
    return r

def interpolate(values):
    d=len(values)-1;p=[F(0)];b=[F(1)]
    for i in range(d+1):
        p=add(p,scale(b,sum((-1)**(i-j)*comb(i,j)*values[j] for j in range(i+1))/factorial(i)))
        b=mul(b,[-i,1])
    return p

@lru_cache(None)
def Qpoly(l,r):
    d=2*(l-r);p=interpolate([groupQ(l,r,m) for m in range(d+1)])
    for m in range(d+1,d+4):assert peval(p,m)==groupQ(l,r,m)
    return p

@lru_cache(None)
def Dpoly(l,r):
    a=1+F(r+1,H)
    return prod(*[[l+a-i,1] for i in range(1,l+1)],*[[l+a-i,1] for i in range(2,l+2)])

def spectral_rat(l,r,m):
    delta=F(l-r,H)
    if delta==0:return F(0)
    return rising(1-delta,m)*groupQ(l,r,m)/(factorial(m)*peval(Dpoly(l,r),m))

def ratio_cert(l,r,neg,s,M):
    # C_r(m)/(-C_neg(m+s)) decreases for m>=M. Constants cancel.
    qr,qn=Qpoly(l,r),Qpoly(l,neg);dr,dn=Dpoly(l,r),Dpoly(l,neg)
    de,df=F(l-r,H),F(l-neg,H)
    lhs=prod([1-de,1],[s+1,1],shift(qr,1),dr,shift(qn,s),shift(dn,s+1))
    rhs=prod([s+1-df,1],[1,1],shift(qn,s+1),shift(dn,s),qr,shift(dr,1))
    pol=shift(add(rhs,scale(lhs,-1)),M)
    return all(x>=0 for x in pol) and any(x>0 for x in pol)

def psi(a):
    c=F(0)
    while a>1:a-=1;c+=1/a
    return (c,{F(1,4):F(-1,2),F(1,2):F(0),F(3,4):F(1,2),F(1):F(0)}[a],{F(1,4):-3,F(1,2):-2,F(3,4):-3,F(1):0}[a])

def deriv(l,n):
    vals=[F(0)]*3;ff=F(0)
    for j in range(l+1):
        aj=1+F(j+1,H);p,d=pv(j,l-j,n);sc=diag(j)*rising(aj,n)
        ps=psi(aj+n);ff+=sc*p
        for i in range(3):vals[i]+=sc*(p*ps[i]+(d if i==0 else 0))
    assert ff==0
    return vals

def polycoef(l,r):
    n=l-r;d=deriv(l,n);den=rising(1+F(l+1,H),n)*factorial(r-1)*factorial(r-2)*factorial(n)*factorial(n+1)
    return [-v/den for v in d]

def addI(x,y):return (x[0]+y[0],x[1]+y[1])
def mulI(x,y):
    v=[a*b for a in x for b in y];return min(v),max(v)
def scaleI(x,s):return mulI(x,(s,s))
def invI(x):
    assert x[0]>0
    return (1/x[1],1/x[0])

def arctanI(q,N=100):
    z=F(1,q);v=sum((-1)**k*z**(2*k+1)/(2*k+1) for k in range(N));e=z**(2*N+1)/(2*N+1)
    return (v,v+e) if N%2==0 else (v-e,v)
PI=addI(scaleI(arctanI(5),16),scaleI(arctanI(239),-4))
LOG2lo=2*sum(F(1,3)**(2*k+1)/(2*k+1) for k in range(100))
LOG2=(LOG2lo,LOG2lo+2*F(1,3)**201/(201*(1-F(1,9))))

def linI(v):return addI(addI((v[0],v[0]),scaleI(PI,v[1])),scaleI(LOG2,v[2]))

@lru_cache(None)
def gammaI(a):
    # Reduce to quarter fractions. Gamma(r/4)=4 integral x^(r-1)e^(-x^4) dx.
    # Integrate the alternating Taylor remainder on [0,2]; the tail after x=2
    # is int_16^infty t^(a-1)e^-t dt <= e^-16 for 0<a<=1.
    a=F(a)
    if a>1:return scaleI(gammaI(a-1),a-1)
    if a==1:return (F(1),F(1))
    assert a in (F(1,4),F(1,2),F(3,4))
    r=int(4*a);N=150
    s=4*sum(F((-1)**k*2**(r+4*k),factorial(k)*(r+4*k)) for k in range(N))
    e=F(4*2**(r+4*N),factorial(N)*(r+4*N))
    # e^16 > sum_{k=0}^80 16^k/k!, exact rational bound
    tail=1/sum(F(16**k,factorial(k)) for k in range(81))
    return (s,s+e+tail)

@lru_cache(None)
def spectralI(l,r,m):
    delta=F(l-r,H);rat=spectral_rat(l,r,m)
    if not rat:return F(0),F(0)
    a=1+F(l+1,H);ar=1+F(r+1,H)
    K=mulI(gammaI(a),invI(mulI(gammaI(ar),gammaI(delta))))
    return scaleI(K,rat)

def sumI(values):
    lo=hi=F(0)
    for a,b in values:lo+=a;hi+=b
    return lo,hi

if __name__=='__main__':
    # Algebraic identity checks: degree-sufficient evaluation, no fitted moments.
    for j in range(9):
        for q in range(9-j):
            for n in range(2*q+1):
                a=1+F(j+1,H);d=F(q,H)
                lhs=(n+a-1)*pv(j,q,n)[0]-(n+a+d-1)*pv(j,q,n-1)[0]
                rhs=sum((n+a+F(q-r,H)-1)*rising(n-j-q+1,r)*rising(C,r)*pv(j,q-r,n-1)[0]/factorial(r) for r in range(1,q+1))
                assert lhs==rhs,(j,q,n,lhs,rhs)
    for l in range(2,9):
        p=[polycoef(l,r) for r in range(2,l+1)]
        B=[[sum(p[j][k]*F(comb(i,j),comb(l-2,j)) for j in range(i+1)) for k in range(3)] for i in range(l-1)]
        assert all(linI(v)[0]>0 for v in B),l
        print('positive Bernstein',l,len(B))
    for l in range(4,9):
        for r in range(4):
            de=F(l-r,H)
            if de.denominator==1:continue
            v=shift(Qpoly(l,r),3)
            print('tail Q signs',l,r,all(x>=0 for x in v), 'degree',len(v)-1)
    for l,r,neg,s in [(5,2,0,2),(5,3,0,2),(6,3,0,1)]:
        print('ratio',l,r,neg,s,[M for M in range(3,11) if ratio_cert(l,r,neg,s,M)])
    # All-order signs and pairings. The ratio proof is a polynomial certificate,
    # not a finite scan; initial comparisons use rigorous intervals.
    for l in range(4,9):
        for r in range(4):
            de=F(l-r,H)
            if de.denominator!=1:
                pol=shift(Qpoly(l,r),3)
                assert all(x>=0 for x in pol) and any(x>0 for x in pol)
    # Exact signs for initial residues (row order r=0,1,2,3).
    initial={4:[[0,0,0,0],[0,1,1,1],[0,1,1,1]],
             5:[[0,0,0,0],[0,0,1,1],[-1,0,1,1]],
             6:[[0,0,0,0],[0,0,0,1],[1,-1,0,1]],
             7:[[0,0,0,0],[0,0,0,0],[1,-1,-1,0]],
             8:[[0,0,0,0],[0,0,0,0],[0,1,-1,-1]]}
    for l,rows in initial.items():
        for m,row in enumerate(rows):
            for r,sgn in enumerate(row):
                v=spectral_rat(l,r,m)
                assert (v>0)-(v<0)==sgn,(l,r,m,v,sgn)
    # Integer deltas >=1 have finite beta expansions; check all their terms vanish.
    for l in range(4,9):
        for r in range(4):
            de=F(l-r,H)
            if de.denominator==1:
                assert all(spectral_rat(l,r,m)==0 for m in range(max(0,int(de))))
    groups=[(5,[(r,m) for m in (1,2) for r in (2,3)],[(0,3),(0,4)]),
            (6,[(3,1),(0,2),(3,2)],[(0,3)]),
            (7,[(0,2)],[(1,2),(2,2)]),
            (8,[(1,2)],[(2,2),(3,2)])]
    for l,ps,ns in groups:
        assert max(H*m+r for r,m in ps)<min(H*m+r for r,m in ns)
        assert sumI([spectralI(l,r,m) for r,m in ps+ns])[1]<0,l
        print('initial bundle negative',l)
    for l,rs,s in [(5,(2,3),2),(6,(3,),1)]:
        assert all(ratio_cert(l,r,0,s,3) for r in rs)
        assert sumI([spectralI(l,r,3) for r in rs]+[spectralI(l,0,3+s)])[1]<0
        print('infinite bundles negative',l)
    # Direct integer recurrence versus spectral formula; includes resonance.
    b=[1];checks=0
    for n in range(1,21):
        b=[sum((H*n+1+l-r)*comb(n-l+r,r)*rising(C,r)*b[l-r] for r in range(l+1) if l-r<len(b)) for l in range(n+1)]
        for l in range(min(n,8)+1):
            spec=H**n*sum(diag(j)*rising(1+F(j+1,H),n)*pv(j,l-j,n)[0] for j in range(l+1))
            assert spec==b[l],(n,l)
            checks+=1
    print('PASS spectral recurrence',checks,'integer values; density positivity for deficits 4..8')
