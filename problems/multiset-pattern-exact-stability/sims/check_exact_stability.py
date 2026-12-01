from itertools import combinations
from math import comb

def count(k, b, j, target):
    n=k+b
    singleton=[s for s in range(1,k+1) if s not in (1,j)]
    ans=0
    for a in combinations(range(n),2):
        rem=[x for x in range(n) if x not in a]
        for positions in combinations(rem,k-2):
            w=[j]*n
            for x in a:w[x]=1
            for x,s in zip(positions,singleton):w[x]=s
            dp=[1]+[0]*k
            for x in w:dp[x]+=dp[x-1]
            ans+=dp[k]==target
    return ans

checks=0
for k in range(3,7):
    g=k-1
    for i in range(1,13):
        b=2 if i==1 else i if i%2==0 else (i+1)//2
        a,s=count(k,b,2,i),count(k,b,3,i)
        if i==1:assert (a,s)==(g*g+g-1,g*g+g-2),(k,i,a,s)
        elif i%2:assert a>0 and s==0,(k,i,a,s)
        else:assert (a,s)==(g-1+comb(i//2+g,g),i+g-1+comb(i//2+g,g)),(k,i,a,s)
        checks+=1
print(f'{checks} exact enumeration comparisons passed (k=3..6, i=1..12).')
