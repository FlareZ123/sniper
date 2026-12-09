#!/usr/bin/env python3
"""Exact outward-rounded dyadic interval certificate for the charge lemma.
No external libraries. Every accepted box satisfies the inequalities in the proof.
"""
from itertools import combinations
Q = 1 << 40
LNUM, LDEN = 297, 100

def up(n,d):
    assert d>0
    return -(-n//d)
def g_lo(x): return x*Q//(Q-x)
def g_hi(x): return up(x*Q,Q-x)
def mul_hi(a,b): return up(a*b,Q)
def lam_hi(x): return up(LNUM*x,LDEN)

def f_hi(l,h):
    # concavity: tangent at midpoint bounds f everywhere on interval
    m=(l+h)//2
    # f(m)+f'(m)(x-m), in scaled units
    slope_num=LNUM*(Q-m)**2-LDEN*Q**2
    slope_den=LDEN*(Q-m)**2
    x=h if slope_num>=0 else l
    return up(LNUM*m,LDEN)-g_lo(m)+up(slope_num*(x-m),slope_den)

def trim(box):
    l=list(box[::2]); h=list(box[1::2]); n=len(l)
    for i in range(n-2,-1,-1): l[i]=max(l[i],l[i+1])
    for i in range(1,n): h[i]=min(h[i],h[i-1])
    if sum(l)>Q: return None
    for i in range(n): h[i]=min(h[i],Q-sum(l)+l[i])
    if any(x>y for x,y in zip(l,h)): return None
    return l,h

def cert2(l,h):
    a,b=l; A,B=h
    C=min(B,Q-a-b,up(Q,3))
    fa,fb,fc=f_hi(a,A),f_hi(b,B),lam_hi(C)-g_lo(C)
    D=fa+fb-Q
    E=0
    if D>0:
        K=max((3*LDEN-LNUM)*Q//LDEN,2*Q-g_hi(A)-g_hi(B))
        E=up(D*Q,K)
        if E>min(a,b,(4*LDEN-LNUM)*Q//(4*LDEN)): return False
    return (fa+fc+up(E*Q,Q-A)<=Q and
            fb+fc+up(E*Q,Q-B)<=Q)

PAIRS=list(combinations(range(3),2))
def cert3(l,h):
    gl=[g_lo(x) for x in l]; gh=[g_hi(x) for x in h]
    Z=min(Q,sum(h)); E=[0]*3
    for i,j in PAIRS:
        k=3-i-j
        D=lam_hi(Z)-(Q+gl[k])*(Q+gl[i]+gl[j])//Q
        if D>0:
            K=max((3*LDEN-LNUM)*Q//LDEN,2*Q-gh[i]-gh[j])
            E[k]=up(D*Q,K)
            if E[k]>min(l[i],l[j]): return False
    for i,j in PAIRS:
        # (a_i+a_j)(1-a_i)(1-a_j) <= 8/27.
        s=min(Q,h[i]+h[j])
        term=min(up(8*LNUM*Q,27*LDEN),
                 mul_hi(mul_hi(lam_hi(s),Q-l[i]),Q-l[j]))
        if term+mul_hi(E[j],Q-l[j])+mul_hi(E[i],Q-l[i])>Q: return False
    return True

def verify(n,check):
    init=(0,3*Q//4,0,Q//2)+( (0,up(Q,3)) if n==3 else () )
    stack=[init]; tested=accepted=discarded=0
    while stack:
        box=stack.pop(); tested+=1
        result=trim(box)
        if result is None:
            discarded+=1; continue
        l,h=result
        if check(l,h):
            accepted+=1; continue
        i=max(range(n),key=lambda j:h[j]-l[j]); m=(l[i]+h[i])//2
        assert l[i]<m<h[i],(n,l,h)
        x=[v for z in zip(l,h) for v in z]; y=x.copy()
        x[2*i+1]=m; y[2*i]=m
        stack.extend((tuple(x),tuple(y)))
    print(n,tested,accepted,discarded,flush=True)

if __name__=='__main__':
    verify(2,cert2)
    verify(3,cert3)
