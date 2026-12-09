from sympy.polys.rings import ring
from sympy import ZZ
from math import comb
from itertools import combinations
from fractions import Fraction
import sys

def run(q,mix):
    R,*vs=ring('x,z,u' if mix else 'x,z',ZZ)
    x,z=vs[:2];u=vs[2] if mix else R.zero
    N=10 if mix else 12
    p,d=q.numerator,q.denominator;M=d**N
    g=[0]+[(M*(i+1)+u*(M*(i+1)-p**i*d**(N-i))) if mix else M*(i+1)-p**i*d**(N-i) for i in range(1,N+1)]
    F=[R.one];row=[R.one]+[R.zero]*N
    for t in range(1,N+1):
        nxt=[R.zero]*(N+1)
        for i in range(t):
            b=row[i]
            if not b:continue
            for h in range(i+1):
                v=b*comb(i,h)*z**(i-h)
                for j in range(h,-1,-1):
                    nxt[j+1]+=v
                    if j:v*=g[j]
        row=nxt;F.append(sum((v*x**i for i,v in enumerate(row)),R.zero))
    D={(0,s):R.one for s in range(len(F)+2)}
    for s,f in enumerate(F):D[1,s]=f
    for r in range(2,(5 if mix else 6)+1):
        for s in range(len(F)-2*(r-1)):
            a=D[r-1,s]*D[r-1,s+2]-D[r-1,s+1]**2
            d,rem=divmod(a,D[r-2,s+2]);assert not rem
            D[r,s]=d
            if s<=(3 if mix else 4):assert all(c>=0 for c in d.values()),(q,mix,r,s)
    def det(A):
        A=[list(v) for v in A];n=len(A);prev=R.one
        for k in range(n-1):
            p=A[k][k];assert p
            for i in range(k+1,n):
                for j in range(k+1,n):
                    A[i][j],rem=divmod(p*A[i][j]-A[i][k]*A[k][j],prev);assert not rem
            prev=p
        return A[-1][-1]
    cnt=0
    for r in range(2,5):
        for J in combinations(range((7 if mix else 9)-r+2),r):
            d=det([[F[i+j] for j in J] for i in range(r)]);cnt+=1
            assert all(c>=0 for c in d.values()),(q,mix,r,J)
    print(q,'mixture' if mix else 'pure','PASS solids and',cnt,'gapped minors',flush=True)
if __name__=='__main__':
    for q in map(Fraction,sys.argv[1:] or ['1/4','1/2','3/4','9/10']):
        for mix in (False,True):run(q,mix)
