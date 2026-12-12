#!/usr/bin/env python3
"""Complete finite reductions and signed census for BGGH exponent 16.
Uses only the simple Fourier cutoff, quotient saturation, lower exponent/order
base results, and elementary group-algebra/extraction arguments in manuscript.
Python 3 and a C++17 compiler (g++) are required. No external Python packages.
"""
from itertools import product
from functools import lru_cache
from math import isqrt
from collections import Counter
from pathlib import Path
import subprocess, tempfile

CMAX=900
DEN=10**6
assert 2*707107**2>DEN**2
assert 2*923880**2>DEN*(DEN+707107)
assert 2*980786**2>DEN*(DEN+923880)
assert 980786<981000
assert 923880*DEN<981000**2 and 707107*DEN<981000**2

def F(m): return ((m+1)**2)//4+1

for m in range(900,904):
    assert (m+2)**2*981**(3*m//4)<2*1000**(3*m//4)
assert 906**2*981**3<902**2*1000**3

@lru_cache(None)
def cap(M,m,j):
    q=1<<j
    # F(k) <= min(M/q-1, floor((F(m)-1)/q))
    H=min(M//q-1,(F(m)-1)//q)
    if H<1:return -1
    return isqrt(4*H-1)-1

def involution_profiles(ranks,m,M):
    """Enumerate all possible E intersections with 2^jG, j=0..4.
    ranks=(d,c,b,a). E can be a subgroup of dimension 0,1,2 (proved by rigidity below).
    """
    h=1<<ranks[0]
    D=M-min(F(m),M)+1
    d0=sum((1<<j)*r for j,r in enumerate(ranks))
    # e=1, no involution differences
    if m<=M//h-1:yield (0,0,0,0,0),0
    # e=2 or e=4: near-invariance and relative zero-sum-free bound.
    if 2*m-3-4*D<0:return
    v=isqrt(2*m-3-4*D)
    v-=((v-m)&1)
    if v<0:return
    pairs=(m-v)//2
    layers=tuple(ranks[j]-(ranks[j+1] if j<3 else 0) for j in range(4))
    for r in (1,2):
        e=1<<r
        if m>e*(M//h-1):continue
        if r==2 and 12*D>2*m+1:continue
        for k in product(*(range(min(r,dim)+1) for dim in layers)):
            if sum(k)!=r:continue
            f=tuple(sum(k[j:]) for j in range(4))+(0,)
            height=max(j for j in range(4) if k[j])
            if pairs>d0-(1<<height):continue
            yield f,pairs


def candidate_rows():
    for d in range(1,19):
        for c in range(1,d+1):
            for b in range(1,c+1):
                for a in range(1,b+1):
                    M=1<<(a+b+c+d);h=1<<d
                    if M<128 or M>2*F(CMAX):continue
                    # F(m) > M-M/h and F(m-1)<M.
                    for m in range(max(1,isqrt(4*(M-M//h))-1),min(CMAX-1,isqrt(4*M-5))+1):
                        if not (F(m)>M-M//h and F(m-1)<M and F(m)>M//2+1):continue
                        if m>M-h:continue
                        yield (a,b,c,d,m,M)



def layers(c,L):
    n,s=divmod(c,L)
    return 1+(L-s)*(F(n)-1)+s*(F(n+1)-1)


def extraction(x,cost,r):
    """True when a full coset of an order-2^r subgroup of G[2]
    extracted from at most cost labels forces a contradiction."""
    a,b,c,d,m,M,f,p=x[:8]
    h=1<<d;e=1<<f[0]
    if cost>m:return False
    factors=[4]*a+[3]*(b-a)+[2]*(c-b)+[1]*(d-c)
    for j in range(r,M.bit_length()-1):
        N=1<<j;q=M//N
        s=0;k=0
        while s<j:s+=factors[k];k+=1
        # |P intersect G[2]| >= kn; k is the min rank for order N.
        kn=1<<max(r,k,j-(M//h).bit_length()+1)
        L=min(N,e*(N//kn))
        maxa=min(cap(M,m,q.bit_length()-1),e*(N//kn-1))
        for a0 in range(maxa+1):
            c0=max(0,m-cost-a0)
            z=max(layers(c0,L),c0+1)
            if z>=q:continue
            B=max(F(a0),N-N//kn)
            if N*z+(q-z)*B>=min(F(m),M):continue
            return False
    return True


@lru_cache(None)
def noextra_dp(e,c,f1,L,vmax):
    """Upper bound on labels without two disjoint pairs over the same
    involution x of G/K whose lifted double is outside E.
    Partition G/K by its 2-torsion cosets. The subspace of involutions
    whose lifted double is in E has dimension f1.
    """
    h=1<<c;H=1<<f1;dirs=tuple(range(H,h))
    bound=(e-1)*vmax
    opts=[{},{}]
    for n in product(range(e+1),repeat=h):
        bits=0;ok=True
        for i,t in enumerate(dirs):
            v=sum(min(n[j],n[j^t]) for j in range(h) if j<(j^t))
            if v>1:ok=False;break
            bits|=v<<i
        if not ok:continue
        q=sum(n);v=sum(x*(e-x) for x in n)
        if v>bound:continue
        key=(bits,v)
        opts[0][key]=max(q,opts[0].get(key,-1))
        if n[0]==0:opts[1][key]=max(q,opts[1].get(key,-1))
    dp=opts[1]
    for _ in range(L-1):
        nd={}
        for (b,v),q in dp.items():
            for (B,V),Q in opts[0].items():
                if b&B or v+V>bound:continue
                key=(b|B,v+V);nd[key]=max(q+Q,nd.get(key,-1))
        dp=nd
    return max(dp.values(),default=0)


def rigidity(rows):
    counts=Counter(); survivors={r:set() for r in (1,2,3)}
    for a,b,c,d,m,M in rows:
        h=1<<d;factors=[4]*a+[3]*(b-a)+[2]*(c-b)+[1]*(d-c)
        for r in (1,2,3):
            if r>d:continue
            for j in range(r,M.bit_length()-1):
                N=1<<j;q=M//N;k=0;s=0
                while s<j:s+=factors[k];k+=1
                kn=1<<max(r,k,j-(M//h).bit_length()+1)
                maxa=min(cap(M,m,q.bit_length()-1),N-kn)
                for a0 in range(maxa+1):
                    counts[r]+=1
                    c0=max(0,m-2*r-a0)
                    z=max(layers(c0,N),c0+1)
                    if z>=q:continue
                    B=max(F(a0),N-N//kn)
                    if N*z+(q-z)*B>=min(F(m),M):continue
                    survivors[r].add((N,a0))
    print('raw extraction',counts,survivors,flush=True)
    assert survivors=={1:{(2,0),(4,2)},2:{(4,0),(8,4)},3:set()}


def structural(rows):
    counts=Counter();bad=[]; profiles=0
    for a,b,c,d,m,M in rows:
        for f,p in involution_profiles((d,c,b,a),m,M):
            profiles+=1;x=(a,b,c,d,m,M,f,p)
            r=f[0];e=1<<r;Q=M//(1<<d);QK=1<<c
            if r==0:
                assert m>Q//QK+QK-1 and extraction(x,4,1)
                counts['collision-free short']+=1;continue
            j=max(i for i in range(4) if f[i]>f[i+1])
            D0=d+2*c+4*b+8*a-(1<<j);dq=d-(j==0)
            if 2*p>D0+dq:
                counts['relative zero-count']+=1;continue
            vmax=m-2*p
            if m>noextra_dp(e,c,f[1],Q//QK,vmax):
                assert p>4+2*(r-1)
                if extraction(x,4+2*r,r+1):
                    counts['paired extraction']+=1;continue
            bad.append(x)
    print('profiles',profiles,'structural exclusions',counts,'remaining',len(bad),flush=True)
    assert profiles==539 and counts==Counter({'collision-free short':470,'relative zero-count':56,'paired extraction':5})
    return bad


def census_args(x):
    a,b,c,d,m,M,f,p=x
    dims=[16]*a+[8]*(b-a)+[4]*(c-b)+[2]*(d-c)
    E=[];height=-1;t=0;stride=1;left=[f[j]-f[j+1] for j in range(4)]
    for n in dims:
        j=n.bit_length()-2
        if left[j]:
            v=stride*(n//2);E.append(v);left[j]-=1
            if j>height:height=j;t=v
        stride*=n
    assert not any(left) and stride==M and t
    D0=d+2*c+4*b+8*a-(1<<height);dq=d-(height==0)
    pmax=min(m//2,(D0+dq)//2)
    return [str(m),str(p),str(pmax),','.join(map(str,dims)),','.join(map(str,E)),str(t)]


def main():
    rows=list(candidate_rows());print('base rows',len(rows),flush=True);assert len(rows)==665
    rigidity(rows)
    bad=structural(rows)
    expected={
      (1,2,2,2,21,128,(1,1,1,0,0),9),
      (1,2,2,2,22,128,(1,1,1,1,0),8),
      (1,2,2,2,22,128,(1,1,1,0,0),8),
      (1,2,2,2,22,128,(2,2,2,1,0),8),
      (2,2,2,2,31,256,(1,1,1,1,0),12),
      (2,2,2,2,31,256,(2,2,2,2,0),12),
      (1,1,2,3,22,128,(2,1,0,0,0),8),
      (1,1,1,4,22,128,(2,0,0,0,0),8),
    }
    assert set(bad)==expected and len(bad)==8
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'census')
        cpp=Path(__file__).with_name('Exponent16Signed53.cpp')
        subprocess.run(['g++','-std=c++17','-O3',str(cpp),'-o',exe],check=True)
        for x in bad:
            args=census_args(x);print('census',x,args,flush=True)
            out=subprocess.check_output([exe]+args,text=True)
            print(out,end='',flush=True);assert 'found=0' in out
    print('All eight residuals excluded.',flush=True)

if __name__=='__main__':main()
