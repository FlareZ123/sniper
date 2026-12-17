"""Exact integer coefficient certificate for the A118 linear directional bound."""
from collections import defaultdict

class P(dict):
    def __init__(self,a=0):
        if isinstance(a,int):a={(0,0,0):a}
        super().__init__((k,v) for k,v in dict(a).items() if v)
    def __add__(a,b):
        b=P(b);d=defaultdict(int,a)
        for k,v in b.items():d[k]+=v
        return P(d)
    __radd__=__add__
    def __neg__(a):return P((k,-v) for k,v in a.items())
    def __sub__(a,b):return a+-P(b)
    def __rsub__(a,b):return P(b)+-a
    def __mul__(a,b):
        b=P(b);d=defaultdict(int)
        for (i,j,k),v in a.items():
            for (l,m,n),w in b.items():d[i+l,j+m,k+n]+=v*w
        return P(d)
    __rmul__=__mul__
    def diff_u(a):return P(((i,j,k-1),k*v) for (i,j,k),v in a.items() if k)

def inverse(q,r,e,nm,j):
    # q,r,e scaled by M, nm=n*M.
    U=(2*q-r)*(4*q-r);F=r*r+nm*q
    A=2*U+(8*q-6*r-nm)*e;B=2*F;C=e*(e+2*q);T=F
    L=B*B*(C*j-T);N=C*A*A*j*j-B*B*T;H=A*A*T-B*B*C
    S=A*q+B*e;Z=2*A*A*j*(C*j-T)-N;W=N-2*L;V=4*B*L*L-A*N*(N+2*L)
    return q*H*V+S*((H+2*C*B*B)*W*W-4*H*(N-L)*L)-2*C*A*(3*q-r)*B*B*W*Z

def check(p,sign,label):
    assert sign*p.get((0,0,0),0)>0,label
    assert all(sign*v>0 for v in p.values()),label
    return len(p)

def main():
    X=P({(1,0,0):1});Y=P({(0,1,0):1});U=P({(0,0,1):1});n=2
    # r>=2200, j>=1, d=nQ-3r^2>=-28r, eta=(8r+n)/(2j).
    r=2200+X;j=1+Y;M=2*n*j;q=2*j*(3*r*r-28*r+U);e=n*(8*r+n)
    poly=inverse(q,M*r,e,n*M,j)
    assert len(poly)==7406
    assert check(poly.diff_u(),1,'uniform monotonicity')==6624
    print('PASS: uniform strict monotonicity; 6624 positive derivative coefficients',flush=True)
    total=0;coeffs=0
    # L=6d+5nr-4n*eta, a multiple of four.
    for j in range(1,61,2):
        ell=4*((n*n*(43*j*j+122*j-128))//(36*j*j))
        for L,sign in ((ell,-1),(ell+4,1)):
            r=2200+X;M=6*n*j;q=18*j*r*r+j*L-5*n*j*r+2*n*(8*r+n);e=3*n*(8*r+n)
            coeffs+=check(inverse(q,M*r,e,n*M,j),sign,('small j',j,L));total+=1
    # Every j>=61 and eta>=1.
    for L,sign in ((16,-1),(20,1)):
        j=61+X;e=1+Y;R=2*e*j-n;M=192*n;q=9*R*R+32*L-20*n*R+128*n*e
        count=check(inverse(q,24*n*R,M*e,n*M,j),sign,('large j',L))
        assert count==1122
        coeffs+=count;total+=1
    assert total==62
    print(f'PASS: {total} exact endpoint sign families; {coeffs} nonzero integer coefficients')

if __name__=='__main__':main()
