"""Exact Newton certificate for Sun's double-sum boundary coefficients.
Python 3 standard library; optional SymPy for the Hankel obstruction.
"""
from math import comb, prod, factorial
import sys

def convolution_at(a,b,s):
    return sum(a[k]*b[s-k] for k in range(max(0,s-len(b)+1),min(s,len(a)-1)+1))

def rows(m,M,L,reverse):
    out=[]
    for n in range(L+1):
        b=[comb(n,k)**m for k in range(min(n,M)+1)]
        row=[]
        for s in range(min(M,2*n)+1):
            lo=max(0,s-n); hi=min(n,s)
            t=comb(2*n-s,n-lo) if reverse else comb(s,lo)
            total=0
            for k in range(lo,hi+1):
                total+=b[k]*b[s-k]*t
                if k<hi:
                    t=t*(n-k)//(n-s+k+1) if reverse else t*(s-k)//(k+1)
            row.append(total)
        out.append(row)
    return out

def nonnegative_differences(v,label):
    j=0
    while v:
        assert v[0]>=0,(label,j,v[0])
        v=[b-a for a,b in zip(v,v[1:])]
        j+=1

def certify(m,M,reverse=False):
    L=(m+2)*M+20 if reverse else m*M+4
    a=rows(m,M,L,reverse)
    c=[comb(2*n,n) for n in range(L+1)] if reverse else None
    for s in range(0 if reverse else 1,M+1):
        start=max(1 if m==2 else 3,(s+1)//2+1) if reverse else (1 if m==2 else 3)
        deg=m*s+s+4+s//2+2 if reverse else m*s
        vals=[]
        fac=factorial(s)**m if reverse else 1
        for n in range(start,start+deg+1):
            v=convolution_at(a[n-1],a[n+1],s)-convolution_at(a[n],a[n],s)
            if reverse:
                D=prod(range(2*n-s-1,2*n+3))*prod(range(2*n-s//2+1,2*n+1))*(n+1)*(2*n-1)
                v,rem=divmod(D*fac*v,c[n]**2)
                assert rem==0,(m,n,s)
            vals.append(v)
        nonnegative_differences(vals,(m,s,reverse))
        if s%10==0:print("verified",m,"reverse" if reverse else "direct",s,flush=True)
    print("ALL PASS",m,M,reverse,flush=True)

def obstruction():
    from sympy.polys.rings import ring
    from sympy import ZZ
    R,q=ring("q",ZZ)
    def det(A):
        A=[r[:] for r in A];p=R.one
        for k in range(len(A)-1):
            assert A[k][k]
            for i in range(k+1,len(A)):
                for j in range(k+1,len(A)):
                    A[i][j]=(A[i][j]*A[k][k]-A[i][k]*A[k][j]).exquo(p)
            p=A[k][k]
        return A[-1][-1]
    for m,r,degree,want in [(2,5,11,-652960000),(3,3,2,-144)]:
        a=[sum(v*q**k for k,v in enumerate(row)) for row in rows(m,4*r,2*r-2,False)]
        assert det([[a[i+j] for j in range(r)]for i in range(r)]).get((degree,),0)==want
    a=rows(3,8,3,False)
    assert convolution_at(a[1],a[3],4)-convolution_at(a[2],a[2],4)==-2082

if __name__=="__main__":
    D=int(sys.argv[1]) if len(sys.argv)>1 else 200
    R=int(sys.argv[2]) if len(sys.argv)>2 else 140
    for m in (2,3):
        certify(m,D)
        certify(m,R,True)
    if "--hankel" in sys.argv:obstruction()
