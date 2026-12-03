"""Exact diagnostics for the analytic skew-radix proof; standard library only."""
from math import isqrt

def block_params(L,d):
    r=(-L-1)%d
    if not 2<=r<=d-3 or (2*r+1)%d==0:return None
    b=2*d-1-r; k=(L-1-2*b-r)//d
    if k<1:return None
    assert L-1==2*b+k*d+r
    return d,r,b,k

def choose_block(L):
    start=isqrt(L)+1
    for d in range(start,2*start+1):
        p=block_params(L,d)
        if p:return p
    raise ValueError(f'no block in interval: {L}')

def skew_T(p):
    d,r,b,k=p
    return (set(range(d))-{r})|{b+j*d for j in range(k+1)}

def check_block(L,p):
    T=skew_T(p); P=L-1
    W=[5]*L; W[0]=0; curr={0}
    for i in range(1,5):
        curr={a+t for a in curr for t in T if a+t<L}
        for x in curr:W[x]=min(W[x],i)
    assert all(W[x]+W[P-x]==4 for x in range(L))
    for x in range(L):
        for t in T:
            h,y=divmod(x+t,L)
            assert W[y]+h<=W[x]+(t!=0)
    d,r,b,k=p; E=sorted({0,P-r}|{b+j*d for j in range(k+1)})
    assert all(W[x]+W[P-r-x]<=2 for x in E)
    assert all(v-u<=2*d for u,v in zip(E,E[1:]))

def cube_floor(n):
    a,b=0,n+1
    while b-a>1:
        mid=(a+b)//2
        if mid**3<=n:a=mid
        else:b=mid
    return a

def construct(ell,n):
    assert ell>=4 and ell%2==0
    m=ell+1; R=n//2+ell if n%2==0 else (n+ell-1)//2
    if ell==4:
        a=cube_floor(n); J=a-(a-1)%m
        L=(R-m*(J+1))//(ell*J); L-=(L+R)%m
        factors=[(J,'axis'),(L,'skew')]
    else:
        F=(m+1)**((ell-6)//2)
        cmin=8*(isqrt(isqrt(n))+1)+4
        num=R-m*cmin; den=ell*F
        if num<=0:raise ValueError('small n')
        A=isqrt((4*num+den-1)//den)
        if A*A*den<4*num:A+=1
        A+=(1-R-A)%m
        lo=0;hi=((A//2-1)//m)+1
        while hi-lo>1:
            mid=(lo+hi)//2; b0=1+m*mid
            if b0*(A-b0)*den<=num:lo=mid
            else:hi=mid
        L0=1+m*lo;L1=A-L0
        assert L0*L1*den<=num and L1>=L0
        factors=[(L0,'skew'),(L1,'skew')]+[(m+1,'axis')]*((ell-6)//2)
    H=1; T={0}; first_params=None
    for i,(L,kind) in enumerate(factors):
        if kind=='skew':
            par=choose_block(L); t=skew_T(par)
            if i==0:first_params=par
        else:t=set(range(L-1))
        T.update(H*x for x in t);H*=L
    c=(R-ell*H)//m
    assert R==ell*H+m*c
    if ell==4:assert c>=factors[0][0]+1
    else:assert c>=2*first_params[0]+1
    P=H-1; M=P+c; X=set(range(c))|{M-t for t in T}
    if n%2==0:S={(n//2+x)%n for x in X}|{(n//2-x)%n for x in X}
    else:S={(2*x+1)%n for x in X}|{(-2*x-1)%n for x in X}
    return S,factors,c

def exact(ell,n,S):
    assert 0 not in S and S=={(-s)%n for s in S}
    mask=(1<<n)-1; bits=1
    for _ in range(ell):
        nb=0
        for s in S:nb|=((bits<<s)|(bits>>(n-s)))&mask
        bits=nb
    target=mask^sum(1<<s for s in S)
    assert bits==target,(ell,n,len(S),(bits^target).bit_count())

if __name__=='__main__':
    count=0
    for L in range(10,250):
        for d in range(4,min(22,L//3+1)):
            p=block_params(L,d)
            if p:check_block(L,p);count+=1
    print('Exact skew blocks:',count)
    count=0
    for ell, ns in [(4,[30000,30001,100000,100001,1000000,1000001]),(6,[1000000,1000001,2000000,2000001]),(8,[1000000,1000001,2000000,2000001])]:
        for n in ns:
            S,f,c=construct(ell,n);exact(ell,n,S);count+=1
            print('PASS',ell,n,len(S),f,c,flush=True)
    print('Exact cyclic groups:',count)
