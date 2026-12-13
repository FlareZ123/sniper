from fractions import Fraction as Q
from itertools import product
from math import comb

def weights(n,g,f,q,y):
    out={}
    for w in product((0,1), repeat=n):
        k=sum(w); l=n-k; r=[0]
        for b in w:
            if b:r.append(0)
            else:r[-1]+=1
        v=q**k*y[l]*g[r[0]]
        for z in r[1:]:v*=f[z]
        out[w]=v
    return out

def lc_from_ratios(r):
    a=[Q(1)]
    for b in r:a.append(a[-1]*b)
    return a

def check(g,f,q,y,N):
    rows=[weights(n,g,f,q,y) for n in range(N+2)]
    flips=pairs=0
    for n in range(1,N+1):
        W,V,U=rows[n-1:n+2]
        for w,z in W.items():
            L=sum(V[(a,)+w] for a in (0,1))/z
            R=sum(V[w+(a,)] for a in (0,1))/z
            for a,b in product((0,1),repeat=2):
                assert z*U[(a,)+w+(b,)]>=V[(a,)+w]*V[w+(b,)]
                pairs+=1
            for i,b in enumerate(w):
                if not b:continue
                w1=w[:i]+(0,)+w[i+1:]
                z1=W[w1]
                assert sum(V[(a,)+w1] for a in (0,1))/z1>=L
                assert sum(V[w1+(a,)] for a in (0,1))/z1>=R
                for j,c in enumerate(w):
                    if j<=i or not c:continue
                    w2=w[:j]+(0,)+w[j+1:]
                    w3=w1[:j]+(0,)+w1[j+1:]
                    assert z*W[w3]>=z1*W[w2]
                    flips+=1
        assert sum(W.values())*sum(U.values())>=sum(V.values())**2
    return pairs,flips
if __name__=='__main__':
    N=8
    G=lc_from_ratios([Q(i,3) for i in range(1,N+4)])
    C=[Q(comb(2*i,i),i+1) for i in range(N+4)]
    y=lc_from_ratios([Q(i,5) for i in range(2,N+4)])
    p=f=0
    for g,h in [(G,G),(G,[z/G[1] for z in G[1:]]),(C,C),(C,[z/C[1] for z in C[1:]])]:
        for q in (Q(1,7),Q(1),Q(11)):
            a,b=check(g,h,q,y,N);p+=a;f+=b
    print('Exact pointwise endpoint inequalities:',p,'log-supermodular squares:',f)
