from fractions import Fraction as F
from math import comb

def require(ok):
    if not ok: raise ArithmeticError('certificate failed')

def unimin(a,b,c):
    vals=[c,a+b+c]
    if a>0 and 0 < -b < 2*a: vals.append(c-b*b/(4*a))
    return min(vals)

def trimin(ax,bx,az,bz,c):
    vals=[unimin(az,bz,c+ax+bx),unimin(ax,bx,c+az+bz),unimin(ax+az,bx-bz-2*az,c+bz+az)]
    if ax and az:
        x,z=-bx/(2*ax),-bz/(2*az)
        if 0<=x<=1 and 0<=z<=1 and x+z>=1:
            vals.append(c-bx*bx/(4*ax)-bz*bz/(4*az))
    return min(vals)

def coeff(H,xi,N,g,a,t=F(319,1000)):
    y=F(1,H); N,g,a=map(F,(N,g,a)); C=t+3*y/2
    K0=(F(4,27)*(xi+2*y)**2-xi*xi)/(4*t)
    Kx=F(xi*xi)/(4*t)
    return (F(xi,2),-xi+y/2-2*C+g-Kx,F(3*xi,8),N/2-F(3*xi,4)+3*y/4+C-Kx,N/2+F(7*xi,8)-5*y/4-C-K0-g*a)

rows=[(20,2442,567,1714,2464),(30,2266,593,1656,2308),(40,2178,606,1628,2231),(50,2125,614,1610,2185),(100,2020,630,1578,2095),(200,1967,638,1562,2050),(500,1936,643,1552,2023),(1000,1925,644,1550,2015),(2000,1920,645,1548,2010),(5000,1917,646,1546,2006),(10000,1916,646,1546,2006),(100000,1915,646,1546,2005)]
for H,nn,aa,gg,cc in rows:
    N,a,g,C=(F(v,1000) for v in (nn,aa,gg,cc))
    require(min(trimin(*coeff(H,xi,1,g,a)) for xi in (0,1))>0)
    for xi in (0,1):
        ax,bx,az,bz,c=coeff(H,xi,N,0,0)
        require(unimin(az,bz,c+ax+bx)>0)
    xstar=(2*(N-1)+2*g*a)/(N-1+2*g)
    require(a<xstar<1 and max(1/a,N/xstar)<C)
for H,t in [(10,F(8,25)),(20,F(319,1000))]:
    require(F(3141,1000)*(1-F(22,7)**2/(24*H*H))>1/t)
    require(4*t-1/(4*t)>F(49,100))
    require(unimin(F(3,8),F(49,100)-F(3,4),F(3,8))>(1+F(4,H))/(27*t))
# Direct cutoff for 10 <= H < 20 is < 48, and 48 < 2.464*21.
require(6*F(8,25)*19+F(21,2)+8/(27*F(8,25)*10)<48)
require(F(2464,1000)*21>48)
# Exact rational diamond partial sums, including interior points.
count=0
for den in range(1,13):
    for a0 in range(den+1):
        for b0 in range(den-a0+1):
            a,b=F(-a0,den),F(b0,den); u,v=F(1),F(0); ss=u
            for j in range(1,41):
                u,v=u*a-v*b,u*b+v*a; ss+=u
                require(ss<=1); count+=1
# Exact Taylor coefficients for monomial-centered q^e / prod(1+q^d).
def mul(a,b,k):
    return [sum(a[i]*b[j-i] for i in range(max(0,j-len(b)+1),min(j,len(a)-1)+1)) for j in range(min(k+1,len(a)+len(b)-1))]
checks=0
for ds in [(1,),(2,),(5,),(1,3),(3,4,7),(2,2,2),(4,7,9,10)]:
    D=[F(1)]; V=sum(F(d*d,4) for d in ds); L=F(max(ds),2)+1
    for k in range(2,26):
        m=k-1; c=m*L; mu=m+c+V*m/c
        e=(mu+F(sum(ds),2)).__ceil__()
        D=[F(1)]
        for d in ds: D=mul(D,[F(2)]+[F(comb(d,j)) for j in range(1,d+1)],k)
        fs=[]
        for i in range(k+1):
            fs.append((F(comb(e,i))-sum(D[j]*fs[i-j] for j in range(1,min(i,len(D)-1)+1)))/D[0])
            require(fs[i]>0 and (i==0 or i*fs[i]>=c*fs[i-1])); checks+=1
print('PASS: 12 exact rank/diagonal/region rows; 2 pole/rank bounds;',count,'diamond inequalities;',checks,'Taylor ratio checks')
