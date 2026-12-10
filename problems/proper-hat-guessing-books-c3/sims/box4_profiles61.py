from math import isqrt
from functools import lru_cache
N=308
INF=10000
f2=[0]+[isqrt(4*n)+(isqrt(4*n)**2!=4*n) for n in range(1,N+1)]
# Ordinary lower bound, allowing all slices of positive size.
D=[[0]+[INF]*N for _ in range(N+1)]
for m in range(1,N+1):
    D[m]=D[m-1][:]
    for n in range(m,N+1): D[m][n]=min(D[m][n],f2[m]+D[m][n-m])
f3=[0]+[min(m+f2[m]+D[m][n-m] for m in range(1,n+1)) for n in range(1,N+1)]
assert all(f3[n]>=n for n in range(1,33))
assert f3[33]==32
@lru_cache(None)
def costs(k,n,m):
    if k==0:return 0 if n==0 else INF
    if n<33*k or n>m*k:return INF
    return min((f3[x]+costs(k-1,n-x,x) for x in range(max(33,(n+k-1)//k),min(m,n-33*(k-1))+1)),default=INF)
min_e={}
for a in range(5,N//33+1):
    cells=[]
    for n in range(33*a,N+1):
        low=min((m+f3[m]+costs(a-1,n-m,m) for m in range(max(33,(n+a-1)//a),n-33*(a-1)+1)),default=INF)
        if low<n:cells.append(n)
    min_e[a]=min(cells,default=None)
assert min_e=={5:289,6:None,7:None,8:None,9:None}
print(min_e)
