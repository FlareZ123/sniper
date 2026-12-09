"""Exact certificate for literal weighted commonness at t=5,6 and t^3|n.
Run Python 3 + NumPy with assertions enabled; no floating verdicts.
"""
from fractions import Fraction as Q
from math import isqrt
import numpy as np
ROWS={
5:(
[[432441,-267046,-8237,-1568,-4586,3283],[-267046,1049474,-264301,-8216,1854,-4586],[-8237,-264301,939897,-323692,-8216,-1568],[-1568,-8216,-323692,939897,-264301,-8237],[-4586,1854,-8216,-264301,1049474,-267046],[3283,-4586,-1568,-8237,-267046,432441]],
[58641,66663,55472,40318,36133,25202]),
6:(
[[479287,-282224,-36384,-6840,-6485,-23506,22006],[-282224,1274757,-257358,-50088,-18287,3166,-23506],[-36384,-257358,1102046,-306384,-76347,-18287,-6485],[-6840,-50088,-306384,1088356,-306384,-50088,-6840],[-6485,-18287,-76347,-306384,1102046,-257358,-36384],[-23506,3166,-18287,-50088,-257358,1274757,-282224],[22006,-23506,-6485,-6840,-36384,-282224,479287]],
[60221,54755,48780,39622,25040,39247,26918,16345,11237])}

def inv_pd(A):
    n=len(A); L=[list(row)+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
    assert all(A[i][j]==A[j][i] for i in range(n) for j in range(n))
    for i in range(n):
        p=L[i][i];assert p>0
        L[i]=[v/p for v in L[i]]
        for j in range(n):
            if i==j:continue
            v=L[j][i];L[j]=[a-v*b for a,b in zip(L[j],L[i])]
    return [row[n:] for row in L]

def storage(t,values):
    X=[[Q(0) for _ in range(t)] for _ in range(t)];k=0
    for i in range(t):
        for j in range(i,t):
            p=(i,j);q=(t-1-j,t-1-i)
            if p>=q:continue
            v=Q(values[k],100000);k+=1
            X[i][j]=X[j][i]=v;X[q[0]][q[1]]=X[q[1]][q[0]]=-v
    assert k==len(values)
    return X

def matrix(t):
    data,values=ROWS[t];B=[[Q(x,100000) for x in row] for row in data]
    assert all(B[i][j]==B[t-i][t-j] for i in range(t+1) for j in range(t+1))
    w=[Q(1,2)]+[Q(1)]*(t-1)+[Q(1,2)]
    BI=inv_pd(B);C=[[16*w[i]*BI[i][j]*w[j] for j in range(t+1)] for i in range(t+1)]
    X=storage(t,values)
    n=t*t*(t+1)+1;mu=n-1;H=[[Q(0) for _ in range(n)] for _ in range(n)]
    def add(v,u,c):
        if not c:return
        for i,a in v.items():
            for j,b in u.items():H[i][j]+=c*a*b
    def sq(v,c):add(v,v,c)
    def diff(v,u):
        z=v.copy()
        for i,a in u.items():z[i]=z.get(i,0)-a
        return {i:a for i,a in z.items() if a}
    def f(j,k,r):
        o=(j*(t+1)+k)*t
        return {i:Q(1) for i in list(range(o+r,o+t))+list(range(o+t,o+t+r))}
    def shifted(v,s):return dict(v,**{})|{mu:Q(s,2)}
    def quadratic(V,A,c):
        for i,v in enumerate(V):
            for j,u in enumerate(V):add(v,u,c*A[i][j])
    for j in range(t):
        for k in range(t+1):
            o=(j*(t+1)+k)*t
            for a in range(t):H[o+a][o+a]+=1 if k in (0,t) else 2
        for sign in (-1,1):quadratic([shifted(f(j,k,0),sign) for k in range(t+1)],C,Q(-1,2))
        o=j*(t+1)*t
        for a in range(t):
            for b in range(t):H[o+a][o+b]+=X[a][b];H[o+t*t+a][o+t*t+b]-=X[a][b]
    for k in range(t):
        for r in range(t+1):
            for j in range(1,t):sq(diff(f(j,k,r),f(j-1,k,r)),t*w[r])
            sq(shifted(f(0,k,r),1),t*w[r]);sq(shifted(f(t-1,k,r),-1),t*w[r])
        quadratic([shifted(f(0,k,r),1) for r in range(t+1)],B,Q(-1,2))
        quadratic([shifted(f(t-1,k,r),-1) for r in range(t+1)],B,Q(-1,2))
    H[mu][mu]+=t*t*(5-Q(1,2*t))
    return H

def verify(H,delta=Q(1,200),scale=10**6):
    n=len(H);s=scale*scale;lim=2**63-1
    entries=[[round((v-(delta if i==j else 0))*s) for j,v in enumerate(row)] for i,row in enumerate(H)]
    assert max(abs(v) for row in entries for v in row)<lim
    K=np.array(entries,dtype=np.int64);assert np.array_equal(K,K.T)
    R=K.copy();W=np.zeros_like(R)
    for j in range(n):
        assert R[j,j]>0
        p=isqrt(int(R[j,j]));assert p>0;W[j,j]=p
        tail0=[round(Q(int(v),p)) for v in R[j+1:,j]]
        assert all(abs(v)<lim for v in tail0)
        tail=np.array(tail0,dtype=np.int64);W[j+1:,j]=tail
        if j+1<n:
            m=max(map(abs,tail0));assert int(np.max(np.abs(R[j+1:,j+1:])))+m*m<lim
            R[j+1:,j+1:]-=np.outer(tail,tail)
    m=max(abs(int(v)) for v in W.flat);assert n*m*m+int(np.max(np.abs(K)))<lim
    R=K-W@W.T
    margin=min(delta*s+int(R[i,i])-sum(abs(int(R[i,j])) for j in range(n) if i!=j)-n for i in range(n))
    assert margin>0
    return n,margin

if __name__=='__main__':
    for t in (5,6):print('PASS',t,*verify(matrix(t)),flush=True)
