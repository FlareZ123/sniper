"""Exact rational certificate for lower bound 197/200 on IRDCS heft.
No external dependencies. See ../im-results/heft-lower-bound-agent50.md.
"""
from fractions import Fraction as F

Y_HALF=[0,81,161,235,319,411,513,625,746,876,1002,1128,1254,1380,1496,1591,1675,1757,1820,1849,1858]
Y=Y_HALF+Y_HALF[-2::-1]
# f(i/40)=Y[i]/1000, affine on each segment and zero outside [0,1].
AREA=F(sum(Y),40000)
SLOPES=[F(40*(b-a),1000) for a,b in zip(Y,Y[1:])]
POS=sum(max(0,b-a) for a,b in zip([0]+SLOPES,SLOPES+[0]))
T0=F(7,100)

def fnum(q,b):
    """Return 1000*b*f(q/(40*b)), including zero extension."""
    if q<=0 or q>=40*b:return 0
    i,r=divmod(q,b)
    return Y[i]*b+(Y[i+1]-Y[i])*r

def mmax(t):
    """Maximum lattice sum over phases admitting >=2 sample points."""
    a,b=t.numerator,t.denominator
    if t<=F(1,2):
        J=b//a
        v=max(sum(fnum(i*b+40*j*a,b) for j in range(-J,J+1)) for i in range(41))
    else:
        v=max(fnum(i*b,b)+fnum(i*b+40*a,b) for i in range(41) if i*b+40*a<=40*b)
    return F(v,1000*b)

def tangent_error(t,s):
    return (t-s)**2/(t*s*s)

def ceil_scaled(x,scale):
    x*=scale
    return -((-x.numerator)//x.denominator)

def envelope():
    # All breakpoints of all candidate lattice sums, plus mesh 1/200.
    knots=sorted({T0,F(1,2),F(1)}|{F(j,200) for j in range(201) if T0<=F(j,200)}|{F(d,40*l) for d in range(1,41) for l in range(1,15) if T0<=F(d,40*l)<=1})
    vals=[]
    for i,t in enumerate(knots):
        e=max(tangent_error(t,(t+knots[j])/2) for j in (i-1,i+1) if 0<=j<len(knots))
        vals.append(F(ceil_scaled(max(0,mmax(t)-1/t+e),10**6),10**6))
    assert vals[0]==vals[-1]==0
    knots.insert(0,F(0));vals.insert(0,F(0))
    I=sum((b-a)*(u+v)/2 for a,b,u,v in zip(knots,knots[1:],vals,vals[1:]))
    TV=sum(abs(v-u) for u,v in zip(vals,vals[1:]))
    return I,TV,len(knots)

def finite_bound(n):
    # f at grid midpoints: argument (2i+1)/(2n).
    # Use common denominator 1000*2n for all f values.
    w=[fnum(40*(2*i+1),2*n) for i in range(n)]
    den=1000*2*n
    q=F(0)
    for m in range(2,n):
        maxclass=max(sum(w[r:n:m]) for r in range(min(m,n-m)))
        q+=max(0,F(maxclass,den)-F(n,m))
    return (F(sum(w),den)-q)/n

if __name__=='__main__':
    assert AREA==F(2481,2500)
    assert AREA+POS*T0*T0/8<=1
    I,TV,k=envelope()
    print('area',AREA,'positive slope jumps',POS,'knots',k)
    print('penalty integral',float(I),'variation',float(TV))
    assert I<=F(68,10000)
    assert TV<=F(201,1000)
    for n in range(2,400):
        b=finite_bound(n)
        assert b>=F(197,200),(n,b)
    print('small-n min bound',min((finite_bound(n),n) for n in range(2,400)))
    assert AREA-F(68,10000)-F(201,1000)/400-POS/(8*400**2)>=F(197,200)
    print('PASS: all n>=2 satisfy h>=197/200')
