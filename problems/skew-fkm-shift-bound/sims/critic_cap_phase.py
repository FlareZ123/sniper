"""Exact finite checks for the Critic's equal-row real-test-cap phase theorem.
These are algebraic checks, not a proof of asymptotic transfer or zero exclusion.
Python 3 standard library only.
"""
from fractions import Fraction as F
from math import factorial, comb

def rising(a,n):
    v=F(1)
    for j in range(n): v*=a+j
    return v

def beta(m,x,k):
    return F(factorial(m*k+x-1),factorial((m+1)*k+x-1))

def coeffs(m,x,c,n,scale=1):
    return [rising(c,k)*beta(m,x,k)*scale**k for k in range(n+1)]

def reciprocal(b):
    h=[F(1)]
    for n in range(1,len(b)):
        h.append(-sum(b[k]*h[n-k] for k in range(1,n+1)))
    return h

def direct_cut(m,x,c,r):
    total=F(0)
    for mask in range(1<<(r-1)):
        sizes=[]; start=0
        for j in range(1,r):
            if (mask>>(j-1))&1: sizes.append(j-start); start=j
        sizes.append(r-start)
        term=(-c)**(len(sizes)-1)
        for k in sizes: term*=rising(c+1,k-1)*beta(m,x,k)
        total+=term
    return (-1)**(r-1)*total

def dcoeff(c,k):
    return -rising(c,k)/factorial(k)/((2*k-1)*(2*k+1)) if k else F(1)

def pfaff(c,n):
    # B_c(4w)=(1-w)^(-c)D_c(w/(w-1)).
    return sum(dcoeff(c,k)*(-1)**k*rising(c+k,n-k)/factorial(n-k)
               for k in range(n+1))

def mul(a,b,n):
    out=[F(0)]*(n+1)
    for i,x in enumerate(a):
        for j,y in enumerate(b[:n+1-i]): out[i+j]+=x*y
    return out

def genbin(a,k):
    v=F(1)
    for j in range(k): v=v*(a-j)/(j+1)
    return v

def saddle_ratio(m,x,j):
    # Lagrange inversion in z=(m+1)(t-t0)/m, v^2=1-(1+m*z)(1-z)^m.
    A=F(m*(m+1),2)
    p=[F(0)]+[-((-1)**k*comb(m,k) if k<=m else 0)/A
                 - (m*(-1)**(k-1)*comb(m,k-1) if k-1<=m else 0)/A
                 for k in range(3,j+3)]
    p=[F(q) for q in p]
    power=[F(1)]+[F(0)]*j
    u=power[:]
    for k in range(1,j+1):
        power=mul(power,p,j)
        w=genbin(-F(j+1,2),k)
        u=[a+w*b for a,b in zip(u,power)]
    H=m+x-1
    return sum(u[i]*(-1)**(j-i)*comb(H,j-i) for i in range(j+1) if j-i<=H)/A**(j//2)

def run():
    cuts=0
    for m in range(1,6):
        for x in range(1,m+2):
            for c in map(F,("1/4","1/2","3/4","1","7/2","9/2","5","10")):
                h=reciprocal(coeffs(m,x,c,7))
                for r in range(1,8):
                    assert direct_cut(m,x,c,r)==(-1)**r*h[r]/c,(m,x,c,r)
                    cuts+=1
    pf=0
    for c in map(F,("1/4","1/2","3/2","5/2","7/2","4","9/2","5","6","10","64")):
        b=coeffs(1,2,c,32,4)
        for n in range(33):
            assert b[n]==pfaff(c,n),(c,n)
            pf+=1
    saddles=0; exceptional=[]
    for m in range(1,51):
        for x in range(1,m+2):
            G=12*x*x-12*x+2-m*m-m
            g2=F(G,12*m*(m+1))
            C=23*m*m+39*m+12*x*x-(32*m+28)*x+10
            g4=F(G*C-8*(m-1)*(m+2)*(2*m+1)*(2*x-1),
                 864*m*m*(m+1)**2)
            assert saddle_ratio(m,x,2)==g2,(m,x,2)
            assert saddle_ratio(m,x,4)==g4,(m,x,4)
            if G==0:
                exceptional.append((m,x))
                assert (g4==0 if (m,x)==(1,1) else g4<0)
            saddles+=1
    for c,den,alpha in [(F(3,2),[F(1)],2),
                         (F(5,2),[F(1),F(1,3)],3),
                         (F(7,2),[F(1),F(2,3),-F(1,15)],4)]:
        h=reciprocal(coeffs(1,2,c,32,4))
        for n in range(33):
            assert sum(d*h[n-k] for k,d in enumerate(den) if k<=n)==(
                (-1)**n*comb(alpha,n) if n<=alpha else 0),(c,n)
    assert reciprocal(coeffs(1,1,F(1,2),32,4))==[F(1),F(-1)]+[F(0)]*31
    for c in map(F,("5","6","10","64")):
        h=reciprocal(coeffs(1,2,c,65,4))
        print("dense high-cap diagnostic",str(c),
              [(r, (h[r]*(-1)**r>0)-(h[r]*(-1)**r<0)) for r in (32,33,64,65)])
    print("PASS",cuts,"literal cut checks;",pf,"Pfaff coefficients;",
          saddles,"saddle pairs; exceptional:",exceptional,
          "; four half-integral rational identities")
if __name__=="__main__": run()
