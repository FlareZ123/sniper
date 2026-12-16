"""Pointwise sign-sensitive all-multiplicity certificate. Exact integer arithmetic."""
from fractions import Fraction as F
from math import comb,factorial
from jacobi_composition_agent49 import Q,ceildiv,ceilroot2,ceilroot3,expupper
from jacobi_turning_agent49 import getratio
import time
P=[(3,2),(5,2),(7,2),(9,2),(11,2),(4,3),(5,3),(7,3),(8,3),(5,4),(7,4),(9,4),(6,5),(7,5),(8,5),(9,5),(7,6),(8,7),(9,7),(9,8),(10,9)]
# Improved sample amplitude, except at k=1 where all terms reinforce.
pi0=F(157,50)
assert F(277,160)**2<3 # cot(pi*5/12)^2 = 7-4*sqrt(3) < 3/40
assert F(7,15)+F(5,12)/pi0**2<F(7,12)
assert F(17,8)/(1+F(3,16)/pi0**2+F(3,40))>F(139,100)**2
assert len(P)==21 and len(set(P))==21

def up(x):return ceildiv(x.numerator*Q,x.denominator)
def down(x):return (x.numerator*Q)//x.denominator

def rootup(x,k):
    if k==2:return ceilroot2(x.numerator*Q**2,x.denominator)
    if k==3:return ceilroot3(x.numerator*Q**3,x.denominator)
    lo,hi=0,Q
    a=x.numerator*Q**k;b=x.denominator
    while b*hi**k<a:hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if b*m**k>=a:hi=m
        else:lo=m
    return hi if a else 0

