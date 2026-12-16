"""Exact diagnostics for unicyclic dissection trades (stdlib only)."""
from itertools import combinations, product, permutations
from collections import Counter
from fractions import Fraction
from math import comb
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
_spec=spec_from_file_location("lex_wall", Path(__file__).with_name("lex-wall-agent42.py"))
_lw=module_from_spec(_spec);_spec.loader.exec_module(_lw)
trees,cutmask,strong,passive=_lw.trees,_lw.cutmask,_lw.strong,_lw.passive

class Rank:
    def __init__(self):self.piv={}
    def add(self,r):
        a=list(map(Fraction,r))
        for j in sorted(self.piv):
            if a[j]:
                k=a[j];a=[u-k*v for u,v in zip(a,self.piv[j])]
        if not any(a):return False
        j=next(i for i,u in enumerate(a) if u);self.piv[j]=[u/a[j] for u in a]
        return True
    def __len__(self):return len(self.piv)

def relation_rows(n,E,Ts):
    ind={T:i for i,T in enumerate(Ts)}
    rels={};rewrites={};nbc=[]
    for i,T in enumerate(Ts):
        good=True
        for e in range(len(E)):
            if e in T:continue
            # x_e=sum_b s_b x_b: coordinates from fundamental head shores.
            a,b=E[e];co=[]
            for k in T:
                M=cutmask(n,E,T,k)
                s=((M>>b)&1)-((M>>a)&1)
                if s:co.append((k,s))
            row=[0]*len(Ts);row[i]=1
            for k,s in co:
                B=tuple(sorted(set(T)-{k}|{e}));row[ind[B]]-=s
            assert sum(row)==0
            if next(c for c in row if c)<0:row=[-c for c in row]
            key=tuple(sorted(T+(e,)))
            if key in rels:assert rels[key]==tuple(row)
            else:rels[key]=tuple(row)
            if all(e<k for k,s in co):
                good=False
                if i not in rewrites:
                    rewrites[i]=[(ind[tuple(sorted(set(T)-{k}|{e}))],s) for k,s in co]
                    assert all(j<i for j,s in rewrites[i])
        if good:nbc.append(i)
    return list(rels.values()),rewrites,nbc

def dissection_vectors(n,E,Ts,volume):
    N=len(Ts);adj=[set() for _ in Ts]
    for i,j in combinations(range(N),2):
        if not strong(n,E,Ts[i],Ts[j]):adj[i].add(j);adj[j].add(i)
    def rec(prefix,cand):
        if len(prefix)==volume:
            yield tuple(prefix);return
        while len(prefix)+len(cand)>=volume:
            v=min(cand);cand.remove(v)
            yield from rec(prefix+[v],cand&adj[v])
    return list(rec([],set(range(N))))

def check(n,E,volume=None,verbose=True):
    Ts=trees(n,E);rels,rewrites,nbc=relation_rows(n,E,Ts)
    rank=Rank()
    for r in rels:rank.add(r)
    assert len(rank)==len(Ts)-len(nbc)==len(rewrites)
    orders=list(permutations(range(len(E)))) if len(E)<=6 else [tuple(range(len(E))),tuple(reversed(range(len(E))))]
    for order in orders:
        s=[passive(n,E,T,order) for T in Ts]
        for r in rels:
            c=Counter()
            for v,j in zip(r,s):c[j]+=v
            assert not any(c.values())
    nf={};nbci={i:j for j,i in enumerate(nbc)}
    for i in range(len(Ts)):
        if i in nbci:
            v=[0]*len(nbc);v[nbci[i]]=1
        else:
            v=[sum(s*nf[j][k] for j,s in rewrites[i]) for k in range(len(nbc))]
        nf[i]=v
    for r in rels:
        assert all(sum(r[i]*nf[i][k] for i in range(len(Ts)))==0 for k in range(len(nbc)))
    ds=0;drank=None
    if volume is not None:
        D=dissection_vectors(n,E,Ts,volume);ds=len(D);assert D
        ref=D[0];refsum=[sum(nf[i][k] for i in ref) for k in range(len(nbc))]
        rr=Rank()
        for d in D:
            assert [sum(nf[i][k] for i in d) for k in range(len(nbc))]==refsum
            rr.add([int(i in d)-int(i in ref) for i in range(len(Ts))])
        drank=len(rr);assert drank==len(rank)
    result=(len(Ts),len(nbc),len(rels),len(rank),len(orders),ds,drank)
    if verbose:print('graph',n,E,'trees NBC trades rank orders dissections diff-rank:',result,flush=True)
    return result

def facets(n,G):
    out=set()
    for p0 in product(range(1-n,n),repeat=n-1):
        p=(0,)+p0
        if not all(abs(p[a]-p[b])<=1 for a,b in G):continue
        E=tuple((a,b) if p[b]>p[a] else (b,a) for a,b in G if abs(p[a]-p[b])==1)
        if trees(n,E):out.add(tuple(sorted(E)))
    return sorted(out)

if __name__=='__main__':
    for a,b in [(2,2),(2,3),(2,4),(3,3)]:
        check(a+b,[(i,j) for i in range(a) for j in range(a,a+b)],comb(a+b-2,a-1))
    E=[(0,1),(1,2),(3,2),(4,3),(4,5),(0,5)]
    check(6,E,3)
    for n,G in [(3,list(combinations(range(3),2))),(4,[(0,1),(1,2),(2,3),(0,3)]),(4,list(combinations(range(4),2)))]:
        fs=facets(n,G);vals=[check(n,E,None,False) for E in fs]
        print('SEP',n,'edges',len(G),'facets',len(fs),'trees',sum(x[0] for x in vals),'NBC',sum(x[1] for x in vals),'trades',sum(x[2] for x in vals),'rank',sum(x[3] for x in vals),flush=True)
