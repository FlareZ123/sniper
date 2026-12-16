"""Exact rational bounds for the second-order coefficient; optional exact convolution regressions."""
from fractions import Fraction as F
from math import comb
import sys
def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def scale(a,c): return [c*x for x in a]
def bern_half(a,h):
    d=len(a)-1;b=[sum(a[k]*F(comb(k,j)*h**(k-j),2**k) for k in range(j,d+1)) for j in range(d+1)]
    return [sum(F(comb(i,j),comb(d,j))*b[j] for j in range(i+1)) for i in range(d+1)]
N={2:[69,-408,583,-266,38],3:[388,-2604,3520,-1305,145]}
D={2:[144,-96,16],3:[576,-288,36]}
for m,lo,hi in [(2,F(-1,4),F(1,2)),(3,F(-1,2),F(3,4))]:
    for a in [add(N[m],scale(D[m],-lo)),add(scale(D[m],hi),scale(N[m],-1))]:
        for h in (0,1): assert min(bern_half(a,h))>0
print("Both rational bounds certified on [0,1].")
def evalp(a,p):return sum(c*p**j for j,c in enumerate(a))
def correction(m,p):
    b=F(m,2)*(1-p)/(m+1-p);v=p*(1-p);c=1-2*p
    F4=(1-6*v)*(6*b*b/m**3+12*(m-1)*b/m**2+F(6*(m-1)**2,m))+6*c*(6*b*b/m**2+2*(m-1)*b/m)+6*(1-3*p)*b*b/(1-p)
    C3=c*c*(F(12*(m-1)*(m-2),m)+36*(m-1)*b/m**2)+54*(m-1)*b*b/m
    return F4/12-C3/36
for m in (2,3):
    for k in range(1,11):
        p=F(k,11)
        assert correction(m,p)==evalp(N[m],p)/evalp(D[m],p)
if "--regress" in sys.argv:
    for m in (2,3):
        for n in (50,100,200,400):
            rows={}
            for r in (n-1,n,n+1):
                a=[comb(r,k)**m for k in range(r+1)]
                rows[r]=[]
                for s in range(2*r+1):
                    lo=max(0,s-r);hi=min(r,s);t=comb(s,lo);c=0
                    for k in range(lo,hi+1):
                        c+=a[k]*a[s-k]*t
                        if k<hi:t=t*(s-k)//(k+1)
                    rows[r].append(c)
            for p in (F(1,10),F(1,2),F(9,10)):
                s=int(4*n*p)
                def cv(a,b):return sum(a[k]*b[s-k] for k in range(max(0,s-len(b)+1),min(len(a)-1,s)+1))
                B=cv(rows[n],rows[n]);D0=cv(rows[n-1],rows[n+1])-B
                got=n*p*(1-p)*(n*n*F(D0,B)-F(2*m-1,2))
                print(m,n,float(p),float(got),float(correction(m,p)),flush=True)
