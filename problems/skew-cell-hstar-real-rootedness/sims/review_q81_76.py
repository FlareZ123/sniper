"""Independent Q8.1 checks: order-ideal multichains and literal descent DP.
No external modules. Execute with Python 3.
"""
from math import comb
from hashlib import sha256

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def by_ideal_multichains(s,b,c,m_max):
    # Ideals are (u,v) with 0<=u<=s,0<=v<=b,v<=u+c.
    # Isotone values 0..m correspond to m nested ideals (sublevel sets).
    # At m=0, one empty multichain ending under every allowed ideal.
    dp=[[int(v<=u+c) for v in range(b+1)] for u in range(s+1)]
    out=[dp[s][b]]
    for _ in range(m_max):
        acc=[[0]*(b+1) for _ in range(s+1)]
        for u in range(s+1):
            for v in range(b+1):
                acc[u][v]=(dp[u][v]+(acc[u-1][v] if u else 0)
                           +(acc[u][v-1] if v else 0)
                           -(acc[u-1][v-1] if u and v else 0))
        dp=[[acc[u][v] if v<=u+c else 0 for v in range(b+1)] for u in range(s+1)]
        out.append(dp[s][b])
    return out

def by_words(s,b,c):
    # Recurrences A[u,v,k], B[u,v,k] count words ending at each letter.
    # Start with a synthetic A so that a first B contributes no descent.
    A=[[[0]*(b+1) for _ in range(b+1)] for _ in range(s+1)]
    B=[[[0]*(b+1) for _ in range(b+1)] for _ in range(s+1)]
    A[0][0][0]=1
    for u in range(s+1):
        for v in range(b+1):
            if v>u+c: continue
            for k in range(b+1):
                if u<s:
                    A[u+1][v][k]+=A[u][v][k]
                    if k<b:A[u+1][v][k+1]+=B[u][v][k]
                if v<b and v+1<=u+c:
                    B[u][v+1][k]+=A[u][v][k]+B[u][v][k]
    return [A[s][b][k]+B[s][b][k] for k in range(b+1)]

def check(s,b,c):
    N=s+b
    L=by_ideal_multichains(s,b,c,N)
    det=[C(m+s,s)*C(m+b,b)-C(m+s+c,s+c+1)*C(m+b-c,b-c-1) for m in range(N+1)]
    assert L==det
    H=[sum((-1)**j*C(N+1,j)*L[k-j] for j in range(k+1)) for k in range(N+1)]
    form=[C(s,k)*C(b,k)-C(s+c-1,k-1)*C(b-c+1,k+1) for k in range(b+1)]
    assert H==form+[0]*(N-b)
    assert by_words(s,b,c)==form
    return form

def witness():
    H=check(45,44,6)
    assert len(H)==45 and H[0]==1 and H[-1]==45
    # Evaluate reversed polynomial and derivatives by direct homogeneous sums.
    V=sum(H[k]*(-1)**(44-k)*36**k for k in range(45))
    U=sum((44-k)*H[k]*(-1)**(43-k)*36**k for k in range(44))
    W=sum((44-k)*(43-k)*H[k]*(-1)**(42-k)*36**k for k in range(43))
    D=U*U-V*W
    assert D<0
    print('H SHA-256 (decimal comma-separated):',sha256(','.join(map(str,H)).encode()).hexdigest())
    print('V=',V,'\nU=',U,'\nW=',W,'\nD=',D)

if __name__=='__main__':
    count=0
    for s in range(1,10):
        for b in range(1,s+1):
            for c in range(b+1):
                check(s,b,c);count+=1
    print(count,'small shapes: ideal-multichain, determinant, descent DP, formula agree')
    witness()
