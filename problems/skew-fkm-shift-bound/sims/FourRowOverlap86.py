"""Exact compressed witnesses for the four-row sparse-overlap theorem.
No external dependency. The analytic proof handles unbounded parameters.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product, permutations
from math import comb, factorial, isqrt, prod
import random, argparse

def ceildiv(a,b): return -(-a//b)
def H(n): return tuple(range(1,n))
def multin(n,parts):
    z=1
    for a in parts:
        z*=comb(n,a); n-=a
    assert n==0
    return z

def overlap_cap(p):
    n=3*p*p
    r=isqrt(n)
    return 2*p-r-(r*r<n)

def data(p,x,cuts):
    words=[]; parts=[]; start=0
    for end in range(1,5):
        if end==4 or end in cuts:
            w=sum(p[start:end])-sum(x[start:end-1])
            words.extend(H(w)); parts.append(w+end-start-1)
            for i in range(start,end-1):
                words.extend(H(x[i])); parts.append(x[i]-1)
            start=end
    U=tuple(sorted(words)); M=multin(sum(p),parts)
    assert len(U)==sum(p)-4
    return U,M

def transport(low,high,debt,A,witness=False):
    """Return n and a compressed certificate for n*low-debt*high."""
    L,Hh=Counter(low),Counter(high)
    common=tuple(sorted((L&Hh).elements()))
    l=tuple(sorted((L-Hh).elements())); h=tuple(sorted((Hh-L).elements()))
    assert len(l)==len(h) and all(0<a<=b<=A for a,b in zip(l,h))
    n=debt; D=Counter()
    for i,(a,b) in enumerate(zip(l,h)):
        nn=ceildiv(n*b,a); count=nn-n; slope=nn*a-n*b
        assert 0<=slope<=A*count
        if witness and count:
            q,r=divmod(slope,count)
            rest=common+l[:i]+h[i+1:]
            if count-r: D[tuple(sorted(rest+(q,)))]+=count-r
            if r: D[tuple(sorted(rest+(q+1,)))]+=r
        n=nn
    return n,D

def quadratic(r,A):
    q,v=divmod(r,A*A); terms=Counter()
    if q: terms[(A,A)]+=q
    if v:
        a=isqrt(v);a+=(a*a<v);b,z=divmod(v,a)
        if b:terms[(a,b)]+=1
        if z:terms[(z,1)]+=1
    assert sum(a*b*c for (a,b),c in terms.items())==r
    C=sum((a+b)*c for (a,b),c in terms.items());Q=sum(terms.values())
    return terms,C,Q

def certificate(p,x,witness=False):
    N=sum(p); A=N-sum(x)-1
    assert len(p)==4 and len(x)==3 and min(x)>=1
    assert all(x[i]<=overlap_cap(min(p[i],p[i+1])) for i in range(3))
    assert max(x)>=2 # all-ribbon family already proved by A37
    W,MW=data(p,x,()); Z,MZ=data(p,x,(1,2,3))
    X={i:data(p,x,(i,)) for i in range(1,4)}
    Y={j:data(p,x,tuple(i for i in range(1,4) if i!=j)) for j in range(1,4)}
    out=Counter()
    def emit(U,extra,c):
        assert c>=0
        if witness and c:
            word=tuple(sorted(U+extra))
            assert len(word)==N and 0<=word[0] and word[-1]<=A
            out[word]+=c
    def emitD(D,extra):
        if witness:
            for U,c in D.items():emit(U,extra,c)
    def lift(U,c):
        q,r=divmod(c,A)
        emit(U,(0,0,0,A),q)
        if r:emit(U,(0,0,0,r),1)
        return q+bool(r)
    emit(W,(0,1,2,3),MW)
    K={};remainX={}
    for i,(U,M) in X.items():
        hi,ki,si,ei=(1,6,5,2) if i==2 else (2,8,6,3)
        n,D=transport(U,W,MW,A,witness)
        r=hi*M-ki*n;assert r>=0,(p,x,'A1',i)
        terms,C,Q=quadratic(r,A)
        for (a,b),c in terms.items():emit(U,(0,0,a,b),c)
        emitD(D,(0,0,2,3 if i==2 else 4))
        K[i]=ei*M+C+si*n
        remainX[i]=M-Q-n;assert remainX[i]>=0
    remY={j:M for j,(_,M) in Y.items()}
    for i,(U,M) in X.items():
        j1,j2=[j for j in Y if j!=i]
        for j,debt in ((j1,K[i]//2),(j2,ceildiv(K[i],2))):
            V,_=Y[j]
            k=ceildiv(debt,A);r=A*k-debt
            n,D=transport(V,U,k,A,witness)
            remY[j]-=A*n
            emitD(D,(0,0,0,A))
            if r:emit(U,(0,0,0,r),1)
            remainX[i]+=k-bool(r)
    for j,(V,M) in Y.items():
        assert remY[j]>=0,(p,x,'A2',j)
        lift(V,remY[j])
    remW=MW-lift(W,17*MW);assert remW>=0
    remZ=MZ
    for j,(V,M) in Y.items():
        n,D=transport(Z,V,M+ceildiv(M,A),A,witness)
        remZ-=n;emitD(D,(0,0,0,0))
    assert remZ>=0,(p,x,'A3')
    emit(Z,(0,0,0,0),remZ)
    for i,(U,M) in X.items():emit(U,(0,0,0,0),remainX[i])
    emit(W,(0,0,0,0),remW)
    return out

def determinant_value(p,x,t):
    lam=[0]*4; mu=[0]*4;lam[3]=p[3]
    for i in range(2,-1,-1):
        mu[i]=lam[i+1]-x[i];lam[i]=mu[i]+p[i]
    mat=[]
    for i in range(4):
        row=[]
        for j in range(4):
            l=lam[i]-mu[j]-i+j; h=t+lam[i]-mu[j]-1
            row.append(comb(h,l) if h>=l>=0 else 0)
        mat.append(row)
    val=0
    for perm in permutations(range(4)):
        sign=(-1)**sum(perm[i]>perm[j] for i in range(4) for j in range(i+1,4))
        val+=sign*prod(mat[i][perm[i]] for i in range(4))
    return factorial(sum(p))*val

def scalar_checks():
    R=F(200,173); M=comb(24,4)
    r3=F(4,27)*R**3
    ro=F(49,48)*F(27,256)*R**4;rc=F(49,48)*R**4/16
    Ho=(3+6*ro+(4-16*ro)/18+F(1,24)+F(4,M))/2+F(36,M)
    Hc=(2+5*rc+(2-12*rc)/18+F(1,24)+F(4,M))/2+F(36,M)
    assert 8*ro<2 and 6*rc<1 and 4-16*ro>=0 and 2-12*rc>=0
    assert 2*Ho*r3<F(98,100) and Ho*r3+Hc/3<F(94,100)
    assert max(ro,rc)+F(2,18**2)+F(2,M)<1
    assert M>=2*72**2 and M>=24**2
    print('Exact uniform scalar bounds passed.')

def run(maxN,random_count,seed):
    scalar_checks(); count=0; replay=0; words=0
    rng=random.Random(seed)
    for N in range(24,maxN+1):
        for a in range(4,N-11):
            for b in range(4,N-a-7):
                for c in range(4,N-a-b-3):
                    p=(a,b,c,N-a-b-c)
                    caps=[overlap_cap(min(p[i],p[i+1])) for i in range(3)]
                    for x in product(*(range(1,k+1) for k in caps)):
                        if max(x)<2:continue
                        verify=count<40 or (count%2000==0)
                        out=certificate(p,x,verify);count+=1
                        if verify:
                            for t in (4,5,7):
                                assert sum(c*prod(t+s for s in w) for w,c in out.items())==determinant_value(p,x,t),(p,x,t)
                                replay+=1
                            words+=len(out)
    for _ in range(random_count):
        p=tuple(rng.randint(8,400) for i in range(4))
        caps=[overlap_cap(min(p[i],p[i+1])) for i in range(3)]
        x=tuple(rng.randint(1,k) for k in caps)
        if max(x)<2:continue
        certificate(p,x,False)
    print('PASS exhaustive',count,'literal determinant evaluations',replay,'compressed words',words,'random attempts',random_count)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-N',type=int,default=42);ap.add_argument('--random',type=int,default=1000);ap.add_argument('--seed',type=int,default=86);args=ap.parse_args()
    run(args.max_N,args.random,args.seed)
