#!/usr/bin/env python3
"""Independent exact regression for the two-child concave plateau construction."""
from itertools import combinations

def nonsingular(A,p):
    n=len(A)
    A=[list(r) for r in A]
    for i in range(n):
        pivot=next((j for j in range(i,n) if A[j][i]%p),None)
        if pivot is None: return False
        A[i],A[pivot]=A[pivot],A[i]
        v=pow(A[i][i]%p,-1,p)
        for j in range(i+1,n):
            c=A[j][i]*v%p
            for k in range(i,n):
                A[j][k]=(A[j][k]-c*A[i][k])%p
    return True

checks=instances=0
for p in (5,7,11,13,17):
    for a in range(2,min(p-2,7)+1):
        for b in range(2,min(p-a,7)+1):
            n=a+b
            group=[0]*a+[1]*b
            z=list(range(n))
            marg=[(0,0)+tuple(-2*j-g for j in range(1,m-1)) for g,m in enumerate((a,b))]
            tail=sorted([(marg[g][j],g,j) for g,m in enumerate((a,b)) for j in range(2,m)],reverse=True)
            rows=[[1]*n,z,group,[z[i]*group[i] for i in range(n)]]
            for _,g,j in tail:
                rows.append([pow(z[i],j,p) if group[i]==g else 0 for i in range(n)])
            for k in range(n+1):
                sets=list(combinations(range(n),k))
                def score(S):
                    c=sum(group[i]==0 for i in S)
                    return sum(marg[0][:c])+sum(marg[1][:len(S)-c])
                optimum=max(map(score,sets))
                for S in sets:
                    assert nonsingular([[r[i] for i in S] for r in rows[:k]],p)==(score(S)==optimum),(p,a,b,k,S)
                    checks+=1
            instances+=1
print(f"PASS: {instances} two-child instances, {checks} exact leading-minor comparisons across five prime fields")
