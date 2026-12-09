"""Exact diagnostics for virtual-alphabet Jack positivity (theta=1/2).
Proof uses all-degree path pairing; these finite checks are not proof premises.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product, combinations

TH=F(1,2)

def parts(n,d,r=None):
    if d==0:
        if n==0: yield ()
        return
    if r is None: r=n
    for a in range(min(n,r),-1,-1):
        for v in parts(n-a,d-1,a): yield (a,)+v

def clean(l): return tuple(x for x in l if x)

def hooks(l,i,j):
    arm=l[i]-j-1; leg=sum(row>j for row in l[i+1:])
    return 2*arm+leg+1, 2*arm+leg+2

@lru_cache(None)
def b(l):
    v=F(1)
    for i,r in enumerate(l):
        for j in range(r):
            a,c=hooks(l,i,j); v*=F(a,c)
    return v

@lru_cache(None)
def psi(l,m):
    cols={j for i,r in enumerate(l) for j in range(m[i] if i<len(m) else 0,r)}
    v=F(1)
    for i,r in enumerate(m):
        if r==l[i]: continue
        for j in range(r):
            if j in cols: continue
            a,c=hooks(m,i,j); A,C=hooks(l,i,j); v*=F(a*C,c*A)
    return v

@lru_cache(None)
def jack(l,x):
    l=clean(l)
    if not l:return F(1)
    if len(l)>len(x):return F(0)
    if len(x)==1:return x[0]**l[0]
    L=l+(0,)
    ans=F(0)
    for m in product(*(range(L[i+1],L[i]+1) for i in range(len(l)))):
        m=clean(m)
        if len(m)<=len(x)-1:
            ans+=psi(l,m)*x[-1]**(sum(l)-sum(m))*jack(m,x[:-1])
    return ans

@lru_cache(None)
def phi(l,x):
    d=len(l)
    return jack(clean(l),x)/jack(clean(l),(F(1),)*d)

@lru_cache(None)
def bin_one(l,i):
    d=len(l); z=[F(l[j])+TH*(d-j-1) for j in range(d)]
    ans=z[i]
    for j in range(d):
        if i!=j: ans*= (z[i]-z[j]-TH)/(z[i]-z[j])
    return ans

@lru_cache(None)
def derivative(l,N):
    d=len(l); z=[F(l[j])+TH*(d-j-1) for j in range(d)]
    out=[]
    for i in range(d):
        if l[i] and (i==d-1 or l[i]>l[i+1]):
            m=l[:i]+(l[i]-1,)+l[i+1:]
            c=bin_one(l,i)*(z[i]-TH+(N-d)*TH)/(z[i]-TH)
            if c:out.append((m,c))
    return tuple(out)

@lru_cache(None)
def translate(l,N):
    """Coefficients in exp(D_N)Phi_l; degree-dependent h powers omitted."""
    vals={l:F(1)}
    for m,c in derivative(l,N):
        for r,v in translate(m,N).items():
            vals[r]=vals.get(r,F(0))+c*v/F(sum(l)-sum(r))
    return vals

def translated(l,C,h):
    d=len(l); x=tuple(v-h for v in C)
    return sum(c*h**(sum(l)-sum(m))*phi(m,x) for m,c in translate(l,d-2).items())

def vertical(l,m):
    rows={i for i in range(len(l)) if l[i]!=m[i]}
    cols={l[i]-1 for i in rows}; v=F(1)
    for i,r in enumerate(m):
        if i in rows:continue
        for j in range(r):
            if j not in cols:continue
            a,c=hooks(l,i,j);A,C=hooks(m,i,j); v*=F(a*C,c*A)
    return v

def direct(l,C,h):
    """Cauchy and vertical Pieri in the original generating series."""
    d=len(l); out=F(0)
    for k in range(d+1):
        for J in combinations(range(d),k):
            m=tuple(v-(i in J) for i,v in enumerate(l))
            if min(m)<0 or any(m[i]<m[i+1] for i in range(d-1)):continue
            out+=(-h)**k*vertical(l,m)*b(m)*jack(clean(m),C)
    return out/(b(l)*jack(clean(l),(F(1),)*d))

if __name__=='__main__':
    comparisons=0; pairs=0; direct_checks=0; column_checks=0
    for d in range(2,7):
        for n in range(0,13):
            for l in parts(n,d):
                co=translate(l,d-2)
                for m,w in co.items():
                    if w<0:
                        assert m[-1]==0 and m[-2]>0 and l[-1]>0
                        nu=m[:-1]+(1,)
                        assert co[nu]>0
                        assert -w<=bin_one(nu,d-1)*co[nu],(l,m,w,co[nu])
                        pairs+=1
                    if l[-1]>0 and m[-2]==0:assert w==0
                comparisons+=1
                if d<=5 and n<=8:
                    C=tuple(F(1+((i*3+2*n)%5)) for i in range(d))
                    h=F(1,d+1)
                    assert translated(l,C,h)==direct(l,C,h),(d,l,C,h)
                    assert translated(l,C,h)>=0
                    direct_checks+=1
        for k in range(1,5):
            C=tuple(F(i+k) for i in range(d));h=F(1,3)
            D=tuple(x-h for x in C)
            v=translated((1,)*d,C,h)
            det=F(1)
            for x in D:det*=x
            assert v==det*(1-h*sum(1/x for x in D));column_checks+=1
        C=(F(1),)*d
        assert direct((1,)*d,C,F(1,d+1))==0
        assert direct((1,)*d,C,F(1,d+1)+F(1,1000))<0
    print('PASS partitions',comparisons,'negative-path pairs',pairs,'direct Cauchy checks',direct_checks,'sharp column checks',column_checks)
