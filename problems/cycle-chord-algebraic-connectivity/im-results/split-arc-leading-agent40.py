import numpy as np
from scipy.linalg import eigvalsh, null_space
import random, math
rng=random.Random(40817)

def pattern(k):
    N=2*k
    starts=[rng.randrange(-3,4) for _ in range(N)]
    widths=[rng.randrange(4) for _ in range(N)]
    groups=[];n=0
    for w in widths:
        groups.append(list(range(n,n+w+1)));n+=w+1
    L=np.zeros((n,n));H=np.zeros((N,n));inc=np.zeros(n);delta=[]
    def edge(a,b):
        L[a,a]+=1;L[b,b]+=1;L[a,b]-=1;L[b,a]-=1
    for j,g in enumerate(groups):
        for a,b in zip(g,g[1:]):edge(a,b)
        h=groups[(j+1)%N];a,b=g[-1],h[0]
        H[j,a]=H[j,b]=1;inc[a]+=1;inc[b]+=1
        delta.append(starts[(j+1)%N]-starts[j]-widths[j])
    for j in range(2,N):
        edge(rng.choice(groups[j%2]),rng.choice(groups[j]))
    U=null_space(np.ones((1,N)))
    M=U.T@(np.diag(delta)+H@np.linalg.pinv(L,hermitian=True)@H.T)@U
    return L,H,inc,np.array(delta),eigvalsh(M)

count=0
for k in range(2,9):
    for i in range(30):
        L,H,inc,ds,ev=pattern(k)
        m=10000
        for c in [max(.05,ev[-1]-.3),ev[-1]+.3]:
            if c<=0 or min(abs(c-ds))<.03 or min(abs(c-ev))<.03: continue
            th=math.pi/m-math.pi*c/m**2
            S=L.copy()+np.diag((1-math.cos(th))*(inc-2))
            for j,d in enumerate(ds):
                a,b=np.flatnonzero(H[j]);x=(m+d)*th
                S[a,a]+=math.sin(th)/math.tan(x);S[b,b]+=math.sin(th)/math.tan(x)
                S[a,b]-=math.sin(th)/math.sin(x);S[b,a]-=math.sin(th)/math.sin(x)
            observed=np.sum(ds>c)+np.sum(eigvalsh(S)<-1e-10)
            expected=1+np.sum(ev>c)
            assert observed==expected,(k,i,c,ds,ev,observed,expected,eigvalsh(S))
            count+=1
print('PASS',count,'split-cluster Schur inertia comparisons')
