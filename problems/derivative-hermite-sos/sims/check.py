from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial
from random import Random

def elementary(xs,r):
    e=[1]+[0]*r
    for x in xs:
        for j in range(r,0,-1):e[j]+=x*e[j-1]
    return e
def coeff(xs,r):
    m=len(xs);e=elementary(xs,r)
    return [(-1)**i*comb(m-i,r-i)*e[i] for i in range(r+1)]
def powers(a,k):
    r=len(a)-1;p=[F(r)]
    for i in range(1,k+1):
        if i<=r:p.append(-sum(a[j]*p[i-j] for j in range(1,i))-i*a[i])
        else:p.append(-sum(a[j]*p[i-j] for j in range(1,r+1)))
    return p
def verify(xs,r):
    n=len(xs);a=[F(v,comb(n,r)) for v in coeff(xs,r)]
    p=powers(a,2*r-2);H=[[p[i+j] for j in range(r)]for i in range(r)]
    L=[[a[i-j] if i>=j else 0 for j in range(r)] for i in range(r)]
    C=[[F(0) for _ in range(r)] for _ in range(r)]
    for m in range(r-1,n):
        w=F(factorial(n-m)*factorial(m+1-r),factorial(n-r)*comb(n,r)**2)
        for S in combinations(xs,m):
            v=coeff(S,r-1)
            for i in range(r):
                for j in range(r):C[i][j]+=w*v[i]*v[j]
    for i in range(r):
        for j in range(r):assert C[i][j]==sum(L[i][k]*H[k][l]*L[j][l] for k in range(i+1) for l in range(j+1)),(xs,r,i,j)
    G=[[F(0) for _ in range(r)] for _ in range(r)]
    for m in range(r-1,n):
        w=F(factorial(n-m)*factorial(m+1-r),factorial(n-r)*comb(n,r)**2)
        for S in combinations(xs,m):
            v=coeff(S,r-1);b=[]
            for i in range(r):b.append(v[i]-sum(a[i-j]*b[j] for j in range(i)))
            for i in range(r):
                for j in range(r):G[i][j]+=w*b[i]*b[j]
    assert G==H
    return r*r
def main():
    rng=Random(16120604);count=entries=0
    for n in range(1,11):
        for _ in range(6):
            xs=[rng.randrange(-5,6) for _ in range(n)]
            if _==0:xs=[0]*n
            if _==1:xs=list(range(n))
            for r in range(1,n+1):entries+=verify(xs,r);count+=1
    print('Exact identities:',count,'matrix entries:',entries,'each checked twice')
if __name__=='__main__':main()
