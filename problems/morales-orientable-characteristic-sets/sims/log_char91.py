"""Symbolic certificate for the logarithmic-size rank-three construction.
Run python3 log_char91.py.  Sparse integral linear and quadratic forms,
coefficientwise characteristic reduction; no sampling or field-size assumptions.
"""
from itertools import combinations
from collections import defaultdict
from math import comb
import sys

def plus(*fs):
    g=defaultdict(int)
    for f in fs:
        for k,v in f.items():g[k]+=v
    return {k:v for k,v in g.items() if v}
def scale(f,s):return {k:s*v for k,v in f.items() if s*v}
def var(i):return {(i,):1}
def mul(a,b):
    g=defaultdict(int)
    for i,x in a.items():
        for j,y in b.items():g[tuple(sorted(i+j))]+=x*y
    return {k:v for k,v in g.items() if v}
def sub(a,b):return plus(a,scale(b,-1))
def nz(f,p):return any(v%p if p else v for v in f.values())

def symbolic(N, p=0, cofinite=False):
    """Finite case p=0 is the unrelaxed real model; p|N gives relaxed model.
       Cofinite case uses independent d in every characteristic p not dividing N.
       Returns dependence patterns from all literal symbolic determinants."""
    assert N>=2
    bits=bin(N)[3:]
    assert bits
    B=0
    W=1
    names={}
    def v(name):
        if name not in names:names[name]=len(names)
        return var(names[name])
    b=v('base')
    d=v('delta') if p or cofinite else {}
    lengths={B:b,W:plus(b,d)}
    pts=[]; meta=[]
    def point(label, type_, level, x):
        y=plus(v(('row',type_)),scale(lengths[type_],level))
        pts.append((x,y));meta.append((label,type_,level))
    c=1; prev=W
    for j,ch in enumerate(bits):
        eps=int(ch); c=2*c+eps
        out=B if j==len(bits)-1 and not cofinite else j+2
        if out!=B:lengths[out]=plus(b,scale(d,c))
        pos=[prev,prev]+([W] if eps else [])
        neg=[out]+[B]*(1+eps)
        k=len(pos)
        ss=[('slack',j,i) for i in range(k)]
        for s in ss:lengths[s]=v(s)
        edges=[]
        for g,s in zip(pos,ss):edges.extend(((g,1),(s,1)))
        for g,s in zip(neg,ss):edges.extend(((g,-1),(s,-1)))
        start=v(('translate',j));x=start
        for i,(g,sgn) in enumerate(edges):
            point(('edge',j,i,0),g,int(sgn<0),x)
            x=plus(x,scale(lengths[g],sgn))
            point(('edge',j,i,1),g,int(sgn>0),x)
        assert not nz(sub(x,start),p), (N,p,j,x,start)
        prev=out
    assert c==N
    t=v('test')
    tested=prev if cofinite else W
    for g in (tested,B):
        point(('test',g,0),g,0,t)
        point(('test',g,1),g,1,plus(t,lengths[tested]))
    # Finite indices 3..; infinity 0=H,1=V,2=D.
    n=len(pts)+3
    assert n==16*(N.bit_length()-1)+8*(N.bit_count()-1)+7
    dx={};dy={};dxy={}; dep={(0,1,2)}
    for a,bidx in combinations(range(len(pts)),2):
        dx[a,bidx]=sub(pts[a][0],pts[bidx][0]);dy[a,bidx]=sub(pts[a][1],pts[bidx][1]);dxy[a,bidx]=sub(dy[a,bidx],dx[a,bidx])
        assert nz(dx[a,bidx],p) or nz(dy[a,bidx],p), ('duplicate',a,bidx)
        for i,form in enumerate((dy[a,bidx],dx[a,bidx],dxy[a,bidx])):
            if not nz(form,p):dep.add((i,a+3,bidx+3))
    # A finite determinant is dx_ab*dy_ac - dx_ac*dy_ab.
    for a,bidx,cidx in combinations(range(len(pts)),3):
        f=sub(mul(dx[a,bidx],dy[a,cidx]),mul(dx[a,cidx],dy[a,bidx]))
        if not nz(f,p):dep.add((a+3,bidx+3,cidx+3))
    return dep,n

def prime_factors(N):
    r=[];p=2
    while p*p<=N:
        if N%p==0:
            r.append(p)
            while N%p==0:N//=p
        p+=1
    if N>1:r.append(N)
    return r

if __name__=='__main__':
    ns=list(map(int,sys.argv[1:])) or [2,3,5,6,10,15,30]
    for N in ns:
        ref,n=symbolic(N)
        L=(2,n-2,n-1)
        assert L in ref
        for p in prime_factors(N):
            dep,m=symbolic(N,p)
            assert n==m and ref-dep=={L} and not dep-ref, (N,p,len(ref-dep),len(dep-ref))
        co,m=symbolic(N,cofinite=True)
        for p in (2,3,5,7,11):
            if N%p:
                dep,nn=symbolic(N,p,cofinite=True)
                assert m==nn and co==dep, (N,p,len(co-dep),len(dep-co))
        print(f'PASS N={N}, n={n}, {comb(n,3)} triples per model; primes {prime_factors(N)}; cofinite checked',flush=True)
