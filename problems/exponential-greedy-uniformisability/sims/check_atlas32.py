"""Exact certificates for the 45 open IG-O2 cases; standard library only.
Usage: python check_atlas32.py atlas32cert.json [--atlas]
Optional --atlas independently checks NetworkX index crosswalk and 112 connected orbits.
"""
from fractions import Fraction as Q
from itertools import combinations, permutations
from collections import defaultdict, Counter
from pathlib import Path
import json, sys
N=6
FULL=(1<<N)-1
PAIRS=list(combinations(range(N),2))
PERMS=list(permutations(range(N)))
SOURCE_POS={0,1,2,6,7,8,10,14,19,20,22,24,27,28,32,33,36,38,40,43,45,48,49,50,51,54,59,60,62,63,65,66,69,72,74,77,78,79,80,82,85,89,90,92,93,94,95,97,98,100,101,102,103,104,106,107,108,109,110,111}
SOURCE_NEG={3,4,5,13,16,18,68}

def bits(s): return [i for i in range(N) if s>>i&1]
def edges(e): return {p for k,p in enumerate(PAIRS) if e>>k&1}
def adjacent(e):
    n=[1<<i for i in range(N)]
    for i,j in edges(e): n[i]|=1<<j;n[j]|=1<<i
    return n

def terms(e):
    n=adjacent(e);out=defaultdict(list)
    def walk(s,t,path):
        if not s: out[t].append(path);return
        for i in bits(s): walk(s&~n[i],t|1<<i,path+[(i,s)])
    walk(FULL,0,[])
    # Independent literal characterization of maximal independent sets.
    mis=[]
    for t in range(1,FULL+1):
        if all((t&n[i])==1<<i for i in bits(t)) and all(t&n[i] for i in range(N)):mis.append(t)
    assert sorted(out)==mis
    return dict(sorted(out.items()))

def orbits(e,items,sets=False):
    E=edges(e)
    aut=[p for p in PERMS if {tuple(sorted((p[i],p[j]))) for i,j in E}==E]
    todo=set(items);out=[]
    while todo:
        a=min(todo);orb=sorted({sum(1<<p[i] for i in bits(a)) if sets else p[a] for p in aut})
        assert set(orb)<=todo;todo-=set(orb);out.append(orb)
    return out

# Exact rational interval operations. Every result encloses the real range.
class I:
    def __init__(self,a,b=None):self.lo=Q(a);self.hi=Q(a if b is None else b);assert self.lo<=self.hi
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):b=I(b)
        z=[x*y for x in (a.lo,a.hi) for y in (b.lo,b.hi)];return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):b=I(b)
        assert b.lo>0 or b.hi<0
        return a*I(1/b.hi,1/b.lo)
    def mag(a):return max(abs(a.lo),abs(a.hi))

def f_jac(T,X,pivots,mapping,reps):
    """Probability and derivative enclosures, by direct product rule."""
    out=[];J=[]
    for t in reps:
        val=I(0); jac=[I(0) for _ in pivots]
        for path in T[t]:
            v=I(1);d=[I(0) for _ in pivots]
            for i,s in path:
                if s.bit_count()==1:continue # factor identically 1
                den=sum(X[mapping[j]] for j in bits(s));num=X[mapping[i]]
                f=num/den
                fd=[(den*int(mapping[i]==p)-num*sum(mapping[j]==p for j in bits(s)))/(den*den) for p in pivots]
                d=[a*f+v*b for a,b in zip(d,fd)];v=v*f
            val+=v;jac=[a+b for a,b in zip(jac,d)]
        out.append(val-Q(1,len(T)));J.append(jac)
    return out,J

def check_positive(row,scale,radius):
    e=row['edge_mask'];T=terms(e);V=orbits(e,range(N));M=orbits(e,T,True)
    mapping=[next(j for j,o in enumerate(V) if i in o) for i in range(N)]
    reps=[o[0] for o in M[:-1]];piv=row['pivots'];m=len(reps);assert m==len(piv)==len(set(piv))>0
    centers=[Q(c,scale) for c in row['centers']];assert len(centers)==len(V)
    assert all(0<=p<len(V) for p in piv); assert min(centers)>radius
    B=[[Q(v,scale) for v in r] for r in row['inverse']];assert len(B)==m and all(len(r)==m for r in B)
    C=[I(c) for c in centers];X=[I(c-radius,c+radius) if k in piv else I(c) for k,c in enumerate(centers)]
    fc,_=f_jac(T,C,piv,mapping,reps);_,J=f_jac(T,X,piv,mapping,reps)
    eta=max(sum(B[i][k]*fc[k] for k in range(m)).mag() for i in range(m))
    q=max(sum((I(int(i==j))-sum(B[i][k]*J[k][j] for k in range(m))).mag() for j in range(m)) for i in range(m))
    # q<1 implies B is nonsingular (I-BJ(c) has norm<1).
    # T(x)=x-BF(x) maps closed box to itself, hence has a zero of F.
    assert q<1 and eta+q*radius<radius,(row['index'],float(eta/radius),float(q))
    return eta/radius,q

