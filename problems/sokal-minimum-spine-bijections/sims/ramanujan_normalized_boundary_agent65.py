#!/usr/bin/env python3
from fractions import Fraction as Q
from math import comb
from functools import lru_cache

# Truncated in z, exact rational coefficients.
ZERO=(Q(0),)*3
ONE=(Q(1),Q(0),Q(0))
def add(*ps): return tuple(sum(p[k] for p in ps) for k in range(3))
def sc(p,s): return tuple(s*x for x in p)
def mul(p,q): return tuple(sum(p[j]*q[k-j] for j in range(k+1)) for k in range(3))
def poly(x): return (Q(x),Q(0),Q(0))

@lru_cache(None)
def prefixes(r):
    omega=[Q(1)];t=[Q(0)];d=[Q(0)];b=[Q(0)];c=[Q(0)];dtail=[Q(0)];p0=[1];p1=[0];p2=[0]
    for j in range(1,r+1):
        omega.append(omega[-1]*Q(2*j,2*j+1));t.append(1/omega[-1]-1);d.append(j-t[-1]);b.append((1+t[-1])*(Q(2*j,3)-t[-1]));dtail.append(d[-1]-b[-1]/t[-1])
        beta=2 if j==1 else 4*(j-1)+3;lam=2*(j-1)*(2*j-1)
        p0.append(beta*p0[-1]-(lam*p0[-2] if j>=2 else 0))
        p1.append(beta*p1[-1]-p0[-2]-(lam*p1[-2] if j>=2 else 0))
        p2.append(beta*p2[-1]-p1[-2]-(lam*p2[-2] if j>=2 else 0))
        assert Q(-p1[-1],p0[-1])==d[-1]
        c.append(d[-1]**2-Q(2*p2[-1],p0[-1]))
    S=[];K=[];D=[];KD=[];dd=[];deltas=[];eb=[]
    for j in range(r+1):
        om=omega[j];tj=t[j];dj=d[j];bj=b[j]
        R=(Q(1),tj/3,-Q(j,12))
        sj=sc(mul(R,R),om)
        kj=sc(mul(R,(Q(1),Q(0),-dtail[j]/12)),om*tj)
        djz=(dj,-bj/3,bj/12+c[j]/12+tj*bj/9)
        dd.append(djz)
        djp=mul(sj,djz)
        S.append(add(S[-1] if S else ZERO,sj));K.append(add(K[-1] if K else ZERO,kj));D.append(add(D[-1] if D else ZERO,djp));KD.append((KD[-1] if KD else Q(0))+om*tj*dj)
    for j in range(r):
        delta=t[j+1]-t[j];deltas.append(delta)
        eb.append((eb[-1] if eb else Q(0))+delta*S[j][0]**2)
    return t,d,b,c,S,K,D,KD,dd,deltas,eb

