"""Exact five-row integral shift witnesses; no external dependencies.
Proof uses rational uniform budgets and disjoint-pair refunds.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations, permutations
from math import comb, factorial, prod
import random,argparse

def H(n):return tuple(range(1,n))
def ceildiv(a,b):return -(-a//b)
def multin(n,parts):
    z=1
    for a in parts:z*=comb(n,a);n-=a
    assert n==0
    return z

def data(p,x,cuts):
    word=[];parts=[];start=0
    for end in range(1,6):
        if end==5 or end in cuts:
            w=sum(p[start:end])-sum(x[start:end-1]);word.extend(H(w));parts.append(w+end-start-1)
            for i in range(start,end-1):word.extend(H(x[i]));parts.append(x[i]-1)
            start=end
    assert len(word)==sum(p)-5
    return tuple(sorted(word)),multin(sum(p),parts)

def transport(low,high,K,A,witness=False):
    L,Hh=Counter(low),Counter(high);common=tuple(sorted((L&Hh).elements()))
    l=tuple(sorted((L-Hh).elements()));h=tuple(sorted((Hh-L).elements()))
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

def radix(K,A,d):
    """Constant coefficient K, at most d residual products."""
    assert K>=0
    q,r=divmod(K,A**d)
    if q:yield (A,)*d,q
    for k in range(d-1,-1,-1):
        c,r=divmod(r,A**k)
        if c:yield (A,)*k+(c,)+(1,)*(d-k-1),1
    assert r==0

def split(K,n):
    q,r=divmod(K,n)
    return [q+(i<r) for i in range(n)]

def certificate(p,x,witness=False):
    N=sum(p);A=N-sum(x)-1;I=tuple(range(1,5));whole=frozenset(I)
    assert len(p)==5 and len(x)==4 and min(x)>=1
    assert all(8*x[i]<=min(p[i],p[i+1]) for i in range(4)) or (A>=256 and all(6*x[i]<=min(p[i],p[i+1]) for i in range(4)))
    info={frozenset(c):data(p,x,c) for k in range(5) for c in combinations(I,k)}
    W,MW=info[frozenset()];T,MT=info[whole]
    X={i:info[frozenset([i])] for i in I}
    Y={frozenset(c):info[frozenset(c)] for c in combinations(I,2)}
    Z={i:info[whole-{i}] for i in I}
    out=Counter()
    def emit(U,extra,c):
        assert c>=0
        if witness and c:
            word=tuple(sorted(U+extra));assert len(word)==N and 0<=word[0] and word[-1]<=A
            out[word]+=c
    def emitD(D,extra,other=(),c=1):
        if witness:
            for U,b in D.items():emit(U+other,extra,b*c)
    def lift(U,K,d):
        """Return higher homogeneous coefficients (elementary symmetric sums)."""
        tot=[0]*(d+1)
        for sh,k in radix(K,A,d):
            emit(U,(0,)*(5-d)+sh,k)
            for e in range(d+1):tot[e]+=k*sum(prod(v) for v in combinations(sh,d-e))
        assert tot[0]==K
        return tot
    def debt_lift(V,U,K,d):
        """Return donor costs and returned coarse coefficients."""
        pos=[0]*(d+1);neg=[0]*(d+1)
        for sh,k in radix(K,A,d):
            n,D=transport(V,U,k,A,witness);emitD(D,(0,)*(5-d)+sh)
            for e in range(d+1):
                b=sum(prod(v) for v in combinations(sh,d-e));pos[e]+=n*b;neg[e]+=k*b
        assert neg[0]==K
        return pos,neg
    # Base and degree-one lift.
    emit(W,(0,1,2,3,4),MW)
    K={};XP={};XD={}
    for i,(U,M) in X.items():
        outer=i in (1,4);sh=(1,5,6) if outer else (1,4,5)
        h,e,f=(6,11,6) if outer else (2,5,4)
        n,D=transport(U,W,MW,A,witness);emitD(D,(0,0)+sh)
        r=h*M-prod(sh)*n;assert r>=0,(p,x,'A1',i)
        _,C,L,Q=lift(U,r,3)
        K[i]=e*M+sum(prod(v) for v in combinations(sh,2))*n+C
        XP[i]=f*M-sum(sh)*n-L
        XD[i]=M+n+Q
    emit(W,(0,0,0,10,14),MW) # matches 140MW, returns 24MW at degree 3, 1MW at degree 4
    # Degree-two lift.
    YR={D:(2 if D in (frozenset((1,2)),frozenset((1,4)),frozenset((3,4))) else 1)*M for D,(_,M) in Y.items()}
    YC={D:0 for D in Y};YQ={D:0 for D in Y}
    for i,(U,M) in X.items():
        Ds=[D for D in Y if i in D]
        for D,k in zip(Ds,split(K[i],3)):
            V,_=Y[D];pos,neg=debt_lift(V,U,k,2)
            YR[D]-=pos[0];YC[D]+=pos[1];YQ[D]+=pos[2];XP[i]+=neg[1];XD[i]-=neg[2]
    for D,(U,M) in Y.items():
        assert YR[D]>=0,(p,x,'A2',D,YR[D])
        _,C,Q=lift(U,YR[D],2);YC[D]+=C;YQ[D]+=Q
    for i,(U,M) in X.items():
        assert XP[i]>=0,(p,x,'A3 positive X',i)
        _,Q=lift(U,XP[i],1);XD[i]+=Q
    # Degree-three lift.
    ZR={i:M for i,(_,M) in Z.items()};ZQ={i:0 for i in Z};YF={}
    for D,(U,M) in Y.items():
        g=3 if D in (frozenset((1,2)),frozenset((1,4)),frozenset((3,4))) else 2
        js=[j for j in I if j not in D];Kj=g*M+YC[D];YF[D]=M-YQ[D]
        for j,k in zip(js,split(Kj,2)):
            V,_=Z[j];pos,neg=debt_lift(V,U,k,1)
            ZR[j]-=pos[0];ZQ[j]+=pos[1];YF[D]+=neg[1]
    for j,(U,M) in Z.items():
        assert ZR[j]>=0,(p,x,'A3',j,ZR[j])
        _,Q=lift(U,ZR[j],1);ZQ[j]+=Q
    # Degree-four: first pay X from Y.
    for i,(U,M) in X.items():
        if XD[i]<0:emit(U,(0,)*5,-XD[i]);continue
        Ds=[D for D in Y if i in D]
        for D,k in zip(Ds,split(XD[i],3)):
            V,_=Y[D];n,d=transport(V,U,k,A,witness);emitD(d,(0,)*5);YF[D]-=n
    assert all(c>=0 for c in YF.values()),(p,x,'A4 X',YF)
    # Local multinomial transport for single removed cuts; disjoint pair refunds.
    local={};rem=MT;coeff={}
    for i,(U,M) in Z.items():
        a,b=p[i-1:i+1];o=x[i-1];c=a+b-o
        low=H(a)+H(b);high=H(c)+H(o)
        u=comb(a+b,a);v=comb(a+b,o-1)
        assert MT%u==0 and M==MT//u*v
        n,D=transport(low,high,v,A,witness)
        q,r=divmod(M+ZQ[i],v);nn,dd=transport(low,high,r,A,witness)
        other=tuple(h for j in range(1,6) if j not in (i,i+1) for h in H(p[j-1]))
        emitD(dd,(0,)*5,other);rem-=q*n+nn;coeff[i]=q
        local[i]=(u,v,n,D,other)
    for i,j in ((1,3),(1,4),(2,4)):
        D=whole-{i,j};_,M=Y[D];u,v,n,d,_=local[i];uu,vv,nn,dd,_=local[j]
        assert MT%(u*uu)==0 and M==MT//(u*uu)*v*vv
        k=min(YF[D],M)//(v*vv);YF[D]-=k*v*vv;rem+=k*n*nn;coeff[i]-=k*nn;coeff[j]-=k*n
        if witness and k:
            other=tuple(h for a in range(1,6) if a not in (i,i+1,j,j+1) for h in H(p[a-1]))
            for U,b in d.items():emitD(dd,(0,)*5,U+other,b*k)
    assert rem>=0 and min(coeff.values())>=0,(p,x,'A4 final',rem,coeff)
    emit(T,(0,)*5,rem)
    for i,(u,v,n,D,other) in local.items():emitD(D,(0,)*5,other,coeff[i])
    for D,(U,M) in Y.items():emit(U,(0,)*5,YF[D])
    emit(W,(0,)*5,3*MW)
    return out

def det_value(p,x,t):
    lam=[0]*5;mu=[0]*5;lam[-1]=p[-1]
    for i in range(3,-1,-1):mu[i]=lam[i+1]-x[i];lam[i]=mu[i]+p[i]
    M=[]
    for i in range(5):
        row=[]
        for j in range(5):
            h=t+lam[i]-mu[j]-1;k=lam[i]-mu[j]-i+j
            row.append(comb(h,k) if h>=k>=0 else 0)
        M.append(row)
    return factorial(sum(p))*sum((-1)**sum(s[i]>s[j] for i in range(5) for j in range(i+1,5))*prod(M[i][s[i]] for i in range(5)) for s in permutations(range(5)))

def scalar_checks():
    for d,L,N,A in [(F(1,8),8,40,34),(F(1,6),6,257,256)]:
        E=d/(1-d-F(1,L));R=1/(1-d/2)
        b={(k,a):F(a**a*(k-a)**(k-a),k**k)*R**k for k in range(2,6) for a in range(1,k//2+1)}
        ro=b[5,1]*(1+E/N);ri=b[5,2]*(1+E/N)
        assert 30*ro<6 and 20*ri<2
        Ko=11+41*ro+F(18,A)+F(9,N*N);Ki=5+29*ri+F(6,A)+F(9,N*N)
        eo=Ko/3+F(1,N**4)+3*E/N**2;ei=Ki/3+F(1,N**4)+3*E/N**2
        L2=[(b[4,1]*eo+b[2,1]*ei,2),(b[4,2]*eo+b[3,1]*ei,1),(2*b[4,1]*eo,2),(2*b[3,1]*ei,1)]
        assert all(x<y for x,y in L2)
        T=(3+F(4,A)+F(14,N**3))/2+F(1,N**4)+2*E/N**3
        P=(2+F(2,A)+F(14,N**3))/2+F(1,N**4)+2*E/N**3
        assert 3*max(T*b[3,1],P*b[2,1])<1
        Xlower=min(6-12*ro-F(18,A*A)-F(9,N**3),4-10*ri-F(6,A*A)-F(9,N**3))
        Xupper=max(6+2*Ko/A+F(12,N**3),4+2*Ki/A+F(12,N**3))
        assert Xlower>0
        Bx=1+ro+F(6,A**3)+F(4,N**4)+Xupper/A
        Y=1-F(2,A*A)-F(7,N**4)-(Bx/3+(1+E)/N**4)*max(b[4,1]+b[2,1],b[4,2]+b[3,1],2*b[4,1],2*b[3,1])
        assert Y-F(1,N**4)>F(4,5)
        alpha=b[2,1]*(1+E/(2*L));lam=1+F(1,A)+F(6,N**4)
        assert 2*alpha<1 and F(8,5)*alpha<lam
        assert 1-4*lam*alpha+F(12,5)*alpha**2>0
        # All proper partition multinomials and disjoint-pair global factors >= N^4.
        assert comb(N,L)>=N**4 and L>=5
    print('Exact uniform scalar budgets passed.')

def comps(n,k,lo):
    if k==1:
        if n>=lo:yield (n,)
    else:
        for v in range(lo,n-(k-1)*lo+1):
            for rest in comps(n-v,k-1,lo):yield (v,)+rest

def run(maxN,trials,seed):
    scalar_checks();rng=random.Random(seed);count=nonribbon=replay=words=0
    for N in range(40,maxN+1):
        for p in comps(N,5,8):
            for x in product(*(range(1,min(p[i],p[i+1])//8+1) for i in range(4))):
                verify=count<30 or count%5000==0 or (max(x)>1 and nonribbon<20)
                out=certificate(p,x,verify);count+=1;nonribbon+=max(x)>1
                if verify:
                    for t in (5,6,9):
                        assert sum(c*prod(t+h for h in U) for U,c in out.items())==det_value(p,x,t),(p,x,t)
                        replay+=1
                    words+=len(out)
    rc=[0,0]
    for regime,L in enumerate((8,6)):
        for _ in range(trials):
            p=tuple(rng.randint(L,300) for i in range(5))
            x=tuple(rng.randint(1,min(p[i],p[i+1])//L) for i in range(4))
            if L==6 and sum(p)-sum(x)-1<256:continue
            certificate(p,x,False);rc[regime]+=1
    print('PASS exhaustive',count,'nonribbon',nonribbon,'random regimes',rc,'determinant evaluations',replay,'compressed words',words)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-N',type=int,default=58);ap.add_argument('--random',type=int,default=1000);ap.add_argument('--seed',type=int,default=86);args=ap.parse_args();run(args.max_N,args.random,args.seed)
