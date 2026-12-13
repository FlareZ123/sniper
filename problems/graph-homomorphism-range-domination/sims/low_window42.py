import math
import networkx as nx
import numpy as np


def messages(T,root,k):
    p={root:-1};order=[root]
    for i in order:
        for j in T[i]:
            if j != p[i]:p[j]=i;order.append(j)
    f={}
    for i in reversed(order):
        x=[1]*k
        for j in T[i]:
            if p.get(j)!=i:continue
            v=f[j]
            x=[a*((v[t-1] if t>0 else 0)+(v[t+1] if t<k-1 else 0)) for t,a in enumerate(x)]
        f[i]=x
    depths={root:0}
    for i in order[1:]:depths[i]=depths[p[i]]+1
    return f[root],depths,p


def profile(T,root,k):
    f,depth,p=messages(T,root,k)
    theta=math.pi/(k+1);v=[math.sin((i+1)*theta) for i in range(k)]
    V=[sum(v[q::2]) for q in (0,1)]
    lam=2*math.cos(theta);s=len(T)-1;delta=1/(16*k*k)
    for q in (0,1):
        for i in range(q,k,2):
            for j in range(q,k,2):
                if abs(2*i-k+1)<abs(2*j-k+1):assert f[i]>=f[j]
        e=sum((1-(T.degree(i)-(i!=root))) for i in T if (q+depth[i])%2==0)
        b=sum(max(T.degree(i)-(i!=root)-1,0) for i in T if k%2==0 or (q+depth[i])%2==0)
        lhs=sum(v[i]*f[i] for i in range(q,k,2))
        rhs=lam**s*V[0]**e*V[1]**(1-e)*(1+delta)**b
        assert lhs>=rhs*(1-1e-10),(len(T),root,k,q,lhs,rhs)
    return 2


def main():
    c=0
    for n in range(2,12):
        for T in nx.nonisomorphic_trees(n):
            for root in T:
                for k in range(5,15):c+=profile(T,root,k)
    print('PASS rooted spectral profile/monotonicity cases',c)
    c=0
    for k in range(5,30):
        A=np.eye(k,k,k=1)+np.eye(k,k,k=-1)
        B=A[:-1,:-1]
        theta=math.pi/(k+1);lam=2*math.cos(theta)
        l=math.ceil(4*k*k*math.log(k))
        P=np.linalg.matrix_power(A/lam,l)
        Q=np.linalg.matrix_power(B/lam,l)
        ok=(np.arange(k-1)[:,None]+np.arange(k-1)[None,:])%2==l%2
        factor=math.exp(4/k-2*l/k**3)
        assert np.all(Q[ok]<=factor*P[:-1,:-1][ok]*(1+1e-9)),(k,l)
        c+=int(ok.sum())
    print('PASS long-chain entrywise spectral ratios',c)
if __name__=='__main__':main()
