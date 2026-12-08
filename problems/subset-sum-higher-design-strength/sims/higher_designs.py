"""Literal group subset DP checks for the higher-design degree differences."""
from itertools import product
from math import comb

def choose(n,k):return comb(n,k) if 0<=k<=n else 0

def containing_counts(p,r,T,x):
    n=p**r; V=list(product(range(p),repeat=r)); pos={a:i for i,a in enumerate(V)}
    U=[a for a in V if a not in T]; t=len(T)
    target=pos[tuple((x[j]-sum(a[j] for a in T))%p for j in range(r))]
    dp=[[0]*n for _ in range(len(U)+1)];dp[0][0]=1
    for i,a in enumerate(U,1):
        tr=[pos[tuple((b[j]+a[j])%p for j in range(r))] for b in V]
        for l in range(i,0,-1):
            prev=dp[l-1]; cur=dp[l]
            for j in range(n):cur[tr[j]]+=prev[j]
    return [0]*t+[row[target] for row in dp]

def check(p,r):
    n=p**r;m=n//p; zero=(0,)*r
    basis=[tuple(int(i==j) for j in range(r)) for i in range(r)]
    e1,e2=basis[:2]; total=0
    if p==2 and r>=3:
        T1=[zero,e1,e2,tuple(a+b for a,b in zip(e1,e2))]
        T2=[zero,e1,e2,basis[2]]
        a=containing_counts(p,r,T1,zero); b=containing_counts(p,r,T2,zero)
        for s in range(2,m-1):
            expected=(-1)**(s-2)*choose(m-4,s-2)
            assert a[p*s]-b[p*s]==expected!=0,(p,r,s,a[p*s],b[p*s],expected)
            total+=1
    if p>2:
        T1=[zero,e1,tuple(2*a for a in e1)]; T2=[zero,e1,e2]
        a=containing_counts(p,r,T1,zero); b=containing_counts(p,r,T2,zero)
        for s in range(1,m):
            expected=(p-1)//2*(choose(m-3,s-1)-choose(m-3,s-2))
            assert a[p*s]-b[p*s]==expected!=0,(p,r,s,a[p*s],b[p*s],expected)
            total+=1
    # Nonzero prescribed sum, p|k: compare {0,x} with {0,y}.
    a=containing_counts(p,r,[zero,e1],e1); b=containing_counts(p,r,[zero,e2],e1)
    for s in range(1,m):
        expected=(-1)**(s-1)*choose(m-2,s-1) if p==2 else -choose(m-2,s-1)
        assert a[p*s]-b[p*s]==expected!=0,(p,r,s,a[p*s],b[p*s],expected)
        total+=1
    return total

if __name__=='__main__':
    tests=groups=0
    for p in (2,3,5,7,11,13):
        r=2
        while p**r<=200:
            tests+=check(p,r);groups+=1;r+=1
    print('literal incidence differences',tests,'prime-power spaces',groups)
