from pair_profile_agent7 import unrooted, splits, submasks
from collections import Counter
from fractions import Fraction
from math import comb
import random


def inv1(F,N):
    g={}
    for u in range(1,N+1):
        g[u]=comb(N-1,u-1)*(F[u]-sum(Fraction(comb(u-1,v-1)*g[v],comb(N-1,v-1)) for v in range(1,u)))
    return g


def check(shape,seed):
    n,edges=splits(shape);full=(1<<n)-1;m=n//2
    rng=random.Random(seed)
    p=[rng.randint(1,12) for _ in range(n)]
    sides=[];small=[];central=[]
    for S in edges:
        a=S.bit_count()
        if a>n-a: S^=full;a=n-a
        if a==1: w=p[S.bit_length()-1]
        else: w=rng.randint(1,12)
        sides += [(S,w),(full^S,w)]
        if 2*a==n: central.append((S,w))
        else: small.append((S,w))
    sizes=[S.bit_count() for S,w in small if S.bit_count()>1]+[m]*len(central)
    if len(set(sizes))!=len(sizes):return False
    D=[sum(w for S,w in sides if S&A==S) for A in range(1<<n)]
    Y=[sum(w for S,w in small if S&A==S) for A in range(1<<n)]
    W=Counter()
    for S,w in sides: W[S.bit_count()]+=w
    for r in range(1,n):
        P=sum(x**r for x in p)
        F={j:Fraction(sum(sum(p[i]**r for i in range(n) if A>>i&1)*D[A]
                          for A in range(1<<n) if A.bit_count()==j),j*comb(n,j))*n for j in range(1,n+1)}
        B=inv1(F,n); A={1:sum(x**(r+1) for x in p)}
        for u in range(2,n+1): A[u]=A[u-1]+B[u]-P*W[u-1]
        direct=Counter()
        for S,w in sides:
            direct[S.bit_count()]+=w*sum(p[i]**r for i in range(n) if S>>i&1)
        assert all(v==direct[u] for u,v in A.items())
        if not central or r>m:continue
        C,w=central[0]
        J=lambda A:int(A in (C,full^C))
        # Extract conditional B' from actual mixed moments, not from explicit J.
        def moment(j,k,which):
            v=0
            for B0 in range(1<<n):
                if B0.bit_count()!=m:continue
                for T in submasks(B0):
                    if T.bit_count()!=j:continue
                    P1=sum(p[i]**r for i in range(n) if T>>i&1)
                    v+=P1*((D[T]*D[B0] if j<m else D[B0]**k) if which==0 else (Y[T]*Y[B0] if j<m else Y[B0]**k))
            return Fraction(v,j*comb(n,m)*comb(m,j))
        Fp={}
        for j in range(1,m+1):
            if j<m: f=(moment(j,1,0)-moment(j,1,1))/w
            else: f=(moment(j,2,0)-moment(j,2,1)-w*(moment(j,1,0)-moment(j,1,1)))/(2*w)
            Fp[j]=comb(n,m)*m*f
        Bp=inv1(Fp,m)
        for S,v in small:
            a=S.bit_count()
            if a<2:continue
            H=C if S&C==S else full^C
            expected=sum(p[i]**r for i in range(n) if H>>i&1)
            got=(A[a]+Bp[a+1]-(A[a+1] if a+1<m else 0))/v
            assert got==expected,(shape,r,a,got,expected)
    return True


def gram_case(n,p):
    m=n//2; C=(1<<m)-1; full=(1<<n)-1; H=[C,full^C];w=3
    Y=[sum(p[i] for i in range(n) if A>>i&1) for A in range(1<<n)]
    D=[v+w*int(A in H) for A,v in enumerate(Y)]
    def conditional_monomial(r,s):
        # E[Y_1^r Y_2^s J], recover from mixed raw moments.
        if m>2:
            v=0
            for B in range(1<<n):
                if B.bit_count()!=m:continue
                for T in submasks(B):
                    if T.bit_count()!=2:continue
                    v+=sum(p[i]**r for i in range(n) if T>>i&1)*Y[T]**s*(D[B]-Y[B])
            return Fraction(v,w*comb(n,m)*comb(m,2)*2)
        R={}
        for h in range(s+1):
            k=h+1
            val=Fraction(sum(sum(p[i]**r for i in range(n) if B>>i&1)*(D[B]**k-Y[B]**k)
                             for B in range(1<<n) if B.bit_count()==m),m*comb(n,m))
            R[h]=(val-sum(comb(k,t)*w**(k-t)*R[t] for t in range(h)))/(k*w)
        return R[s]
    for r in range(1,m):
        for s in range(1,m+1):
            z=sum(comb(s,k)*(-1)**(s-k)*conditional_monomial(r+s-k,k) for k in range(s+1))
            G=z*comb(n,m)*m*(m-1)+sum(x**(r+s) for x in p)
            expect=sum(sum(p[i]**r for i in range(n) if h>>i&1)*sum(p[i]**s for i in range(n) if h>>i&1) for h in H)
            assert G==expect,(n,p,r,s,G,expect)

if __name__=='__main__':
    c=0
    for n in range(3,10):
        for sh in unrooted(n):
            if check(sh,n*1000+c): c+=1
    print('unique weighted shapes',c)
    rng=random.Random(2747)
    for n in (4,6,8,10):
        for k in range(10): gram_case(n,[rng.randint(1,12) for _ in range(n)])
    gram_case(4,[1,4,2,3]) # equal first sums, unequal second
    gram_case(6,[1,4,4,2,2,5]) # equal first two sums, unequal third
    print('gram checks 42 PASS')
