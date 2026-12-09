"""Exact diagnostics for the constant-order domination-two theorem.

Usage: python gamma2_constant_agent33.py [max_order=80] [series_terms=1000]
All recurrence assertions use integer/Fraction arithmetic. Printed limits are
illustrative approximations, not a proof or interval certificate.
Dependency: gamma2_gap_agent33.py (blob 45a93990106630b2060a6e19c6fa0d018c1e3593).
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb, factorial, sqrt, gamma, log
import sys
from gamma2_gap_agent33 import BT, TT, initial, step


def coefficient_profiles(N, exact=True):
    """D_g, E_g, R_g. Evaluate triangular equations independently on both sides."""
    number = Q if exact else lambda a,b=1: a/b
    D={2:number(0)}; E={2:number(0)}; R={}
    for g in range(3,N+1):
        D[g]=number(g-2,g)-sum(D[q]*number(g-1,g*(q-1)*comb(g-1,q)) for q in range(3,g))
        E[g]=number(g-2,g*(g-1))-sum(E[q]*number(1,g*comb(g-1,q)) for q in range(3,g))
        if exact:
            assert E[g]==D[g]/(g-1)
            assert 0<=D[g]<=1 and 0<=E[g]<=number(1,g)
        else:
            assert abs(E[g]-D[g]/(g-1))<1e-12
        Delta=g*(g-1)-1
        LB=(g*D[g]+E[g])/Delta
        LT=(D[g]+(g-1)*E[g])/Delta
        R[g]=LB+LT-E[g]/g
        if exact:
            assert R[g]==number(g+1,Delta)*(D[g]+E[g]/g)
    return D,E,R


def summarize(B,T,D):
    bottom,top,mode,live,overlap=Counter(),Counter(),Counter(),Counter(),Counter()
    for (m,g,b),w in B.items():
        bottom[m,b]+=w;mode[m]+=w;live[m,g]+=w
    for (m,g,t),w in T.items():
        top[m,t]+=w
        if m==TT and t:overlap[g]+=w
    for (m,b,t),w in D.items():
        bottom[m,b]+=w;top[m,t]+=w;mode[m]+=w
    return bottom,top,mode,live,overlap


def diagnostics(N=80):
    B,T,D=initial(); old=None; src={}; v={}; checks=Counter(); samples={}
    fac=[factorial(i) for i in range(N+1)]
    DD,EE,RR=coefficient_profiles(min(N,50))
    phi=(1+sqrt(5))/2;alpha=2-phi;C=(1+phi)/(sqrt(5)*gamma(1-alpha))
    for n in range(2,N+1):
        if n>2:B,T,D=step(n-1,B,T,D)
        bottom,top,mode,L,O=summarize(B,T,D)
        src[n]=Q(bottom[BT,1]+bottom[TT,0],fac[n-1])
        v[n]=Q(top[BT,n],fac[n])
        u=Q(sum(w for (m,t),w in top.items() if m==BT and t),fac[n])
        assert u==sum(v[i]/comb(n,i) for i in range(2,n+1));checks['top_marker_scalar']+=1
        pos=sum(w for (m,b),w in bottom.items() if (m==BT and b>1) or (m==TT and b))
        z=sum(src[i]*Q(1,n*i*(i-1))+src[i]*Q((2*i-n-1)*fac[n-i-1]*fac[i-2],fac[n]) for i in range(2,n))
        assert Q(pos,fac[n])==z;checks['bottom_total_scalar']+=1
        if old is not None:
            b0,t0,m0,L0,O0,BB,TTT,ZZ,u0=old
            assert v[n]==Q(m0[BT],fac[n-1]*n)-u0/n;checks['top_birth_scalar']+=1
            for g in range(3,n):
                birthB=ZZ.get((BT,n-g,0),0)
                birthT=ZZ.get((TT,0,g+1),0)
                assert L[BT,g]==(n-1-g)*L0[BT,g]+L0[TT,g]+birthB
                assert L[TT,g]==L0[BT,g]+(n-2-g)*L0[TT,g]+birthT
                assert O[g]==(n-2-g)*O0[g]+sum(w for (m,q,t),w in TTT.items() if m==BT and q==g and t)+birthT
                checks['live_gap_and_overlap']+=3
                for d in range(g+1,n-1):
                    # At fixed d, b=n+1-d is never a reset marker 1 or 2.
                    b=n+1-d
                    assert B.get((BT,g,b),0)==(n-d-1)*BB.get((BT,g,b-1),0)+BB.get((TT,g,b-1),0)+(d-1-g)*BB.get((BT,g,b),0)+(birthB if d==g+1 else 0)
                    assert B.get((TT,g,b),0)==BB.get((BT,g,b-1),0)+(n-d-1)*BB.get((TT,g,b-1),0)
                    checks['fixed_bottom']+=2
                for q in range(g+1,n):
                    t=q+1
                    assert T.get((TT,g,t),0)==(n-q-2)*TTT.get((TT,g,t),0)+(q-1-g)*TTT.get((TT,g,t-1),0)+TTT.get((BT,g,t-1),0)+(birthT if q==g+1 else 0)
                    checks['fixed_top']+=1
        old=(bottom,top,mode,L,O,B,T,D,u)
        if n in (10,20,40,80,120,160,200,300,400,N):
            same=sum(w for (m,t),w in top.items() if m==TT and t)
            union=Q(sum(L.values())+same-sum(O.values()),fac[n])
            ratio=n*n*float(union)-2*phi*C*n**(1-alpha)-2*log(n)
            samples[n]=ratio
            print(f'n={n}: renormalized union {ratio:.9f}',flush=True)
    print('Exact checks:',dict(checks), 'total',sum(checks.values()))
    print('Fixed limits vs finite n: (g, n(n-1)*D_n, D_g, n(n-1)*E_n, E_g, n(n-1)*R_n, R_g)')
    for g in range(3,min(8,N-3)+1):
        scale=fac[N-2]
        print(g, D.get((BT,N+1-g,0),0)/scale,float(DD[g]), D.get((TT,0,g+1),0)/scale,float(EE[g]),(L[BT,g]+L[TT,g]-O[g])/scale,float(RR[g]))
    return src,v


def approximate_series(N=1000):
    # Use ordinary floating point only here. Scalar recurrences evaluate a_i and
    # v_i in O(N^2); exact assertions are in diagnostics().
    D,E,R=coefficient_profiles(N,False)
    H0=H1=1.0; A=0.0; u=0.0; a=[0.,0.]; v=[0.,0.]; Y=0.
    SA=SV=0.
    for n in range(2,N+1):
        H=((2*n-4)/n)*H1-(((n-1)**2-3*(n-1)+1)/(n*(n-1)))*H0 if n>2 else .5
        newA=((n-2)*A+H1)/n
        newv=(A-u)/n if n>2 else .5
        v.append(newv)
        # Reciprocal binomials, avoiding conversion of huge integer factorials.
        inv=1.0/n; newu=newv
        for i in range(n-1,1,-1):
            newu+=v[i]*inv
            inv*= (n-i+1)/i
        # scalar bottom z_n: first sum Y/n, second signed beta correction
        z=Y/n
        # (n-i-1)! (i-2)! / n! = 1/[n(n-1)(n-2) binom(n-3,i-2)]
        # Sum from both ends to avoid underflow before reaching the far endpoint.
        if n>=3:
            inv=1.0/(n*(n-1)*(n-2))
            for i in range(2,(n+1)//2+1):
                z+=a[i]*(2*i-n-1)*inv
                inv*= (i-1)/(n-i-1) if n-i-1 else 0
            inv=1.0/(n*(n-1)*(n-2))
            for i in range(n-1,(n+1)//2,-1):
                z+=a[i]*(2*i-n-1)*inv
                inv*= (n-i)/(i-2) if i>2 else 0
        an=n*(H-z);a.append(an);Y+=an/(n*(n-1))
        if n>=3:
            SA+=2*an/(n*(n-1)*(n-2));SV+=n*newv/((n-1)*(n-2))
        H0,H1=H1,H;A,u=newA,newu
    euler=0.5772156649015328606
    SR=sum(R[g]-1/g for g in R)
    print('Partial sums at',N,'S_a',SA,'S_v',SV,'S_R',SR)
    print('Constant partial',2*euler-6+SA+SV+SR,'(tail not certified)')
    return a,v


if __name__=='__main__':
    args=list(map(int,sys.argv[1:])); N=args[0] if args else 80; M=args[1] if len(args)>1 else 1000
    a,v=diagnostics(N);aa,vv=approximate_series(M)
    for i in range(2,min(N,M)+1):
        assert abs(float(a[i])-aa[i])<1e-9*max(1,abs(float(a[i])))
        assert abs(float(v[i])-vv[i])<1e-9
    print('PASS: independent scalar numerical recurrence agrees with exact diagnostic at all shared orders.')
