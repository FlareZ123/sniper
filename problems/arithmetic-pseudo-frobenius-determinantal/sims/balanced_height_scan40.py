from itertools import combinations_with_replacement
from collections import Counter

def inspect(k):
    R=len(k)-2; K=k[-1]
    if any(k[a]+k[b]<k[a+b] for a in range(1,R+1) for b in range(1,R-a+1)):return
    # all pairs exceeding R (<=2R): complement + monotonic ensures k[a]+k[b]>=K
    atoms=[a for a in range(1,R+1) if all(k[b]+k[a-b]>k[a] for b in range(1,a))]
    width=max(Counter(k[1:-1]).values(),default=0)
    if len(atoms)!=width:return
    # count solutions with total index R, height <=K-1; m fills slack
    dp=[[0]*K for _ in range(R+1)];dp[0][0]=1
    for a in atoms:
        c=k[a]
        for i in range(a,R+1):
            for j in range(c,K):dp[i][j]+=dp[i-a][j-c]
    return atoms,width,sum(dp[R])

if __name__=='__main__':
    n=0
    for R in range(1,13):
        nR=0
        for K in range(2,31):
            for half in combinations_with_replacement(range(1,K//2+1),(R+1)//2):
                k=[0]+list(half)+[K-h for h in half[::-1]]+[K]
                if R%2==1:
                    if 2*half[-1]!=K:continue
                    k.pop((R+1)//2+1)
                if len(k)!=R+2:raise ValueError((R,k))
                z=inspect(k)
                if z:
                    nR+=1;n+=1
                    if z[-1]!=1:
                        print('COUNTER',R,K,k,z,flush=True);raise SystemExit
        print(R,nR,n,flush=True)
