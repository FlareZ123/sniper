from math import comb, factorial
from fractions import Fraction
from functools import lru_cache
import random

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def beta(p,q):
    assert p>=0 and q>=0
    return Fraction(factorial(p)*factorial(q),factorial(p+q+1))

def connected(lam,mu):
    m=mu+(0,)*(len(lam)-len(mu))
    return all(x>y for x,y in zip(lam,m)) and all(lam[i+1]>=m[i] for i in range(len(lam)-1))

def cofactors(lam,mu):
    r,s=len(lam),len(mu); n=r-1
    source=mu+(1,)*(n-s)
    T=[[C(lam[i+1]-source[j]+i-j,lam[i+1]-source[j]) if i>=j else 0 for j in range(n)] for i in range(n)]
    assert all(T[i][i]==1 for i in range(n))
    U=[[0]*n for _ in range(n)]
    for i in range(n):
        U[i][i]=1
        for j in range(i):
            U[i][j]=-sum(T[i][k]*U[k][j] for k in range(j,i))
            assert U[i][j]*(-1)**(i-j)>=0
    return U

def new_formula(lam,mu,check=True):
    assert connected(lam,mu)
    a,r,s=lam[0],len(lam),len(mu); d=r-s
    if d==0:
        L=a-mu[-1]
        return beta(L-r,r-1)
    if d==1:
        return beta(a-s-1,s)
    m=d-1;U=cofactors(lam,mu)
    N=[sum(abs(U[j][i]) for j in range(s,r-1)) for i in range(r-1)]
    if check:
        # Bernstein certificate: pad each stopping history to B trials.
        B=lam[1]
        for j in range(s,r-1):
            counts=[0]*(B+1)
            for i in range(j+1):
                f=j-i;q=lam[i+1]-f
                assert q>=1
                for h in range(q,B-f+1):
                    counts[h]+=abs(U[j][i])*C(B-q-f,h-q)
            assert all(v<=C(B,h) for h,v in enumerate(counts)),(lam,mu,j,counts)
    b=beta(s+m,a-r)
    for i,n in enumerate(N):
        q=lam[i+1]+i-s;f=r-i-2
        assert q>=m
        b-=n*(2*beta(s+q+1,a-r+f)-beta(s+q,a-r+f))
    assert b>0,(lam,mu,b)
    return b

def old_moment(lam,mu):
    a,r,s=lam[0],len(lam),len(mu)
    if r-s<2: return new_formula(lam,mu)
    e=[0]*r
    for j in range(r-2,-1,-1):
        e[j+1]=(0 if j<s else (-1)**j)-sum(e[i]*(C(lam[i]-mu[j]+i-j-1,lam[i]-mu[j]) if j<s else C(lam[i]+i-j-2,lam[i]-1)) for i in range(j+2,r))
    J=[(-1)**(s+k)*C(s+k,k)*sum(e[i]*C(lam[i]+i-1,lam[i]-1-k) for i in range(1,r)) for k in range(lam[1])]
    assert sum(J)==1
    M=beta(s,a-s-1)
    return M*(1+sum(v*(Fraction(a,a+k)-Fraction(2*(a-s),a+k+1)) for k,v in enumerate(J)))

def literal(lam,mu):
    cells=[(i,i+j) for i,L in enumerate(lam) for j in range(mu[i] if i<len(mu) else 0,L)]
    n=len(cells);pred=[sum(1<<j for j,(u,v) in enumerate(cells) if j!=i and u<=x and v<=y) for i,(x,y) in enumerate(cells)]
    allmask=(1<<n)-1
    @lru_cache(None)
    def go(mask,last):
        if mask==allmask:return (1,)
        out=[0]*(n-mask.bit_count()+1)
        for i in range(n):
            if mask>>i&1 or pred[i]&~mask:continue
            for d,c in enumerate(go(mask|1<<i,i)):
                out[d+(i<last)]+=c
        return tuple(out)
    h=go(0,-1)
    return sum(c*(-1)**j*beta(j,n-1-j) for j,c in enumerate(h) if c and j<n)

def inners(lam):
    def rec(pre,i):
        yield tuple(pre)
        if i>=len(lam):return
        hi=min(lam[i]-1,lam[i+1] if i+1<len(lam) else lam[i]-1, pre[-1]-1 if pre else lam[0])
        for v in range(1,hi+1):yield from rec(pre+[v],i+1)
    yield from rec([],0)

nsmall=nlarge=nliteral=0
for a in range(1,9):
    for mask in range(1<<(a-1)):
        lam=(a,)+tuple(j for j in range(a-1,0,-1) if mask>>(j-1)&1)
        for mu in inners(lam):
            b=new_formula(lam,mu)
            assert b==old_moment(lam,mu),(lam,mu,b,old_moment(lam,mu))
            nsmall+=1
            if sum(lam)-sum(mu)<=15:
                assert b==literal(lam,mu),(lam,mu,b,literal(lam,mu))
                nliteral+=1
rng=random.Random(701210)
for _ in range(500):
    r=rng.randint(2,25);lam=tuple(sorted(rng.sample(range(1,151),r),reverse=True));s=rng.randrange(r+1)
    mu=[]
    for i in range(s):
        hi=min(lam[i]-1,lam[i+1] if i+1<r else lam[i]-1,mu[-1]-1 if mu else lam[0])
        if hi<1:break
        mu.append(rng.randint(1,hi))
    mu=tuple(mu)
    b=new_formula(lam,mu)
    assert b==old_moment(lam,mu),(lam,mu,b,old_moment(lam,mu))
    nlarge+=1
print('PASS',nsmall,'exhaustive connected shapes; ',nliteral,'literal linear-extension checks; ',nlarge,'larger random shapes; exact Bernstein stopping and moment comparisons')
