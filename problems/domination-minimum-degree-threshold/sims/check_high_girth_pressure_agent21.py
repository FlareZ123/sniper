"""Directed fixed-point rational certificate; Python 3, no dependencies."""
Q=10**30

def ceildiv(a,b): return -(-a//b)

def rat(a,b=1): return (a*Q//b,ceildiv(a*Q,b))

def mul(x,y):
    assert min(*x,*y)>=0
    return x[0]*y[0]//Q,ceildiv(x[1]*y[1],Q)

def expneg(x):
    assert 0<=x[0]<=x[1]<=6*Q
    t=(Q,Q); lo=hi=Q
    for k in range(1,81):
        t=(t[0]*x[0]//(k*Q),ceildiv(t[1]*x[1],k*Q))
        if k%2:
            lo-=t[1]; hi-=t[0]
            if k==79: low=lo
        else:
            lo+=t[0]; hi+=t[1]
    return max(0,low),min(Q,hi)

def log1p(u):
    assert 0<=u[0]<=u[1]<=Q
    z=(u[0]*Q//(2*Q+u[0]),ceildiv(u[1]*Q,2*Q+u[1]))
    z2=mul(z,z); term=z; lo=hi=0
    for j in range(40):
        lo+=2*term[0]//(2*j+1)
        hi+=ceildiv(2*term[1],2*j+1)
        term=mul(term,z2)
    return lo,hi+ceildiv(Q,3**80)

LN2=log1p((Q,Q)); A=rat(11,2); C=rat(423,100)

def G(i,s): # y=i/1000; S=s/1000
    y=rat(i,1000); e=expneg(y); l=log1p(expneg(mul(A,e)))
    d=(LN2[0]-l[1],LN2[1]-l[0]); assert d[0]>=0
    y2=mul(y,y); p=mul(rat(s,1000),e); h=mul(C,d)
    return y2[0]//2+p[0]+h[0],ceildiv(y2[1],2)+p[1]+h[1]

# |G''| < 100 on [0,3]; interpolation error <= 100*(1/1000)^2/8.
err=ceildiv(100*Q,8*1000**2)
checks=[(550,720,0,1000,6), # uniform forbidden band: G_S >= G_0, test <= G_6(1)
        (720,3000,0,234,0), # S=0 prefers low y
        (0,550,6,1000,6)] # S=0.006 prefers high y
for l,u,s,test,ts in checks:
    lower=min(G(i,s)[0] for i in range(l,u+1))-err
    upper=G(test,ts)[1]
    assert lower>upper, (l,u,s,lower,upper)
    print('gap >=', (lower-upper)//(Q//10**8), '/ 10^8')
assert G(1000,6)[1]<rat(9,2)[0]
print('PASS: all three strict gap inequalities')
