"""Integer regression for shifted-hypergeometric order and singleton lift."""
from math import comb, factorial
from itertools import product
from collections import Counter
from fractions import Fraction

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def weights(n,b,m):
    return ([ (C(n,i)*C(n,b-i))**m for i in range(b+1)],
            [ (C(n-1,i)*C(n+1,b-i))**m for i in range(b+1)])

def le_st(A,B):
    sa,sb=sum(A.values()),sum(B.values())
    assert sa and sb
    ca=cb=0
    for z in sorted(set(A)|set(B)):
        ca+=A[z]; cb+=B[z]
        assert ca*sb >= cb*sa, (A,B,z)

def distribution(w,b,transform):
    A=Counter()
    for i,x in enumerate(w):
        A[transform(b-2*i)]+=x
    return A

def joint(n,a,m,shift):
    ws=[weights(n,b,m)[shift] for b in a]
    S=sum(a)
    out={}
    for i in product(*(range(b+1) for b in a)):
        I=sum(i); den=1
        for b,j in zip(a,i):
            den*=factorial(j)*factorial(b-j)
        k=factorial(I)*factorial(S-I)//den
        for w,j in zip(ws,i): k*=w[j]
        if k:out[i]=k
    return out

def rising(x,p):
    ans=1
    for j in range(p):ans*=x+j
    return ans

def lift_mass(D,a,n,m,p,shift):
    S=sum(a); ans=0
    u=(n-shift)**m;v=(n+shift)**m
    for i,w in D.items():
        I=sum(i)
        ans+=w*sum(comb(p,l)*rising(I+1,l)*rising(S-I+1,p-l)*u**l*v**(p-l) for l in range(p+1))
    return ans

def main():
    c1=c2=c3=0
    for m in (1,2,3,4,8):
        for n in range(1,41):
            for b in range(2*n+1):
                W,X=weights(n,b,m)
                ZW=distribution(W,b,lambda z:z)
                ZX=distribution(X,b,lambda z:z)
                le_st(ZW,ZX)
                le_st(ZX,distribution(W,b,lambda z:z+2))
                le_st(distribution(W,b,abs),distribution(X,b,abs))
                Y=distribution(W,b,lambda z:abs(z-1))
                Y+=distribution(W,b,lambda z:abs(z+1))
                le_st(distribution(X,b,lambda z:abs(z-1)),Y)
                c1+=1
    for m in (1,2,3,4):
        for n in range(1,7):
            for a in product(range(2*n+1),repeat=2):
                W=joint(n,a,m,0);X=joint(n,a,m,1)
                for f in (lambda i:i[0],lambda i:i[1],sum,min,max):
                    A=Counter();B=Counter()
                    for i,w in X.items():A[f(i)]+=w
                    for i,w in W.items():B[f(i)]+=w
                    le_st(A,B)
                c2+=1
                if sum(X.values())>=sum(W.values()):
                    for p in (1,2,3):
                        lhs=lift_mass(X,a,n,m,p,1)
                        rhs=lift_mass(W,a,n,m,p,0)
                        assert lhs>=rhs and (m==1 or lhs>rhs)
                        c3+=1
    print("PASS",c1,"one-colour cases;",c2,"joint cases;",c3,"singleton lifts")
if __name__=="__main__":main()
