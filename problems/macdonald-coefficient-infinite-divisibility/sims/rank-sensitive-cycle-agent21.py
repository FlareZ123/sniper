"""Exact Fourier-Gram witnesses. Python 3 + sympy. No floating-point arithmetic."""
from fractions import Fraction
from math import factorial
from sympy import Poly, Symbol, Rational

WEIGHTS = [[127,73],[503,328,169],[431,305,193,71],
           [3814,2837,1966,1094,289],[33985,26302,19400,12764,6426,1123]]

def addprod(out, a, shifts, n):
    for s,w in shifts:
        for k,v in enumerate(a):
            out[(k+s)%n] += w*v

def mul_x(a):
    return [0]+a

def subtract(a,b):
    return [(a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]

def sign_interval(a, T, lo, hi):
    n=len(a)
    assert all(a[k]==a[-k] for k in range(1,n))
    p=[a[0]]+[0]*(len(T[-1])-1)
    for k in range(1,len(T)):
        for j,c in enumerate(T[k]): p[j]+=a[k]*c
    l=h=Fraction(p[-1])
    for c in reversed(p[:-1]):
        q=(l*lo,l*hi,h*lo,h*hi)
        l,h=min(q)+c,max(q)+c
    return l,h

def check(weights):
    r=len(weights); n=2*r+1; W=sum(weights); x=Symbol('x')
    assert all(w>0 for w in weights)
    T=[[2],[0,1]]
    for k in range(2,r+1): T.append(subtract(mul_x(T[-1]),T[-2]))
    f=[1]+[0]*r
    for a in T[1:]:
        for k,c in enumerate(a): f[k]+=c
    ints=Poly(sum(c*x**k for k,c in enumerate(f)),x).intervals(eps=Rational(1,10**60))
    assert len(ints)==r and all(m==1 for _,m in ints)
    lo,hi=map(Fraction,ints[-1][0]); assert 0<lo<hi<2
    shifts={d:[(a*d%n,w) for a,w in enumerate(weights)] for d in range(n)}
    P={}; end=(1<<(n-1))-1; min_lower=Fraction(1); count=0
    for mask in range(1,end+1):
        S=[j for j in range(1,n) if mask>>(j-1)&1]
        C=[0]*n
        for j in S:
            prev=mask^(1<<(j-1)); a=[0]*n
            if not prev:
                for s,w in shifts[j]: a[s]+=w
            else:
                for i in S:
                    if i!=j: addprod(a,P[prev,i],shifts[(j-i)%n],n)
            P[mask,j]=a
            addprod(C,a,shifts[-j%n],n)
        l,h=sign_interval(C,T,lo,hi)
        scale=W**(len(S)+1)*factorial(len(S))
        if mask!=end:
            assert l>0,(r,mask,l,h)
            min_lower=min(min_lower,l/scale); count+=1
        else:
            assert h<0,(r,l,h)
            print('r=',r,'n=',n,'weights=',weights,'proper nonempty masks incl singleton=',count+1,
                  'normalized min proper >=',min_lower*10**15//1,'*10^-15',
                  'normalized full <=',-((-h/scale*10**15)//1),'*10^-15',flush=True)

if __name__=='__main__':
    for w in WEIGHTS: check(w)
