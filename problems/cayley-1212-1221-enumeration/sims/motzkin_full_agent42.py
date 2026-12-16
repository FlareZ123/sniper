"""Full length-based 1221 Cayley coefficient DP, no insertion tuple enumeration."""
from collections import deque

def intervals(s):
    op=deque(); a=[]
    for i,c in enumerate(s,1):
        if c=='+':op.append(i)
        elif c=='-':a.append((op.popleft(),i))
    assert not op
    active=[0]*(len(s)+1);end=list(range(len(s)+1))
    for i,(l,r) in enumerate(a):
        for g in range(l,r):
            active[g]|=1<<i;end[g]=max(end[g],r)
    return a,active,end

def transitions(s,N):
    m=len(s);a,A,end=intervals(s)
    for i in range(m+1):yield s[:i]+'o'+s[i:],1
    cap=N-m-2
    if cap<0:return
    for i in range(m+1):
        for j in range(i,m+1):
            if A[i]&A[j]:continue
            T=sum(1<<l for l,(f,r) in enumerate(a) if i<f and r<=j)
            elig=[g for g in range(i,j+1) if not(A[g]&~T)]
            DP=[[0]*(cap+1) for _ in range(j+2)];DP[j+1][0]=1
            for g in range(j,i-1,-1):
                row=DP[g];row[:]=DP[g+1]
                if A[g]&~T:continue
                if A[g]:
                    for q in range(1,cap+1):row[q]+=DP[end[g]][q-1]
                else:
                    for q in range(1,cap+1):row[q]+=row[q-1]
            L=list(s)
            for k,(f,r) in enumerate(a):
                if T>>k&1:L[f-1]=L[r-1]='o'
            for q,c in enumerate(DP[i]):
                if not c:continue
                g=elig[0] if q else i
                t=''.join(L[:i])+ '+' + ''.join(L[i:g])+'o'*q+''.join(L[g:j])+'-'+''.join(L[j:])
                assert len(t)==m+q+2
                yield t,c

def count(N):
    dp=[{} for _ in range(N+1)];dp[0]['']=[1]
    for m in range(N+1):
        ans=[sum(v[k] for v in dp[m].values()) for k in range(m+1)]
        print(m,sum(ans),len(dp[m]),ans,flush=True)
        if m==N:break
        for s,v in dp[m].items():
            for t,c in transitions(s,N):
                w=dp[len(t)].setdefault(t,[0]*(len(t)+1))
                for k,x in enumerate(v):w[k+1]+=c*x
    return dp
if __name__=='__main__':
    import sys
    count(int(sys.argv[1]))
