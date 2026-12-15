#!/usr/bin/env python3
"""Discover dyadic test points from the joint saddle phase.

Floating point is used only to discover candidate points; joint_saddle_cert15.cpp
checks exact signs, support, symmetry and point order, proving all roots for
each passing finite pair. No numerical saddle accuracy is assumed.
"""
import cmath
import math
import sys


def bisect(f, lo, hi, increasing=True):
    for _ in range(52):
        mid = (lo + hi) / 2
        if (f(mid) > 0) == increasing:
            hi = mid
        else:
            lo = mid
    return (lo + hi) / 2


def nodes(t, d):
    M = t*d
    E = t*(d-1)
    alpha = (t+1)/2
    ks = list(range(1,t+1))
    X = lambda v: d*sum(1/(v+k) for k in ks)
    C = lambda v: d*sum(1/(v+k)**2 for k in ks)
    J = math.ceil(bisect(lambda v:C(v)-4,0,math.sqrt(M),False))
    s=1
    p = lambda n: math.comb(math.comb(t+n,t),d)
    while p(s)==0:
        s+=1
    if not s<J<E//2:
        raise ValueError(f'no seam t={t} d={d} s={s} J={J}')
    xJ=X(J)
    def phase(x, initial=None):
        w=complex(x, math.pi)
        if initial is not None:
            u=initial
        elif x >= math.sqrt(d):
            v=bisect(lambda v:X(v)-x,0,M/x,False)
            u=complex(v,-math.pi/C(v))
        else:
            u=M/w-alpha
        for _ in range(40):
            f=d*sum(1/(u+k) for k in ks)-w
            df=-d*sum(1/(u+k)**2 for k in ks)
            step=f/df
            u-=step
            if abs(step)<1e-13*max(1,abs(u)):
                break
        if u.imag>=0 or abs(d*sum(1/(u+k) for k in ks)-w)>1e-7*abs(w):
            if initial is not None: return phase(x)
            raise ArithmeticError(f'saddle discovery failed t={t} d={d} x={x} u={u}')
        H=d*sum(cmath.log(1+u/k) for k in ks)-w*u
        Q=d*sum((u/(u+k))**2 for k in ks)
        Cx=d*sum(1/(u+k)**2 for k in ks)
        up=-1/Cx
        cp=-2*d*sum(1/(u+k)**3 for k in ks)
        deriv=-u.imag-(cp*up/Cx).imag/2
        return H.imag+cmath.phase(u)-cmath.phase(Q)/2,deriv,u,up
    xs=[]
    for n in range(s+1,J):
        xs.append((math.log(p(n+1))-math.log(p(n-1)))/2)
    first=max(xs[0]+1 if xs else xJ+1, math.log(p(s+1))-math.log(p(s))+math.log(8))
    xs=[first]+xs+[xJ]
    ph,der,u,up=phase(xJ)
    ph0=phase(0)[0]
    for j in range(J+1,E//2):
        target=-math.pi*j
        assert ph>target and ph0<target,(t,d,j,ph,ph0,target)
        lo,hi=0.0,xs[-1]
        x=hi;old_u=u
        for _ in range(40):
            trial=x-(ph-target)/der if der>0 else (lo+hi)/2
            if not lo<trial<hi: trial=(lo+hi)/2
            ph,der,u,up=phase(trial,old_u+up*(trial-x))
            x=trial;old_u=u
            if abs(ph-target)<1e-8: break
            if ph>target: hi=x
            else: lo=x
        else: raise ArithmeticError(f'phase discovery failed t={t} d={d} j={j}')
        xs.append(x)
    xs.append(0.0)
    if len(xs)!=E//2-s+1 or not all(a>b for a,b in zip(xs,xs[1:])):
        raise ArithmeticError(f'point order failed t={t} d={d}')
    def dyadic(x):
        # Approximate exp(-x) by a positive dyadic with 24 mantissa bits.
        if x==0: return (1,1)
        z=-x/math.log(2)
        exponent=math.floor(z)
        m=round(2**(z-exponent)*2**24)
        power=24-exponent
        while power>0 and m%2==0:
            m//=2;power-=1
        return m,2**power
    return s,J,[dyadic(x) for x in xs]


def main():
    pairs=[(12,24),(24,12),(16,32),(24,24),(32,48),(48,32),(6,80),(8,100),(100,20),(20,100)]
    if len(sys.argv)>1:
        pairs=[tuple(map(int,arg.split(','))) for arg in sys.argv[1:]]
    for t,d in pairs:
        s,J,ns=nodes(t,d)
        print(t,d,s,J,len(ns))
        for a,b in ns:
            print(a,b)
        print(f'discovered t={t} d={d} s={s} J={J} nodes={len(ns)}',file=sys.stderr)
if __name__=='__main__':main()
