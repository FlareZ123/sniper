from math import comb
from itertools import combinations

def C(n,k): return comb(n,k) if 0 <= k <= n else 0

def counts(M,a,b):
    N=M*(M+1)//2
    ranks=[(s,i) for s in range(1,M+1) for i in range(1,s+1)]
    assert (a,b) in [(2,3),(3,2)]
    # DP for common moment over all column b-sets.
    d=a-1
    dp=[[0]*(d+1) for _ in range(b+1)];dp[0][0]=1
    for s in range(1,M+1):
        q=[[0]*(d+1) for _ in range(b+1)];q[0][0]=1
        for h in range(1,b+1):
            for j in range(h,s+1):
                for t in range(d+1):q[h][t]+=C(j-1,h-1)*j**t
        nxt=[[0]*(d+1) for _ in range(b+1)]
        for h in range(b+1):
            for k in range(b-h+1):
                for t in range(d+1):
                    nxt[h+k][t]+=sum(C(t,l)*dp[h][l]*q[k][t-l] for l in range(t+1))
        dp=nxt
    moments=dp[b]
    if a==2: total=(N-1)*moments[0]-moments[1]
    else: total=((N-1)*(N-2)*moments[0]-(2*N-3)*moments[1]+moments[2])//2
    S1=M*(M+1)*(M+2)//6;S2=M*(M+1)**2*(M+2)//12
    result={}
    for s in range(1,M+1):
        # Outside max first moment for h<=2: sum over its occupied block and maximum.
        outer=[sum(l*C(k+1,l+1)*C(N-s-k,h-l) for k in range(1,M+1) if k!=s for l in range(1,min(h,k)+1)) for h in range(3)]
        loss=0
        for i in range(1,s+1):
            j=s-i+1
            if a==2:
                loss+=sum(C(j-1,r-1)*(C(N-s,3-r)*(N-1-j)-outer[3-r]) for r in range(1,4))
            else:
                x=N-1-j; t1=s*(s+1)//2;t2=s*(s+1)*(2*s+1)//6
                loss+=(N-s+j-1)*C(x,2)-x*(S1-t1)+(S2-t2+S1-t1)//2
            result[s,i]=total-loss
    return result

def literal(M,a,b):
    V=[(s,i) for s in range(1,M+1) for i in range(1,s+1)]
    ans={v:0 for v in V}
    for A in combinations(V,a):
        for B in combinations(V,b):
            if all(s!=t or i+j<=s for s,i in A for t,j in B):
                for v in A:ans[v]+=1
    return ans

for M in range(3,5):
    for a,b in [(2,3),(3,2)]:assert counts(M,a,b)==literal(M,a,b),(M,a,b)
print('PASS literal tests M=3,4, both orientations')
for M in (20,21,30,50,100,101,150,200):
    L=counts(M,2,3);R=counts(M,3,2)
    for D in (L,R):
        assert min(D.values())>0 and len(set(D.values()))==len(D)
        for i in range(1,M):assert D[M,i+1]<D[i,i]
        for i in range(1,M+1):assert all(D[s,i]<D[s+1,i] for s in range(i,M))
    if M>=100:assert max(L.values())<min(R.values())
    print('M',M,'vertices',len(L)*2,'min',min(min(L.values()),min(R.values())))
print('PASS all exact formula diagnostics')
