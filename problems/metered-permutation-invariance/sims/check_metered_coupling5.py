"""Finite diagnostics for the ghost and normalized subcoupling identities.
The large-street theorem is analytic; no finite testing proves it.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product, permutations


def first(q, a):
    x = a
    while x in q:
        x += 1
    return x


def step(q, a, t):
    x = first(q, a)
    return (q + (x,))[-t:], x


def terminal(q, n):
    r = 0
    while n-r in q:
        r += 1
    return r


def ghost_check():
    checked = 0
    for n in range(2, 6):
        for t in range(1, min(n, 4)+1):
            for k in range(t+1):
                for q in permutations(range(1, n+1), k):
                    for tail in product(range(1, n+1), repeat=t-1):
                        finals = []
                        for a in range(1, n+1):
                            z = q
                            for p in (a,)+tail:
                                z, _ = step(z,p,t)
                            finals.append(set(z))
                        # Ghost skips first newcomer but initial releases
                        # still follow the original schedule, not queue length.
                        occupied = set(q)
                        newcomers = []
                        for i in range(t):
                            if i:
                                x = first(occupied, tail[i-1])
                                occupied.add(x); newcomers.append(x)
                            if k+i >= t:
                                occupied.remove(q[k+i-t])
                        assert occupied == set(newcomers)
                        assert all(occupied <= f and len(f-occupied)==1 for f in finals)
                        assert all(len(f-g)<=1 for f in finals for g in finals)
                        checked += 1
    return checked


def marg(gamma):
    a,b=defaultdict(F),defaultdict(F)
    for (q,r),w in gamma.items():
        a[q]+=w; b[r]+=w
    return dict(a),dict(b)


def transition(mu,t,n):
    out=defaultdict(F)
    surv=F(0)
    for q,w in mu.items():
        for a in range(1,n+1):
            z,x=step(q,a,t)
            if x<=n:
                out[z]+=w/n; surv+=w/n
    return {q:w/surv for q,w in out.items()},surv


def mismatch(q,r,x,t):
    return sum((a==x)!=(b==x) for a,b in zip(q, r[-len(q):] if q else ()))


def coupling_check():
    checked=0
    for n,t,mmax in [(3,1,7),(4,1,7),(4,2,7),(5,2,6)]:
        gamma={((),()):F(1)}
        for m in range(mmax):
            mu,nu=marg(gamma)
            mu2,pt=transition(mu,t,n)
            nu2,ps=transition(nu,t+1,n)
            c=1/max(pt,ps)
            joint=defaultdict(F)
            birth=defaultdict(F)
            pb=F(0); disc=F(0)
            for (q,r),w in gamma.items():
                for a in range(1,n+1):
                    z,x=step(q,a,t); zz,y=step(r,a,t+1)
                    if (x<=n)!=(y<=n): disc+=w/n
                    if max(x,y)<=n:
                        joint[z,zz]+=w/n*c;pb+=w/n
                        if x!=y: birth[x]+=w/n;birth[y]+=w/n
            expect=sum(w*abs(terminal(q,n)-terminal(r,n))/n for (q,r),w in gamma.items())
            assert disc==expect
            jm,jn=marg(joint)
            aa={q:w-jm.get(q,F(0)) for q,w in mu2.items()}
            bb={r:w-jn.get(r,F(0)) for r,w in nu2.items()}
            delta=1-c*pb
            assert all(w>=0 for w in aa.values()) and all(w>=0 for w in bb.values())
            assert sum(aa.values())==sum(bb.values())==delta<=c*disc
            # Independent product residual coupling.
            if delta:
                for q,a in aa.items():
                    for r,b in bb.items():
                        if a*b: joint[q,r]+=a*b/delta
            assert marg(joint)==(mu2,nu2)
            for x in range(1,n+1):
                old=sum(w*mismatch(q,r,x,t) for (q,r),w in gamma.items())
                new=sum(w*mismatch(q,r,x,t) for (q,r),w in joint.items())
                assert new<=c*(old+birth[x])+2*delta
                checked+=1
            gamma=dict(joint)
    return checked

if __name__=='__main__':
    print('ghost comparisons',ghost_check())
    print('exact rational coupling/site checks',coupling_check())
