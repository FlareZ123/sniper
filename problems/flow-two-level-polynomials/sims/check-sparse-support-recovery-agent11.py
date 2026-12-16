#!/usr/bin/env python3
"""Sparse-support six-count recovery, exact symbolic certificate.
Run next to check-triple-moment-recovery-agent11.py. NetworkX + SymPy.
"""
import itertools as I, collections as C, functools as F, math, warnings
from fractions import Fraction
from pathlib import Path
import importlib.util
import networkx as nx
import sympy as S
warnings.filterwarnings('ignore',category=UserWarning,module='networkx')
spec=importlib.util.spec_from_file_location('base',Path(__file__).with_name('check-triple-moment-recovery-agent11.py'))
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
pairs,ep,canonical,E,mask=base.pairs,base.ep,base.canonical,base.E,base.mask

# Free rank-58 coordinates (4a,b,c,2e), in order masks 1bbd,1bbf,1fdd,fff.
K={0xfdc:(-16,16,-16,0),0x1bbc:(17,-17,17,0),0xfdd:(-5,2,-2,-10),
   0x1b9f:(1,-2,2,11),0x1bbd:(4,0,0,0),0xfdf:(0,-1,0,3),
   0x1bbf:(0,1,0,0),0x1bfe:(0,0,-1,-3),0x1fdd:(0,0,1,0),
   0xfff:(0,0,0,2),0x1bff:(0,0,0,-4),0x1fdf:(0,0,0,2)}
ATLAS=[g for g in nx.graph_atlas_g() if len(g)==7 and g.number_of_edges()<=11]
CORES=[mask(g) for g in ATLAS if min(dict(g.degree()).values())>=3]
assert len(CORES)==4
DIM=4+len(CORES); ZERO=(0,)*DIM; ONE=(0,0,0,0)

# Polynomials: monomial exponent (v,delta,lambda,mu) -> exact vector.
def add(out,src,c=1,shift=None):
    if not c:return
    for k,row in src.items():
        if shift is not None:k=tuple(x+(i==shift) for i,x in enumerate(k))
        v=tuple(a+c*b for a,b in zip(out.get(k,ZERO),row))
        if any(v):out[k]=v
        else:out.pop(k,None)

@F.lru_cache(None)
def graph(n,m):
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(E(m,n));return g
@F.lru_cache(None)
def aut(n,m):return sum(1 for _ in nx.algorithms.isomorphism.GraphMatcher(graph(n,m),graph(n,m)).isomorphisms_iter())

def unique(n,ms):
    # Hash only filters candidate isomorphisms; collisions get exact iso tests.
    bins=C.defaultdict(list)
    for m in ms:
        g=graph(n,m);key=nx.weisfeiler_lehman_graph_hash(g)
        if not any(nx.is_isomorphic(g,graph(n,r)) for r in bins[key]):bins[key].append(m)
    return [m for L in bins.values() for m in L]

# Exact isomorphism interning for recursion.
bins=C.defaultdict(list)
@F.lru_cache(None)
def rep(n,m):
    if n==6:return canonical(6,m)[0]
    g=graph(n,m);key=(n,nx.weisfeiler_lehman_graph_hash(g));L=bins[key]
    for r in L:
        if nx.is_isomorphic(g,graph(n,r)):return r
    L.append(m);return m

def inj(n,m):
    if n<=5:return {}
    return injrep(n,rep(n,m))
@F.lru_cache(None)
def injrep(n,m):
    if n==6:
        if m not in K:return {}
        return {ONE:tuple(aut(n,m)*x for x in K[m])+(0,)*len(CORES)}
    es=E(m,n);ds=[sum(u in e for e in es) for u in range(n)];k=min(ds);x=ds.index(k)
    if n==7 and k>=3:
        i=next(i for i,h in enumerate(CORES) if nx.is_isomorphic(graph(n,m),graph(n,h)))
        return {ONE:tuple(aut(n,m)*(j==4+i) for j in range(DIM))}
    assert k<=2,(n,m,k)
    V=[v for v in range(n) if v!=x];d={v:j for j,v in enumerate(V)}
    h=sum(1<<ep(n-1)[tuple(sorted((d[u],d[v])))] for u,v in es if x not in (u,v))
    rr=tuple(sorted(d[v] for v in V if tuple(sorted((x,v))) in es));assert len(rr)==k
    out={};b=inj(n-1,h)
    if k==0:
        add(out,b,1,0);add(out,b,1-n)
    elif k==1:add(out,b,1,1)
    else:
        b2=inj(n-1,h|(1<<ep(n-1)[rr]))
        add(out,b2,1,2);add(out,b,1,3);add(out,b2,-1,3)
    if k:
        for w in set(range(n-1))-set(rr):
            h2=h|sum(1<<ep(n-1)[tuple(sorted((w,u)))] for u in rr)
            add(out,inj(n-1,h2),-1)
    return out

