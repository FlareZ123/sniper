#!/usr/bin/env python3
"""Certify the time-coordinate monotonicity clause of 2024 C2.
The derivative in a is bounded on a full rectangle, not sampled roots.
"""
from certify_agent24 import I,Q,S,PI,gamma_inv,gamma_range,exp_i,log_i,shift_bound,ceildiv
from functools import lru_cache

N=39
A=Q(1599,1000); B=Q(2); L=Q(157,50); R=Q(5211,1000)

@lru_cache(maxsize=16384)
def lgt(t): return log_i(I.of(t))

@lru_cache(maxsize=65536)
def xpow(a,t): return exp_i(a*lgt(t))

@lru_cache(maxsize=65536)
def coeff(a,b):
    z=[]
    for k in range(N+1):
        g,p=gamma_range(a*k+2,b*k+2)
        z.append((k*g if k%2==0 else -k*g,p))
    return z

# |log t - psi(ak+2)| <= 2 + (Bk+2) on this rectangle.
assert lgt(R).hi<2*S and R*R<28
k=N+1
assert 2*Q(k+1,k)**2*28 < A*k+2
TAIL=(2*k*(B*k+4)*I.of(28)**k*gamma_inv(A*k+2)).hi
assert TAIL*1000000<S


def box_upper(a,b,l,r):
    lt=I(lgt(l).lo,lgt(r).hi)
    cs=[(g*(lt-p)).hi for g,p in coeff(a,b)]
    # Coarsen x bounds outward for inexpensive exact polynomial translation.
    D=1<<20
    x=Q(xpow(a,l).lo*D//S,D)
    y=Q(ceildiv(xpow(b,r).hi*D,S),D)
    v,d=shift_bound(cs,x,y,upper=True)
    return v*S+TAIL*d,d*S


def certify():
    todo=[(A,B,L,R,0)]; leaves=0; depth=0; worst=None
    while todo:
        a,b,l,r,d=todo.pop()
        v,q=box_upper(a,b,l,r)
        if v<0:
            leaves+=1; depth=max(depth,d)
            if worst is None or v*worst[1]>worst[0]*q: worst=(v,q)
            if leaves%10000==0: print('progress',leaves,'pending',len(todo),'depth',depth,flush=True)
            continue
        assert d<30,('unresolved',a,b,l,r)
        if (b-a)*10>=r-l:
            m=(a+b)/2
            todo.extend([(a,m,l,r,d+1),(m,b,l,r,d+1)])
        else:
            m=(l+r)/2
            todo.extend([(a,b,l,m,d+1),(a,b,m,r,d+1)])
    print('C2 time derivative upper negative:',leaves,'rectangles, max depth',depth,'worst ceil 1e-9 units',ceildiv(worst[0]*10**9,worst[1]),flush=True)
    print('PASS: strict time-coordinate monotonicity derivative',flush=True)


if __name__=='__main__': certify()
