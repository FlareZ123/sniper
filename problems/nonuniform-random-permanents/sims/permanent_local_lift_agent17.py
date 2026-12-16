import random,itertools, math
from collections import Counter
rng=random.Random(172049)
def per(A,m):
    n=len(A); assert all(len(r)==n for r in A)
    dp=[0]*(1<<n);dp[0]=1
    for s in range(1,1<<n):
        i=s.bit_count()-1
        dp[s]=sum(A[i][j]*dp[s^(1<<j)] for j in range(n) if (s>>j)&1)%m
    return dp[-1]
def cof(A,i,j,m):
    return per([[a for k,a in enumerate(r) if k!=j] for h,r in enumerate(A) if h!=i],m)
def shear(A,v,m):
    n=len(A)
    B=[list(row) for row in A]
    B[0]=[(A[0][j]+sum(v[i]*A[i][j] for i in range(1,n)))%m for j in range(n)]
    return [[(B[i][j]-v[j]*B[i][0])%m for j in range(n)] for i in range(n)]
def deriv(A,v,m):
    n=len(A)
    return sum(cof(A,i,j,m)*((sum(v[k]*A[k][j] for k in range(1,n)) if i==0 else 0)-A[i][0]*v[j]) for i in range(n) for j in range(n))%m
def derivative_coef(A,v,j,m):
    n=len(A); S=[i for i in range(1,n) if v[i]%m]
    assert j>0 and j not in S
    ret=0
    for i in S:
        B=[[A[h][0] if k==i else A[h][k] for k in range(n) if k!=j] for h in range(1,n)]
        ret-=v[i]*per(B,m)
    return ret%m
nd=0
for q in [3,5,7,9,25]:
    for n in range(3,8):
        for _ in range(10):
            A=[[rng.randrange(q) for j in range(n)] for i in range(n)]
            v=[0]+[rng.randrange(q) for i in range(n-1)]
            j=rng.randrange(1,n);v[j]=0
            B=[row[:] for row in A];B[0][j]=0
            C=[row[:] for row in A];C[0][j]=1
            assert (deriv(C,v,q)-deriv(B,v,q))%q==derivative_coef(A,v,j,q)
            nd+=1
print("derivative coefficients",nd)
nf=0
for p,m in [(3,9),(3,27),(5,25),(5,125)]:
    for n,ell in [(3,1),(4,2)]:
        for _ in range(8):
            A=[[rng.randrange(m) for j in range(n)] for i in range(n)]
            v0=[0]+[rng.randrange(p) for j in range(ell)]+[0]*(n-1-ell)
            B=shear(A,v0,m)
            good=[]
            for j in range(1,ell+1):
                u=[0]*n;u[j]=1
                if deriv(B,u,p)%p:good.append(j)
            if not good: continue
            j=good[0]
            vals=[]
            for w in range(m//p):
                v=v0[:];v[j]+=p*w
                vals.append(per(shear(A,v,m),m))
            assert len(set(vals))==m//p and all((z-vals[0])%p==0 for z in vals)
            nf+=1
print("unit derivative fibers",nf)
def add(a,b,p=3):return tuple((x+y)%p for x,y in zip(a,b))
def mul(a,b,p=3):
    return (a[0]*b[0]%p,(a[0]*b[1]+a[1]*b[0])%p,(a[0]*b[2]+a[2]*b[0])%p,(a[0]*b[3]+a[1]*b[2]+a[2]*b[1]+a[3]*b[0])%p)
x=(0,1,0,0);y=(0,0,1,0);xy=mul(x,y)
def f(a,b):
    return add(add(mul(x,a),mul(y,b)),mul(xy,add(mul(a,a),mul(b,b))))
nf2=0
for a0,b0 in itertools.product(range(3),repeat=2):
    vals=Counter(f((a0,*v),(b0,*w)) for v in itertools.product(range(3),repeat=3) for w in itertools.product(range(3),repeat=3))
    assert len(vals)==3 and set(vals.values())=={3**5}
    assert set((v[0],v[1],v[2]) for v in vals)=={(0,a0,b0)}
    nf2+=1
print("nonprincipal module fibers",nf2)
def vp_fact(n,p):
    z=0
    while n:
        n//=p;z+=n
    return z
nv=0;na=0
for p in [3,5,7,11]:
    for e in range(1,5):
        n=p**e;v=vp_fact(n-1,p)+1
        for k in range(2,n+1):
            assert k+vp_fact(n-k,p)>=v+1
            nv+=1
        if n>11:continue
        mod=p**(v+1)
        for _ in range(10):
            B=[[rng.randrange(mod//p) for j in range(n)] for i in range(n)]
            A=[[1+p*x for x in row] for row in B]
            S=sum(map(sum,B))
            tr=sum(A[i][j]*A[j][i] for i in range(n) for j in range(n))
            assert ((tr-n*n)//p*pow(2,-1,p))%p==S%p
            assert per(A,mod)==(math.factorial(n)+p*math.factorial(n-1)*S)%mod
            na+=1
print("valuation inequalities",nv,"affine examples",na)
