"""Exact diagnostics for the logarithmic third-order domination-two theorem.
Run in sims/: python gamma2_logarithmic_agent33.py [N=150] [formulaN=80].
The asymptotic proof is analytic. All recurrence/closed-form comparisons are integers.
"""
from collections import Counter, defaultdict
from math import comb, factorial, sqrt, gamma, log
from gamma2_gap_agent33 import BT, TT, initial, step
import sys

def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def bottom_formula(n,s,d,E,f,d0):
    assert s>=1 and d>=d0 and s+d==n
    return f[s-1]*sum(E[i]*(f[d-1]//f[i-1])*(int(i==d)+choose(n-i-1,d-i+1)) for i in range(d0,d+1))

def top_formula(n,s,d,U,f):
    assert s>=2 and d>=2 and s+d==n
    return f[d-2]*sum(U[i]*(f[s-1]//f[i-1])*choose(n-i,s-i+2) for i in range(2,s+1))

def extract(n,B,T,D,gap=None):
    """Bottom and top raw marginals; if gap=1, compress n and t by one."""
    m=n-(gap or 0)
    Z=Counter(); W=Counter()
    for (mode,g,b),c in B.items():
        if gap is None or gap==g: Z[mode,b]+=c
    for (mode,g,t),c in T.items():
        if gap is None or gap==g: W[mode,t-(gap or 0) if t else 0]+=c
    if gap is None:
        for (mode,b,t),c in D.items(): Z[mode,b]+=c; W[mode,t]+=c
    assert sum(Z.values())==sum(W.values())
    return m,Z,W

def cohort_step(j,C,D):
    R=Counter()
    for (kind,g,mode),c in C.items():
        R[kind,g,BT]+=c*(j-g) if mode==BT else c
        R[kind,g,TT]+=c if mode==BT else c*(j-1-g)
    for (m,b,t),c in D.items():
        if m==BT:
            g=j+1-b
            assert g>=3
            R['fresh' if b==1 else 'bad',g,BT]+=c
        elif t:
            g=t-1
            assert g>=3
            R['top',g,TT]+=c
    return +R

def run(N=150,formulaN=80):
    B,T,D=initial()
    E={};E1={};U={};f=[factorial(i) for i in range(N+1)]
    cohorts=Counter({('initial',1,BT):1})
    bottom_checks=top_checks=gap_checks=0
    phi=(1+sqrt(5))/2;alpha=2-phi;beta=1+phi
    C=beta/(sqrt(5)*gamma(1-alpha))
    for n in range(2,N+1):
        _,Z,W=extract(n,B,T,D)
        m,Z1,W1=extract(n,B,T,D,1)
        E[n]=Z[BT,1]+Z[TT,0]
        E1[m]=Z1[BT,1]+Z1[TT,0]
        U[n]=W[BT,n]
        assert Z[BT,2]==0 and Z1[BT,2]==0
        assert sum(Z.values())==sum(cohorts.values())+sum(D.values())
        if n<=formulaN:
            for d in range(2,n):
                s=n-d;b=s+1
                assert Z[BT,b]+Z[TT,b]==bottom_formula(n,s,d,E,f,2),(n,s,d)
                bottom_checks+=1
            for d in range(1,m):
                s=m-d;b=s+1
                assert Z1[BT,b]+Z1[TT,b]==bottom_formula(m,s,d,E1,f,1),(m,s,d)
                gap_checks+=1
            for s in range(2,n-1):
                d=n-s
                assert W[TT,s+1]==top_formula(n,s,d,U,f),(n,s,d)
                top_checks+=1
            for g in range(n+1):
                assert sum(choose(r,g) for r in range(n+1))==choose(n+1,g+1)
            for t in range(2,n+1):
                assert W[BT,t]==U[t]*f[n-t]
        expected=Counter()
        for (mode,g,b),c in B.items(): expected[g,mode]+=c
        observed=Counter()
        for (kind,g,mode),c in cohorts.items(): observed[g,mode]+=c
        assert observed==expected
        H=sum(Z.values());L=sum(cohorts.values());w=sum(c for (mode,t),c in W.items() if mode==TT and t)
        P=sum(c for (m,b,t),c in D.items() if not t)
        overlap=L+w-(H-P)
        assert overlap==sum(c for (mode,g,t),c in T.items() if mode==TT and t)
        # Every cohort starting BT can be in TT only after at least one switch.
        assert overlap<=sum(c for (kind,g,mode),c in cohorts.items() if mode==TT)
        if n in (10,20,50,100,N):
            norm=f[n];scale=n*n/log(n)
            bad=sum(c for (kind,g,mode),c in cohorts.items() if kind=='bad')
            top=sum(c for (kind,g,mode),c in cohorts.items() if kind=='top')
            print('n',n,'union log ratio',scale*((H-P)/norm-2*phi*C*n**(-1-alpha)),
                  'BT-bad log ratio',scale*bad/norm,
                  'same-top log ratio',scale*(w/norm-C*n**(-1-alpha)),
                  'TT-birth n^2 mass',n*n*top/norm,'overlap n^2',n*n*overlap/norm,flush=True)
        if n<N:
            cohorts=cohort_step(n,cohorts,D)
            B,T,D=step(n,B,T,D)
    print('PASS:',bottom_checks,'bottom formula checks;',gap_checks,'compressed gap-one checks;',top_checks,'top formula checks; cohort and overlap identities through',N)

if __name__=='__main__': run(*map(int,sys.argv[1:]))