def local_pair(r,h,l,bad):
    t,d,b,c,S,K,D,KD,dd,delta,eb=prefixes(r)
    cr=Q(3*r*r+r,24);d1=Q(3*r-1,12)
    b1=(Q(0),Q(1,2),Q(1,12));b2=(Q(1,3),Q(9*r+5,36),Q(3*r+5,72));ee=(Q(0),Q(1,3),Q(9*r+1,72));e1=(Q(0),Q(0),Q(1,4))
    tot1=ZERO;tot2=ZERO;wgt=Q(0)
    for k in range(h,l):
        w1=(t[h]+t[l]-t[k]-t[k+1])/3
        w2=-Q(h+l-2*k-1,12)-(t[h]**2+t[l]**2-t[k]**2-t[k+1]**2)/18+w1*w1/2
        W=(Q(1),w1,w2)
        Z=add(sc(dd[h],-1),sc(dd[l],-1),dd[k],dd[k+1]);Zy=-c[h]-c[l]+c[k]+c[k+1]
        # The time-one delta exception is charged separately. It also has
        # duplicate-zero intermediate states, so cannot just use the
        # ordinary Cauchy-Binet selected-index set.
        EB0=(h-t[h])*S[k][0]-eb[h-1] if bad and h else Q(0)
        # G=normalized x^2 coefficient of the local determinant before W.
        G=add(poly(cr),sc(S[k],-d1),mul(b2,add(K[k],Z)),sc(mul(b1,mul(Z,S[k])),Q(-1,2)),mul(add(sc(b1,Q(1,2)),sc(ee,-1)),D[k]),mul(mul(b1,b1),add(mul(Z,K[k]),poly(-KD[k]),sc(add(mul(Z,Z),poly(Zy)),Q(1,2)))))
        A=add(poly(Q(r,2)),sc(S[k],Q(-1,2)),mul(b1,add(K[k],Z)),sc(mul(e1,D[k]),-1))
        tot1=add(tot1,sc(add(mul(W,A),(0,0,-EB0/4)),delta[k]))
        tot2=add(tot2,sc(add(mul(W,G),(0,-EB0/3,-EB0*(ee[2]+Q(4,9)*t[r]))),delta[k]));wgt+=delta[k]
    # C=(2/3) x^2 z^2 times the two-retreat sum; conservative global lower bound.
    tot2=add(tot2,(0,0,-Q(2,3)*comb(r-1,2)*wgt))
    return tot1,tot2,wgt

def conditions(p,N,r):
    a,b,c=p
    # Terms multiplying base output and first-rank-one perturbation.
    return (a, a*Q(N,3)+b, a*Q(4*N-3,36)+b/3, a*Q(N*(2*N-1-3*(r-1)),36)+b*Q(N,3)+c)

def check_finite(rmax=63):
    count=0
    for r in range(3,rmax+1):
        fail=[];cut=r*(r-1);mins=[None]*2;bad0=[]
        for h in range(r):
            for l in range(h+1,r+1):
                for bad in ([False,True] if h else [False]):
                    nmin=r*(r-1)+(0 if bad else r-1)
                    p1,p2,w=local_pair(r,h,l,bad)
                    for i,p in enumerate([p1,p2]):
                        count+=1
                        a,b,c=p
                        if a<=0:
                            bad0.append((h,l,bad,i,a/w,b/w,c/w));continue
                        N=nmin
                        # all inequalities are increasing once the last quadratic derivative is nonnegative.
                        while min(conditions(p,N,r))<0 or a*Q(4*N-1-3*(r-1),36)+b/3<0:
                            N+=1
                            if N>10000:raise RuntimeError('large cutoff')
                        cut=max(cut,N)
                        if N>nmin:fail.append((h,l,bad,i,N))
                        q=min(conditions(p,nmin,r))/w
                        mins[i]=q if mins[i] is None else min(q,mins[i])
        print(r,'cut',cut,'fail',len(fail),'bad0',bad0[:8], 'min',*[float(x) for x in mins],flush=True)
        assert not bad0
        assert (cut <= {3:24,4:22,5:24}[r]) if r <= 5 else not fail,(r,cut)
    print('exact local coefficient conditions:',count)


# Independent literal recurrence and determinant checks. Each bivariate value is
# (x^0, x^1, x^2), with each entry a z-truncated polynomial.
BZ=(ZERO,)*3
BO=(ONE,ZERO,ZERO)
def badd(a,b):return tuple(add(p,q) for p,q in zip(a,b))
def bsc(a,s):return tuple(sc(p,s) for p in a)
def bmul(a,b):return tuple(add(*(mul(a[j],b[i-j]) for j in range(i+1))) for i in range(3))
def det_dp(rows,zero,one,add_,mul_,sc_):
    n=len(rows);D={0:one}
    for i in range(n):
        E={}
        for mask,v in D.items():
            for j in range(n):
                if mask>>j&1:continue
                m=mask|1<<j
                t=mul_(v,rows[i][j]);t=sc_(t,-1 if (mask>>(j+1)).bit_count()%2 else 1)
                E[m]=add_(E.get(m,zero),t)
        D=E
    return D[(1<<n)-1]