@F.lru_cache(None)
def all_small(n,cap):
    if n==7:return [mask(g) for g in ATLAS if g.number_of_edges()<=cap]
    assert n>=8 and 2*cap<3*n # some vertex has degree <=2
    def generate():
        for h in all_small(n-1,cap):
            es=E(h,n-1);m=sum(1<<ep(n)[e] for e in es)
            for k in range(min(2,cap-len(es))+1):
                for rr in I.combinations(range(n-1),k):yield m|sum(1<<ep(n)[(v,n-1)] for v in rr)
    L=unique(n,generate());print('all small',n,cap,len(L),flush=True);return L

def support(n,cap):
    if n==7:return [mask(g) for g in ATLAS if g.number_of_edges()<=cap and min(dict(g.degree()).values())>=2 and not list(nx.bridges(g))]
    assert 2*cap<3*n
    def generate():
        for h in all_small(n-1,cap-2):
            es=E(h,n-1);m=sum(1<<ep(n)[e] for e in es)
            for rr in I.combinations(range(n-1),2):
                r=m|sum(1<<ep(n)[(v,n-1)] for v in rr);g=graph(n,r)
                if min(dict(g.degree()).values())>=2 and not list(nx.bridges(g)):yield r
    return unique(n,generate())

def poly_coefficient(n,m,r):
    es=tuple(E(m,n));e=len(es);j=r-e
    if j<0:return 0
    f=[0]*(e+1)
    def rec(i,parts,k,c):
        if i==e:f[k-n+c]+=(-1)**(e-k);return
        rec(i+1,parts,k,c)
        u,v=es[i];a,b=parts[u],parts[v]
        if a!=b:rec(i+1,tuple(a if x==b else x for x in parts),k+1,c-1)
        else:rec(i+1,parts,k+1,c)
    rec(0,tuple(range(n)),0,n)
    return sum(fd*math.comb(d,j)*(-1)**(d-j) for d,fd in enumerate(f) if d>=j)

def main():
    # Recheck the exact rank-58 kernel used as the six-count base.
    ts=base.representatives();b,_=base.rows(ts)
    M=S.Matrix(list(zip(*(base.flow(m) for m in ts)))+[v for k,v in b.items() if k[0]<=2])
    L=S.Matrix([K.get(m,(0,0,0,0)) for m in ts])
    assert M.rank()==58 and L.rank()==4 and not any(M*L)
    # Prove coverage of the seven-vertex atlas slice by disjoint labeled orbits.
    aa=[mask(g) for g in ATLAS];assert len(unique(7,aa))==len(aa)
    byedge=C.Counter()
    for m in aa:
        a=aut(7,m);assert 5040%a==0;byedge[m.bit_count()]+=5040//a
    assert all(byedge[e]==math.comb(21,e) for e in range(12))
    print('seven-vertex atlas coverage through eleven edges PASS',len(aa),flush=True)
    v,d,l,m=S.symbols('v d l m');mat=[]
    for n,r,num in [(7,10,101),(8,10,80),(9,11,149),(10,11,32)]:
        ts=support(n,r);assert len(ts)==num
        print('support',n,r,len(ts),dict(sorted(C.Counter(h.bit_count() for h in ts).items())),flush=True)
        p={}
        for h in ts:
            f=poly_coefficient(n,h,r)
            if f:add(p,inj(n,h),Fraction(f,aut(n,h)))
        row=[sum(c[i]*math.prod(x**k for x,k in zip((v,d,l,m),ex)) for ex,c in p.items()) for i in range(DIM)]
        assert row[4:]==[0]*len(CORES) # no seven-core counts survive
        mat.append(row[:4]);print('row',n,r,row[:4],flush=True)
    A=S.Matrix(mat)
    expected=S.Matrix([[-492,996,-996,-4920],[918,-1062,1062,1440],
        [9000*l-8496*m-9336,-10440*l+9936*m+7488,10440*l-9936*m-7488,14400*l-14400*m+14712],
        [-1038,1134,-1158,-3384]])
    assert A==expected
    assert S.expand(A.det()+995328*(75*l-285*m-26801))==0
    assert 26801%15!=0
    assert A.extract([0,1],[0,2]).det()!=0 # rank-60 kernel: b=e=0
    print('determinant',S.factor(A.det()),'; all exact checks PASS',flush=True)
if __name__=='__main__':main()
