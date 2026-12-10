from math import comb, factorial
from itertools import product

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def lc(a):
    return all(a[k]*a[k] >= a[k-1]*a[k+1] for k in range(1,len(a)-1))

def unimodal(a):
    down=False
    for x,y in zip(a,a[1:]):
        if down and y>x: return False
        if y<x: down=True
    return True

def R(t,b):
    base={2:9,3:17,4:44}.get(t,(t+1)*factorial(t-1)+2*t+1+t*(t-1)//2)
    shift={2:1,3:2,4:3,5:1,6:5}.get(t,t)
    return base-(b>=shift)

def gap(t,r,b):
    return (t-b)*C(r,t)*(r-2*t-1)+b*C(r+1,t)*(r-2*t)-(t+1)*r**(t-b)*(r+1)**b

def coefficients(t,r,b):
    A=[1]+[0]*t
    for j in range(t):
        n=r+(j<b)
        for k in range(j+1,0,-1): A[k]+=n*A[k-1]
    d=max(t,r+(b>0))
    return A[:2]+[(A[k] if k<=t else 0)+(t-b)*C(r,k)+b*C(r+1,k) for k in range(2,d+1)]

def literal(parts):
    labels=[i for i,n in enumerate(parts) for _ in range(n)]
    N=len(labels)
    dist=[[0 if i==j else 2 if labels[i]==labels[j] else 1 for j in range(N)] for i in range(N)]
    out=[0]*(N+1)
    for mask in range(1<<N):
        S=[i for i in range(N) if (mask>>i)&1]
        if all(dist[u][v]+dist[v][w]!=dist[u][w] for u,v,w in product(S,repeat=3) if len({u,v,w})==3): out[len(S)]+=1
    while out[-1]==0: out.pop()
    return out

nseq=0; njunction=0; nmetric=0
for t in range(2,31):
    for r in range(1,81):
        for b in range(t+1):
            a=coefficients(t,r,b)
            assert lc(a)==(r+(b>0)<=t+1+(t==2)),(t,r,b,'lc')
            lo=2*t+4-(b>0)
            assert unimodal(a)==(not lo<=r<R(t,b)),(t,r,b,'uni')
            assert all(a[k]**2>=a[k-1]*a[k+1] for k in range(1,len(a)-1) if k!=t+1),(t,r,b,'nonjunction')
            nseq+=1
for t in range(2,81):
    for b in range(t+1):
        x=R(t,b)
        assert gap(t,x-1,b)<0<=gap(t,x,b),(t,b,'boundary')
        njunction+=2
for t in range(2,5):
    for r in range(1,5):
        for b in range(t+1):
            parts=[r]*(t-b)+[r+1]*b
            if sum(parts)>12: continue
            assert coefficients(t,r,b)==literal(parts),(t,r,b,'metric')
            nmetric+=1
print('PASS',nseq,'coefficient vectors;',njunction,'factorial threshold signs;',nmetric,'literal metric enumeration cases')