def literal(N):
    f=[ONE];out=[(ONE,ZERO,ZERO)]
    for n in range(1,N+1):
        h=[ZERO]*(n+1)
        for j,c in enumerate(f):
            for i in range(max(0,j-1),j+2):
                shift=j+1-i
                h[i]=add(h[i],sc((0,)*shift+c[:3-shift],comb(j+1,i)))
        for i in range(n-1,-1,-1):h[i]=add(h[i],sc(h[i+1],i+2))
        f=h;out.append(tuple((f+[ZERO]*3)[:3]))
    return out

def power_s(N):return (Q(1),Q(N,3),Q(N*(2*N-1),36))

def output(Tmax,r):
    out=[[ONE]+[ZERO]*(Tmax+r+2)]
    nmax=Tmax+r+2
    for n in range(Tmax):
        v=out[-1];w=[ZERO]*(nmax+1)
        for i in range(n+2):
            beta=(Q(2),Q(1,3),Q(-1,6)) if i==0 else (Q(4*i+3),Q(0),Q(-1,12))
            w[i]=add(mul(beta,v[i]),v[i+1],sc(v[i-1],2*i*(2*i+1)) if i else ZERO)
        out.append(w)
    return out

def direct_formula_diagnostic():
    import itertools
    f=literal(35);count=0
    for r in range(3,7):
        for tail in itertools.combinations(range(1,r+3),r-1):
            n=(0,)+tail;T=tuple(j-1 for j in tail);N=sum(n)+comb(r,2);B=output(max(T),r)
            if N+r>36:continue
            direct=det_dp([[f[i+j] for j in n]for i in range(r)],BZ,BO,badd,bmul,bsc)
            # Exact C contribution using base moments, retaining the zero convention at negative indices.
            F=Q(0)
            for k in range(r):
                v=list(n);v[k]-=2
                F+=det_dp([[f[i+j][0][0] if i+j>=0 else 0 for j in v]for i in range(r)],0,1,lambda a,b:a+b,lambda a,b:a*b,lambda a,b:a*b)
            A=ZERO;G=ZERO
            from math import factorial
            for h in range(r):
                for l in range(h+1,r+1):
                    K=[k for k in range(r+1) if k not in (h,l)]
                    O=det_dp([[B[j][k]for j in T]for k in K],ZERO,ONE,lambda a,b:add(a,b),mul,sc)
                    if O==ZERO:continue
                    p1,p2,w=local_pair(r,h,l,tail[0]==1 and h>0)
                    p2=add(p2,(0,0,Q(2,3)*comb(r-1,2)*w)) # remove lower-bound charge
                    pp=2**(h+l)*factorial(h)*factorial(l)
                    A=add(A,sc(mul(p1,O),pp));G=add(G,sc(mul(p2,O),pp))
            A=mul(A,power_s(N));G=add(mul(G,power_s(N)),(0,0,Q(2,3)*F))
            assert all(x<=y for x,y in zip(A,direct[1])),(r,n,A,direct[1])
            assert all(x<=y for x,y in zip(G,direct[2])),(r,n,G,direct[2])
            count+=1
    print('independent exact local-sum lower bounds',count)

def finite_remainder():
    import itertools
    f=literal(30);cnt=0;mins={}
    for r,cut in [(3,24),(4,22),(5,24)]:
        for tail in itertools.combinations(range(1,cut),r-1):
            n=(0,)+tail;N=sum(n)+comb(r,2)
            if N>=cut:continue
            d=det_dp([[f[i+j] for j in n]for i in range(r)],BZ,BO,badd,bmul,bsc)
            assert min(q for p in d for q in p)>=0,(r,n,d)
            cnt+=1;mins[r]=min(mins.get(r,d[2][2]),d[2][2])
    print('finite remainder',cnt,'all pass; minimum x^2 z^2',mins)

if __name__=='__main__':
    check_finite(31)
    finite_remainder()
    direct_formula_diagnostic()
