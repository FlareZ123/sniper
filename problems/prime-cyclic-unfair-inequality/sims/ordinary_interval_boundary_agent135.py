"""Exact matrix replay for Agent135's interval-boundary theorem."""
from fractions import Fraction as F
from itertools import product

def data(A,B):
    a,b=len(A),len(B)
    S={u+v:(i,j) for i,u in enumerate(A) for j,v in enumerate(B)}
    if len(S)!=a*b:return None
    X=[i for i in range(A[0],A[-1]+1) if i not in A and all(i+v in S for v in B)]
    Y=[j for j in range(B[0],B[-1]+1) if j not in B and all(u+j in S for u in A)]
    return S,X,Y

def dot(M,N):
    return sum(x*y for row,col in zip(M,N) for x,y in zip(row,col))

def matrix(A,B,S,p,side):
    a,b=len(A),len(B)
    M=[[F(0) for _ in B] for _ in A]
    for t,w in p.items():
        for z in B if side==0 else A:
            i,j=S[t+z];M[i][j]+=w/(b if side==0 else a)
    rr=[sum(row)/b for row in M]
    cc=[sum(M[i][j] for i in range(a))/a for j in range(b)]
    m=sum(rr)/a
    return [[M[i][j]-rr[i]-cc[j]+m for j in range(b)] for i in range(a)]

def par(m):
    return [F(6*(u+1)*(m-1-u),m*(m*m-1)) for u in range(m-1)]

def family(a,d,h):
    A=[d*u for u in range(a)]
    B=[d*a*k+t for k in range(h) for t in range(d)]
    S,X,Y=data(A,B)
    assert set(S)==set(range(a*d*h))
    p={};q={}
    for u,w in enumerate(par(a)):
        for s in (1,d-1):
            i=d*u+s;p[i]=p.get(i,F(0))+w/2
    for k,w in enumerate(par(h)):
        for t in range(d):
            for r in (1,a-1):
                j=d*a*k+d*r+t;q[j]=q.get(j,F(0))+w/(2*d)
    assert set(p)<=set(X) and set(q)<=set(Y) and sum(p.values())==sum(q.values())==1
    U=matrix(A,B,S,p,0);V=matrix(A,B,S,q,1)
    WU=[[(F(u)-F(a-1,2))*((t==0)-(t==d-1)) for k in range(h) for t in range(d)] for u in range(a)]
    WV=[[((u==0)-(u==a-1))*(F(k)-F(h-1,2)) for k in range(h) for t in range(d)] for u in range(a)]
    assert dot(U,WU)==F(1,d) and dot(V,WV)==F(1,a)
    assert dot(U,U)==F(6,d*d*h*a*(a*a-1))
    assert dot(V,V)==F(6,a*a*d*h*(h*h-1))
    assert dot(U,V)==0
    assert dot(U,U)*dot(WU,WU)==dot(U,WU)**2
    assert dot(V,V)*dot(WV,WV)==dot(V,WV)**2
    assert (2*a*d*h)**2*dot(U,U)*dot(V,V)==F(144,a*d*(a*a-1)*(h*h-1))
    for i in X:assert dot(matrix(A,B,S,{i:F(1)},0),WU)==F(1,d)
    for j in Y:assert dot(matrix(A,B,S,{j:F(1)},1),WV)==F(1,a)

def general(n):
    subsets=[[0]+[i+1 for i in range(n) if mask>>i&1] for mask in range(1<<n)]
    count=intervals=checks=0
    for A in subsets:
        for B in subsets:
            a,b=len(A),len(B)
            if a<2 or b<2 or a*b>2*n+1:continue
            v=data(A,B)
            if not v:continue
            S,X,Y=v
            if not X or not Y:continue
            count+=1;interval=len(S)==max(S)+1;intervals+=interval
            us=[matrix(A,B,S,{i:F(1)},0) for i in X]
            vs=[matrix(A,B,S,{j:F(1)},1) for j in Y]
            wu=[[(F(r)-F(a-1,2))*((s==0)-(s==b-1)) for s in range(b)] for r in range(a)]
            wv=[[((r==0)-(r==a-1))*(F(s)-F(b-1,2)) for s in range(b)] for r in range(a)]
            assert all(dot(u,wu)>=F(1,b) for u in us)
            assert all(dot(v,wv)>=F(1,a) for v in vs)
            for i,U in zip(X,us):
                for j,V in zip(Y,vs):
                    overlap=len({i+x for x in B}&{j+x for x in A})
                    assert overlap<=1 and dot(U,V)==F(overlap-1,a*b)
                    if interval:assert overlap==1 and i+j in S
                    checks+=1
    return count,intervals,checks

if __name__=="__main__":
    for a,d,h in product(range(2,7),repeat=3):family(a,d,h)
    print("three-block exact norm/equality/linear witness checks:",125)
    print("general direct sums, interval subset, cross-identity checks (n=8):",general(8))
