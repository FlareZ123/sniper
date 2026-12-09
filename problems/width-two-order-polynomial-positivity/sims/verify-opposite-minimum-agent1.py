#!/usr/bin/env python3
"""Independent exact count and witness verification for opposite-generator census."""
from fractions import Fraction as F
from math import comb, prod, lcm
from pathlib import Path
import sys

def rising(x,n): return prod(range(x,x+n))
def dirichlet(p,q,B,A,C,k):
    L=B+p+q+2; M=A+C+k; T=0
    for i in range(k+1):
      for r in range(C+1):
       for s in range(A+1):
        f=comb(i+C-1,C-1)*comb(k-i+A-1,A-1)*(-1)**(r+s)*comb(C,r)*comb(A,s)*comb(k+r+s,i+r)
        T+=f*rising(q+1,i+r)*rising(p+1,k-i+s)*rising(L+k+r+s,A+C-r-s)
    return F(T,(L-1)*rising(L,M))

def ideal_log(p,q,B,A,C,k):
    m=p+B+q+1; n=A+C+k; a=p+1;c=a+B;d=A+k+1; N=m+n
    # Prefix (i,j) is an ideal iff it includes B_A before A_a and A_c before B_d.
    valid=[[not(i>=a and j<A) and not(j>=d and i<c) for j in range(n+1)] for i in range(m+1)]
    z=[[0]*(n+1) for _ in range(m+1)];z[0][0]=1; ans=F(0)
    for t in range(1,N+1):
        pref=[[0]*(n+2) for _ in range(m+2)]
        nz=[[0]*(n+1) for _ in range(m+1)]
        for i in range(m+1):
            for j in range(n+1):
                pref[i+1][j+1]=pref[i][j+1]+pref[i+1][j]-pref[i][j]+z[i][j]
                if valid[i][j]:nz[i][j]=pref[i+1][j+1]-z[i][j]
        ans+=F((-1)**(t-1)*nz[m][n],t);z=nz
    return ans

def count(N):
    # Burnside on positive compositions; omit A=C=1.
    T=comb(N-2,5)-comb(N-4,3)
    fix=0
    for a in range(2,N):
        for p in range(1,N):
            fix+=max(0,N-2-2*a-2*p) # b+k = N-1-2a-2p; positive pairs
    assert (T+fix)%2==0
    return (T+fix)//2

path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('opposite-minimum-agent1.out')
observed={};witnesses=[]
for line in path.read_text().splitlines():
    neg=line.startswith('NEG ')
    fields=dict(x.split('=') for x in line.split() if '=' in x)
    if not fields:continue
    N=int(fields['N'])
    if neg:
        x=tuple(int(fields[k]) for k in ('p','q','B','A','C','k'))
        p,q,B,A,C,k=x
        assert N==p+q+B+A+C+k+1==81
        assert A<C or A==C and p<=q
        assert int(fields['denominator'])==lcm(*(comb(N-1,s) for s in range(N//2+1)))
        val=F(int(fields['score']),N*int(fields['denominator']))
        assert val==dirichlet(*x)==ideal_log(*x)<0
        witnesses.append((x,val))
    else:
        assert N not in observed
        observed[N]=(int(fields['count']),int(fields['negative']))
assert set(observed)==set(range(43,82))
assert all(c==count(N) and neg==(8 if N==81 else 0) for N,(c,neg) in observed.items())
assert len(witnesses)==len(set(x for x,_ in witnesses))==8
print('Total tested:',sum(c for c,n in observed.values()))
print('All 39 exact composition counts agree; eight witnesses independently agree by Dirichlet and ideal-lattice logarithm.')
for x,val in sorted(witnesses):print(x,val)
