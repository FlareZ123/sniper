"""Independent exact marked pair tables: rational EGF + separable correction."""
from itertools import permutations, combinations, product
from math import factorial
from collections import defaultdict

def triples(N):
    for t in range(N+1):
        for a in range(t+1):
            for b in range(t-a+1):
                yield a,b,t-a-b

def mul(p,q):
    z=defaultdict(int)
    for u,x in p.items():
        for v,y in q.items():
            z[tuple(a+b for a,b in zip(u,v))]+=x*y
    return {k:v for k,v in z.items() if v}

def coeffs(N,allowed):
    # Coefficients of reciprocal product of three linear factors.
    q={(0,0,0):1}
    for inds in allowed:
        l={(0,0,0):1}
        for i in inds:
            k=tuple(int(j==i) for j in range(3)); l[k]=-1
        q=mul(q,l)
    del q[0,0,0]
    h={}
    for x in triples(N):
        h[x]=int(x==(0,0,0))-sum(v*h.get(tuple(a-b for a,b in zip(x,k)),0) for k,v in q.items())
    return h

def convolution_prefix_nonnegative(p,q):
    """Return first len(p) coefficients of exact nonnegative convolution."""
    assert len(p)==len(q) and all(x>=0 for x in p+q)
    L=len(p)
    bits=max(p).bit_length()+max(q).bit_length()+L.bit_length()+1
    width=max(1,(bits+7)//8)
    def pack(a):return int.from_bytes(b''.join(x.to_bytes(width,'little') for x in a),'little')
    raw=(pack(p)*pack(q)).to_bytes(width*(2*L-1),'little')
    return [int.from_bytes(raw[i*width:(i+1)*width],'little') for i in range(L)]

def correction(N,K,A,fast=True):
    T={}; F={}; W=[0]+A[:-1]
    conv=convolution_prefix_nonnegative if fast else lambda p,q:[sum(p[i]*q[j-i] for i in range(j+1)) for j in range(len(p))]
    for b in range(N-1):
        for c in range(N-1-b):
            v=[K[a,b,c] for a in range(N-1-b-c)]
            w=conv(v,W[:len(v)])
            for a,x in enumerate(v):
                assert x>=w[a];T[a,b,c]=x-w[a]
    for b in range(N-1):
        for a in range(N-1-b):
            v=[T[a,b,c] for c in range(N-1-b-a)]
            w=conv(v,W[:len(v)])
            for c,x in enumerate(v):
                assert x>=w[c];F[a,b,c]=A[a+b+c+2]-(x-w[c])
    return F

def tables(N,fast=True):
    fac=[factorial(i) for i in range(N+1)]
    A=[1]
    for n in range(1,N+1):
        A.append(fac[n]-sum(A[w-1]*fac[n-w] for w in range(1,n+1)))
    Hplus=coeffs(N-2,((1,2),(0,2),(0,1)))
    Hminus=coeffs(N-2,((1,2),(0,1,2),(0,1)))
    D={k:(Hplus[k]+Hminus[k])*fac[k[0]]*fac[k[1]]*fac[k[2]] for k in Hplus}
    K={k:fac[sum(k)+2]-v for k,v in D.items()}
    F=correction(N,K,A,fast)
    return D,F,A

def direct(N,D,F,A):
    checks=0
    for n in range(2,N+1):
        d=defaultdict(int);f=defaultdict(int);a0=0
        full=(1<<n)-1
        for pi in permutations(range(n)):
            pos=[0]*n
            for i,j in enumerate(pi):pos[j]=i
            masks=[1<<i for i in range(n)]
            for i,j in combinations(range(n),2):
                if pos[i]>pos[j]:masks[i]|=1<<j;masks[j]|=1<<i
            ok=full not in masks;a0+=ok
            for i,j in combinations(range(n),2):
                if masks[i]|masks[j]==full:
                    k=i,j-i-1,n-j-1;d[k]+=1;f[k]+=ok
        assert a0==A[n]
        for k in triples(n-2):
            if sum(k)==n-2:
                assert D[k]==d[k] and F[k]==f[k],(k,D[k],d[k],F[k],f[k]);checks+=1
        print(n,a0,sum(d.values()),sum(f.values()))
    print('PASS',checks,'pair rows')

if __name__=='__main__':
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 8
    d,f,a=tables(N); assert (d,f,a)==tables(N,False)
    direct(N,d,f,a)
    assert tables(30)==tables(30,False)
    print("PASS packed versus direct convolution through 30")
