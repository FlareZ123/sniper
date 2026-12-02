#!/usr/bin/env python3
"""All small-length conditional rotation-minimum certificates."""
from fractions import Fraction as F
from itertools import permutations
from tempfile import TemporaryDirectory
from pathlib import Path
import subprocess
import penney_conditional_reply_agent27 as cr

def rep(a):return min(a,cr.complement(a))
def expected(k,N):
    ans=[rep(cr.mono(k))]
    if k%2 and N<=2:ans.append(rep(cr.alt(k)))
    return tuple(sorted(ans))

def check_k3():
    pats=list(permutations(range(3)))
    vals={a:cr.cond_exact(a,a[-1:]+a[:-1],1) for a in pats[:3]}
    assert tuple(sorted(a for a,v in vals.items() if v==min(vals.values())))==expected(3,1)
    for a,b,wa,wb,degree,elevation,counts in [
        ((0,2,1),(1,0,2),14,-11,7,0,(35,34)),
        ((0,1,2),(1,2,0),11,-14,11,4,(120,136))]:
        P=cr.initial_poly(a,b,wa,wb)
        for d in range(1,degree+1):
            if d>=3:assert cr.integrated(P)>0
            if d<degree:P=cr.advance(P,a,b)
        for _ in range(elevation):P=cr.elevate(P)
        assert tuple(map(len,P))==counts
        assert all(c>0 for p in P for c in p.values())
    print("k=3 conditional minimizers, exact cone certificates PASS",flush=True)

def short(k):
    pats=list(permutations(range(k)));l=cr.lam(k);H=cr.Hw(k)
    boxes={};values={d:{} for d in range(1,k)}
    for ai,a in enumerate(pats[:len(pats)//2]):
        b=a[-1:]+a[:-1];bi=pats.index(b)
        P=[];Q=[]
        for d in range(1,k):
            p,q=cr.short_counts(a,b,d)
            P.append(p*cr.L(k,d));Q.append(q*cr.L(k,d))
            U=sum(P);V=sum(Q)
            values[d][ai]=(U-V)/(2-U-V)
        boxes[ai,bi]=cr.interval_ratio(P,Q,H,[F(1)]*k,[l**d for d in range(k)])
    for N,v in values.items():
        mn=min(v.values());opt=tuple(sorted(pats[a] for a,x in v.items() if x==mn))
        assert opt==expected(k,N)
    ub=min(hi for lo,hi in boxes.values())
    surv=[ab for ab,(lo,hi) in boxes.items() if lo<=ub]
    print("k",k,"short stage survivors",len(surv),flush=True)
    return surv

def exact_ratio(k,profile,N):
    P,Q,E=profile;R=len(P)+1;assert N<R
    s=[F(1)]*(N+1)
    for m in range(k,N+1):
        s[m]=s[m-1]-F(2,cr.fac(k))*s[m-k]+sum((P[d-1]+Q[d-1])*s[m-k-d]/cr.fac(k) for d in range(1,m-k+1))
    D=sum((P[d-1]-Q[d-1])*s[N-d] for d in range(1,N+1))
    V=2*s[N]-sum((P[d-1]+Q[d-1])*s[N-d] for d in range(1,N+1))
    assert V>0
    return D/V

def min_boxes(ps):
    ub=min(hi for lo,hi in ps.values())
    return [ab for ab,(lo,hi) in ps.items() if lo<=ub]

def prof(exe,k,h,surv,mode=-1):
    return cr.profile_dump(exe,k,h,mode,[f'U {a} {b}' for a,b in surv])

def check(k,exe):
    pats=list(permutations(range(k)));surv=short(k)
    assert len(surv)=={4:12,5:60,6:359,7:2}[k]
    threshold=k
    for h in range(1,11):
        ps=prof(exe,k,h,surv);R=h+2*k-2
        for N in range(threshold,R-1):
            vs={ab:exact_ratio(k,p,N) for ab,p in ps.items()}
            mn=min(vs.values())
            assert tuple(sorted(pats[a] for (a,b),v in vs.items() if v==mn))==expected(k,N)
        l=cr.lam(k)
        surv=min_boxes({ab:cr.interval_ratio(P,Q,E,[F(1)]*R,[l**d for d in range(R)])
                         for ab,(P,Q,E) in ps.items()})
        threshold=R-1
        print("k",k,"h",h,"surviving",len(surv),"threshold",threshold,flush=True)
        if len(surv)==1:break
    if len(surv)>1:
        assert k in (4,5)
        h,mode,j=(20,-2,6) if k==4 else (14,-1,2)
        ps=prof(exe,k,h,surv,mode)
        boxes={ab:cr.scalar_box(k,p,j) for ab,p in ps.items()}
        surv=min_boxes({ab:x[2] for ab,x in boxes.items()})
        assert len(surv)==1
        Nmax=next(iter(boxes.values()))[1]-1
        seq={ab:cr.ratio_sequence(k,p,Nmax) for ab,p in ps.items()}
        margin=F(10)
        for N in range(threshold,Nmax+1):
            bb={ab:cr.condition_at(k,p,N,seq[ab]) for ab,p in ps.items()}
            gap=min(x[0]-bb[surv[0]][1] for ab,x in bb.items() if ab!=surv[0])
            assert gap>0
            margin=min(margin,gap)
        print("k",k,"finite interval",threshold,Nmax,"gap",float(margin),flush=True)
        threshold=Nmax+1
    assert len(surv)==1 and (pats[surv[0][0]],)==expected(k,threshold)
    print("all conditional minimizers k",k,"PASS",flush=True)

if __name__=='__main__':
    check_k3()
    with TemporaryDirectory() as tmp:
        exe=Path(tmp)/'profiles'
        home=Path(__file__).resolve().parent
        subprocess.run(['g++','-O3','-std=c++17','-Wno-return-type',
             str(home/'penney_conditional_reply_profiles_agent27.cpp'),'-o',str(exe)],check=True)
        for k in range(4,8):check(k,exe)
