"""Finite-ray representation, exact catenary degree, and exact Delta set.

The catenary routine uses the proved rectangle reduction and a union-find
computation of R-classes; the Delta routine uses exact integer-set algebra
(isl, LGPL) through its C API, rather than a bounded target search.
"""
from dataclasses import dataclass
from math import inf
from functools import lru_cache
from collections import defaultdict
import ctypes as Ctypes
import ctypes.util
from leamer_omega import Columns

@dataclass(frozen=True)
class AtomType:
    x: int
    n: int
    ray: str = ''  # '', 'x', or 'n'


def atom_types(C):
    """Disjoint singleton / axis-ray partition of the atom set."""
    c = C.F + 1
    types = []
    horizontal = 1+max(p for p in range(c) if C.h(p)<1)
    for p in range(C.m, 2*c):
        h = C.h(p)
        if h < 1:
            continue
        if p<horizontal: types.append(AtomType(p,1))
        D = max((C.h(a) + C.h(p-a) for a in range(C.m,p-C.m+1)
                 if C.h(a) >= 1 and C.h(p-a) >= 1), default=1)
        if h == inf and D < inf:
            types.append(AtomType(p,max(2,D+1),'n'))
        elif h < inf and D < h:
            types.extend(AtomType(p,q) for q in range(max(2,D+1),h+1))
    types.append(AtomType(horizontal,1,'x'))
    return tuple(types)


def atoms_in_box(types,X,N):
    """Enumerate all atoms with x<=X and n<=N exactly once."""
    for t in types:
        if t.x > X or t.n > N: continue
        if t.ray == 'x':
            yield from ((x,t.n) for x in range(t.x,X+1))
        elif t.ray == 'n':
            yield from ((t.x,n) for n in range(t.n,N+1))
        else:
            yield t.x,t.n


def minlen_oracle(C,types):
    """Minimum length oracle; every high reducible element has length two."""
    Mx=max(t.x for t in types)
    high=2*C.H+2
    vertical={t.x:t.n for t in types if t.ray=='n'}
    low_atoms=tuple(atoms_in_box(types,max(1,high-1)*Mx+1,max(1,high-1)))
    @lru_cache(None)
    def small(x,n):
        if x==0 and n==0: return 0
        if not C.contains(x,n): return inf
        if n==1: return 1
        if x>n*Mx+1: return small(n*Mx+1,n)
        return min((1+small(x-p,n-q) for p,q in low_atoms
                    if p<=x and q<=n and C.contains(x-p,n-q)),default=inf)
    def minlen(x,n):
        if x==0 and n==0: return 0
        if not C.contains(x,n): return inf
        if n==1: return 1
        if n>=high:
            return 1 if x in vertical and n>=vertical[x] else 2
        return small(x,n)
    return minlen


def maximum_minlength(C,types=None,minlen=None):
    if types is None: types=atom_types(C)
    if minlen is None: minlen=minlen_oracle(C,types)
    Mx=max(t.x for t in types)
    return max(2,max((minlen(x,n) for n in range(1,2*C.H+2)
                       for x in range(1,n*Mx+2) if C.contains(x,n)),default=1))


def rectangle(C,types=None,mu=None):
    """Finite obstruction rectangle, with safe large-coordinate pruning."""
    if types is None: types=atom_types(C)
    if mu is None: mu=maximum_minlength(C,types)
    B=mu+2
    Mx=max(t.x for t in types); Mn=max(t.n for t in types)
    X,N=B*Mx+1,B*Mn+1
    # Large-large targets have no R-class with minimum length greater than 3.
    return {(x,n) for x in range(1,X+1) for n in range(1,N+1)
             if (x<6*(C.F+1) or n<2*C.H+3) and C.contains(x,n)}


