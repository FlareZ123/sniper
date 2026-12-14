from math import comb
from fractions import Fraction as F

# jets (p,p',p'') at positive rational x
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(a,b):return a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2]
def smul(c,a):return tuple(c*x for x in a)
def tails(b,x):
    p=[(1,0,0),(1-2*x,-2,0)]
    for i in range(2,b):p.append(add(mul(p[-1],p[1]),smul(-1,mul(p[-2],(x*x,2*x,2)))))
    A=[(0,0,0)]*(b+1)
    for j in range(b,0,-1):
        n=b-j;pw=(x**n,n*x**(n-1) if n>=1 else 0,n*(n-1)*x**(n-2) if n>=2 else 0)
        A[j-1]=add(A[j],smul(comb(2*b,b-j),mul(pw,p[j-1])))
    return A
def curvature(a,x):
    p,q,r=a;return x*q*p+x*x*r*p-x*x*q*q
if __name__=='__main__':
    for b in range(3,201):
        x=2 if b<=4 else 1
        A=tails(b,x);p,q,r=A[1]
        assert A[0][0]==sum(comb(2*k,k)*x**k for k in range(b))
        assert A[1][0]<0 and all(abs(v[0])<-p for j,v in enumerate(A) if j!=1)
        assert curvature(A[1],x)<0
    print('198 exact dominance, central identity, and curvature checks passed')
