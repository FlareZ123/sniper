from fractions import Fraction as Q
from math import comb, factorial
from collections import Counter

def f(x):
    z=x**4
    return z*(3-z)/(1+z)**3

def g(x): return max(Q(0),-f(x))
L=sum(min(f(Q(i,1000)),f(Q(i+1,1000))) for i in range(300,1050))/1000
U=sum(Q(7,125) if i==332 else max(g(Q(i,200)),g(Q(i+1,200))) for i in range(260,1600))/200+Q(1,1536)
assert L>Q(179,1000) and U<Q(67,1000)
print('independent exact rational integration',float(L),float(U),flush=True)
margin=Q(100)
for i in range(10,100):
    for k in range(35,53):
        x,y=Q(i,100),Q(i+1,100); v,w=Q(k,100),Q(k+1,100)
        terms=[(x*(1+j*v),y*(1+Q(5,4)*j*w)) for j in range(40)]
        low=sum(min(f(a),f(b)) for a,b in terms if b<=Q(13,10))
        m=low-Q(67,1000)/(x*v)-Q(7,125)
        assert m>0,(i,k,m)
        margin=min(margin,m)
print('independent exact (unrounded) grid 1620 passes; min margin',float(margin),flush=True)

def mul(a,b):
    res=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):res[i+j]+=x*y
    return res

def poly_signs(n):
    # independent coefficient formula for the density numerator: D=sum_i a_i^2(a_i^2-3s)*prod_{j!=i}(a_j^2+s)^3.
    # Newton differentiation of P, then expand P^2 P' + 2sP^2 P'' - 2sP P'^2 etc.
    r=[comb(n,k)*factorial(n+3)//factorial(k+3) for k in range(n+1)]
    p=[(-1)**k*sum((-1)**j*r[j]*r[2*k-j] for j in range(max(0,2*k-n),min(2*k,n)+1)) for k in range(n+1)]
    assert all(v>0 for v in p)
    d1=[(j+1)*v for j,v in enumerate(p[1:])];d2=[(j+1)*v for j,v in enumerate(d1[1:])];d3=[(j+1)*v for j,v in enumerate(d2[1:])]
    # mu'=P'/P+s(P''/P-P'^2/P^2)
    # mu'+2s mu''=P'/P+5s(P''/P-P'^2/P^2)+2s^2(P'''/P-3P'P''/P^2+2P'^3/P^3)
    out=[0]*(3*n)
    for shift,mult,t in [(0,1,mul(mul(p,p),d1)),(1,5,mul(mul(p,p),d2) if d2 else []),(1,-5,mul(p,mul(d1,d1))),(2,2,mul(mul(p,p),d3) if d3 else []),(2,-6,mul(p,mul(d1,d2)) if d2 else []),(2,4,mul(d1,mul(d1,d1)))]:
        for i,v in enumerate(t):out[i+shift]+=mult*v
    assert out[0]>0 and out[-2]<0 and out[-1]==0
    return [i for i,v in enumerate(out[1:],1) if v>0]

for n in range(1,100):
    pos=poly_signs(n)
    if n<100:assert not pos,(n,pos)
    if pos:print('positive terms',n,pos[:15],flush=True);break
    if n%25==0:print('density sign check through',n,flush=True)
