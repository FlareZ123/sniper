"""Exact certificates for the complete corrected long-cycle descent theorem.
All decisive inequalities are Fraction comparisons; no numerical root finding.
See ../results/classification-agent23.md for the analytic implications.
"""
from fractions import Fraction as F
from math import factorial, isqrt
from itertools import permutations
from scan_agent23 import rows, direct, primitive, rem

S=F(4,5)
K=37
N=90
M=400


def mu(n):
    p=2; sign=1
    while p*p<=n:
        if n%p==0:
            sign=-sign; n//=p
            if n%p==0:return 0
        p+=1
    return -sign if n>1 else sign


def divisors(n):
    out=set()
    for i in range(1,isqrt(n)+1):
        if n%i==0:out.add(i);out.add(n//i)
    return sorted(out)


def kernels(k,m):
    # C_i = -sum_{j|i, j<k} sum_{e|j} mu(e) w^(i-j/e)
    C=[{} for _ in range(m+1)]
    for j in range(1,k):
        for e in divisors(j):
            v=-mu(e)
            if not v:continue
            for i in range(j,m+1,j):
                d=i-j//e
                C[i][d]=C[i].get(d,0)+v
    return [tuple((d,v) for d,v in c.items() if v) for c in C]


def norms(a,den,p4,p5):
    # a/den is a coefficient vector, low degree first.
    assert den>0
    n=len(a)-1
    q0=sum(abs(x)*p4[j]*p5[n-j] for j,x in enumerate(a))
    q1=sum(j*abs(x)*p4[j]*p5[n-j] for j,x in enumerate(a))
    return F(q0,den*p5[n]),F(q1,den*p5[n])


def ratio_bounds(a,d,delta0,delta1):
    assert 0<=a<1
    b0=delta0/(1-a)
    b1=delta1/(1-a)+delta0*d/(1-a)**2
    assert b0<=F(1,4) and b1<1,(a,d,b0,b1)
    return b0,b1


def small_cutoff(k):
    assert 3<=k<K and N>=k and M>=N
    C=kernels(k,M)
    pw=[S**i for i in range(M+1)]
    c0=[sum(abs(v)*pw[d] for d,v in row) for row in C]
    c1=[sum(d*abs(v)*pw[d] for d,v in row) for row in C]
    # For i>M: c0_i <= A*s^(i-k+1), c1_i <= i*c0 bound.
    A=sum(len(divisors(j)) for j in range(1,k))
    ct0=[F(0)]*(M+1);ct1=[F(0)]*(M+1)
    ct0[M]=A*S**(M-k+2)/(1-S)
    ct1[M]=A*S**(M-k+2)*(F(M+1)/(1-S)+S/(1-S)**2)
    for i in range(M-1,-1,-1):
        ct0[i]=ct0[i+1]+c0[i+1]
        ct1[i]=ct1[i+1]+c1[i+1]
    fac=[factorial(i) for i in range(N+1)]
    p4=[4**i for i in range(N+1)];p5=[5**i for i in range(N+1)]
    h=[[1]];hn0=[F(1)];hn1=[F(0)];sn=[1]
    pairs=0;worst0=F(0);worst1=F(0)
    for n in range(1,N+1):
        # h[n] = n! [u^n] H; sn = n! S_n.
        hn=[0]*(n+1)
        for i in range(1,n+1):
            f=fac[n-1]//fac[n-i]
            for d,v in C[i]:
                z=f*v
                for l,t in enumerate(h[n-i]):
                    if t:hn[l+d]+=z*t
        h.append(hn)
        a,b=norms(hn,fac[n],p4,p5);hn0.append(a);hn1.append(b)
        nextsn=[n*x+y for x,y in zip(sn+[0],hn)]
        if n>=k:
            assert sn[0]>=0 and nextsn[0]>0 and nextsn[1]==0
        # All 40 <= n-1 < 90: direct normalized difference bounds.
        if n-1>=40:
            a,d=norms([0]+sn[1:],sn[0],p4,p5)
            dif=[nextsn[j]*sn[0]-(sn[j] if j<len(sn) else 0)*nextsn[0]
                 for j in range(len(nextsn))]
            de0,de1=norms(dif,sn[0]*nextsn[0],p4,p5)
            b0,b1=ratio_bounds(a,d,de0,de1)
            worst0=max(worst0,b0);worst1=max(worst1,b1);pairs+=1
        sn=nextsn
    assert pairs==50
    # Entire tail of h_n and of its w derivative for n>90.
    den=N+1-ct0[0];assert den>0
    A0=sum(hn0[j]*ct0[N-j] for j in range(N+1))
    A1=sum(hn1[j]*ct0[N-j]+hn0[j]*ct1[N-j] for j in range(N+1))
    T0=A0/den;T1=(A1+ct1[0]*T0)/den
    p=F(sn[0],fac[N]);lo=p-T0;assert lo>0
    sn0,sn1=norms([0]+sn[1:],fac[N],p4,p5)
    a=(sn0+T0)/lo;d=(sn1+T1)/lo
    b0,b1=ratio_bounds(a,d,T0*(2+a)/lo,(T1+T0*d)/lo)
    assert b1<=F(1,2)
    return pairs,max(worst0,b0),max(worst1,b1)


def large_cutoff():
    # Positive coefficient majorants for every k >= K, in u.
    rho=F(17,16);v=F(9,10)*rho;pw=[S**i for i in range(M+1)]
    e=[F(0)]*(M+1);ew=[F(0)]*(M+1)
    for j in range(K,M+1):
        for z in divisors(j):
            a=abs(mu(z))
            if not a:continue
            for i in range(j,M+1,j):
                if i==j and z==1:continue
                loss=i-j//z;t=F(a,i)*pw[loss]
                e[i]+=t;ew[i]+=loss*t
    # Beyond M, e_i <= i*(9/10)^i and ew_i <= i^2*(9/10)^i.
    L=M+1
    E=sum(e[i]*rho**i for i in range(M+1))+v**L*(F(L)/(1-v)+v/(1-v)**2)
    EW=sum(ew[i]*rho**i for i in range(M+1))+v**L*(F(L*L)/(1-v)+2*L*v/(1-v)**2+v*(1+v)/(1-v)**3)
    assert E<1 and F(9,10)**2>S and v<1
    Z=1/(1-E);ZW=EW*Z
    c=[F(1)]+[F(0)]*M;cw=[F(0)]*(M+1)
    for i in range(1,M+1):
        c[i]=sum(j*e[j]*c[i-j] for j in range(K,i+1))/i
        cw[i]=sum(ew[j]*c[i-j] for j in range(K,i+1))
    assert rho>F(L+1,L) # i*rho^(-i) decreases for i>=L
    t0=Z*rho**(-L);t1=ZW*rho**(-L)
    a=2*(sum(c[1:])+t0)+max(max(i*c[i] for i in range(1,M+1)),L*t0)
    d=2*(sum(cw[1:])+t1)+max(max(i*cw[i] for i in range(1,M+1)),L*t1)
    assert a<=F(19,1000) and d<=F(39,100)
    return ratio_bounds(a,d,2*a,2*d)


def finite_sturm():
    # Independent finite specialization: exact necklace coefficients from
    # scan_agent23.py, then positive-scaled negative Euclidean remainders.
    a=rows(40);shared=[];fail=[];count=0
    for n in range(3,9):
        for k in range(3,n+1):
            assert tuple(direct(n,k))==tuple(a[n,k]),(n,k)
    for n in range(3,40):
        for k in range(3,n+1):
            f,g=a[n,k],a[n+1,k]
            assert len(f)==n-2 and len(g)==n-1
            assert f[0]>0 and g[0]>0 and all(v>=0 for v in f+g)
            count+=1
            x,y=primitive(g),primitive(f)
            while y:
                z=[-v for v in rem(x,y)]
                if not z:
                    if len(y)>1:
                        assert primitive(y)==[1,1]
                        shared.append((n,k))
                    break
                if len(z)!=len(y)-1 or z[-1]<=0:
                    fail.append((n,k));break
                x,y=y,z
    assert count==703
    assert fail==[(5,4),(5,5)]
    assert shared==[(4,3),(4,4),(5,3)]
    for k in (4,5):
        assert tuple(a[5,k])==(6,12,6) and tuple(a[6,k])==(9,53,47,11)
        assert sum((-1)**i*v for i,v in enumerate(a[6,k]))==-8
    print('PASS 703 finite pairs; failures',fail,'weak-only',shared,flush=True)


def starting_constants():
    for d in range(6):
        c=(2+F(25,16)*d)/(15-d);v=F(6-d,4)
        t=d+4-(d+v)**2/(d+4);p=(F(25,4)+v*v-t)/(2*v)
        assert 0<v<4 and p>0 and 4*c+v*v<t
        assert p*p<(F(25,4)-4*c)/2
        assert (3+F(25,16)*d)/(24-d)<=c
    assert F(25,16)*F(1,4)*F(9,4)<1
    print('PASS shifted starting constants',flush=True)


def main():
    starting_constants()
    b0,b1=large_cutoff()
    print('PASS all k >= 37; ratio bounds below',float(b0),float(b1),flush=True)
    total=0;worst0=F(0);worst1=F(0)
    for k in range(3,K):
        c,b0,b1=small_cutoff(k)
        total+=c;worst0=max(worst0,b0);worst1=max(worst1,b1)
    assert total==1700
    print('PASS 34 infinite tails n >= 90 and 1700 direct pairs 40 <= n < 90',flush=True)
    print('Diagnostic maxima (not used for tests):',float(worst0),float(worst1),flush=True)
    finite_sturm()
    print('PASS complete coverage: every n >= k >= 3',flush=True)

if __name__=='__main__':main()
