"""Exact unbounded degree-five width-five interlacing certificates.
Requires rook_degree5_certificate_agent45.py. Standard library only.
"""
from itertools import permutations
from rook_degree5_certificate_agent45 import width, det, simplex, newton, ordered, minima

def bez(f,g,d):
    """Descending-basis Bezoutian (f(X)g(Y)-g(X)f(Y))/(X-Y).
    Inputs are descending coefficient lists padded to length d+1.
    """
    f=list(reversed(f));g=list(reversed(g));M=[[0]*d for _ in range(d)]
    for i in range(d+1):
        for j in range(i):
            c=f[i]*g[j]-g[i]*f[j]
            for k in range(i-j):M[i-1-k][j+k]+=c
    return [r[::-1] for r in M[::-1]]

def pair(x,mode):
    g=width(x)
    if mode=='row':return g,width(x[:-1]+(x[-1]+1,))
    if mode=='col':return g,[0]+width(x[1:])
    raise ValueError(mode)

def base(mode,d):
    values=[{} for _ in range(d)]
    for x in simplex(d,d*(d-1)):
        M=bez(*pair(x,mode),d);s=sum(x)
        for i in range(1,d+1):
            if s<=i*(i-1):values[i-1][x]=det([r[:i] for r in M[:i]])
    P=[newton(v,d,i*(i-1)) for i,v in enumerate(values,1)]
    C=newton({x:width(x)[-1] for x in simplex(d,d)},d,d)
    return P,C

def certify(mode,d=5):
    P,C=base(mode,d)
    checks=ng=0
    for perm in permutations(range(d)):
        cc=ordered(C,perm);guards=minima(cc)
        for g in guards:
            x=[0]*d
            for j,i in enumerate(perm):x[i]=sum(g[:j+1])
            assert width(tuple(x))[-1]>0
            M=bez(*pair(tuple(x),mode),d)
            assert all(det([r[:i] for r in M[:i]])>0 for i in range(1,d+1)),(mode,perm,g)
            ng+=1
        for i,p in enumerate(P,1):
            pp=ordered(p,perm)
            assert pp and all(v>0 for v in pp.values()),(mode,perm,i)
            checks+=1
    assert checks==600 and ng==784,(checks,ng)
    print(mode,'PASS',checks,'guarded exact cone/minor certificates;',ng,'guard points')

if __name__=='__main__':
    for mode in ('row','col'):certify(mode)
