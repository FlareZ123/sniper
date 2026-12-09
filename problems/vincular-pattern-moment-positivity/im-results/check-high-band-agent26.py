"""Exact Class 1 shifted Hankel high-band tests (standard library)."""
from itertools import combinations, permutations
from math import factorial, comb
from random import Random

def M(n): return max(0,(n-1)*(n-2)//2) if n else 0

def normalized(maxn,J,w):
    mask=(1<<(w*(J+1)))-1
    A=[1,1]; u=[1]
    for n in range(1,maxn):
        suffix=sum((a<<(w*d)) for d,a in enumerate(u))&mask
        prefix=0; v=[]
        for e in range(n+1):
            v.append((suffix+(prefix<<(w*(n-1))))&mask)
            if e<n:
                prefix+=u[e];suffix=(suffix-(u[e]<<(w*e)))&mask
        u=v;A.append(sum(v)&mask)
    return A,mask

def signed_digits(x,J,w):
    B=1<<w;mask=B-1
    for _ in range(J+1):
        d=x&mask
        if d>=B//2:d-=B
        yield d
        x=(x-d)>>w

def minor_top(r,c,J,A,w,mask):
    m=len(r);D=sum(M(a+b) for a,b in zip(r,c));z=0
    for p in permutations(range(m)):
        d=D-sum(M(r[i]+c[p[i]]) for i in range(m))
        if d>J:continue
        assert d>=0
        f=1
        for i in range(m):f=f*A[r[i]+c[p[i]]]&mask
        z+=(-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))*(f<<(w*d))
    a=list(signed_digits(z,J,w))
    assert a[0]>0
    for j in range(J+1):
        if j>D:break
        assert sum(a[d]*comb(D-d,j-d) for d in range(j+1))>0,(r,c,j,a)
    return J+1

def main():
    maxn=70;J=48;w=factorial(maxn).bit_length()+8
    A,_=normalized(maxn,J,w);base=(1<<w)-1;stabilized=0
    for n in range(3,maxn):
        for d in range(min(J,n-3)+1):
            assert (A[n]>>(w*d))&base==(A[n+1]>>(w*d))&base
            stabilized+=1
    maxn=70;mmax=5;w=(factorial(maxn)**mmax*factorial(mmax)).bit_length()+4
    J=32;A,mask=normalized(maxn,J,w)
    small=high=shifted=stable=0
    for m in range(1,5):
        for r in combinations(range(7),m):
            for c in combinations(range(7),m):
                D=sum(M(a+b) for a,b in zip(r,c));j=D//(64*m)
                high+=minor_top(r,c,j,A,w,mask);small+=1
    rng=Random(26)
    for _ in range(300):
        m=rng.randrange(2,6);r=sorted(rng.sample(range(21),m));c=sorted(rng.sample(range(21),m));D=sum(M(a+b) for a,b in zip(r,c));j=D//(64*m)
        high+=minor_top(r,c,j,A,w,mask);small+=1
    for m in range(2,5):
        B=m*(m-1)//2;N=B+3*m+7
        for a,b in [(1,1),(1,2),(2,2),(2,3)]:
            r=[i*a for i in range(m)];c=[N+i*b for i in range(m)];D=sum(M(x+y) for x,y in zip(r,c));j=D//8
            W=(factorial(r[-1]+c[-1])**m*factorial(m)).bit_length()+4
            V,mask=normalized(r[-1]+c[-1],j,W)
            shifted+=minor_top(r,c,j,V,W,mask)
    J=25;A,mask=normalized(70,J,w)
    for m in range(2,6):
        for n in [5,10,20,28]:
            r=list(range(m));c=[n+2*i for i in range(m)];j=n-3
            stable+=minor_top(r,c,j,A,w,mask)
    def gaplabels(w):
        n=len(w);return [0]+[sum(w[j]<w[i] for j in range(i)) if i==n-1 or w[i]>w[i+1] else 0 for i in range(n)]
    a=gaplabels(list(range(1,7))+list(range(16,6,-1)));b=gaplabels(list(range(1,17)))
    X=lambda d,k:sum(comb(i,k) for i in d)
    Z=lambda d,k:sum(comb(i+j,k)-comb(2*j,k)+comb(j,k) for i,j in enumerate(d))
    p=sum((X(a,i)-X(b,i))*(X(a,5-i)-X(b,5-i)) for i in range(6))+Z(a,5)+Z(b,5)
    assert p==-2506
    from fractions import Fraction
    num=[sum(v*comb(j,k) for j,v in enumerate([2,2,0,2,-1,1])) for k in range(6)]
    coeff=[]
    for k in range(6):coeff.append((Fraction(num[k])-sum(coeff[k-i] for i in (1,2) if i<=k))/2)
    assert coeff==[3,3,2,Fraction(3,2),Fraction(1,4),Fraction(-3,8)]
    print(stabilized,'exact stabilization checks;',small,'arbitrary minors;',high,'universal high-band coefficients;',shifted,'fixed-fraction shifted coefficients;',stable,'exact stable-band coefficients; two structural obstructions verified')
if __name__=='__main__':main()