# de Casteljau split of intervals for scaled Bernstein coefficients.
def split(b,at):
    den=at.denominator;num=at.numerator
    L=[b[0]];R=[b[-1]]
    while len(b)>1:
        b=[(((den-num)*x[0]+num*y[0])//den,ceildiv((den-num)*x[1]+num*y[1],den)) for x,y in zip(b,b[1:])]
        L.append(b[0]);R.append(b[-1])
    return L,R[::-1]

def startbern(a,c,K):
    eta=F(4*a*c,(a+c)**2); beta=a-c
    ans=[]
    for r in range(1,K+1):
        d=r*c+(r*beta)//2
        b=[(0,0)]*(d+1)
        for j in range(r*c):
            v=F((-1)**j*comb(r*c,j+1)*comb(r*a-1,j),r*c*comb(d,j+1))
            b[j+1]=(down(v),up(v))
        ans.append(split(b,eta)[0])
    return ans

# t=eta*X, q=(a+c)^2/4*(1-X)/X. tau from Jensen lemma,
# and separately tau<=2*q^(3/2)/(3*G(0)).
def tau_upper(a,c,L):
    if L==0:return F(c*22,7)
    eta=F(4*a*c,(a+c)**2); b=F((a-c)**2,4); G=b*(1+b/(a*c));
    q=F((a+c)**2,4)*(1-L)/L
    A=F(rootup(q**3,2),Q)*F(2,3)/G
    B=(a+c)*eta*F(rootup((1-L)**3/L,2),Q)/(3-2*eta-eta*L)
    return min(A,B)

# weights from pointwise Jacobi, unitary, away-turn and global envelopes.
def tau_bracket(a,c,L):
    if L==0:return F(c*157,50), F(c*22,7)
    if L==1:return F(0),F(0)
    q=F((a+c)**2,4)*(1-L)/L; b=F((a-c)**2,4); ac=a*c
    scale=F(rootup(q**3,2),Q)*F(2,3)
    lower_scale=scale-F(2,3*Q)
    def G(x):return (x+b)*(1+(x+b)/ac)
    lo=F(0);hi=F(0);K=32
    for i in range(K):
        l=F(i,K);u=F(i+1,K);d=u**3-l**3
        hi+=d/G(q*l*l);lo+=d/G(q*u*u)
    return lower_scale*lo,min(scale*hi,tau_upper(a,c,L))

def weight_data(a,c,L,U,bern,N):
    M=a*c*(a*a-c*c); eta=F(4*a*c,(a+c)**2); beta=a-c
    low=F(rootup(F(27,4*M),3),Q); hi=F(rootup(F(729,256*M),3),Q)
    unit=F(rootup(eta*U/(a*c),2),Q)
    cq=None
    if U<1:
        q=F((a+c)**2,4)*(1-U)/U
        cq=F(rootup(F(17,20)**4/(4*a*a*c*c*q),4),Q)
    w=[0]
    for r in range(1,N+1):
        v=min(up(unit/r), rootup((low if r<5 else hi)**3/r**4,3))
        if cq is not None:v=min(v,rootup(cq*cq/r**3,2))
        if r<=len(bern):
            p=max(max(abs(x),abs(y)) for x,y in bern[r-1])
            if r*beta%2:p=ceildiv(p*rootup(1-eta*L,2),Q)
            v=min(v,p)
        w.append(v)
    return w,hi,cq

def finite_bound(w,J,N,D,nmin):
    if J>=N-1 or nmin>N:return F(0)
    ratio=getratio(N)
    f=[0]*(N+1);f[0]=Q
    err=[0]*(N+1)
    for r in range(1,N+1):
        q=[0]*(N+1);v=Q
        for k in range(1,N//r+1):
            if k>1:v=ceildiv(v*w[r],Q*k)
            offset=k*r
            for i in range(N+1-offset):
                if f[i]:q[offset+i]+=ceildiv(v*f[i],Q)
        for n in range(r+J+1,N+1):
            if q[n]:err[n]+=ceildiv(ratio[r][n]*q[n],Q)
        for n in range(r,N+1):
            if q[n]:f[n]+=ceildiv(w[r]*q[n],Q)
    return D*F(max(err[nmin:]),Q)

# all n>=N, moment bound and sign-safe removal of small m.
def tail_bound(w,J,N,hi,cq,D,nmin):
    assert N>=max(J,4,5)
    tail=3*hi*F(rootup(F(1,N),3),Q)
    if cq is not None:tail=min(tail,2*cq*F(rootup(F(1,N),2),Q))
    S=F(sum(w),Q)+tail
    X=expupper(S)
    f=[Q]
    for n in range(1,J+1):f.append(sum(r*w[r]*f[n-r] for r in range(1,n+1))//(n*Q))
    bad=X-F(sum(f),Q)
    N0=max(N,nmin)
    moment=F(sum(r*w[r] for r in range(1,5)),Q*N0)+F(3,2)*hi*F(rootup(F(1,N0),3),Q)+F(N*(N+1),2*Q*N0)
    if cq is not None:moment=min(moment,2*cq*F(rootup(F(1,N0),2),Q)+F(N*(N+1),2*Q*N0))
    return D*(bad+moment*X*(S*S+5*S+4)),S,bad

def weights_tail(w,hi,cq,N):
    tail=3*hi*F(rootup(F(1,N),3),Q)
    if cq is not None:tail=min(tail,2*cq*F(rootup(F(1,N),2),Q))
    # suffix[i] majorizes sum_{r>i} w_r.
    suff=[F(0)]*(N+1);suff[N]=tail
    for i in range(N-1,-1,-1):suff[i]=suff[i+1]+F(w[i+1],Q)
    return suff

def length_tail(w,J,N,hi,cq,D,suff):
    S=suff[0];E=F(0)
    for k in range(1,13):
        h=J//k
        if h<=N:tail=suff[h]
        else:
            tail=3*hi*F(rootup(F(1,h),3),Q)
            if cq is not None:tail=min(tail,2*cq*F(rootup(F(1,h),2),Q))
        E+=F(rootup(F((k+1)**3),2),Q)/factorial(k)*min(S**k,k*S**(k-1)*tail)
    # k>=13: (k+1)^2/k! S^k, ratio <= S/7 <1.
    assert S<7
    E+=F(14**2,factorial(13))*S**13/(1-S/7)
    return D*E

def split_tail(w,J,N,hi,cq,D,suff,nmin):
    N0=max(N,nmin)
    H=min(N,N0//2)
    if J>=H:return length_tail(w,J,N,hi,cq,D,suff)
    f=[Q];E=0
    for m in range(1,H+1):
        f.append(ceildiv(sum(r*w[r]*f[m-r] for r in range(1,m+1)),m*Q))
        if m>J:E+=ceildiv(f[m]*ceilroot2(Q*Q*N0**3,(N0-m)**3),Q)
    return D*F(E,Q)+length_tail(w,H,N,hi,cq,D,suff)

def check(a,c,L,U,bern,N):
    _,taumax=tau_bracket(a,c,L)
    delta=F(1727,1200) if taumax<(c-F(1,8))*F(157,50) else F(157,150)
    J=int(delta/taumax)
    D=F(170,139) # last sample needs no error bound; all other n*tau >= 4*pi/3
    z=F(314,75)/taumax
    nmin=max(5,ceildiv(z.numerator,z.denominator))
    w,hi,cq=weight_data(a,c,L,U,bern,N)
    suff=weights_tail(w,hi,cq,N);S=suff[0]
    # Direct all-n length bound especially near turning point.
    uniform=length_tail(w,J,N,hi,cq,D,suff)
    if uniform<1:return True,uniform,uniform,J,S,uniform/D
    tail,S,bad=tail_bound(w,min(J,N),N,hi,cq,D,nmin)
    tail=min(tail,split_tail(w,J,N,hi,cq,D,suff,nmin))
    if tail>=1:return False,None,tail,J,S,bad
    finite=finite_bound(w,J,N,D,nmin)
    return finite<1,finite,tail,J,S,bad

def solve(a,c,K=16,maxdepth=16,Ns=(64,216,512,1000,1728)):
    bern=startbern(a,c,K)
    stack=[(F(0),F(1),bern,0)];counts={n:0 for n in Ns};worst=F(0);fail=[];dmax=0;cells=0
    while stack:
        L,U,b,d=stack.pop();cells+=1;res=None
        for N in Ns if d>=3 else Ns[:1]:
            res=check(a,c,L,U,b,N)
            if res[0]:counts[N]+=1;worst=max(worst,res[1],res[2]);dmax=max(dmax,d);break
        if res[0]:continue
        if d>=maxdepth:
            fail.append((L,U,tuple(float(x) if x is not None else None for x in res[1:])))
            print('FAIL',a,c,'at',L,U,fail[-1],flush=True);return False,counts,worst,dmax,cells,fail
        Lb=[];Rb=[]
        for z in b:
            x,y=split(z,F(1,2));Lb.append(x);Rb.append(y)
        mid=(L+U)/2
        stack.append((mid,U,Rb,d+1));stack.append((L,mid,Lb,d+1))
    return True,counts,worst,dmax,cells,fail

if __name__=='__main__':
    import sys
    ps=P if len(sys.argv)==1 else [(int(sys.argv[1]),int(sys.argv[2]))]
    for a,c in ps:
        start=time.monotonic()
        if (a,c)==(3,2):z=solve(a,c,K=24,maxdepth=18,Ns=(64,216,512,1000,1728,3000))
        else:z=solve(a,c)
        assert z[0] and z[2]<F(999,1000),(a,c,z[5])
        print((a,c),'PASS',z[1],'max bound',float(z[2]),'depth',z[3],'nodes',z[4],round(time.monotonic()-start,2),flush=True)
    print('PASS all requested slopes; every successful exact bound <999/1000')
