#!/usr/bin/env python3
"""Exact trace-SOS for common three-point spectra, Python stdlib only.

The six positive definite integer matrices are compressed JSON, not optimizer
output used at replay. Decoding yields [denominator, upper triangle in row-major
order]. Run with --dump to inspect the exact data.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb
from pathlib import Path
import base64, json, zlib, hashlib, sys

def family(a): return a//2
def level(a): return 1+a%2
W=[()]+[(a,) for a in range(6)]+[(a,b) for a,b in product(range(6),repeat=2) if family(a)!=family(b)]

def canonical(w):
    out=[]
    for a in w:
        if out and family(out[-1])==family(a):
            if out[-1]!=a:return None
        else:out.append(a)
    while len(out)>1 and family(out[0])==family(out[-1]):
        if out[0]!=out[-1]:return None
        out.pop()
    t=tuple(out)
    return min(v[i:]+v[:i] for v in (t,t[::-1]) for i in range(len(t))) if t else ()

def basis():
    E=[q for q in product(range(3),repeat=3) if len(set(q))==1 or (q.count(0)==1 and len(set(q))==2)]
    R=[[Q(all(q[family(a)]==level(a) for a in w)) for w in W] for q in E]
    piv=[];k=0
    for j in range(len(W)):
        l=next((l for l in range(k,len(R)) if R[l][j]),None)
        if l is None:continue
        R[k],R[l]=R[l],R[k];p=R[k][j];R[k]=[v/p for v in R[k]]
        for l in range(len(R)):
            if l!=k and R[l][j]:
                p=R[l][j];R[l]=[a-p*b for a,b in zip(R[l],R[k])]
        piv.append(j);k+=1
    V=[]
    for j in range(len(W)):
        if j in piv:continue
        v={W[j]:Q(1)}
        for k,i in enumerate(piv):
            if R[k][j]:v[W[i]]=-R[k][j]
        V.append(v)
    assert len(V)==22
    return V

def gram_terms(V):
    T=[]
    for i in range(len(V)):
        for j in range(i,len(V)):
            p=defaultdict(Q)
            for w,a in V[i].items():
                for v,b in V[j].items():
                    c=canonical(w[::-1]+v)
                    if c is not None:p[c]+=(1 if i==j else 2)*a*b
            T.append({w:v for w,v in p.items() if v})
    return T

def powers():
    F=[defaultdict(int) for _ in range(6)]
    for i in range(3):
        j,k=(i+1)%3,(i+2)%3
        for a in range(2):
            F[5*(a==0)][(2*i+a,)]+=1
            for b in range(2):
                F[4*(a==0)+(b==0)][canonical((2*i+a,2*j+b))]-=1
                F[4*(a==0)+(b==0)][canonical((2*i+a,2*k+b))]-=1
                for c in range(2):
                    F[3*(a==0)+(b==0)+(c==0)][canonical((2*i+a,2*j+b,2*k+c))]+=1
    return F

def bernstein(F,a,b,i):
    m=[sum(Q(comb(k,j))*a**(k-j)*(b-a)**j*Q(comb(i,j),comb(5,j)) for j in range(min(i,k)+1)) for k in range(6)]
    p=defaultdict(Q)
    for k in range(6):
        for w,c in F[k].items():p[w]+=c*m[k]
    return {w:v for w,v in p.items() if v}

def positive_minors(H):
    H=[r[:] for r in H];prev=1
    for k in range(len(H)):
        pivot=H[k][k];assert pivot>0,(k,pivot)
        for i in range(k+1,len(H)):
            for j in range(k+1,len(H)):
                x=H[i][j]*pivot-H[i][k]*H[k][j]
                H[i][j],rem=divmod(x,prev);assert rem==0
        prev=pivot
    return len(H)

def check(a,b,cert):
    V=basis();T=gram_terms(V);F=powers();n=len(V);assert len(cert)==6
    minors=0;identities=0
    for i,(D,upper) in enumerate(cert):
        assert D>0 and len(upper)==n*(n+1)//2 and all(type(x)==int for x in upper)
        H=[[0]*n for _ in range(n)];k=0
        for u in range(n):
            for v in range(u,n):H[u][v]=H[v][u]=upper[k];k+=1
        minors+=positive_minors(H)
        rhs=defaultdict(Q)
        for c,p in zip(upper,T):
            for w,v in p.items():rhs[w]+=c*v
        rhs={w:v for w,v in rhs.items() if v}
        want={w:D*v for w,v in bernstein(F,a,b,i).items()}
        assert rhs==want,(i,[(w,rhs.get(w,0),want.get(w,0)) for w in set(rhs)|set(want) if rhs.get(w,0)!=want.get(w,0)])
        identities+=1
    print('PASS:',a,b,identities,'exact real cyclic identities;',minors,'positive integer leading minors')

if __name__=='__main__':
    raw=zlib.decompress(base64.b64decode(Path(__file__).with_name('three_spectrum_projection_gram_agent2.b64').read_text().strip(),validate=True))
    assert hashlib.sha256(raw).hexdigest()=='d67900264043fba9faa8e2924f5edc00505a7a5f2cce71710c2f402bd6cf934c'
    cert=json.loads(raw)
    if '--dump' in sys.argv: print(json.dumps(cert,indent=2))
    check(Q(1,8),Q(1,4),cert)
