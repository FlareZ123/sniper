"""Polynomial-time rational load test and exact integer witnesses.
The width-independent criterion is proved analytically in the manuscript.
"""
from fractions import Fraction as F
from math import factorial, comb, prod
from collections import Counter
import random, argparse

def rising(a,k):return prod(range(a,a+k))
def ceildiv(a,b):return -(-a//b)
def width(p,x,i,j):return sum(p[i:j])-sum(x[i:j-1])
def valid(p,x):
    return len(x)==len(p)-1 and len(p)>=2 and all(1<=x[i]<=min(p[i],p[i+1]) for i in range(len(x))) and all(x[i-1]+x[i]<=p[i]+1 for i in range(1,len(p)-1)) and sum(p)-sum(x)>=2

def edge(p,x,i,j,k):
    a,b=width(p,x,i,j),width(p,x,j,k);s,t=j-i,k-j;o=x[j-1];c=a+b-o
    e=F(factorial(s+t-1)*rising(a,s)*rising(b,t),factorial(s-1)*factorial(t-1)*rising(c,s+t))
    a,b=max(a,b),min(a,b);m=b-o
    E=F(0) if o==1 else min(F(m),F(o,a-o-1)) if a>o+1 else F(m)
    return e,e*E

def load_dp(p,x):
    assert valid(p,x)
    r=len(p);H={};J={}
    for k in range(1,r+1):
        H[0,k]=J[0,k]=F(0)
        for j in range(1,k):
            a=[];b=[]
            for i in range(j):
                e,f=edge(p,x,i,j,k);a.append(H[i,j]+e);b.append(J[i,j]+f)
            H[j,k]=max(a);J[j,k]=max(b)
    return max(H[i,r] for i in range(r)),max(J[i,r] for i in range(r))

def load_direct(p,x):
    r=len(p);rho=F(0);tau=F(0)
    for mask in range(1<<(r-1)):
        cuts=[0]+[j+1 for j in range(r-1) if mask>>j&1]+[r]
        e=f=F(0)
        for i,j,k in zip(cuts,cuts[1:],cuts[2:]):
            a,b=edge(p,x,i,j,k);e+=a;f+=b
        rho=max(rho,e);tau=max(tau,f)
    return rho,tau

def bound(p,x):
    rho,tau=load_dp(p,x);N=sum(p)
    return sum(F(2**s,factorial(s))*(rho**s+s*tau*rho**(s-1)/N) for s in range(1,len(p),2))

def scalar_checks():
    y=F(2,11)
    assert 1+y+y*y/(2*(1-y/3))<F(6,5)
    x=F(48,55);S=x+x**3/(6*(1-x*x/20));C=1+x*x/(2*(1-x*x/12));T=F(24,55)*F(2,29)/18
    assert S+2*T*C<1
    x=F(4,5);S=x+x**3/(6*(1-x*x/20));C=1+x*x/(2*(1-x*x/12));T=(F(2,15)+F(1,15*118))/2040
    assert S+2*T*C<1

def submasks(mask):
    c=mask
    while True:
        yield c
        if not c:break
        c=(c-1)&mask

def positions(r,mask):
    pos={};start=0
    for i in range(r-1):
        if mask>>i&1:start=i+1
        else:pos[i]=i-start+1
    return pos

def coefficient(r,C,D):
    assert C&D==C
    return prod(h+bool(D>>i&1) for i,h in positions(r,C).items())

def words_data(p,x,mask):
    r=len(p);word=[];parts=[];start=0
    for end in range(1,r+1):
        if end==r or mask>>(end-1)&1:
            w=width(p,x,start,end);word.extend(range(1,w));parts.append(w+end-start-1)
            for i in range(start,end-1):word.extend(range(1,x[i]));parts.append(x[i]-1)
            start=end
    N=sum(p);M=1
    for a in parts:M*=comb(N,a);N-=a
    assert N==0
    return tuple(sorted(word)),M,coefficient(r,mask,mask)

def transfer(low,high,K,A,witness=False):
    L,H=Counter(low),Counter(high);common=tuple(sorted((L&H).elements()))
    l=tuple(sorted((L-H).elements()));h=tuple(sorted((H-L).elements()))
    assert len(l)==len(h) and all(0<a<=b<=A for a,b in zip(l,h))
    n=K;D=Counter()
    for i,(a,b) in enumerate(zip(l,h)):
        m=ceildiv(n*b,a);count=m-n;slope=m*a-n*b
        assert 0<=slope<=A*count
        if witness and count:
            q,r=divmod(slope,count);rest=common+l[:i]+h[i+1:]
            if count-r:D[tuple(sorted(rest+(q,)))]+=count-r
            if r:D[tuple(sorted(rest+(q+1,)))]+=r
        n=m
    return n,D

def certificate(p,x,witness=False):
    assert valid(p,x)
    r=len(p);q=r-1;A=sum(p)-sum(x)-1;N=sum(p);data=[words_data(p,x,C) for C in range(1<<q)]
    out=Counter();paid=0
    def emit(U,c,extra):
        assert c>=0
        if witness and c:
            word=tuple(sorted(U+extra));assert len(word)==N and 0<=word[0] and word[-1]<=A
            out[word]+=c
    for D,(UD,MD,hD) in enumerate(data):
        extra=(0,)*(D.bit_count()+1)+(1,)*(q-D.bit_count());rem=hD*MD
        for C in submasks(D):
            if C==D:continue
            UC,MC,hC=data[C];K=coefficient(r,C,D)*MC
            diff=D^C
            if diff.bit_count()%2==0:
                emit(UC,K,extra);continue
            # Minimize integer transport count over all refinement paths.
            n={C:K};par={}
            for E in sorted((C|a for a in submasks(diff)),key=int.bit_count):
                if E==C:continue
                best=None
                for i in range(q):
                    if (E^C)>>i&1:
                        B=E^(1<<i)
                        cost,_=transfer(data[E][0],data[B][0],n[B],A)
                        if best is None or cost<best:best=cost;par[E]=B
                n[E]=best
            rem-=n[D];paid+=1
            if witness:
                E=D
                while E!=C:
                    B=par[E];cost,terms=transfer(data[E][0],data[B][0],n[B],A,True);assert cost==n[E]
                    for U,c in terms.items():emit(U,c,extra)
                    E=B
        assert rem>=0,(p,x,D,rem)
        emit(UD,rem,extra)
    return out,paid

def det_value(p,x,t):
    r=len(p);lam=[0]*r;mu=[0]*r;lam[-1]=p[-1]
    for i in range(r-2,-1,-1):mu[i]=lam[i+1]-x[i];lam[i]=mu[i]+p[i]
    mat=[]
    for i in range(r):
        row=[]
        for j in range(r):
            l=lam[i]-mu[j]-i+j;h=t+lam[i]-mu[j]-1
            row.append(comb(h,l) if h>=l>=0 else 0)
        mat.append(row)
    # Subset DP determinant, O(r*2^r), using sign of appended column.
    dp={0:1}
    for i in range(r):
        nd={}
        for mask,c in dp.items():
            for j in range(r):
                if not mask>>j&1:
                    new=mask|(1<<j);sgn=(-1)**((mask>>(j+1)).bit_count())
                    nd[new]=nd.get(new,0)+sgn*c*mat[i][j]
        dp=nd
    return factorial(sum(p))*dp[(1<<r)-1]

def family(r,balanced=False):
    L=40*r if balanced else ceildiv(11*r,2)
    p=[8,8] if balanced else [4]
    while len(p)<r:p.append(L*(1+sum(p)))
    x=[p[i]//2 for i in range(r-1)]
    if balanced:x[0]=2
    return p,x

def run(trials,seed):
    scalar_checks();rng=random.Random(seed);passed=0;direct=0;replays=0;payments=0;words=0;nonribbon=0;witnesses=0
    for r in range(3,13):
        for balanced in (False,True):
            p,x=family(r,balanced);assert bound(p,x)<1
    for _ in range(trials):
        r=rng.randint(2,6);p=[rng.randint(2,50) for _ in range(r)]
        x=[rng.randint(1,min(p[i],p[i+1])) for i in range(r-1)]
        if not valid(p,x):continue
        assert load_dp(p,x)==load_direct(p,x);direct+=1
        if bound(p,x)>1:continue
        passed+=1;nonribbon+=max(x)>1
        verify=witnesses<60 and r<=5
        out,n=certificate(p,x,verify);payments+=n
        if verify:
            witnesses+=1;words+=len(out)
            for t in (r,r+1,r+3):
                assert sum(c*prod(t+s for s in w) for w,c in out.items())==det_value(p,x,t),(p,x,t)
                replays+=1
    print('PASS 20 unbounded-family diagnostics; random trials',trials,'DP comparisons',direct,'criterion passes',passed,'nonribbon',nonribbon,'integer payments',payments,'witnesses',witnesses,'determinant evaluations',replays,'compressed words',words)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=2000);ap.add_argument('--seed',type=int,default=86);args=ap.parse_args();run(args.trials,args.seed)
