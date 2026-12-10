"""Independent coefficient subtraction and exact Laguerre evaluation."""
from math import comb
from hashlib import sha256

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def hcoef(a,b,c,j):
    N=a+b+c+1
    def bad(s):
        return sum(C(s+1,i)*C(N-s-1,2*j-i)
                   for i in range(j+1,min(s+1,2*j)+1))
    return C(N,2*j)-sum(bad(s) for s in (a,b,c))

if __name__=="__main__":
    a,b,c=3,561,600
    d=a+b
    p,q=-481,d*d
    hs=[hcoef(a,b,c,j) for j in range(d+1)]
    assert hcoef(a,b,c,d+1)==0 and hs[-1]==C(c+1,d)
    assert min(hs)>=0
    A,B,D=hs[0],0,0
    scale=1
    for coef in hs[1:]:
        scale*=q
        A,B,D=p*A+coef*scale,p*B+A,p*D+2*B
    L=B*B-A*D
    assert A>0 and B>0 and D>0 and L<0
    print("independent h0/h1/hd",hs[0],hs[1],hs[-1])
    print("bit lengths",*[abs(x).bit_length() for x in (A,B,D,L)])
    print("sha256 coefficients",sha256(",".join(map(str,hs)).encode()).hexdigest())
