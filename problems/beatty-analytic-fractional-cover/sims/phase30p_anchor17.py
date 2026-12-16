#!/usr/bin/env python3
"""Exact certificate and constructive extension for every new prime p>=11.
Standard library only.  The 8 seed arrays were found with MILP, then converted
into the exact compact tensor-core data file; no solver is needed for replay.
Run: python phase30p_anchor17.py [prime [off]]  (off default 1/(2*prime)).
"""
from fractions import Fraction as F
from pathlib import Path
import lzma, struct, math, sys
N=30;C=F(13,2);PS=(2,3,5);SEEDS=(11,13,17,19,23,29,31,37)
CORE=[k for k in range(N) if k%2==0 and k%3<2 and k%5<4]
B=[F(v,2) for v in (46,14,14,25,34,21,37,43,46,29,46,36,44,38,14,46,22,26,19,14,31,19,17,18,39,26,40,36,46,14)]
assert len(CORE)==8

def lines(p):
    out=[];base=[];inc=[];f=[F(N*i,p)%1 for i in range(p)]
    for i in range(p):
        u=F(N*i,p)
        for l in PS:
            for k in range(N//l):
                out.append([i*N+j for j in range(k,N,N//l)])
                base.append((l*(u+k)+F(N*(l-1),2))%N)
                inc.append((F(0),F(l,2*p),-l*f[i]))
    for k in range(N):
        out.append([i*N+k for i in range(p)])
        base.append((p*k+F(N*(p-1),2))%N)
        inc.append((F(0),F(1,2),-sum(f)))
    assert len(out)==31*p+30
    return out,base,inc

def read_seeds(path):
    raw=lzma.decompress(path.read_bytes());assert raw[:8]==b'B30C17\x00\x01';pos=8;out={}
    for p0 in SEEDS:
        p,D=struct.unpack_from('<HH',raw,pos);pos+=4;assert p==p0 and D>0
        z=list(raw[pos:pos+31*p+30]);pos+=31*p+30
        n=24*(p-1);core=struct.unpack_from('<'+'H'*n,raw,pos);pos+=2*n
        L,b,inc=lines(p);W=[]
        for e,c in enumerate((C,C+F(1,2*p),C)):
            rhs=[D*(x+d[e]+N*k) for x,d,k in zip(b,inc,z)]
            assert all(v.denominator==1 for v in rhs);rhs=list(map(int,rhs))
            a={};s=8*(p-1);v=iter(core[e*s:(e+1)*s])
            for i in range(p-1):
                for k in CORE:a[i*N+k]=next(v)
            # Index the unique line of each axis through each coordinate.
            by={l:{} for l in (2,3,5,p)}
            for t,J in enumerate(L):
                l=len(J)
                for j in J:by[l][j]=(t,J)
            def value(j):
                if j in a:return a[j]
                i,k=divmod(j,N)
                axis=next((l for l in PS if k%l==l-1),p if i==p-1 else None)
                assert axis is not None
                t,J=by[axis][j];a[j]=rhs[t]-sum(value(v) for v in J if v!=j)
                return a[j]
            x=[value(j) for j in range(N*p)]
            assert all(D*c<=v<=D*(N-c) for v in x)
            assert all(sum(x[j] for j in J)==r for J,r in zip(L,rhs))
            W.append([F(v,D) for v in x])
        out[p]=W;print('verified three exact endpoint arrays',p,'D',D,flush=True)
    assert pos==len(raw)
    return out

def verify_base():
    assert all(7<=v<=23 for v in B)
    for l in PS:
        for k in range(N//l):
            assert (sum(B[j] for j in range(k,N,N//l))-l*(k+F(1,2))-F(N*(l-1),2))%N==0
    assert (sum(B)-F(N*N,2))%N==0

def construct(p,off,seeds):
    assert p>=11 and math.gcd(p,N)==1 and 0<=off<=F(1,2*p)
    p0=next(q for q in SEEDS if q%N==p%N);assert p>=p0
    q=(p-p0)//N;lam=F(p0,p);off0=off/lam;v=2*p0*off0
    w0,w1,anchor=seeds[p0];W=[None]*p
    for i in range(p0):
        t=N*i//p0;j=i+q*t;assert W[j] is None
        W[j]=[(1-lam)*anchor[i*N+k]+lam*((1-v)*w0[i*N+k]+v*w1[i*N+k]) for k in range(N)]
    extra=[0]*N
    for i in range(p):
        if W[i] is not None:continue
        u=F(N*i,p);t=math.floor(u);r=u-t+off;assert 0<=r<=1
        W[i]=[B[(k+t)%N]+r-F(1,2) for k in range(N)];extra[t]+=1
    assert extra==[q]*N
    # Direct literal checks on the enlarged phase system (no branch assumptions).
    c=C+off
    for i,w in enumerate(W):
        assert all(c<=x<=N-c for x in w)
        u=F(N*i,p)+off
        for l in PS:
            for k in range(N//l):
                assert (sum(w[j] for j in range(k,N,N//l))-l*(u+k)-F(N*(l-1),2))%N==0
    for k in range(N):
        assert (sum(w[k] for w in W)-p*k-F(N*(p-1),2)-p*off)%N==0
    return W
if __name__=='__main__':
    verify_base();s=read_seeds(Path(__file__).with_name('phase30p-core17.xz'))
    if len(sys.argv)>1:
        p=int(sys.argv[1]);u=F(sys.argv[2]) if len(sys.argv)>2 else F(1,2*p)
        construct(p,u,s);print('constructed and verified',p,u)
    else:
        for p0 in SEEDS:
            for p in (p0,p0+N,p0+10*N):
                for u in (F(0),F(1,4*p),F(1,2*p)):construct(p,u,s)
        print('all eight seeds and structural-extension examples verified')
