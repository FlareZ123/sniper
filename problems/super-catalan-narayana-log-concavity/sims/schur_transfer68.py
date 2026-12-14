"""Independent exact diagnostic for shifted-alphabet Schur transfer."""
from collections import Counter
from itertools import combinations

def poly(cols, n, shift=0):
    """Monomial count from literal column-strict, row-weak SSYT."""
    out=Counter(); counts=[0]*(n+shift)
    choices=[list(combinations(range(shift,n+shift),h)) for h in cols]
    def go(j,prev):
        if j==len(choices):out[tuple(counts)]+=1;return
        for col in choices[j]:
            if any(x>y for x,y in zip(prev,col)):continue
            for i in col:counts[i]+=1
            go(j+1,col)
            for i in col:counts[i]-=1
    go(0,());return out

def product(A,B,N):
    C=Counter()
    for a,x in A.items():
        for b,y in B.items():
            c=tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(N));C[c]+=x*y
    return C

def partitions(n,t,lim=None):
    if t==0:yield ();return
    for h in range((n if lim is None else min(n,lim))+1):
        for z in partitions(n,t-1,h):yield (h,)+z

def run(nmax=5,tmax=3):
    checks=0; monomials=0
    for n in range(2,nmax+1):
      for t in range(1,tmax+1):
       for nu in partitions(n-2,t):
        for k in range(1,n-nu[0]):
         for l in range(k,n-nu[0]):
          d=l-k+1
          A=poly(tuple(x+k for x in nu),n,d);B=poly(tuple(x+l for x in nu),n,0)
          C=poly(tuple(x+k-1 for x in nu),n,d);D=poly(tuple(x+l+1 for x in nu),n,0)
          P=product(A,B,n+d);Q=product(C,D,n+d)
          assert all(P[c]>=v for c,v in Q.items()),(n,t,nu,k,l)
          checks+=1;monomials+=len(Q)
    print('PASS',checks,'strong multivariate identities,',monomials,'source monomials')

if __name__=='__main__':
    import sys;run(*map(int,sys.argv[1:]))
