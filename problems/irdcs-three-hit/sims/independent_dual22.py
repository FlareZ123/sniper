#!/usr/bin/env python3
"""Independent exact A43 dual replay via line-segment clipping.
Enumerate intersections along each *fixed point-knot line* using its clipped
segment, not the author's denominator-first scan. No optimizer or float used.
Usage: python3 independent_dual22.py dual1440_43.json.gz
"""
from fractions import Fraction as Q
from math import ceil, floor
import gzip, json, hashlib, sys

def clip(M,k,j,m):
    # T in the closed phase, U=m-j*T; each constraint is c*T <= b.
    lo,hi=Q(M,k+1),Q(M,k-1)
    for c,b in [(j,m), (-(j+1),-m), (k-1-j,M-m), (-(k-j),m-M)]:
        if c>0: hi=min(hi,Q(b,c))
        elif c<0: lo=max(lo,Q(b,c))
        elif b<0: return None
    return (lo,hi) if lo<=hi else None

def vertices(M,k):
    # All vertical F knots. The phase's lower/upper slopes have integer intercepts.
    for t in range(ceil(Q(M,k+1)),floor(Q(M,k-1))+1):
        for u in range(max(0,M-k*t),min(t,M-(k-1)*t)+1):
            yield t,u,1
    # All nonparallel nonvertical pairs. Clip one line first, then range over
    # intercepts of each other slope; point-knot intercepts lie in [0,M].
    for j in range(-1,k):
        for m in ([0] if j==-1 else range(M+1)):
            seg=clip(M,k,j,m)
            if seg is None: continue
            for i in range(j+1,k+1):
                q=i-j
                lo,hi=ceil(m+q*seg[0]),floor(m+q*seg[1])
                if i==k: lo=max(lo,M);hi=min(hi,M)
                else: lo=max(lo,0);hi=min(hi,M)
                for mp in range(lo,hi+1):
                    a=mp-m;b=q*m-j*a
                    assert max(0,M*q-k*a)<=b<=min(a,M*q-(k-1)*a)
                    yield a,b,q

def run(path):
    raw=open(path,'rb').read()
    sha=hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
    assert sha=='2bc59548ab837181c984c1dcb3310e114619db46',sha
    cert=json.loads(gzip.decompress(raw)); M,K,H=cert['M'],cert['K'],cert['H']
    W,F=cert['W'],cert['F'];L=M//(H+1);R=M//(K-1)
    assert (M,K,H)==(1440,4,9) and M%2==M%(H+1)==M%(K-1)==0
    assert len(W)==M//2+1 and len(F)==R-L+1 and all(type(x)==int for x in W+F) and min(F)>=0 and max(F)>0
    # Precompute exact scaled interpolations on each possible denominator.
    # The boundary slopes -1 and k give q<=k+1<=H+1.
    Wfull=W+W[-2::-1]
    def scaled(vals,q):
        out=[vals[i]*(q-r)+vals[i+1]*r for i in range(len(vals)-1) for r in range(q)]
        return out+[q*vals[-1]]
    Wq={q:scaled(Wfull,q) for q in range(1,H+2)}
    Fq={q:scaled(F,q) for q in range(1,H+2)}
    total=0;maxnum=None;maxden=1;argmax=None
    for k in range(K,H+1):
        count=0
        for a,b,q in vertices(M,k):
            assert 0<=b and b+(k-1)*a<=M*q and L*q<=a<=R*q
            v=sum(Wq[q][b+j*a] for j in range(k))-Fq[q][a-L*q]
            assert v<=0,(k,a,b,q,v)
            if maxnum is None or v*maxden>maxnum*q:
                maxnum,maxden,argmax=v,q,(k,a,b,q)
            count+=1
        total+=count
        print('k',k,'visits',count,flush=True)
    IW=Q(sum(Wfull[:-1])+sum(Wfull[1:]),2*M)
    IF=Q(sum(F[:-1])+sum(F[1:]),2*M)
    ratio=IW/IF
    assert total==2169598 and Q(maxnum,maxden)==Q(-165,2) and ratio==Q(263856975898,288000000013)
    print('PASS',sha,'visits',total,'max excess',Q(maxnum,maxden),'argmax',argmax,'IW',IW,'IF',IF,'ratio',ratio)
if __name__=='__main__': run(sys.argv[1])
