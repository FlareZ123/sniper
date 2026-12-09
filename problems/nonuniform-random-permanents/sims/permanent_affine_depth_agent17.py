import itertools, math, random
rng=random.Random(172313)
def per(A,m):
    n=len(A)
    dp=[0]*(1<<n); dp[0]=1
    for s in range(1,1<<n):
        i=s.bit_count()-1
        dp[s]=sum(A[i][j]*dp[s^(1<<j)] for j in range(n) if (s>>j)&1)%m
    return dp[-1]
def cof(A,i,j,m):
    return per([[a for k,a in enumerate(r) if k!=j] for h,r in enumerate(A) if h!=i],m)
def two_shear(A,v,m):
    n=len(A)
    row=[sum(v[i]*A[i][j] for i in range(n))%m for j in range(n)]
    B=[list(r) for r in A]
    B[0]=[(x+y)%m for x,y in zip(A[0],row)]
    B[1]=[(x-y)%m for x,y in zip(A[1],row)]
    return [[(B[i][j]-v[j]*(B[i][0]-B[i][1]))%m for j in range(n)] for i in range(n)]
def two_deriv(A,v,m):
    n=len(A)
    return sum(cof(A,i,j,m)*((1 if i==0 else -1 if i==1 else 0)*sum(v[k]*A[k][j] for k in range(n))-(A[i][0]-A[i][1])*v[j]) for i in range(n) for j in range(n))%m
def column_diff_coef(B,v,j,m):
    n=len(B[0])
    S=[i for i in range(2,n) if v[i]%m]
    assert j>=2 and j not in S
    ret=0
    for i in S:
        C=[[(row[0]-row[1])%m if k==i else row[k] for k in range(n) if k!=j] for row in B]
        ret-=v[i]*per(C,m)
    return ret%m
nd=0
for mod in [3,5,7,9,25]:
    for n in range(5,9):
        for _ in range(10):
            A=[[rng.randrange(mod) for j in range(n)] for i in range(n)]
            v=[0,0]+[rng.randrange(mod) for j in range(n-2)]
            j=rng.randrange(2,n);v[j]=0
            k=next(i for i in range(2,n) if i!=j);v[k]=(-sum(v)+v[k])%mod
            C=[row[:] for row in A]; C[0][j]=1
            D=[row[:] for row in A]; D[0][j]=0
            w=[sum(v[i]*A[i][j0] for i in range(n))%mod for j0 in range(n)]
            T=[[-x%mod for x in w] if i==0 else [0]*n for i in range(n-1)]
            c_left=per([r[:j]+r[j+1:] for r in T[:1]+A[2:]],mod)
            assert (two_deriv(C,v,mod)-two_deriv(D,v,mod))%mod==(column_diff_coef(A[1:],v,j,mod)+c_left)%mod
            nd+=1
print("two-source derivative coefficients",nd)
def vp_fact(n,p):
    z=0
    while n:
        n//=p;z+=n
    return z
nr=0; nf=0; records={}
for p in [3,5,7,11]:
    for t in range(1,5):
        S=[t*j-vp_fact(j,p) for j in range(5001)]
        record=0; count=0; gap_sum=0
        for n in range(2,len(S)):
            maxprev=record
            gamma=S[n-1]-maxprev
            if gamma>0:
                count+=1; gap_sum+=gamma
                assert gamma<=t
                record=S[n-1]
            if n<=100:
                alphas=[t*k+vp_fact(n-k,p) for k in range(1,n+1)]
                assert (gamma>0)==(alphas[0]<min(alphas[1:]))
                assert min(alphas[1:])-alphas[0]==gamma
                kmax=max(k for k in range(1,n+1) if alphas[k-1]==min(alphas))
                assert kmax<=1+math.log(n,p)/(t-1/(p-1))+1e-10
                nr+=1
                if gamma>0 and n<=11:
                    beta=alphas[0]; a=rng.randrange(1,p)
                    mod=p**(beta+gamma+1)
                    for _ in range(3):
                        B=[[rng.randrange(p**(gamma+1)) for j in range(n)] for i in range(n)]
                        A=[[a+p**t*x for x in row] for row in B]
                        lin=p**t*math.factorial(n-1)*a**(n-1)
                        const=math.factorial(n)*a**n
                        assert per(A,mod)%(p**(beta+gamma))==(const+lin*sum(map(sum,B)))%(p**(beta+gamma))
                        C=[r[:] for r in A]; C[0][0]+=p**t
                        assert (per(C,mod)-per(A,mod))%p**beta==0
                        assert (per(C,mod)-per(A,mod))%p**(beta+1)!=0
                        nf+=1
        assert gap_sum==record
        assert count*t>=record>=S[-2]
        if t==1:assert count==record
        records[(p,t)]=(count,record)
print("record/minimum checks",nr,"affine gap and exact linear fibers",nf)
print(records)
