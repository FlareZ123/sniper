#!/usr/bin/env python3
"""Exact adaptive finite certificate for Kneser scramble threshold.

Uses integer/Fraction arithmetic only for every decision. Analytic certificate
justifications are in adaptive-kneser-threshold-agent17.md.
"""
from argparse import ArgumentParser
from fractions import Fraction as Q
from math import comb, isqrt
import json
from functools import lru_cache


def ceilq(x):
    return -(-x.numerator // x.denominator)


def dyadic_up(x, bits=256):
    den = 1 << bits
    return Q(ceilq(x * den), den)


def sqrt_up(x, bits=128):
    den = 1 << bits
    a = isqrt(ceilq(x * den * den))
    if a*a*x.denominator < x.numerator*den*den:
        a += 1
    return Q(a, den)


def log2_up(x):
    """Smallest integer m >= 0 with x <= 2**m."""
    if x <= 1:
        return 0
    m = max(0, x.numerator.bit_length()-x.denominator.bit_length())
    return m + ((1 << m)*x.denominator < x.numerator)


def refine_support(delta, D, q):
    """Iterate the sparse-projection estimate; round bounds UP dyadically."""
    D = min(Q(1), dyadic_up(D))
    for _ in range(8):
        if not 0 < D <= Q(1,2):
            break
        coeff = D * (1 + Q(7*log2_up(2/D),10)/q)
        if coeff >= 1:
            break
        new = dyadic_up(delta/(1-coeff))
        if new >= D:
            break
        D = new
    return D


def round_support(k,n,N,p,delta,q=None,q2=None):
    """Return exact density upper bound for symmetric difference with a star.

    Return None if the sufficient elementary affine rounding conditions fail.
    """
    p0=Q(k,n)
    q = Q(k*(n-k),n*(n-1)) if q is None else q
    q2=Q(k*(k-1)*(n-k)*(n-k-1),n*(n-1)*(n-2)*(n-3)) if q2 is None else q2
    eps=sqrt_up(2*delta/q)
    if eps >= Q(1,3) or (1-2*eps)**2 <= 2*delta/q2:
        return None
    # If all coefficients are in the low group, the Johnson Dirichlet
    # cross term gives (1-eps)*gamma1*Var(g) <= eps*gammamax*delta.
    gamma1=Q(n,k*(n-k));gammamax=Q(n-k+1,n-k)
    if (p*(1-p) <= (Q(n,2)+1)*delta and
        (1-eps)*gamma1*(p*(1-p)-delta)<=eps*gammamax*delta):
        return None
    if p >= (1-p0)*(1-eps):
        return None
    D=2*p0*(1-p0)*eps+Q(1-2*p0,N)
    # The coefficient spread bound also implies the earlier coarse estimate.
    coarse=9*n*delta+Q(1,N*N)
    D=min(D,coarse)
    if coarse <= Q(1,2*n):
        D=min(D,2*delta)
    return refine_support(delta,D,q)


class Kneser:
    def __init__(self,k,n):
        assert k>=4 and n>2*k
        self.k,self.n,self.h=k,n,n-2*k
        self.N,self.d=comb(n,k),comb(n-k,k)
        self.alpha,self.b=comb(n-1,k-1),comb(n-k-1,k-1)
        self.M=self.N-self.alpha
        self.r=Q(self.b,self.d)
        self.g0=1-Q(k*(k-1),(n-k)*(n-k-1))
        self.p=Q(self.alpha+1,self.N)
        self.p0=Q(k,n)
        self.gap=self.r-Q(comb(n-k-3,k-3),self.d)
        self.B=(self.b-1)*(self.d-2)+2
        self.R=Q(self.b*self.d,self.M)

    @lru_cache(maxsize=256)
    def sparse(self,u):
        """Positive-spectrum telescoping projector bound for 2e(U)/(d|U|)."""
        n,k,N,d=self.n,self.k,self.N,self.d
        u=min(u,N)
        if u<=0:
            return Q(0)
        v=comb(n-k-2,k-2)
        total=u*(d-v)
        for l in range(2,k+1,2):
            x=min(N,u*comb(n,l))
            if x==N:
                total+=v*N
                break
            nextv=comb(n-k-l-2,k-l-2) if l+2<=k else 0
            total+=(v-nextv)*x
            v=nextv
        return min(Q(1),Q(total,N*d))

    def component_target(self):
        # For |U|>=u*, spectral cut >= M; below u* use small-set bound.
        ustar=ceilq(Q(self.M,self.d)/(self.g0*self.p0))
        e=self.sparse(ustar)
        if e==1:
            return ustar,e
        return min(ustar,ceilq(Q(self.M,self.d)/(1-e))),e

    def stability(self,L):
        edge_upper=self.p*self.sparse(L-1)
        delta=edge_upper/self.gap
        D=round_support(self.k,self.n,self.N,self.p,delta)
        if D is not None:
            # e(F) >= bt-e(T,D) gives an additional exact near-star
            # bootstrap, independent of the sparse projection refinement.
            for _ in range(8):
                loss=self.sparse(ceilq(D*self.N))/self.r
                if loss>=1:break
                new=dyadic_up(edge_upper/(self.r*(1-loss)))
                if new>=D:break
                D=refine_support(delta,new,Q(self.k*(self.n-self.k),self.n*(self.n-1)))
        return delta,D

    def enough(self,L,loss):
        return 1+self.b*(1-loss)>L-1

    def bootstrap(self,L,loss):
        """Return upper bound for t=outsiders after codegree packing."""
        k,n,h,b=self.k,self.n,self.h,self.b
        if loss>=1:
            return None
        ell=Q(L-1,b)
        best=None; best_choice=None
        # All choices are rational. Grid plus near-boundary retention choices.
        vals={Q(i,100) for i in range(1,100)}
        vals.update((1-loss)*Q(i,20) for i in range(1,20))
        # Avoid unwieldy denominators while preserving valid retention choices.
        vals={Q((v*10000).__floor__(),10000) for v in vals if 0<v<1-loss}
        balls=[]; codes=[]; vball=1
        for j in range(1,min(h+1,10)+1):
            if j>1:
                i=j-1; vball+=comb(k,i)*comb(n-1-k,i)
            balls.append(vball)
            codes.append(Q(comb(n-k-1-j,k-1),b) if j<=h else Q(0))
        for tau in sorted(vals,reverse=True):
            if tau<=0: continue
            good=1-loss/(1-tau)
            if good<=0:continue
            v=Q(ceilq(tau*b),b)
            if v>ell:
                return (0,('direct',str(tau)))
            for j,(ball,c) in enumerate(zip(balls,codes),1):
                den=v*v-ell*c
                if den<=0: continue
                m=(ell*(v-c)/den).__floor__()
                if m<1: return (0,('direct',str(tau),j))
                t=ceilq(Q(self.alpha*m*ball,b)/(v*good))
                if best is None or t<best:
                    best,best_choice=t,(str(tau),j,m)
        if best is None:return None
        return best,best_choice

    def near_star_cap(self):
        """Check every superset of b-1-star has boundary >= B."""
        if not (3*self.h>self.k and 2*self.h<self.k and self.b>=20):
            return False
        rho=Q(self.h,self.k+self.h-1)
        a=self.b//8
        # Each addition strictly increases cut while adding <= a vertices.
        if 2*(1+rho*self.b+a)>=self.d: return False
        ustar=ceilq(Q(self.b,1)/(self.g0*self.p0))
        # |U|>=ustar implies boundary>=bd>B; |U| in remaining range use bound.
        if ustar<=self.b-1+a+1:return True
        return self.d*(self.b+a)*(1-self.sparse(ustar))>=self.B

    def shadow_charge(self,L,t):
        """Finite weighted close/exception compression, with all levels optimized."""
        k,h,b=self.k,self.h,self.b
        if not (3*h>k and 2*h<k and self.near_star_cap()):return None
        rho=Q(h,k+h-1);ell=Q(L-1,b)
        # Choose a rational bad-loss threshold below the two-good exclusion.
        eta=min(Q(1,3),(2-rho-ell)/2-Q(1,10000))
        if eta<=0:return None
        E2=self.sparse(min(self.N,2*t));expansion=2*eta*self.r/E2-1 if E2>0 else None
        if expansion is not None and expansion<=0:return None
        exceptional=Q(6,expansion) if expansion is not None else Q(0)
        if exceptional>=1:return None
        coeff=exceptional
        for s in range(1,h):
            j=h-s
            # KK: smallest integer C with comb(k+s-1+C,k+s-1)>=t.
            a=k+s-1
            lo,hi=0,k+1
            while comb(a+hi,a)<t:hi*=2
            while lo<hi:
                mid=(lo+hi)//2
                if comb(a+mid,a)>=t:hi=mid
                else:lo=mid+1
            C=lo
            ratio=Q(1)
            for i in range(s):ratio*=Q(C+1+i,k+i)
            # Multiplicity bound per container, taking its far weight into account.
            kk=max(Q(3*((k+h-f*h-s)//j),3-f) for f in range(3))*ratio
            # Direct short-level incidence: pack h-complements on unused ground.
            counts=[]
            for f in range(3):
                den=Q(h*h,k+h-f*h)-s
                if den<=0:
                    counts=None;break
                m=((h-s)/den).__floor__()
                counts.append(Q(3*m,3-f))
            direct=max(counts)/comb(k+s-1,s) if counts is not None else None
            coeff+=min(kk,direct) if direct is not None else kk
            if coeff>=1:return None
        return coeff

    def critical(self):
        """Certify sn=gon=M at this n, assuming B>=M."""
        if self.B<self.M:return {'passed':False,'stage':'below'}
        L,ecut=self.component_target()
        delta,D=self.stability(L)
        if D is None:return {'passed':False,'stage':'rounding','delta':float(delta),'L_over_b':float(Q(L,self.b))}
        U=ceilq(D*self.N)
        loss=self.sparse(U)/self.r
        if self.enough(L,loss):return {'passed':True,'stage':'direct','delta':float(delta),'loss':float(loss),'L_over_b':float(Q(L,self.b))}
        t=(U+1)//2
        choices=[]
        for step in range(4):
            boot=self.bootstrap(L,loss)
            if boot is None:break
            t_new,choice=boot
            choices.append(choice)
            if t_new==0:return {'passed':True,'stage':'packing-direct','delta':float(delta),'choices':choices}
            if t_new>=t:break
            t=t_new
            loss=self.sparse(2*t)/self.r
            if self.enough(L,loss):return {'passed':True,'stage':'bootstrap','delta':float(delta),'loss':float(loss),'choices':choices,'L_over_b':float(Q(L,self.b))}
        charge=self.shadow_charge(L,t)
        if charge is not None and charge<1:return {'passed':True,'stage':'shadow','charge':float(charge),'choices':choices,'L_over_b':float(Q(L,self.b))}
        return {'passed':False,'stage':'bootstrap','delta':float(delta),'loss':float(loss),'choices':choices,'L_over_b':float(Q(L,self.b))}


def threshold(k):
    lo,hi=2*k+1,5*k
    while lo<hi:
        n=(lo+hi)//2;g=Kneser(k,n)
        if g.B>=g.M:hi=n
        else:lo=n+1
    return lo


def lower(k,n0):
    # B/M is monotone. R=bd/M increases strictly, and once R<1/2 the
    # one-outsider witness works at all smaller n.
    n=n0-1
    while n>2*k:
        g=Kneser(k,n)
        if g.R<Q(1,2):return True
        if (g.b+1)*(g.d-2)+2<g.M:
            n-=1;continue
        if 2*g.h<k and g.B<g.M and g.b>=3:
            n-=1;continue
        return False
    return True


def interval_tail(k,nlo,nhi):
    """Uniform certificate for nlo<=n<=nhi (up to 5k).

    At nlo, let u* be the unrounded spectral cut target. The quantities
    (n-k)*C(n,l)/d and C(n,l)/N are nonincreasing for l<=k-1, as is
    the Kneser eigenvalue of any fixed even degree. Consequently the
    positive spectral projection bound at the left endpoint applies uniformly
    to all u<=ceil(u*) and to u<L=ceil(s*M/d). The proof uses the unrounded
    density bound plus 1/N, rather than assuming monotonicity of ceilings.
    """
    g=Kneser(k,nlo)
    if nlo>=5*k:return {'passed':True,'stage':'linear'}
    if not (nlo<=nhi<=5*k and g.p<=Q(1,2)):
        return {'passed':False,'stage':'tail-range'}
    # ceil at left may not upper-bound the right endpoint after multiplication,
    # so use ceil(unrounded left + 1) to cover the uniform 1/N rounding term.
    ustar=ceilq(Q(g.M,g.d)/(g.g0*g.p0)+1)
    ecut=g.sparse(ustar)
    if ecut>=1:return {'passed':False,'stage':'cut'}
    s=1/(1-ecut)
    u0=ceilq(s*Q(g.M,g.d))
    rmax=g.r;rmin=Q(k,nhi-k)
    gap=min(rmax-rmax**3,rmin-rmin**3)
    delta=g.p*g.sparse(u0)/gap
    q=Q(k*(nhi-k),nhi*(nhi-1))
    q2=Q(k*(k-1)*(nhi-k)*(nhi-k-1),nhi*(nhi-1)*(nhi-2)*(nhi-3))
    eps=2*sqrt_up(delta/q)
    if eps>=Q(1,4) or (1-4*eps)**2<=4*delta/q2:return {'passed':False,'stage':'pair-rounding','delta':float(delta)}
    pmin=Q(k,nhi)
    if pmin*(1-pmin)<=(nhi+1)*delta:return {'passed':False,'stage':'zero-rounding','delta':float(delta)}
    if 1-2*g.p0-Q(1,g.N)<=eps:return {'passed':False,'stage':'complement-rounding','delta':float(delta)}
    D=min(2*g.p0*(1-g.p0)*eps+Q(1,g.N),9*nhi*delta+Q(1,g.N*g.N))
    if 9*nhi*delta+Q(1,g.N*g.N)<=Q(1,2*nhi):D=min(D,2*delta)
    D=refine_support(delta,D,q)
    loss=rmax+(1/rmin-rmin)*D
    passed=1-loss>=s/g.R
    return {'passed':passed,'stage':'uniform-tail','delta':float(delta),'loss':float(loss),'R':float(g.R),'D':float(D)}


def tail(k,n0):
    """Cover n0..5k by interval certificates, bisect only when necessary."""
    pending=[(n0,5*k)];count=0
    while pending:
        lo,hi=pending.pop()
        v=interval_tail(k,lo,hi)
        if v['passed']:
            count+=1;continue
        if lo==hi:
            # Adaptive critical certificate also applies above the threshold.
            q=Kneser(k,lo).critical()
            if q['passed']:
                count+=1;continue
            v['n']=lo;v['pointwise']=q;return v
        mid=(lo+hi)//2
        pending.extend(((mid+1,hi),(lo,mid)))
    return {'passed':True,'stage':'uniform-tail','intervals':count}


def verify(k):
    n=threshold(k)
    a=lower(k,n);b=Kneser(k,n).critical();c=tail(k,n+1)
    return {'k':k,'ncrit':n,'passed':a and b['passed'] and c['passed'],'lower':a,'critical':b,'tail':c}


def main():
    p=ArgumentParser();p.add_argument('--k',type=int);p.add_argument('--scan',nargs=2,type=int)
    p.add_argument('--verbose',action='store_true');args=p.parse_args()
    if args.k:print(json.dumps(verify(args.k),sort_keys=True))
    if args.scan:
        lo,hi=args.scan;lastfail=None;stages={};fails=[]
        for k in range(lo,hi+1):
            q=verify(k)
            if not q['passed']:
                lastfail=k;fails.append(k)
            key=('pass' if q['passed'] else 'fail')+'-'+q['critical']['stage']+'-'+q['tail']['stage']
            stages[key]=stages.get(key,0)+1
            if args.verbose or not q['passed']:print(json.dumps(q,sort_keys=True),flush=True)
            Kneser.sparse.cache_clear()
        print(json.dumps({'range':[lo,hi],'passed':hi-lo+1-len(fails),'last_failed':lastfail,'fails':fails,'stages':stages},sort_keys=True))


if __name__=='__main__':main()
