"""Diagnostic exact arithmetic for A93's near-one-delta extension.
Checks local geometric hypotheses/implications, weighted inverse moments,
and a finite tilted-binomial calculation. Not a proof dependency.
"""
from fractions import Fraction as F
from math import comb, isqrt
from decimal import Decimal as D, localcontext
from random import Random

def pref(a):
    s=[0]
    for v in a:s.append(s[-1]+v)
    return s

def discrepancy(s,l,r):
    n=r-l; mass=s[r]-s[l]
    return F(max(abs(n*(s[i]-s[l])-(i-l)*mass) for i in range(l,r+1)),n*mass)

def rare_children():
    rng=Random(931512)
    checked=bad_total=nontrivial=0
    for m in (3,4,7,12,23,37,43):
        for r in sorted(set((0,1,m//2,m-1))):
            ell=m*m+3; N=m*ell+r; L=m*ell
            eta=F(1,8) if m<12 else F(1,12)
            a=[1000+rng.randrange(-2,3) for _ in range(N)]
            # Deliberately plant a light ell-cell in larger cases.
            if m>=23:
                p=rng.randrange(1,m-1)*ell
                for i in range(p,p+ell):a[i]=900
            s=pref(a); S=s[-1]
            windows=(0,r)
            lights={}
            gamma=discrepancy(s,0,N)
            for w in windows:
                W=s[w+L]-s[w]
                lights[w]={j for j in range(m)
                           if m*(s[w+(j+1)*ell]-s[w+j*ell])<(1-eta)*W}
                assert len(lights[w])<eta*m
                assert F(W,L)>= (1-2*gamma)*F(S,N)
                for j in range(m):
                    gamma=max(gamma,discrepancy(s,w+j*ell,w+(j+1)*ell))
            cuts=[0]
            for j in range(m):cuts.append(cuts[-1]+ell+(j<r))
            bad=[]
            for j,(lo,hi) in enumerate(zip(cuts,cuts[1:])):
                w=0 if hi<=L else r
                assert w<=lo<hi<=w+L
                hit=[i for i in range(m) if max(lo,w+i*ell)<min(hi,w+(i+1)*ell)]
                assert 1<=len(hit)<=2
                if any(i in lights[w] for i in hit):bad.append(j);continue
                X=F((s[hi]-s[lo])*N,(hi-lo)*S)
                bound=(1-4*gamma)*(1-eta)*(1-2*gamma)
                assert X>=bound
                nontrivial+=bound>0
                checked+=1
            assert len(bad)<4*eta*m
            assert sum(cuts[j+1]-cuts[j] for j in bad)<=8*eta*N
            bad_total+=len(bad)
    assert bad_total and nontrivial
    return checked,bad_total

def all_avoid(a,m,eta):
    s=pref(a); n=len(a)
    for k in range(1,n//m+1):
        for h in range(n-m*k+1):
            W=s[h+m*k]-s[h]
            if sum(m*(s[h+(j+1)*k]-s[h+j*k])<(1-eta)*W for j in range(m))>=eta*m:return False
    return True

def l1(a):
    n=len(a); S=sum(a)
    return F(sum(abs(n*x-S) for x in a),n*S)

def terminal_geometry():
    # Use the actual maximum relative L1 beta on these small roots;
    # then all constants in the proof are expressions in eta,beta.
    rng=Random(931513)
    count=0
    for m in (3,4,5,7,11):
        for n in sorted(set((m,m+1,2*m-1,2*m+1,m*m-1,m*m,m*m+1))):
            eta=F(1,10)
            a=[10000+rng.randrange(-100,101) for _ in range(n)]
            assert all_avoid(a,m,eta)
            beta=max(l1(a[l:r]) for l in range(n) for r in range(l+m,n+1))
            s=pref(a)
            def low(lo,hi,threshold):
                S=s[hi]-s[lo]; N=hi-lo
                return sum(N*a[i]<threshold*S for i in range(lo,hi))
            # The terminal base and middle count inequalities with measured beta.
            for lo in range(n-m+1):
                for hi in range(lo+m,min(n,lo+m*m)+1):
                    N=hi-lo
                    if N<=3*m:
                        assert low(lo,hi,1-eta-2*beta)<=7*eta*N
                    if N>=2*m:
                        k=N//m; L=m*k
                        for w in (lo,hi-L):
                            W=s[w+L]-s[w]
                            step=(m+k-1)//k
                            blocks=[(i,min(m,i+step)) for i in range(0,m,step)]
                            if len(blocks)>1 and blocks[-1][1]-blocks[-1][0]<step:
                                blocks[-2:]=[(blocks[-2][0],blocks[-1][1])]
                            bad_len=0
                            for b,c in blocks:
                                l=w+b*k;r=w+c*k
                                assert m<=r-l<=3*m
                                if F(s[r]-s[l],r-l)<(1-2*beta-2*eta)*F(W,L):
                                    heavy=sum(m*(s[w+(j+1)*k]-s[w+j*k])>=(1-eta)*W for j in range(b,c))
                                    assert 2*heavy<c-b
                                    bad_len+=r-l
                            assert bad_len<=2*eta*L
                    assert low(lo,hi,1-3*eta-5*beta)<=18*eta*N
                    count+=1
    return count

def inverse_moments():
    rng=Random(931514)
    count=0
    for n in (2,3,7,16,31,40):
        for _ in range(8):
            w=[rng.randrange(1,3) for i in range(n)]
            a=[1000000+30*(i+1).bit_length()+rng.randrange(-30,31) for i in range(n)]
            alpha=F(0)
            for l in range(n):
                for r in range(l+1,n+1):
                    W=sum(w[l:r]); S=sum(x*y for x,y in zip(w[l:r],a[l:r]))
                    alpha=max(alpha,F(sum(x*abs(W*y-S) for x,y in zip(w[l:r],a[l:r])),W*S))
            W=sum(w); S=sum(x*y for x,y in zip(w,a))
            assert alpha<=F(1,1000)
            for lam in (1,2,4,8):
                if lam*alpha>F(1,1000):continue
                moment=sum(F(x,W)*F(S,W*y)**lam for x,y in zip(w,a))
                assert moment<=1+9720*lam*(lam+1)*alpha*alpha
                count+=1
    return count

def binomial_prob(Deg,p,lo,hi):
    num=p.numerator; den=p.denominator
    return F(sum(comb(Deg,z)*num**z*(den-num)**(Deg-z)
                 for z in range(max(0,lo),min(Deg,hi)+1)),den**Deg)

def floor(x):return x.numerator//x.denominator
def ceil(x):return -floor(-x)
def dec(x):return D(x.numerator)/D(x.denominator)

def tilted_binomial():
    count=0
    with localcontext() as ctx:
        ctx.prec=60
        for p in (F(2,5),F(3,7),F(1,2)):
            for Deg in (400,900,1600):
                root=isqrt(Deg)
                for t in range(1,Deg//400+1):
                    pp=p-F(t,Deg)-F(2,root)
                    assert p/2<=pp<p
                    lo=ceil(Deg*pp-root); hi=floor(Deg*pp+root)
                    assert hi<=floor(Deg*p-t)
                    assert binomial_prob(Deg,pp,lo,hi)>=F(3,4)
                    odds=dec(p*(1-pp)/(pp*(1-p))).ln()
                    kl=dec(pp)*dec(pp/p).ln()+dec(1-pp)*dec((1-pp)/(1-p)).ln()
                    logratio=-D(Deg)*kl+(D(lo)-dec(Deg*pp))*odds
                    assert logratio>=-D(14*t*t)/D(Deg)-D(58)
                    tail=binomial_prob(Deg,p,0,floor(Deg*p-t))
                    assert dec(tail).ln()>=-D(14*t*t)/D(Deg)-D(59)
                    count+=1
    return count

if __name__=="__main__":
    print("rare child transfers / deliberately bad children:",rare_children())
    print("terminal interval count transfers:",terminal_geometry())
    print("exact inverse moment tests:",inverse_moments())
    print("tilted binomial cases:",tilted_binomial())
    print("PASS")
