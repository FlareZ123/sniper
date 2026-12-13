"""Five-row ribbon proof: exact budgets, monotone final margin, finite remainder."""
from fractions import Fraction as F
from math import comb,factorial,isqrt,prod
from itertools import combinations
from collections import Counter
from functools import lru_cache
import argparse,time
I=range(4);FULL=15
X=[1<<i for i in I];Y=[c for c in range(16) if c.bit_count()==2];Z=[FULL^x for x in X]
YY=[(y,tuple(i for i in I if y>>i&1)) for y in Y]
TRIPLE={3,9,12};DISJOINT=[(0,2),(0,3),(1,3)]
FACT=[factorial(i) for i in range(1025)]

def iroot(n,k):
    if n==0:return 0
    if k==2:return isqrt(n)
    a=1<<((n.bit_length()+k-1)//k)
    while True:
        b=((k-1)*a+n//a**(k-1))//k
        if b>=a:return a
        a=b

def radix(K,A,d):
    assert K>=0
    q,r=divmod(K,A**d)
    if q:yield (A,)*d,q
    if not r:return
    b=iroot(r-1,d)+1
    if r==b**d:yield (b,)*d,1;return
    for k in range(d-1,-1,-1):
        c,r=divmod(r,b**k)
        if c:yield (b,)*k+(c,)+(1,)*(d-k-1),1
    assert r==0

def cost(K,A,d):
    if d==1:return ((K+A-1)//A,)
    C=L=Q=0
    for sh,k in radix(K,A,d):
        Q+=k;L+=k*sum(sh)
        if d==3:
            a,b,c=sh;C+=k*(a*b+a*c+b*c)
    return (C,L,Q) if d==3 else (L,Q)

def split(K,n):
    q,r=divmod(K,n)
    return [q+(i<r) for i in range(n)]

def mults(a):
    N=sum(a)+5;fact=FACT if N<len(FACT) else [factorial(i) for i in range(N+1)]
    M=[];mu=[];groups=[]
    for mask in range(16):
        m=0;k=0;d=e=1;g=[]
        for i,v in enumerate(a):
            m+=v;k+=1
            if i==4 or mask>>i&1:
                d*=fact[m+k];e*=fact[m];g.append((m,k));m=k=0
        M.append(fact[N]//d);mu.append(e);groups.append(g)
    return M,mu,groups

def budget(a):
    A=sum(a)
    if A<14:return False
    M,mu,g=mults(a)
    K=[];H=[];B=[]
    for i,x in enumerate(X):
        o=i in (0,3);h,e,f,k,P,S=(6,11,6,30,41,12) if o else (2,5,4,20,29,10)
        n=mu[0]//mu[x];r=h*M[x]-k*n
        if r<0:return False
        C,L,Q=cost(r,A,3);K.append(e*M[x]+P*n+C);H.append(f*M[x]-S*n-L);B.append(M[x]+n+Q)
    rem={y:(2 if y in TRIPLE else 1)*M[y] for y in Y};LC={y:0 for y in Y};QC={y:0 for y in Y}
    for i,x in enumerate(X):
        ys=[y for y in Y if y&x]
        for y,k in zip(ys,split(K[i],3)):
            b=mu[x]//mu[y];C,Q=cost(k,A,2)
            rem[y]-=k*b;LC[y]+=C*b;QC[y]+=Q*b;H[i]+=C;B[i]-=Q
    if min(rem.values())<0 or min(H)<0:return False
    for y in Y:
        C,Q=cost(rem[y],A,2);LC[y]+=C;QC[y]+=Q
    for i in I:B[i]+=cost(H[i],A,1)[0]
    remz=[M[z] for z in Z];QZ=[0]*4;YF={}
    for y in Y:
        i,j=[i for i in I if not y>>i&1];Kj=(3 if y in TRIPLE else 2)*M[y]+LC[y];YF[y]=M[y]-QC[y]
        # Offload 2% of the two outer-to-inner disjoint-pair debts.
        if (i,j)==(0,2):k=12*Kj//25
        elif (i,j)==(1,3):k=Kj-12*Kj//25
        else:k=Kj//2
        for l,d in ((i,k),(j,Kj-k)):
            b=mu[y]//mu[Z[l]];Q=cost(d,A,1)[0]
            remz[l]-=d*b;QZ[l]+=Q*b;YF[y]+=Q
    if min(remz)<0:return False
    for i in I:QZ[i]+=cost(remz[i],A,1)[0]
    for i,x in enumerate(X):
        if B[i]<0:continue
        for y,k in zip((y for y in Y if y&x),split(B[i],3)):
            YF[y]-=k*(mu[x]//mu[y])
    if min(YF.values())<0:return False
    n=[mu[z]//mu[FULL] for z in Z];d=[M[z]+QZ[i] for i,z in enumerate(Z)]
    left=M[FULL]-sum(q*b for q,b in zip(d,n));coef=d[:]
    for i,j in DISJOINT:
        y=FULL^X[i]^X[j];k=min(YF[y],M[y]);left+=k*n[i]*n[j];coef[i]-=k*n[j];coef[j]-=k*n[i]
    return left>=0 and min(coef)>=0

def mul1(c,s):return [s*c[i]+(c[i-1] if i else 0) for i in range(len(c))]+[c[-1]]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):c[i+j]+=x*y
    return c
@lru_cache(maxsize=None)
def rise(m):
    if m==0:return (1,)
    return tuple(mul1(rise(m-1),m))
@lru_cache(maxsize=None)
def short(k):
    # Explicit product of (j-t).
    a=[1]
    for j in range(1,k):a=[j*a[i]-(a[i-1] if i else 0) for i in range(len(a))]+[-a[-1]]
    return tuple(a)

def polynomial(a,factor=True):
    M,mu,g=mults(a);L=max(a) if factor else 0;idx=a.index(max(a));A=sum(a);out=[0]*(A+5-L)
    for mask in range(16):
        v=[M[mask]];i=0
        for m,k in g[mask]:
            if factor and i<=idx<i+k:
                for j in range(L+1,m+1):v=mul1(v,j)
            else:v=mul(v,rise(m))
            v=mul(v,short(k));i+=k
        v=[0]*mask.bit_count()+v
        assert len(v)==len(out)
        for j,c in enumerate(v):out[j]+=c
    return out

def carry(f,A):
    d=len(f)-1;R=f[:];levels=[[0]*(d-b+1) for b in range(d+1)]
    for a in range(d+1):
        m=R[a];levels[d-a][a]=m
        for k in range(d-a+1):R[a+k]-=comb(d-a,k)*m
    assert not any(R)
    for b in range(d,0,-1):
        for a,k in enumerate(levels[b]):
            q,r=divmod(k,A);levels[b][a]=r;levels[b-1][a+1]+=(A-1)*q;levels[b-1][a]+=q
    if min(levels[0])<0:return False
    # Independent coefficient reconstruction of every finite carry.
    out=[0]*(d+1)
    for b in range(d+1):
        for a,k in enumerate(levels[b]):
            if k:
                v=[k]
                for _ in range(b):v=mul1(v,1)
                for _ in range(d-a-b):v=mul1(v,A)
                for j,c in enumerate(v):out[a+j]+=c
    assert out==f
    return True

def cert(a):
    if budget(a):return 'budget'
    A=sum(a)
    q=polynomial(a,True)
    if carry(q,A):
        assert mul(q,rise(max(a)))==polynomial(a,False)
        return 'factored-carry'
    if carry(polynomial(a,False),A):return 'full-carry'
    raise AssertionError(('uncovered',a))

def comps(n,k,lo=1):
    if k==1:
        if n>=lo:yield (n,)
    else:
        for v in range(lo,n-(k-1)*lo+1):
            for rest in comps(n-v,k-1,lo):yield (v,)+rest

def finite(limit=42,start=5):
    tot=Counter();t=time.time()
    for A in range(start,limit+1):
        c=Counter()
        for a in comps(A,5):
            if a>a[::-1]:continue
            c[cert(a)]+=1
        tot.update(c);print(A,dict(c),'seconds',round(time.time()-t,2),flush=True)
    print('FINITE PASS',dict(tot),sum(tot.values()),flush=True)
def scalar_checks(N=48):
    A=N-5;Mo=comb(N,2);Mi=comb(N,4);My=Mo*comb(N-2,2);Mz=My*comb(N-4,2)
    so=iroot(Mo,3);si=iroot(Mi,3);qo=isqrt(Mo);qi=isqrt(Mi);qy=isqrt(My)
    b21,b31,b41,b42=F(1,3),F(1,5),F(1,7),F(3,35)
    w=F(2*N-3,2*N-5)**5
    ro=min(F(1,9),F(256,3125)*w);ri=min(F(1,21),F(108,3125)*w)
    ho,hi=F(11,6),F(13,10);assert ho**3>6 and hi**3>2
    assert 30*ro<6 and 20*ri<2
    C=lambda h,s,M,hroot:F(3*h,A)+4*hroot*hroot/s+12*hroot/s**2+F(9,M)
    Ko=11+41*ro+C(6,so,Mo,ho);Ki=5+29*ri+C(2,si,Mi,hi)
    eo=Ko/3+F(1,Mo);ei=Ki/3+F(1,Mi)
    L2=[(b41*eo+b21*ei,2),(b42*eo+b31*ei,1),(2*b41*eo,2),(2*b31*ei,1)]
    assert all(x<y for x,y in L2) and eo<9 and ei<4
    go=F(9,qo)+F(4,Mo);gi=F(6,qi)+F(4,Mi)
    ex=[(2,b41*go+b21*gi),(1,b42*go+b31*gi),(2,2*b41*go),(1,2*b31*gi)]
    LD={h:max(F(2*h,A)+(F(9,2) if h==2 else F(3))/qy+F(4,My)+v for hh,v in ex if hh==h) for h in (1,2)}
    t=(3+LD[2])*b31;p=(2+LD[1])*b21
    assert t/2+F(49,50)*p+(2*b21+b31)/My<1
    assert t+F(13,25)*p+(b21+2*b31)/My<1
    H=max(6+2*Ko/A+3*go,4+2*Ki/A+3*gi)
    HL=min(6-12*ro-F(18,A*A)-6*ho/so**2-F(9,Mo),4-10*ri-F(6,A*A)-6*hi/si**2-F(9,Mi))
    assert HL>0
    B=max(1+ro+F(6,A**3)+F(4,Mo)+H/A,1+ri+F(2,A**3)+F(4,Mi)+H/A)
    Y=1-F(2,A*A)-F(2,My)-F(4,3*Mo)-(B/3+F(1,Mo))*max(b41+b21,b42+b31,2*b41,2*b31)
    assert Y>F(3,4)
    lam=1+F(1,A)+F(1,Mz)+F(1,My)
    print('Exact uniform scalar budgets passed.', 'retained Y lower',Y,flush=True)
    return lam

def margin_check(N=48):
    lam=scalar_checks(N);best=(1,1,None);count=0
    al={(a,b):(a*b,(a+b-1)*(a+b)) for a in range(2,N-7) for b in range(2,N-7) if a+b<=N-6}
    for ps in comps(N,5,2):
        v=[al[x,y] for x,y in zip(ps,ps[1:])];num=[x for x,y in v];den=[y for x,y in v];P=prod(den)
        S=sum(num[i]*(P//den[i]) for i in range(4));T=sum(num[i]*num[j]*(P//(den[i]*den[j])) for i,j in DISJOINT)
        m=4*lam.denominator*P-4*lam.numerator*S+3*lam.denominator*T;z=4*lam.denominator*P
        assert m>0,(ps,F(m,z))
        if m*best[1]<best[0]*z:best=(m,z,ps)
        count+=1
    assert count==comb(N-6,4)
    print('MARGIN PASS',count,'minimum',F(*best[:2]),'at',best[2],flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--limit',type=int,default=42);ap.add_argument('--start',type=int,default=5);ap.add_argument('--margin-only',action='store_true');args=ap.parse_args()
    margin_check()
    if not args.margin_only:finite(args.limit,args.start)
