from math import comb
from functools import lru_cache
from collections import defaultdict
@lru_cache(None)
def L(m,j,N):
    if m<0 or j<0:return 0
    return sum(comb(r,m-r)*comb(N-r,j) for r in range((m+1)//2,min(m,N-j)+1))
def word_counts(n):
    if n==0:return [1]
    dp={('',0):1}
    for i in range(n):
        nd=defaultdict(int)
        for (s,k),a in dp.items():
            for b in ('1' if i==n-1 else '01'):
                inc=int(s.endswith('1') and b=='0')+int(s=='01' and b=='1')
                nd[((s+b)[-2:],k+inc)]+=a
        dp=nd
    p=[0]*(n+1)
    for (s,k),a in dp.items():p[k]+=a
    return p
for n in range(1,151):
    assert word_counts(n)==[L(k+2,k,n) for k in range(n+1)],n
print('independent word DP: n=1..150')
seams=0;charges=0;diag=0
for h in range(1,31):
    q=h//2
    for N in range(h+1,121):
        for k in range(1,N-(h+2)//2):
            D=L(h,k,N)**2-L(h-1,k-1,N)*L(h+1,k+1,N)
            X,U,V=[[L(m,j,N-1) for j in (k-2,k-1,k,k+1)] for m in (h-2,h-1,h)]
            A=U[2]*(V[2]+V[1])-(U[1]+U[0])*V[3]
            C=X[2]*U[2]-X[1]*U[3]
            if h>=2:
                assert D==A+C+L(h-2,k,N-1)**2-L(h-3,k-1,N-1)*L(h-1,k+1,N-1)
            else:
                assert D==A-comb(N,k-1)*comb(N-1,k+1)
            assert A>=0 and C>=0;seams+=1
            if h%2:
                S=N-q;d=S-k
                if d>=2:
                    Z=comb(S-1,k)**2
                    assert A*(k+1)*d>=(q+1)*S*Z,(h,k,N)
                    assert C*(k+1)*d>=q*S*Z,(h,k,N)
                    charges+=1
            if h%2==0 or k<=(q+1)**2:
                assert D>0,(h,k,N,D)
                diag+=1
print('seams',seams,'strengthened charges',charges,'strict diagonal deficits',diag)
from fractions import Fraction as Q
from math import factorial,prod
c=Q(81,20);d=4
F=lambda m:sum(Q(prod(range(m-j+1,m+1)),factorial(2*j+1))/c**j for j in range(m+1))
G=lambda m:sum(Q(prod(range(m-j+1,m+1)),factorial(2*j))/c**j for j in range(m+1))
x=c*Q(d-1,d*(d+1))*G(d+1)*G(d-2)-F(d-1)**2
assert x==Q(94822803354539,149461710705745200)>0
print('quadratic obstruction exact:',x)
