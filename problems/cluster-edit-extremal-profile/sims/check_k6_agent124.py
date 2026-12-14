#!/usr/bin/env python3
"""Exact standard-library verification of two K6-free graphon flag certificates.
The input JSON contains integer direction vectors and integer weights over 10**12.
No optimization, floating-point, networkx, or external graph catalogue is needed.
"""
from fractions import Fraction as Q
from itertools import combinations, permutations
import json, sys, gzip
from pathlib import Path
N=6
PAIRS=list(combinations(range(N),2))
BIT={p:i for i,p in enumerate(PAIRS)}
BIT.update({(b,a):i for (a,b),i in list(BIT.items())})
P=list(permutations(range(N)))
PM=[tuple(BIT[p[i],p[j]] for i,j in PAIRS) for p in P]

def representatives():
    seen=bytearray(1<<len(PAIRS))
    for mask in range(len(seen)):
        if seen[mask]: continue
        for m in PM:
            seen[sum(((mask>>j)&1)<<i for i,j in enumerate(m))]=1
        yield mask
    assert all(seen)

def adjacency(mask):
    return [[0 if i==j else (mask>>BIT[i,j])&1 for j in range(N)] for i in range(N)]

def f_index(A,p,r,l,start):
    def star(j): return sum(A[p[i]][p[j]]<<i for i in range(r))
    if l==1: return star(start)
    if l==2:
        a,b=sorted((star(start),star(start+1)))
        k=1<<r
        return b*(b+1)//2+a+(k*(k+1)//2)*A[p[start]][p[start+1]]
    assert r==0 and l==3
    return sum(A[p[start+i]][p[start+j]] for i,j in combinations(range(3),2))

def dimension(r,l):
    if l==1: return 1<<r
    if l==2: return (1<<r)*((1<<r)+1)
    assert (r,l)==(0,3)
    return 4

def coeff_matrices(A, keys):
    """Integer ordered selection counts; the common denominator is 6!=720."""
    out={key:[[0]*dimension(*key[:2]) for _ in range(dimension(*key[:2]))] for key in keys}
    specs=sorted(set(key[:2] for key in keys))
    rp={r:list(combinations(range(r),2)) for r,l in specs}
    for p in P:
        roots={r:sum(A[p[i]][p[j]]<<k for k,(i,j) in enumerate(rp[r])) for r in rp}
        for r,l in specs:
            key=(r,l,roots[r])
            if key not in out: continue
            a=f_index(A,p,r,l,r); b=f_index(A,p,r,l,r+l)
            out[key][a][b]+=1
    return out

def stats(A):
    d=[sum(row) for row in A]
    e=Q(sum(d),N*(N-1)); s=Q(sum(x*(x-1) for x in d),N*(N-1)*(N-2))
    t=Q(sum(A[i][j]*A[j][k]*A[i][k] for i,j,k in combinations(range(N),3)),20)
    return e,s,t

def main():
    fn=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('k6_certificates_agent124.json.gz')
    z=json.loads(gzip.decompress(fn.read_bytes()) if fn.suffix=='.gz' else fn.read_bytes()); D=z['weight_denominator']; c=Q(*z['c']); certs=z['certificates']
    assert D==10**12 and c==Q(63,50) and set(certs)=={'top','middle'}
    terms={name:[(tuple(k),tuple(v),int(w)) for k,v,w in info['terms']] for name,info in certs.items()}
    for ts in terms.values():
        for (r,l,s),v,w in ts:
            assert r+2*l<=N and len(v)==dimension(r,l) and w>0 and 0<=s<1<<(r*(r-1)//2)
    keys=set(k for ts in terms.values() for k,v,w in ts)
    worst={name:None for name in terms}; arg={}; total=0
    for mask in representatives():
        total+=1
        if mask==(1<<len(PAIRS))-1: continue
        A=adjacency(mask); e,s,t=stats(A); M=coeff_matrices(A,keys)
        targets={'top':1-3*c*e+4*c*c*s-2*c**3*t,
                 'middle':2*c*c*s-c**3*t-Q(27,32)*c*e+Q(683,4096)}
        for name,ts in terms.items():
            # Exact integer numerator of sum w * v^T M v.
            used=sum(w*sum(v[i]*v[j]*M[k][i][j] for i in range(len(v)) for j in range(len(v)) if v[i] and v[j]) for k,v,w in ts)
            res=targets[name]-Q(used,D*len(P))
            assert res>=Q(*certs[name]['required_margin']), (name,mask,res)
            if worst[name] is None or res<worst[name]: worst[name]=res;arg[name]=mask
    assert total==156, total
    print('All 32768 labelled graphs covered by',total,'isomorphism orbits; 155 noncomplete representatives verified.')
    for name in terms: print(name,len(terms[name]),'terms; min residual',worst[name],'at mask',arg[name],'; decimal',float(worst[name]))
if __name__=='__main__':main()
