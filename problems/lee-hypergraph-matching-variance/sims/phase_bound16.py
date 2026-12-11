from fractions import Fraction as Q

def log_interval(u, n=40):
    z=(u-1)/(u+1)
    center=2*sum((z**(2*j+1)/Q(2*j+1) for j in range(n)), Q(0))
    err=2*abs(z)**(2*n+1)/(Q(2*n+1)*(1-z*z))
    return center-err,center+err

def lincomb(terms):
    lo=hi=Q(0)
    for coeff,u in terms:
        l,h=log_interval(u)
        lo+=min(coeff*l,coeff*h)
        hi+=max(coeff*l,coeff*h)
    return lo,hi

x=Q(18161,100000)
f=lincomb([(-2*x,x),(10*(1-x),1-x),(-6*(1-2*x),1-2*x)])
df=lincomb([(-2,x),(-10,1-x),(12,1-2*x)])
upper=f[1]+max(abs(df[0]),abs(df[1]))/2
lower=Q(65,64)*log_interval(1+Q(99999,100000))[0]
assert f[1]<Q(703820,1000000)
assert max(abs(df[0]),abs(df[1]))<Q(23,1000000)
assert upper<Q(70384,100000)
assert lower>Q(70396,100000)
print('f interval:', *(float(z) for z in f))
print('f prime interval:', *(float(z) for z in df))
print('concave tangent upper:',float(upper),'< 0.70384')
print('pure-phase lower exponent:',float(lower),'> 0.70396')
