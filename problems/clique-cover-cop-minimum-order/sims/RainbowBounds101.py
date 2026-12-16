"""Exact rational certificates for the rainbow pair lower bound. Python 3."""
from fractions import Fraction as R
from itertools import product

def gap(l,n,c,g):
    # 6 times the desired difference. g is twice the terminal price bound.
    return (n+3*c)*(3*g+2*c*(n+3*c)+14)-6*(l+c)*(l+c+1)**2

def terminal(l,n):
    # Two times the lower bound on sum of prices.
    p=n-l-1
    assert p>=0
    if 2*p>l: return l*n
    z=l-p
    return l*n+max(0,z*(n-2*p)-p*max(z+1,4)+p*max(0,n-4*p-2))

def small():
    ntest=0
    for l in range(64):
        for n in range(l+1, 3*l//2+3):
            g=terminal(l,n)
            for c in range(64):
                assert gap(l,n,c,g)>=0,(l,n,c,g,gap(l,n,c,g))
                ntest+=1
            q=[gap(l,n,c,g) for c in range(64,68)]
            for j in range(4):
                assert q[0]>=0
                q=[b-a for a,b in zip(q,q[1:])]
    print('small:',ntest,'integer points + nonnegative forward differences at 64')

# In the region l>=64 use coordinates x=p/l, u=1/l, t=c/(l+c).
# Polynomial below is 6*gap-before-scaling divided by (l+c)^3.
def scaled(x,u,t,mode):
    n=1+x+u
    g=n
    if mode!=2:
        g+=(1-x)*(n-3*x)-x*u
        if mode==0: g+=x*(n-4*x-2*u)
    return (n*(1-t)+3*t)*((3*g+14*u*u)*(1-t)**2+2*t*(n*(1-t)+3*t))-6*(1+u*(1-t))**2

# Coefficients in the tensor Bernstein basis of degree (3,3,3)
# by cubic interpolation in each variable at 0,1/3,2/3,1.
def convert(a,b,c,d):
    # 27*b = 8*A+12*B+6*C+D and 27*c=A+6*B+12*C+8*D
    v=27*b-8*a-d
    w=27*c-a-8*d
    return a,(2*v-w)/18,(2*w-v)/18,d

def box(lo,hi,t0,t1,mode):
    m=range(4)
    a={(i,j,k):scaled(lo+(hi-lo)*i/3,R(j,192),t0+(t1-t0)*k/3,mode)
       for i,j,k in product(m,repeat=3)}
    for axis in range(3):
        for i,j in product(m,repeat=2):
            line=[(i,j)[:axis]+(k,)+(i,j)[axis:] for k in m]
            a.update(zip(line,convert(*(a[key] for key in line))))
    return min(a.values())

def large():
    for mode,(lo,hi) in enumerate([(R(0),R(1,3)),(R(1,3),R(1,2)),(R(1,2),R(1,2))]):
        vals=[box(lo+(hi-lo)*j/12,lo+(hi-lo)*(j+1)/12,R(k,12),R(k+1,12),mode) for j in range(12) for k in range(12)]
        print(mode,min(vals),vals.index(min(vals)))
        assert min(vals)>=0
if __name__=="__main__":
    small()
    large()
