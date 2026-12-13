"""Exact B_r formula for arbitrary weighted set functions; independent profile diagnostics."""
from itertools import product, permutations
from fractions import Fraction as Q
from random import Random
from math import prod

def profile(f,d,X,k):
    n=len(d);z=Q(0)
    for b in product(range(k+1),repeat=n):
        c=prod((1-X**(-d[i]) for i in range(n) if b[i]),start=Q(1))
        ex=sum(f[sum(1<<i for i in range(n) if b[i]>=h)] for h in range(1,k+1))
        z+=c*X**ex
    return z

def desc(w):return [j for j in range(len(w)) if (w[j-1] if j else 0)>w[j]]

def coeff_word(f,d,X,w,K):
    n=len(w);S=(1<<n)-1;A=[]
    for a in w:A.append(f[S]);S^=1<<(abs(a)-1)
    A.append(f[0]);D=desc(w)
    wt=prod((-X**(-d[abs(a)-1]) for a in w if a<0),start=Q(1))
    C=[Q(0)]*(K+1)
    if len(D)<=K:C[len(D)]=wt*X**sum(A[j] for j in D)
    for a in A:
        v=X**a
        for k in range(1,K+1):C[k]+=v*C[k-1]
    return C

def signed(f,d,X,K):
    n=len(d);R=[Q(0)]*(K+1)
    for p in permutations(range(1,n+1)):
        for s in product((-1,1),repeat=n):
            c=coeff_word(f,d,X,tuple(x*y for x,y in zip(p,s)),K)
            R=[x+y for x,y in zip(R,c)]
    return R

def dp(f,d,X,K):
    n=len(d);N=1<<n
    if not n:return [Q(1)]*(K+1)
    A={}
    for S in range(1,N):
        for i in range(n):
            if not S>>i&1:continue
            R=S^(1<<i)
            for a in [i+1,-i-1]:
                wt=-X**(-d[i]) if a<0 else Q(1)
                if not R:c=[Q(1)]*(K+1)
                else:
                    c=[Q(0)]*(K+1)
                    for j in range(n):
                        if not R>>j&1:continue
                        for b in [j+1,-j-1]:
                            e=A[R,b]
                            if a>b:
                                v=X**f[R]
                                for k in range(1,K+1):c[k]+=v*e[k-1]
                            else:
                                for k in range(K+1):c[k]+=e[k]
                c=[wt*x for x in c];v=X**f[S]
                for k in range(1,K+1):c[k]+=v*c[k-1]
                A[S,a]=c
    C=[Q(0)]*(K+1);S=N-1
    for a in list(range(1,n+1))+list(range(-n,0)):
        c=A[S,a]
        if a<0:
            v=X**f[S]
            for k in range(1,K+1):C[k]+=v*c[k-1]
        else:
            for k in range(K+1):C[k]+=c[k]
    return C

def rational_value(f,d,X,T):
    n=len(d);z=Q(0)
    for p in permutations(range(1,n+1)):
        for s in product((-1,1),repeat=n):
            w=tuple(x*y for x,y in zip(p,s));S=(1<<n)-1;A=[]
            for a in w:A.append(f[S]);S^=1<<(abs(a)-1)
            A.append(f[0]);D=desc(w)
            wt=prod((-X**(-d[abs(a)-1]) for a in w if a<0),start=Q(1))
            z+=wt*prod((X**A[j]*T for j in D),start=Q(1))/prod((1-X**a*T for a in A),start=Q(1))
    return z

def check():
    rng=Random(520104);c=0;h=0;rec=0;blk=0
    for t in range(90):
        n=rng.randrange(1,6);d=[rng.randrange(1,5) for i in range(n)];X=Q(rng.choice([2,3]));K=3
        f=[0]+[rng.randrange(-5,6) for i in range(1,1<<n)]
        if t%3==0:
            mu=[rng.randrange(3) for i in range(1<<n)]
            f=[S.bit_count()-sum(mu[I] for I in range(1<<n) if I&S) for S in range(1<<n)];d=[1]*n;h+=1
        elif t%3==1:
            m=[rng.randrange(1,6) for i in range(n)]
            f=[sum(d[i]-m[i] for i in range(n) if S>>i&1) for S in range(1<<n)];blk+=1
        p=[profile(f,d,X,k) for k in range(K+1)]
        a=signed(f,d,X,K);b=dp(f,d,X,K)
        assert p==a==b,(f,d,X,p,a,b);c+=1
        if n<=4:
            T=Q(1,7**10)
            assert rational_value(f,d,1/X,1/T)==-X**sum(d)*T*rational_value(f,d,X,T)
            rec+=1
    print('signed/profile/subset-DP comparisons',c,'hypergraphs',h,'blocks',blk,'reciprocity',rec,flush=True)

if __name__=='__main__':check()
