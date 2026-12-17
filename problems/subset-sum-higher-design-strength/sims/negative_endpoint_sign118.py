"""Exact unbounded polynomial brackets for the negative endpoint, Q>r^2."""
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
    def diff_y(a):return P(((i,j-1),j*v) for (i,j),v in a.items() if j)

def inverse(q,r,e,n,j):
    U=(2*q-r)*(4*q-r);F=r*r+n*q
    A=2*U+(8*q-6*r-n)*e;B=2*F;C=e*(e+2*q);T=F
    L=B*B*(C*j-T);N=C*A*A*j*j-B*B*T;H=A*A*T-B*B*C
    S=A*q+B*e;Z=2*A*A*j*(C*j-T)-N;W=N-2*L;V=4*B*L*L-A*N*(N+2*L)
    # Negative k=-(3Q-r): the final term has PLUS sign.
    return q*H*V+S*((H+2*C*B*B)*W*W-4*H*(N-L)*L)+2*C*A*(3*q-r)*B*B*W*Z

def check(p,sign,label):
    assert sign*p.get((0,0),0)>0,label
    assert all(sign*v>0 for v in p.values()),label

def main():
    X=P({(1,0):1});Y=P({(0,1):1});count=0
    for s in range(1,402):
        for e in range(1,s+1):
            if s%e:continue
            j=s//e;n=2*s-1;r=2200+X
            d0=s*(r-e-1);lower=s*(r-e-8)
            check(inverse(r*r+lower+Y,r,e,n,j).diff_y(),1,(e,j,'derivative'))
            check(inverse(r*r+d0,r,e,n,j),-1,(e,j,'lower'))
            check(inverse(r*r+d0+200,r,e,n,j),1,(e,j,'upper'))
            r=max(2200,4*s*s)+X
            check(inverse(r*r+s*(r-e-1)+1,r,e,n,j),1,(e,j,'large r'))
            count+=1
    assert count==2470
    print('PASS: 2470 parameter pairs, 9880 exact sign certificates')

if __name__=='__main__':main()