# Sparse polynomials with exact integer coefficients in six variables.
Z=(0,)*N

def add(a,b,sgn=1):
    c=defaultdict(int,a)
    for k,v in b.items():c[k]+=sgn*v
    return {k:v for k,v in c.items() if v}
def mul(a,b):
    c=defaultdict(int)
    for u,x in a.items():
        for v,y in b.items():c[tuple(i+j for i,j in zip(u,v))]+=x*y
    return {k:v for k,v in c.items() if v}
def prod(ps):
    q={Z:1}
    for p in ps:q=mul(q,p)
    return q
VAR=[{tuple(int(i==j) for j in range(N)):1} for i in range(N)]

def check_negative(row):
    T=terms(row['edge_mask']);den=sorted({s for paths in T.values() for path in paths for i,s in path if s.bit_count()>1})
    sums={s:{k:v for i in bits(s) for k,v in VAR[i].items()} for s in den};P=[]
    # D=product of all distinct nonsingleton residual sums. Each path
    # uses each denominator at most once (residual strictly decreases).
    for paths in T.values():
        p={}
        for path in paths:
            used=[s for i,s in path if s.bit_count()>1];assert len(used)==len(set(used))
            term=prod([VAR[i] for i,s in path if s.bit_count()>1]+[sums[s] for s in den if s not in used]);p=add(p,term)
        P.append(p)
    assert add({},prod(sums.values()))==sum_poly(P) # normalization numerator
    a,b,c,d,sign=row['minor'];assert sign in (-1,1) and len({a,b,c,d})==4
    p=add(mul(P[a],P[b]),mul(P[c],P[d]),-1)
    assert p and all(sign*v>0 for v in p.values()),(row['index'],Counter((v>0)-(v<0) for v in p.values()))
    return len(p)

def sum_poly(P):
    q={}
    for p in P:q=add(q,p)
    return q

def check_atlas(rows):
    import networkx as nx
    all_g=[(i,g) for i,g in enumerate(nx.graph_atlas_g()) if len(g)==6 and nx.is_connected(g)]
    assert len(all_g)==112
    ms=[sum(1<<k for k,p in enumerate(PAIRS) if g.has_edge(*p)) for i,g in all_g]
    for row in rows:
        j=row['index'];assert row['atlas_index']==all_g[j][0] and row['edge_mask']==ms[j]
    # Literal orbit coverage and connectedness; no trust in atlas completeness.
    rank={p:k for k,p in enumerate(PAIRS)};seen=set()
    for mask in ms:
        orb={sum(1<<rank[tuple(sorted((p[i],p[j])))] for i,j in edges(mask)) for p in PERMS}
        assert not orb&seen;seen|=orb
    def connected(mask):
        adj=adjacent(mask);s=1
        while True:
            t=s
            for i in bits(s):t|=adj[i]
            if t==s:return s==FULL
            s=t
    assert seen=={mask for mask in range(1<<len(PAIRS)) if connected(mask)}
    return len(seen)

def main():
    cert=json.loads(Path(sys.argv[1]).read_text());scale=cert['scale'];rad=Q(cert['radius'],scale);rows=cert['rows']
    assert scale>0 and rad>0 and len(rows)==45 and {r['index'] for r in rows}==set(range(112))-SOURCE_POS-SOURCE_NEG
    scores=[];counts=[]
    for r in rows:
        if 'minor' in r:
            k=check_negative(r);counts.append(k);print(r['index'],'non-EGU',k)
        else:
            eta,q=check_positive(r,scale,rad);scores.append((eta,q));print(r['index'],'EGU',float(eta),float(q))
    assert len(scores)==34 and len(counts)==11
    # Exact rational bounds; printed decimals are diagnostics only.
    assert max(a for a,b in scores)<Q(1,10) and max(b for a,b in scores)<Q(1,10)
    print('PASS',len(scores),'positive',len(counts),'negative',sum(counts),'nonzero signed monomials; max eta/r, q:',float(max(a for a,b in scores)),float(max(b for a,b in scores)))
    if '--atlas' in sys.argv:print('PASS connected labeled graphs',check_atlas(rows))

if __name__=='__main__':main()
