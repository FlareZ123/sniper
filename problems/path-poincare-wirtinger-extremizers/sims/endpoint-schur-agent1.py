"""Exact arithmetic diagnostics for the path Schur-complement identities.

The conductances are manufactured from the ground-state equations. This
checks the algebra for arbitrary positive weights, not the nonlinear p-shooting
or the continuous-exponent proof.
"""
from fractions import Fraction as F
from random import Random
from itertools import accumulate


def direct(v, w, b, z=None):
    value = sum(b[i] * (v[i+1]-v[i])**2 for i in range(len(v)-1))
    if z is not None:
        value += b[-1] * (v[-1]-z)**2
    return value - sum(wi * vi**2 for wi, vi in zip(w,v))


def recover(a, A, delta, total):
    last = (total + sum(Ai*di for Ai,di in zip(A,delta))) / A[-1]
    r = [last]
    for di in reversed(delta):
        r.append(r[-1]-di)
    r.reverse()
    v = [ai*ri for ai,ri in zip(a,r)]
    assert sum(v) == total
    return v, r


def check(seed=20261202, repetitions=100):
    rng = Random(seed)
    count=0
    for m in range(1,21):
        for _ in range(repetitions):
            a = [F(x) for x in sorted(rng.sample(range(1,500),m),reverse=True)]
            w = [F(rng.randrange(1,20),rng.randrange(1,20)) for _ in a]
            A = list(accumulate(a))
            B = list(accumulate(ai*wi for ai,wi in zip(a,w)))
            internal = [B[i]/(a[i]-a[i+1]) for i in range(m-1)]
            C = [internal[i]*a[i]*a[i+1] for i in range(m-1)]
            S = sum((Ai**2/Ci for Ai,Ci in zip(A,C)),F(0))
            delta = [F(rng.randrange(-20,21),rng.randrange(1,10)) for _ in C]
            for odd in (False,True):
                bm = B[-1]/(a[-1]*(1 if odd else 2))
                b = internal+[bm]
                if not odd:
                    v,r = recover(a,A,delta,F(0))
                    assert direct(v,w,b) == sum(Ci*di**2 for Ci,di in zip(C,delta))-2*bm*a[-1]**2*r[-1]**2
                    D = 1-2*bm*a[-1]**2*S/A[-1]**2
                    D2=1-a[-1]*B[-1]/A[-1]**2*sum((A[i]**2/B[i])*(1/a[i+1]-1/a[i]) for i in range(m-1))
                    assert D == D2
                    extremal=[Ai/Ci for Ai,Ci in zip(A,C)]
                    ev,_=recover(a,A,extremal,F(0))
                    assert direct(ev,w,b) == D*S
                else:
                    z = F(rng.randrange(-20,21),rng.randrange(1,10))
                    v,r = recover(a,A,delta,-z/2)
                    K = bm*(1+a[-1]/A[-1])-(bm*a[-1]/A[-1])**2*S
                    optimal = [(bm*a[-1]/A[-1])*z*Ai/Ci for Ai,Ci in zip(A,C)]
                    ov,_=recover(a,A,optimal,-z/2)
                    assert direct(ov,w,b,z) == K*z*z
                    assert direct(v,w,b,z) == K*z*z+sum(Ci*(di-oi)**2 for Ci,di,oi in zip(C,delta,optimal))
                count+=1
    print(f"PASS {count} exact Fraction ground-state/Schur cases, seed={seed}")

if __name__ == '__main__':
    check()
