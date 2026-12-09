#!/usr/bin/env python3
"""Exact certificate for the continuous maximal-X-ray two-band theorem.

Usage: python verify_xray_two_band_agent9.py [candidate.npz]
If omitted, numpy/scipy generate the two candidate arrays; the verifier uses
only integer arithmetic on their rounded values. Candidate generation is
not a premise. An alternative generator can supply the same integer arrays
as a text file: two lines, each containing 100001 integers.
"""
from pathlib import Path
import sys
import time

M = 50000
N = 2*M
S = 10**10
T = 10**10
RL = 3735          # r_L = 747/10000
RR = 3740          # r_R = 748/10000


def conv(a, b):
    """Carry-free exact nonnegative convolution, with proved digit bound."""
    assert a and b and min(a) >= 0 and min(b) >= 0
    bound = min(len(a), len(b))*max(a)*max(b)
    width = max(1, (bound.bit_length()+7)//8)
    assert bound < (1 << (8*width))
    def pack(v):
        return int.from_bytes(b''.join(x.to_bytes(width,'little') for x in v),'little')
    A = pack(a)
    B = A if a is b else pack(b)
    raw = (A*B).to_bytes(width*(len(a)+len(b)-1),'little')
    return [int.from_bytes(raw[i:i+width],'little') for i in range(0,len(raw),width)]


def generate():
    # Floating point is only a way to find the rational input certificate.
    import numpy as np
    from scipy.signal import fftconvolve
    z = np.arange(2*N+1, dtype=np.int64)-N
    h = 1/M
    def dgrid(a):
        L,U = a[:-1],a[1:]
        v = (fftconvolve(L,L)+fftconvolve(U,U)+4*fftconvolve(L,U))*h/12
        return np.r_[0,v,0]
    def solve(rint):
        # Integer midpoints: twice z in grid units. No floating band tests.
        z2=2*z[:-1]+1
        m=(abs(z2)<2*rint).astype(float)+(abs(z2)<2*(M-rint)).astype(float)
        a=np.ones(N+1)
        for _ in range(80):
            d=dgrid(a)
            kl=np.divide(m,d[:-1],out=np.zeros(2*N),where=m>0)
            kr=np.divide(m,d[1:],out=np.zeros(2*N),where=m>0)
            B=h/4*(fftconvolve(a[:-1][::-1],kl,mode='valid')+
                   fftconvolve(a[1:][::-1],kr,mode='valid'))
            a /= np.sqrt(a*B)
            a /= np.exp(np.trapezoid(np.log(a),dx=h)/2)
            a=(a+a[::-1])/2
        A=[int(round(x*S)) for x in a]
        # Enforce exact evenness after rounding (the floats are even already).
        for i in range(N//2): A[N-i]=A[i]
        return A
    return solve(RL),solve(RR)


def dgrid_exact(A):
    L,U=A[:-1],A[1:]
    P=[l+u for l,u in zip(L,U)]
    C=conv(P,P)
    E=conv(L,U)
    # d(z_s)=D_s/(12 M S^2), s=0,...,2N.
    return [0]+[c+2*e for c,e in zip(C,E)]+[0]


def verify_endpoint(A, rint, sign):
    assert len(A)==N+1 and A==A[::-1]
    assert 100*min(A)>=69*S and 100*max(A)<=142*S
    assert all(2*M*abs(b-a)<=3*S for a,b in zip(A,A[1:]))
    D=dgrid_exact(A)
    den=12*M*S*S
    # d is piecewise cubic; the analytic argument bounds |d''| by 7.
    # On every positive cell its secant is in [-1,-23/200].
    for i in range(N,2*N):
        diff=(D[i+1]-D[i])*M
        assert -den<=diff and 200*diff<=-23*den
    # All support of every interpolated profile is inside |z|<=.926.
    assert D[N+46300]*200>=101*den
    assert D[N]*10<11*den
    # Endpoint signs for the exact continuous piecewise-linear potential.
    gap=D[N+rint]-2*D[N+M-rint]
    if sign>0: assert gap*10000>den
    else: assert gap*50000<-3*den
    print('endpoint',rint,'exact d-gap',float(gap/den),flush=True)
    # One-sided trapezoid weights on aligned band intervals.
    kl=[];kr=[]
    for i in range(2*N):
        z2=2*(i-N)+1
        m=int(abs(z2)<2*rint)+int(abs(z2)<2*(M-rint))
        if m:
            assert 2*D[i]>=den and 2*D[i+1]>=den
            kl.append((T*m*den)//D[i])
            kr.append((T*m*den)//D[i+1])
        else:kl.append(0);kr.append(0)
    C=conv(A[:-1][::-1],kl); E=conv(A[1:][::-1],kr)
    # Rhat_i = A_i * (C_{N-1+i}+E_{N-1+i})/(4 M S^2 T).
    Rden=4*M*S*S*T
    err=0
    for i,a in enumerate(A):
        num=a*(C[N-1+i]+E[N-1+i])
        err=max(err,abs(num-Rden))
    assert err*10**8<=Rden
    print('endpoint',rint,'exact rounded trapezoid row residual <=',err/Rden,flush=True)
    return D


def verify(A,B):
    verify_endpoint(A,RL,1)
    verify_endpoint(B,RR,-1)
    # q=(p_R-p_L)/Delta, Delta=1/10000.  |q|<=6/5;
    # ||q||_{L1(mu)}<=11/20 by convex interpolation of |q| at nodes.
    dif=[abs(a-b)*10000 for a,b in zip(A,B)]
    assert 5*max(dif)<=6*S
    # Integral on [-1,1] with mu=dx/2: h/4 times endpoint-weighted sum.
    weighted=dif[0]+dif[-1]+2*sum(dif[1:-1])
    assert 20*weighted<=11*4*M*S
    print('exact parameter |q| and L1 bounds PASS',flush=True)
    print('all integer certificate inequalities PASS',flush=True)


if __name__=='__main__':
    start=time.monotonic()
    if len(sys.argv)>1:
        f=Path(sys.argv[1])
        if f.suffix=='.npz':
            import numpy as np
            d=np.load(f)
            # This convenience route accepts float candidates and rounds;
            # exact certification starts with the resulting integer arrays.
            A=[int(round(x*S)) for x in d['p0']]
            B=[int(round(x*S)) for x in d['p1']]
            for i in range(N//2):A[N-i]=A[i];B[N-i]=B[i]
        else:
            with f.open() as inp:
                A=list(map(int,inp.readline().split()))
                B=list(map(int,inp.readline().split()))
    else:
        A,B=generate()
    verify(A,B)
    print('elapsed seconds',round(time.monotonic()-start,2),flush=True)
