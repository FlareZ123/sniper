"""Split-free exact geometric cubic test for a squarefree leading binary form.
Root jets in an etale quotient algebra and additive exterior compounds.
The full algorithm is complete over the algebraic closure of F_p whenever
infinity is squarefree; the second-root-jet shortcut is sufficient only.
"""
from itertools import combinations
from math import comb
from separated_critical66 import trim, add, scale, mul, derivative, pgcd
from cubic_lift66 import mod, sub, divmodp, inverse, no_cubic, product_components, prodlinear


def rank(A,p):
    A=[list(a) for a in A];d=len(A[0]) if A else 0;r=0
    for j in range(d):
        i=next((i for i in range(r,len(A)) if A[i][j]%p),None)
        if i is None:continue
        A[i],A[r]=A[r],A[i];v=pow(A[r][j]%p,-1,p)
        A[r]=[x*v%p for x in A[r]]
        for i in range(r+1,len(A)):
            v=A[i][j]%p
            if v:A[i]=[(x-v*y)%p for x,y in zip(A[i],A[r])]
        r+=1
        if r==len(A) or r==d:break
    return r


def mm(A,B,p):
    return [[sum(a*b for a,b in zip(row,col))%p for col in zip(*B)]for row in A]


def ms(A,B,p):return [[(a+b)%p for a,b in zip(x,y)]for x,y in zip(A,B)]
def mc(A,c,p):return [[a*c%p for a in x]for x in A]


class Etale:
    def __init__(self,f,p):
        self.f=mod(f,p);self.p=p;self.n=len(f)-1
        assert self.n>=5 and len(self.f)==self.n+1
    def red(self,a):return divmodp(a,self.f,self.p)[1]
    def add(self,a,b):return mod(add(a,b),self.p)
    def mul(self,a,b):return self.red(mul(a,b,self.p))
    def scale(self,a,c):return mod(scale(a,c),self.p)
    def matrix(self,a):
        n=self.n;cols=[]
        for _ in range(n):cols.append(a+[0]*(n-len(a)));a=self.red([0]+a)
        return [list(row) for row in zip(*cols)]


def compound3(M,p):
    n=len(M);I=list(combinations(range(n),3));pos={t:i for i,t in enumerate(I)}
    A=[[0]*len(I) for _ in I]
    for j,t in enumerate(I):
        for k,b in enumerate(t):
            for a in range(n):
                c=M[a][b]%p
                if not c:continue
                u=list(t);u[k]=a
                if len(set(u))<3:continue
                sign=(-1)**sum(u[i]>u[j] for i in range(3) for j in range(i+1,3))
                i=pos[tuple(sorted(u))];A[i][j]=(A[i][j]+sign*c)%p
    return A


def setup(H,p):
    n=len(H)-1
    if n<5 or p<=n:return None
    f=mod(H[n],p)
    if len(f)!=n+1 or len(pgcd(f,derivative(f,p),p))!=1:return None
    E=Etale(f,p);inv=inverse(derivative(f,p),f,p)
    return E,inv


def second_trace(H,p):
    """True => no cubic; None => bad infinity; False => inconclusive."""
    s=setup(H,p)
    if s is None:return None
    E,inv=s;n=E.n;f=E.f
    r1=E.scale(E.mul(H[n-1],inv),-1)
    r2=E.scale(E.mul(E.add(E.add(H[n-2],E.mul(derivative(H[n-1],p),r1)),
                           E.scale(E.mul(derivative(derivative(f,p),p),E.mul(r1,r1)),pow(2,-1,p))),inv),-1)
    A=compound3(E.matrix(r2),p)
    return rank(A,p)==comb(n,3)


def series_mul(A,B,E,K):
    C=[[] for _ in range(K+1)]
    for i,a in enumerate(A[:K+1]):
        if a:
            for j,b in enumerate(B[:K+1-i]):
                if b:C[i+j]=E.add(C[i+j],E.mul(a,b))
    return C


def root_jets(H,E,inv,K):
    n=E.n;r=[[0,1]]
    for k in range(1,K+1):
        # Horner in X; coefficient of epsilon^j is H[n-j](X).
        a=[[] for _ in range(k+1)]
        for i in range(n,-1,-1):
            a=series_mul(a,r,E,k)
            for j in range(min(k,n)+1):
                f=H[n-j]
                if i<len(f) and f[i]:a[j]=E.add(a[j],[f[i]])
        assert all(not x for x in a[:k])
        r.append(E.scale(E.mul(a[k],inv),-1))
    return r


def matseries_mul(A,B,p,K):
    d=len(A[0]);C=[[[0]*d for _ in range(d)] for _ in range(K+1)]
    for i,a in enumerate(A[:K+1]):
        for j,b in enumerate(B[:K+1-i]):C[i+j]=ms(C[i+j],mm(a,b,p),p)
    return C


def geometric_no_cubic(H,p):
    """Complete for the given squarefree section over algebraic closure F_p."""
    s=setup(H,p)
    if s is None:return None
    E,inv=s;n=E.n;d=comb(n,3);r=root_jets(H,E,inv,n)
    T=[compound3(E.matrix(a),p) for a in r]
    C=[]
    for j in range(2,n+1):C.extend(T[j])
    if rank(C,p)==d:return True
    r2=series_mul(r,r,E,n);T2=[compound3(E.matrix(a),p) for a in r2]
    TT=matseries_mul(T,T,p,n)
    for j in range(3,n+1):C.extend(ms(TT[j],mc(T2[j],-1,p),p)) # 2e2
    if rank(C,p)==d:return True
    r3=series_mul(r2,r,E,n);T3=[compound3(E.matrix(a),p) for a in r3]
    TTT=matseries_mul(TT,T,p,n);T_T2=matseries_mul(T,T2,p,n)
    for j in range(4,n+1):C.extend(ms(ms(TTT[j],mc(T_T2[j],-3,p),p),mc(T3[j],2,p),p)) # 6e3
    return rank(C,p)==d


def self_test():
    from random import Random
    rng=Random(6613);checks=0
    for n in (5,6,7,8):
        p=11;roots=list(range(n));A=prodlinear(roots[:3],p);B=prodlinear(roots[3:],p)
        for _ in range(8):
            a=[mod([rng.randrange(p) for _ in range(i+1)],p) for i in range(3)]+[A]
            b=[mod([rng.randrange(p) for _ in range(i+1)],p) for i in range(n-3)]+[B]
            H=product_components(a,b,p)
            assert second_trace(H,p) is False
            assert geometric_no_cubic(H,p) is False
            H[0]=mod(add(H[0],[1]),p)
            assert geometric_no_cubic(H,p)==no_cubic(H,p)
            checks+=2
        for _ in range(10):
            H=[mod([rng.randrange(p) for _ in range(i+1)],p) for i in range(n)]+[prodlinear(roots,p)]
            assert geometric_no_cubic(H,p)==no_cubic(H,p)
            if second_trace(H,p):assert no_cubic(H,p)
            checks+=1
        H=[[1]]+[[] for _ in range(n-1)]+[prodlinear(roots,p)]
        assert second_trace(H,p) is False and geometric_no_cubic(H,p) is True
    print('split-free cubic trace controls passed:',checks)
if __name__=='__main__':self_test()