def r_components(C,x,n,atoms):
    """Graph vertices: divisors that are atoms; edges: two distinct co-divisors."""
    vs=[a for a in atoms if a[0]<=x and a[1]<=n and C.contains(x-a[0],n-a[1])]
    par=list(range(len(vs))); sizes=[1]*len(vs); nc=len(vs)
    def root(i):
        while i!=par[i]:
            par[i]=par[par[i]]; i=par[i]
        return i
    for i,(p,q) in enumerate(vs):
        if nc==1: break
        for k in range(i):
            ri,rk=root(i),root(k)
            if ri==rk: continue
            r,s=vs[k]
            if C.contains(x-p-r,n-q-s):
                if sizes[ri]<sizes[rk]: ri,rk=rk,ri
                par[rk]=ri; sizes[ri]+=sizes[rk]; nc-=1
                if nc==1: break
    comp=defaultdict(list)
    for i,a in enumerate(vs): comp[root(i)].append(a)
    return tuple(comp.values())


def catenary_degree(C,details=False):
    """Exact global catenary degree, by finite R-class representatives.

    Return (c,witness,box-size) when details=True. The minimum-degree-3
    universal witness need not occur in the rectangle, so witness can be None.
    """
    types=atom_types(C)
    minlen=minlen_oracle(C,types)
    mu=maximum_minlength(C,types,minlen)
    targets=rectangle(C,types,mu)
    X=max(x for x,n in targets); N=max(n for x,n in targets)
    atoms=tuple(atoms_in_box(types,X,N))
    ans,witness=3,None
    for x,n in sorted(targets,key=lambda z:(sum(z),z)):
        if ans==mu+1: break
        if min(x//C.m,n)<=ans: continue
        comp=r_components(C,x,n,atoms)
        if len(comp)<2: continue
        obstruction=max(min(1+minlen(x-p,n-q) for p,q in group) for group in comp)
        assert obstruction<inf
        if obstruction>ans:
            ans,witness=obstruction,(x,n)
    return (ans,witness,len(targets)) if details else ans


def length_formula(types,shift=0):
    """isl textual Presburger set: triples (x,n,l) with l+shift in L(x,n)."""
    names=[f'a{i}' for i in range(len(types))]
    H=[a for a,t in zip(names,types) if t.ray=='x']
    V=[a for a,t in zip(names,types) if t.ray=='n']
    assert H and V
    cons=[f'{a}>=0' for a in names]+['hx>=0','hy>=0','l>=1',
        ' + '.join(names)+f' = l + {shift}',
        ' + '.join(f'{t.x}*{a}' for a,t in zip(names,types))+' + hx = x',
        ' + '.join(f'{t.n}*{a}' for a,t in zip(names,types))+' + hy = n',
        '(hx=0 or '+' + '.join(H)+'>=1)',
        '(hy=0 or '+' + '.join(V)+'>=1)']
    return '{ [x,n,l] : exists ('+', '.join(names+['hx','hy'])+' : '+' and '.join(cons)+') }'


class ISL:
    """Small exact ISL wrapper. Pointer ownership is transferred as documented."""
    def __init__(self):
        lib=Ctypes.util.find_library('isl')
        if not lib: raise RuntimeError('libisl is needed for exact Delta computation')
        self.lib=Ctypes.CDLL(lib)
        P=Ctypes.c_void_p; I=Ctypes.c_int; S=Ctypes.c_char_p
        def f(name,restype,*argtypes):
            fn=getattr(self.lib,'isl_'+name); fn.restype=restype; fn.argtypes=list(argtypes)
            return fn
        self.ctx=f('ctx_alloc',P)()
        self.ctx_free=f('ctx_free',None,P)
        self.read_fn=f('set_read_from_str',P,P,S)
        self.copy_fn=f('set_copy',P,P)
        self.intersect_fn=f('set_intersect',P,P,P)
        self.subtract_fn=f('set_subtract',P,P,P)
        self.empty_fn=f('set_is_empty',I,P)
        self.free=f('set_free',P,P)
        self.coalesce_fn=f('set_coalesce',P,P)
        self.point_fn=f('set_sample_point',P,P)
        self.point_str=f('point_to_str',P,P)
        self.point_free=f('point_free',P,P)
        self.clib=Ctypes.CDLL(None);self.clib.free.argtypes=[P]
        assert self.ctx
    def read(self,s):
        return self.check(self.read_fn(self.ctx,s.encode()))
    @staticmethod
    def check(p):
        if not p: raise RuntimeError('isl error; no result certified')
        return p
    def intersect(self,a,b):return self.check(self.intersect_fn(a,b))
    def subtract(self,a,b):return self.check(self.subtract_fn(a,b))
    def copy(self,a):return self.check(self.copy_fn(a))
    def coalesce(self,a):return self.check(self.coalesce_fn(a))
    def is_empty(self,a):
        r=self.empty_fn(a)
        if r<0: raise RuntimeError('isl could not certify emptiness')
        return bool(r)
    def sample(self,a):
        p=self.check(self.point_fn(self.copy(a))); s=self.check(self.point_str(p))
        out=Ctypes.string_at(s).decode();self.clib.free(s);self.point_free(p)
        return out
    def close(self):self.ctx_free(self.ctx)


def delta_set(C,upper=None,details=False):
    """Exact global Delta set; bound c(S)-2 unless caller gives a proved bound.

    In details mode return (set, {gap: exact witness triple string}).
    ISL handles unbounded triples and all integer quantifiers exactly.
    """
    if upper is None: upper=catenary_degree(C)-2
    types=atom_types(C); isl=ISL(); base=None; nointerior=None
    D=set(); witnesses={}
    try:
        base=isl.coalesce(isl.read(length_formula(types)))
        nointerior=isl.copy(base)
        for d in range(1,upper+1):
            shifted=isl.coalesce(isl.read(length_formula(types,d)))
            candidates=isl.intersect(isl.copy(nointerior),isl.copy(shifted))
            try:
                if not isl.is_empty(candidates):
                    D.add(d)
                    if details: witnesses[d]=isl.sample(candidates)
            finally: isl.free(candidates)
            nointerior=isl.coalesce(isl.subtract(nointerior,shifted))
            if isl.is_empty(nointerior): break
    finally:
        if base: isl.free(base)
        if nointerior: isl.free(nointerior)
        isl.close()
    return (D,witnesses) if details else D


def length_sets_grid(C,X,N):
    """Independent bounded DP using literal atoms: bit k iff length k."""
    # Prefix ORs evaluate the exact union over all atoms of each ray.
    types=atom_types(C)
    points=[(t.x,t.n) for t in types if not t.ray]
    vertical=[(t.x,t.n) for t in types if t.ray=='n']
    horizontal=next(t.x for t in types if t.ray=='x')
    grid=[[0]*(N+1) for _ in range(X+1)]; grid[0][0]=1
    px=[[0]*(N+1) for _ in range(X+1)]; px[0][0]=1
    pn=[[0]*(N+1) for _ in range(X+1)]; pn[0]=[1]*(N+1)
    for x in range(1,X+1):
        fp=[(p,q) for p,q in points if p<=x]
        vp=[(p,q) for p,q in vertical if p<=x]
        px[x][0]=1
        for n in range(1,N+1):
            b=px[x-horizontal][n-1] if x>=horizontal else 0
            for p,q in fp:
                if q<=n:b|=grid[x-p][n-q]
            for p,q in vp:
                if q<=n:b|=pn[x-p][n-q]
            grid[x][n]=b<<1
            pn[x][n]=pn[x][n-1]|grid[x][n]
            px[x][n]=px[x-1][n]|grid[x][n]
    return grid


def bit_deltas(mask):
    prev=None
    while mask:
        b=mask&-mask; k=b.bit_length()-1; mask-=b
        if prev is not None: yield k-prev
        prev=k


if __name__=='__main__':
    import argparse,time
    p=argparse.ArgumentParser();p.add_argument('gens',nargs='+',type=int);p.add_argument('--step',type=int,required=True)
    p.add_argument('--skip-delta',action='store_true'); a=p.parse_args()
    C=Columns.from_gens(a.gens,a.step);print('columns',C);print('atom types',atom_types(C),flush=True)
    t=time.monotonic();c,w,b=catenary_degree(C,True);print('catenary',c,'witness',w,'targets',b,'seconds',time.monotonic()-t,flush=True)
    if not a.skip_delta:print('delta',delta_set(C,c-2,True),'seconds',time.monotonic()-t,flush=True)
