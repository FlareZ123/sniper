from collections import Counter
from math import comb
import sys

def forest(N):
    F=[{(0,0):1}]
    H=[{(0,0):1}]
    for n in range(1,N+1):
        f=Counter()
        for a in range(n):
            b=n-a-1
            for (w,l),v in F[b].items():
                for (u,d),k in H[a].items():
                    if d<=w: f[u+w+1-d,l+1]+=k*v
        F.append(f)
        h=Counter()
        for (u,l),v in f.items():
            for d in range(N-n):
                h[u,d]+=v*comb(d+l-1,l-1)
        H.append(h)
    return F

def semi(N):
    S=[{}, {(1,1):1}]
    for n in range(2,N+1):
        s=Counter()
        for (h,k),v in S[-1].items():
            for i in range(1,h+1): s[i,k+1]+=v
            for i in range(1,k+1): s[h+k+1-i,i]+=v
        S.append(s)
    return S

def comp(N):
    C=[{():1}]
    for n in range(1,N+1):
        c=Counter()
        for b,v in C[-1].items():
            u=0
            for j,k in enumerate(b):
                for t in range(1,k+1): c[(u+1,k-t+1)+b[j+1:]]+=v
                u+=k
            c[(u+1,)]+=v
        C.append(c)
    return C

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 30
    F=forest(N); S=semi(N); C=comp(min(N,12))
    for n in range(1,N+1):
        x=Counter(); y=Counter()
        for (s,l),v in F[n].items(): x[s]+=v
        for (h,k),v in S[n].items(): y[h+k-1]+=v
        if n<len(C):
            z=Counter()
            for b,v in C[n].items(): z[sum(b)]+=v
            assert x==z,(n,x,z)
        assert x==y,(n,x,y)
        print(n,sum(x.values()),len(F[n]),flush=True)
