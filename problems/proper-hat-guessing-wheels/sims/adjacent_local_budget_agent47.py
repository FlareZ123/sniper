#!/usr/bin/env python3
"""Exact finite local relaxation for two adjacent one-sided exception sites.

Six labels; free 3-regular loopless following miss relation R, arbitrary
return relation T with minimum row degree 3, and one directional + one
two-neighbour guess at each exception.  No assertion that T factors as
an ordinary tail.  UNSAT is a necessary-condition theorem for actual
separation; SAT supplies only a local witness.
"""
import argparse
import itertools as it
import json
from pathlib import Path
from w7_triple_patterns_agent89 import Formula

D=tuple(range(6))

def at_most(f, lits, limit, key):
    """Forward prefix counter: all true inputs propagate exact lower counts."""
    if limit<0:
        f.add()
        return
    if limit>=len(lits): return
    if limit==0:
        for x in lits: f.add(-x)
        return
    prev={}
    for i,x in enumerate(lits):
        cur={j:f.var(("counter",key,i,j)) for j in range(1,min(i+1,limit+1)+1)}
        f.add(-x,cur[1])
        for j,y in prev.items():
            f.add(-y,cur[j])
            if j+1 in cur: f.add(-y,-x,cur[j+1])
        if limit+1 in cur: f.add(-cur[limit+1])
        prev=cur

def exact(f,lits,k,key):
    at_most(f,lits,k,(key,"hi"))
    at_most(f,[-x for x in lits],len(lits)-k,(key,"lo"))

def make(deficit,full,normalize=True,tail_steps=0):
    f=Formula()
    R={(y,a):f.var(("R",y,a)) for y,a in it.permutations(D,2)}
    T={(a,b):f.var(("T",a,b)) for a,b in it.product(D,repeat=2)}
    for x in D:
        exact(f,[R[x,a] for a in D if a!=x],3,("row",x))
        exact(f,[R[y,x] for y in D if y!=x],3,("col",x))
        at_most(f,[-T[x,b] for b in D],3,("minrow",x))
    if deficit is not None:
        at_most(f,[-T[a,b] for a,b in it.product(D,repeat=2)],deficit,"deficit")
    if full is not None:
        for a in range(full):
            for b in D: f.add(T[a,b])
    # Safe: if deficit<=5 then at least one of the six rows is full.
    # If full>=1, a full row is already normalized to a=0.
    # Permutations fixing label 0 act transitively on its three-column sets.
    if normalize and ((deficit is not None and deficit<=5) or (full is not None and full>=1)):
        for b in D: f.add(T[0,b])
        for y in D[1:]: f.add(R[y,0] if y in (1,2,3) else -R[y,0])
    # Directional guesses may be assumed effective on D; legalizing any
    # impossible output never decreases hits, without extra dependency.
    F={(b,x):f.var(("F",b,x)) for b,x in it.permutations(D,2)}
    G={(x,y):f.var(("G",x,y)) for x,y in it.permutations(D,2)}
    U={(b,y,x):f.var(("U",b,y,x)) for b,y in it.product(D,repeat=2) for x in D if x not in (b,y)}
    V={(x,a,y):f.var(("V",x,a,y)) for x,a in it.product(D,repeat=2) for y in D if y not in (x,a)}
    for b in D:
        f.one(F[b,x] for x in D if x!=b)
        f.one(G[b,x] for x in D if x!=b)
        for y in D:
            f.one(U[b,y,x] for x in D if x not in (b,y))
            f.one(V[b,y,x] for x in D if x not in (b,y))
    for b,x,y,a in it.product(D,repeat=4):
        if b==x or x==y or y==a: continue
        f.add(-T[a,b],-R[y,a],F[b,x],U[b,y,x],G[x,y],V[x,a,y])
    # Optional exact factorization of the return relation as a product of
    # loopless ordinary miss relations of row degree >=3.  This is still
    # pair-local; no constraints on other hub worlds.
    if tail_steps:
        prev=None
        for ell in range(tail_steps):
            L={(u,v):f.var(("L",ell,u,v)) for u,v in it.permutations(D,2)}
            for u in D: at_most(f,[-L[u,v] for v in D if v!=u],2,("L",ell,u))
            now=T if ell==tail_steps-1 else {(a,b):f.var(("reach",ell,a,b)) for a,b in it.product(D,repeat=2)}
            for a,b in it.product(D,repeat=2):
                out=now[a,b]
                if prev is None:
                    if a==b: f.add(-out)
                    else: f.add(-out,L[a,b]); f.add(out,-L[a,b])
                else:
                    paths=[]
                    for u in D:
                        if u==b: continue
                        q=f.var(("path",ell,a,u,b))
                        paths.append(q)
                        f.add(-q,prev[a,u]); f.add(-q,L[u,b])
                        f.add(q,-prev[a,u],-L[u,b]); f.add(-q,out)
                    f.add(-out,*paths)
            prev=now
    return f

