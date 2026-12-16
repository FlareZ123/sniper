"""Independent Agent74 diagnostic for Song 10.5, standard library only."""
from collections import Counter
from itertools import product
from math import comb

K,N,D=4,7,5
cases=0
for d in range(1,D+1):
    C=[[0]*(K+1) for _ in range(N+1)]
    C[0][0]=1
    for n in range(1,N+1):
        for k in range(1,K+1):
            C[n][k]=sum(comb(n-r+min(r,d-1),min(r,d-1))*C[n-r][k-1]
                        for r in range(1,n+1))
    for m in range(d+1):
        for k in range(1,K+1):
            for n in range(N+1):
                ans=0
                for w in product(range(1,k+1),repeat=n):
                    left=Counter(); right=Counter(w); ok=True
                    for x in w:
                        right[x]-=1
                        if any(left[y]>=m and right[y]>=d-m for y in range(1,x)):
                            ok=False; break
                        left[x]+=1
                    ans+=ok
                assert ans==sum(comb(k,j)*C[n][j] for j in range(k+1)), (d,m,k,n,ans)
                cases+=1
    # Verify the formal differential equation in maximum-refined coefficients.
    for n in range(N):
        for k in range(K+1):
            lhs=C[n+1][k]
            if k:
                lhs-=sum(comb(n,j)*C[n-j+1][k-1] for j in range(1,min(n,d-1)+1))
            rhs=C[n][k]+(C[n][k-1] if k else 0)-int(n==0 and k==0)
            assert lhs==rhs,(d,n,k)
print('PASS',cases,'independent ordinary-word coefficient checks; ODE verified in all tested packed strata')
