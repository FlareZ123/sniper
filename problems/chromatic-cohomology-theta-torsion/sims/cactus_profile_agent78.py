#!/usr/bin/env python3
"""Exact rational graded-Jordan block DP for cactus graph rings.
A rooted cactus is a tuple of blocks; a block is a tuple of rooted child
cacti, ordered along the edge/cycle starting after the parent root.
One child means an edge, at least two means a cycle. Empty tuple = vertex.
No external package needed for the DP; sympy only for independent SNF tests.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product
import argparse


def poly_mul(a,b):
    out=Counter()
    for i,x in a.items():
        for j,y in b.items(): out[i+j]+=x*y
    return +out


def shift(a,k): return Counter({i+k:x for i,x in a.items()})
def ones(n): return Counter({i:1 for i in range(n)})
def poly_add(a,b): return a+b


def rank(cols, exclude=frozenset()):
    """Column rank over Q, dropping coordinate rows in exclude."""
    piv={}
    for col in cols:
        v={i:Fraction(c) for i,c in col.items() if c and i not in exclude}
        while v:
            i=min(v); a=v[i]
            if i not in piv:
                piv[i]={j:b/a for j,b in v.items()}; break
            for j,b in piv[i].items():
                c=v.get(j,0)-a*b
                if c: v[j]=c
                else: v.pop(j,None)
    return len(piv)


def presentation(m,caps,edges):
    """Literal integer monomial relation columns, separated by grade."""
    groups=defaultdict(list)
    for ex in product(*(range(a) for a in caps)): groups[sum(ex)].append(ex)
    maps={g:{ex:i for i,ex in enumerate(rows)} for g,rows in groups.items()}
    cols=defaultdict(list)
    d=m-1
    for g,src in groups.items():
        if g+d not in maps: continue
        dst=maps[g+d]
        for base in src:
            for i,j in edges:
                col={}
                for a in range(m):
                    ex=list(base); ex[i]+=a; ex[j]+=d-a
                    ix=dst.get(tuple(ex))
                    if ix is not None: col[ix]=col.get(ix,0)+1
                if col: cols[g+d].append(col)
    return groups,cols


@lru_cache(None)
def local_intervals(m,child_caps):
    """Local root module over Q[x]/x^m, as graded intervals (length,start)."""
    caps=(m,)+child_caps; n=len(caps)
    edges=((0,1),) if n==2 else tuple((i,(i+1)%n) for i in range(n))
    rows,cols=presentation(m,caps,edges)
    rrel={g:rank(cols[g]) for g in rows}
    @lru_cache(None)
    def image(s,e):
        k=e-s
        if s<0 or e not in rows or s not in rows or not 0<=k<m: return 0
        inds=frozenset(i for i,v in enumerate(rows[e]) if v[0]>=k)
        return len(inds)+rank(cols[e],inds)-rrel[e]
    out=Counter()
    for s in rows:
        for e in range(s,min(s+m,max(rows)+1)):
            c=image(s,e)-image(s-1,e)-image(s,e+1)+image(s-1,e+1)
            assert c>=0,(m,child_caps,s,e,c)
            if c: out[e-s+1,s]=c
    # The intervals must reproduce every degree dimension and every x-power rank.
    for g in rows:
        assert sum(c for (a,s),c in out.items() if s<=g<s+a)==len(rows[g])-rrel[g]
        for e in range(g,min(g+m,max(rows)+1)):
            assert sum(c for (a,s),c in out.items() if s<=g<=e<s+a)==image(g,e)
    return out


def tensor(a,b):
    out=Counter()
    for (i,s),u in a.items():
        for (j,t),v in b.items(): out[min(i,j),s+t]+=u*v
    return out


@lru_cache(None)
def module(m,tree):
    out=Counter({(m,0):1})
    for block in tree:
        children=[module(m,c) for c in block]
        bmod=Counter()
        for terms in product(*(list(c.items()) for c in children)):
            caps=tuple(k[0] for k,n in terms); sh=sum(k[1] for k,n in terms)
            mult=1
            for k,n in terms: mult*=n
            for (a,s),c in local_intervals(m,caps).items(): bmod[a,s+sh]+=mult*c
        out=tensor(out,bmod)
    return out


def free_profile(m,tree):
    out=Counter()
    for (a,s),c in module(m,tree).items():
        for i in range(s,s+a): out[i]+=c
    return out


@lru_cache(None)
def block_generators(m,n):
    T=ones(m-1); F=ones(m-2); z=m-2
    if n==2: return T
    P=Counter()
    for L in range(1,n-1):
        P=poly_mul(T,P)+(shift(F,(L//2)*z) if L%2 else Counter())
    residual=Counter({((n-1)//2)*z:1})
    return poly_mul(T,P+residual) if n%2==0 else poly_mul(T,P)+residual


def vertex_count(tree): return 1+sum(vertex_count(c) for b in tree for c in b)


def block_lengths(tree):
    for b in tree:
        yield len(b)+1
        for c in b: yield from block_lengths(c)


def generator_profile(m,tree):
    p=ones(m)
    for n in block_lengths(tree): p=poly_mul(p,block_generators(m,n))
    return p


def torsion_count(m,tree):
    g=generator_profile(m,tree); f=free_profile(m,tree)
    assert all(f[k]<=g[k] for k in f)
    return g-f


def literal_edges(tree):
    edges=[]; n=0
    def visit(t):
        nonlocal n
        root=n; n+=1
        for block in t:
            vs=[root]+[visit(c) for c in block]
            edges.extend([(vs[0],vs[1])] if len(vs)==2 else zip(vs,vs[1:]+vs[:1]))
        return root
    visit(tree)
    return n,tuple(edges)


def literal_snf(m,tree):
    """Independent direct integer SNF for small cases, no block recurrence."""
    from sympy import Matrix, ZZ
    from sympy.matrices.normalforms import smith_normal_form
    n,edges=literal_edges(tree)
    rows,cols=presentation(m,(m,)*n,edges)
    free=Counter(); count=Counter(); orders=Counter()
    for g,basis in rows.items():
        cs=[dict(c) for c in cols[g]]; live=set(range(len(basis))); units=0
        # Unimodular unit elimination: pivot row, subtract pivot column
        # from every other column to clear that row, then delete row/col.
        while True:
            pivot=next(((j,i,v) for j,c in enumerate(cs) for i,v in c.items() if abs(v)==1),None)
            if pivot is None: break
            j,i,v=pivot; pc=cs.pop(j); units+=1; live.remove(i)
            for c in cs:
                a=c.pop(i,0)*v
                if a:
                    for k,b in pc.items():
                        if k==i: continue
                        x=c.get(k,0)-a*b
                        if x: c[k]=x
                        else: c.pop(k,None)
            cs=[c for c in cs if c]
        ds=[]
        if live and cs:
            idx=sorted(live)
            mat=Matrix([[c.get(i,0) for c in cs] for i in idx])
            D=smith_normal_form(mat,domain=ZZ)
            ds=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
        free[g]=len(basis)-units-len(ds)
        vals=[x for x in ds if x>1]
        assert all(x%m==0 for x in vals),(m,tree,g,vals)
        count[g]=len(vals)
        for x in vals: orders[x]+=1
    return +free,+count,orders


def corona(tree):
    return tuple(tuple(corona(c) for c in b) for b in tree)+(((),()),)


def fmt(p): return ','.join(f'{k}:{v}' for k,v in sorted(p.items()))


def run():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-m',type=int,default=8); ap.add_argument('--depth',type=int,default=3); ap.add_argument('--snf',action='store_true'); a=ap.parse_args()
    V=(); tri=((V,V),); edge=((V,),); sq=((V,V,V),); pent=((V,V,V,V),)
    cases=[V,edge,tri,sq,pent,((edge,V),),((tri,V),),((V,V),(V,V)),((V,),(V,V)),((V,V,V),(V,))]
    if a.snf:
        ncheck=0
        for m in range(2,6):
            for t in cases:
                if m**vertex_count(t)>4000: continue
                f,c,o=literal_snf(m,t)
                assert f==free_profile(m,t),(m,t,f,free_profile(m,t))
                assert c==torsion_count(m,t),(m,t,c,torsion_count(m,t))
                ncheck+=1
        print('literal direct SNF graph/index cases PASS',ncheck)
    for m in range(2,a.max_m+1):
        tree=tri
        for j in range(a.depth+1):
            g=generator_profile(m,tree); f=free_profile(m,tree); c=torsion_count(m,tree)
            print('m',m,'depth',j,'vertices',vertex_count(tree),'free',sum(f.values()),'torsion factors',sum(c.values()),'support', (min(c),max(c)) if c else None)
            tree=corona(tree)
    print('local interval tables',local_intervals.cache_info())


if __name__=='__main__': run()