def verify(f,log,out):
    pos=set()
    for line in Path(log).read_text().splitlines():
        if line.startswith("v "):
            pos.update(int(x) for x in line.split()[1:] if int(x)>0)
    assert pos and all(any((x>0)==(abs(x) in pos) for x in c) for c in f.clauses)
    yes=lambda key:f.ids[key] in pos
    R=[[a for a in D if a!=y and yes(("R",y,a))] for y in D]
    T=[[b for b in D if yes(("T",a,b))] for a in D]
    assert all(len(row)==3 for row in R)
    assert all(sum(a in row for row in R)==3 for a in D)
    assert all(len(row)>=3 for row in T)
    def get(prefix,inputs):
        key=prefix+inputs
        values=[x for x in D if key+(x,) in f.ids and yes(key+(x,))]
        assert len(values)==1
        return values[0]
    F=[get(("F",),(b,)) for b in D]
    G=[get(("G",),(x,)) for x in D]
    U=[[get(("U",),(b,y)) for y in D] for b in D]
    V=[[get(("V",),(x,a)) for a in D] for x in D]
    count=0
    for b,x,y,a in it.product(D,repeat=4):
        if b==x or x==y or y==a: continue
        count+=1
        assert b not in T[a] or a not in R[y] or F[b]==x or U[b][y]==x or G[x]==y or V[x][a]==y
    Ls=[]
    ell=0
    while ("L",ell,0,1) in f.ids:
        Ls.append([[v for v in D if u!=v and yes(("L",ell,u,v))] for u in D])
        ell+=1
    if Ls:
        product_rows=[{a} for a in D]
        for L in Ls:
            assert all(len(row)>=3 for row in L)
            product_rows=[set().union(*(L[u] for u in row)) for row in product_rows]
        assert product_rows==[set(row) for row in T]
    rec={"R":R,"T":T,"F":F,"G":G,"U":U,"V":V,"L":Ls,
         "deficit":36-sum(map(len,T)),"full":sum(len(row)==6 for row in T),
         "local_words_checked":count}
    Path(out).write_text(json.dumps(rec,indent=2)+"\n")
    print("SAT LOCAL ACCEPT",rec["deficit"],rec["full"],count,flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--deficit",type=int)
    p.add_argument("--full",type=int)
    p.add_argument("--tail-steps",type=int,default=0)
    p.add_argument("--no-normalize",action="store_true")
    p.add_argument("--verify",nargs=2)
    p.add_argument("cnf",nargs="?")
    a=p.parse_args()
    f=make(a.deficit,a.full,not a.no_normalize,a.tail_steps)
    if a.cnf: f.write(a.cnf)
    print("LOCAL FORMULA",len(f.ids),len(f.clauses),a.deficit,a.full,a.tail_steps,flush=True)
    if a.verify: verify(f,*a.verify)
if __name__=="__main__": main()
