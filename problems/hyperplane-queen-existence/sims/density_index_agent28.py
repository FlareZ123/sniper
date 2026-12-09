from collections import Counter
from itertools import product, combinations
from math import comb, gcd, factorial

def signed_index_one(n,d):
    assert gcd(n,factorial(2*d-1))==1 and d>=2 and n>=2
    A=[comb(n,j+1) for j in range(n)]
    b=[0]*(2*d)
    for j in range(2*d):
        c=A[j] if j<n else 0
        assert c%n==0
        b[j]=c//n
    r=[1]
    for j in range(1,2*d):
        r.append(-sum(b[i]*r[j-i] for i in range(1,j+1)))
    P=[0]+[-x for x in r[1:]]
    E=[0]*(n+2*d-1)
    for j,a in enumerate(A):
        E[j]+=a
        for i,p in enumerate(P):
            E[j+i]-=a*p
    E[0]-=n
    assert E[:2*d]==[0]*(2*d)
    Q=E[2*d:]
    H={}
    for k in range(1,d+1):
        h=[0]*n
        for i,c in enumerate(Q):
            t=i+2*d-2*k
            for j in range(t+1):
                h[(j+k)%n]+=c*comb(t,j)*(-1)**(t-j)
        H[k]=h
    F=Counter({(0,)*d:n})
    for k in range(1,d+1):
        for J in combinations(range(d),k):
            for shifts in product((-1,0,1),repeat=k):
                c=(-1)**(k+1)*(-2)**shifts.count(0)
                for a,h in enumerate(H[k]):
                    if h:
                        u=[0]*d
                        for i,j in enumerate(J):
                            u[j]=shifts[i]%n
                        u[J[0]]=(u[J[0]]+a)%n
                        F[tuple(u)]+=c*h
    return {u:c for u,c in F.items() if c}

def check(n,d,F):
    for v in product((-1,0,1),repeat=d):
        if not any(v) or next(x for x in v if x)!=1: continue
        fibers=[0]*n
        for u,w in F.items():
            fibers[sum(a*b for a,b in zip(u,v))%n]+=w
        assert fibers==[1]*n,(n,d,v,fibers)
    assert sum(F.values())==n

def main():
    for n,d in [(5,2),(7,3),(11,4),(13,5),(17,6),(25,2),(35,2),(49,3),(77,3),(121,4)]:
        F=signed_index_one(n,d)
        check(n,d,F)
        L=n**(d-1)
        N=sum(-w for w in F.values() if w<0)
        W=max(abs(w) for w in F.values())
        K=L*(N+(L-1)*W+1)
        for k in [K,K+1,K+L-1,K+L,K+7*L+L//2]:
            a,b=divmod(k,L)
            assert min(a+b*w for w in F.values())>=N
            assert a*L+b==k
        print(n,d,len(F),N,W,'OK')
if __name__=='__main__': main()
