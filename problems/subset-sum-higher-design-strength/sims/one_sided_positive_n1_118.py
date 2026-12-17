"""Exact unbounded signs for Q1=Q, n=1, k>0, Q>r^2, r>=100000."""
from collections import defaultdict

class P(dict):
    def __init__(self,a=0):
        if isinstance(a,int):a={(0,0):a}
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
        for (i,j),v in a.items():
            for (k,l),w in b.items():d[i+k,j+l]+=v*w
        return P(d)
    __rmul__=__mul__

def inverse(q,r,e,n,j):
    U=(2*q-r)*(4*q-r);F=r*r+n*q
    A=2*U+(8*q-6*r-n)*e;B=2*F;C=e*(e+2*q);T=F
    L=B*B*(C*j-T);N=C*A*A*j*j-B*B*T;H=A*A*T-B*B*C
    S=A*q+B*e;Z=2*A*A*j*(C*j-T)-N;W=N-2*L;V=4*B*L*L-A*N*(N+2*L)
    return q*H*V+S*((H+2*C*B*B)*W*W-4*H*(N-L)*L)-2*C*A*(3*q-r)*B*B*W*Z

def check(p,sign,label):
    assert sign*p.get((0,0),0)>0,label
    assert all(sign*v>0 for v in p.values()),label

def main():
    X=P({(1,0):1});Y=P({(0,1):1});count=0
    for j,l in [(1,5),(1,6),(3,1)]:
        h=l*j-4;aa=l-2;M=abs(l*h);sgn=1 if h>0 else -1
        for b in range(-130,131):
            if l==6 and b%2:continue
            r=100000+X;e=(aa*r+b)*sgn*l
            q=(4*r+1)*(aa*r+b)*sgn-2*abs(h)*r*r
            sign=1 if b<=(-1 if l==5 else 0 if l==6 else 1) else -1
            check(inverse(q,M*r,e,M,j),sign,(j,l,b))
            count+=1
    for j in range(8,50):
        for b in range(-21,22):
            r=100000+X;M=j+4;e=3*r-b
            q=2*M*r*r-(4*r+1)*e
            sign=-1 if b<=-2 else 1
            check(inverse(q,M*r,e,M,j),sign,(j,b))
            count+=1
    for b in range(-21,22):
        j=50+X;e=1+Y;R=(j+4)*e+b
        q=2*R*R-12*R*e-9*e
        sign=-1 if b<=-2 else 1
        check(inverse(q,3*R,9*e,9,j),sign,('large j',b))
        count+=1
    assert count==2502
    print('PASS: 2502 exact unbounded polynomial sign families')

if __name__=='__main__':main()
