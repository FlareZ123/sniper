import sympy as s

def zero(A):
    return all(s.simplify(x)==0 for x in A)

def check(t):
    c,d=s.sqrt(t),s.sqrt(1-t)
    x,xp,y,z=[s.eye(4)[:,i] for i in range(4)]
    H=[];K=[];Q=[]
    for sign in (1,-1):
        w=c*x+sign*d*xp
        h=(y*w.T+w*y.T)/s.sqrt(2)
        k=(z*w.T+w*z.T)/s.sqrt(2)
        q=w*w.T+(y*y.T+z*z.T)/s.sqrt(2)
        assert zero(q*q-h*h-k*k)
        H.append(h);K.append(k);Q.append(q)
    qsum=Q[0]+Q[1]
    qout=2*c*x*x.T+s.sqrt(2)*c*(y*y.T+z*z.T)
    assert zero(qsum-s.diag(2*t,2*(1-t),s.sqrt(2),s.sqrt(2)))
    assert zero(qout*qout-(H[0]+H[1])**2-(K[0]+K[1])**2)
    if t==1/s.sqrt(2):
        assert s.simplify((2*c/s.sqrt(2))**4-2)==0
    return qsum,qout

for t in [s.Rational(i,20) for i in range(10,21)]+[1/s.sqrt(2)]:check(t)
print('PASS: 12 exact matrix identities; at t=1/sqrt(2), fourth power of operator ratio equals 2.')
