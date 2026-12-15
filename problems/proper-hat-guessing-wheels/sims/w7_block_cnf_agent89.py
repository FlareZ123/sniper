#!/usr/bin/env python3
"""Exact block-relational CNF for prescribed W7 exceptional-site allowances.

A common ordinary site provides a seam; consecutive arbitrary sites are
compressed with their following ordinary site. No colour symmetry quotient.
The optional rectangle cut applies only to adjacent two-site unions with
one directional rule at EACH exceptional site (see adjacent-rectangle-agent89.md).
"""
import argparse
import itertools as it
import json
from pathlib import Path
Q=tuple(range(8)); M=7
class CNF:
    def __init__(self):self.ids={};self.clauses=[];self.table={}
    def var(self,k):
        if k not in self.ids:self.ids[k]=len(self.ids)+1
        return self.ids[k]
    def add(self,*lits):
        c=tuple(dict.fromkeys(lits))
        if not any(-a in c for a in c):self.clauses.append(c)
    def exactly(self,xs,k):
        xs=tuple(xs)
        for z in it.combinations(xs,k+1):self.add(*(-a for a in z))
        for z in it.combinations(xs,len(xs)-k+1):self.add(*z)
    def one(self,xs):self.exactly(xs,1)
    def matrix(self,key,D):return {(a,b):self.var((*key,a,b)) for a,b in it.product(D,repeat=2)}
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {len(self.ids)} {len(self.clauses)}\n')
            for c in self.clauses:f.write(' '.join(map(str,c))+' 0\n')
def seqs(D,n):
    if n==0:yield ()
    else:
        for p in seqs(D,n-1):
            for x in D:
                if not p or x!=p[-1]:yield p+(x,)
def Eof(mask):return {j for j in range(M) if mask>>j&1}
def name(t):return '-'.join(f'{x:03d}' for x in t)
def independent(E):return not any((j+1)%M in E for j in E)
def lookup_hit(table,exceptions,h,j,p,n,x):
    """Return the legal guess variable for a target not present in the view.

    A target equal to an observed predecessor/successor is not a legal hit
    variable. Fail closed here rather than letting a caller turn a missing
    lookup into an empty CNF clause (which would spuriously force UNSAT).
    """
    view=(p,n) if j in exceptions[h] else (p,)
    if x in view:
        raise ValueError(f"target {x} is already observed at hub/site/view {(h,j,view)}")
    try:
        return table[h,j,view][x]
    except KeyError as exc:
        raise ValueError(f"missing legal guess variable at hub/site/view/target {(h,j,view,x)}") from exc
def make(masks,rectangle=True,structural=True):
    H=tuple(range(len(masks))); E=tuple(map(Eof,masks)); f=CNF()
    assert 2<=len(H)<=8 and all(0<=m<128 for m in masks)
    for h in H:
        U=tuple(x for x in Q if x!=h)
        for j in range(M):
            views=it.product(U,repeat=2) if j in E[h] else ((x,) for x in U)
            for v in views:
                atoms={x:f.var(('g',h,j,v,x)) for x in U if x not in v}
                f.table[h,j,v]=atoms; f.one(atoms.values())
    def hit(h,j,p,n,x):return lookup_hit(f.table,E,h,j,p,n,x)
    def pairhits(h,k,j,p,n,x):return [hit(h,j,p,n,x),hit(k,j,p,n,x)]
    def multiply(left,right,D,key):
        out=f.matrix(key,D)
        for a,u,b in it.product(D,repeat=3):f.add(-left[a,u],-right[u,b],out[a,b])
        return out
    for h,k in it.combinations(H,2):
        D=tuple(x for x in Q if x not in (h,k)); U=E[h]|E[k]
        if len(U)==M: # exact fallback, no ordinary seam
            for w in seqs(D,M):
                if w[0]!=w[-1]:f.add(*(v for j in range(M) for v in pairhits(h,k,j,w[(j-1)%M],w[(j+1)%M],w[j])))
            continue
        ordinary=[j for j in range(M) if j not in U]
        # A block checks every site after its initial endpoint through its
        # next ordinary endpoint. Blocks concatenate independently.
        blocks=[]
        for i in ordinary:
            js=[]; j=(i+1)%M
            while True:
                js.append(j)
                if j not in U:break
                j=(j+1)%M
            r=f.matrix(('block',h,k,i),D)
            if len(js)==1:
                j=js[0]
                for a in D:f.add(-r[a,a])
                for a,b in it.permutations(D,2):
                    g=pairhits(h,k,j,a,None,b)
                    f.add(r[a,b],*g)
                    for v in g:f.add(-r[a,b],-v)
            else:
                for w in seqs(D,len(js)+1):
                    lits=[r[w[0],w[-1]]]
                    for ell,j in enumerate(js,1):
                        lits+=pairhits(h,k,j,w[ell-1],w[ell+1] if ell<len(js) else None,w[ell])
                    f.add(*lits)
            blocks.append((i,tuple(js),r))
        def product(bks,key):
            r=bks[0][2]
            for ell,(_,_,v) in enumerate(bks[1:],1):r=multiply(r,v,D,(*key,ell))
            return r
        # If precisely two adjacent exceptions, use their block as one
        # factor, and the directional tail as the other factor.
        first=next((j for j in U if (j+1)%M in U),None) if len(U)==2 else None
        if first is not None:
            i=next(i for i,(_,js,_) in enumerate(blocks) if len(js)==3)
            blocks=blocks[i:]+blocks[:i]
            assert blocks[0][1]==(first,(first+1)%M,(first+2)%M)
            # Note the first ordinary site is in the exception block;
            # its separate ordinary miss matrix is needed for regularity.
            if structural and not(first in E[h] and first in E[k]):
                j=(first+2)%M
                x=f.matrix(('firstOrd',h,k,j),D)
                for a in D:f.add(-x[a,a])
                for a,b in it.permutations(D,2):
                    g=pairhits(h,k,j,a,None,b);f.add(x[a,b],*g)
                    for v in g:f.add(-x[a,b],-v)
                for a in D:
                    f.exactly((x[a,b] for b in D if b!=a),3)
                    f.exactly((x[b,a] for b in D if b!=a),3)
            P=blocks[0][2];T=product(blocks[1:],('tail',h,k))
            if rectangle and all(not(j in E[h] and j in E[k]) for j in U):
                # No 4x4 all-reachable rectangle. All implications force
                # the TRUE tail entries; exact reachability is a valid witness.
                for A in it.combinations(D,4):
                    for B in it.combinations(D,4):f.add(*(-T[a,b] for a in A for b in B))
            for a,b in it.product(D,repeat=2):f.add(-P[a,b],-T[b,a])
        elif len(blocks)==1:
            for a in D:f.add(-blocks[0][2][a,a])
        else:
            cut=len(blocks)//2
            P=product(blocks[:cut],('left',h,k));T=product(blocks[cut:],('right',h,k))
            for a,b in it.product(D,repeat=2):f.add(-P[a,b],-T[b,a])
        if structural and independent(U):
            # Necessary inherited balanced-partition theorem, without
            # any relabeling of other distinguished hub colours.
            parts=[frozenset((D[0],)+t) for t in it.combinations(D[1:],2)]
            ps=[f.var(('part',h,k,tuple(sorted(A)))) for A in parts];f.one(ps)
            for p,A in zip(ps,parts):
                for b in D:
                    same=[x for x in D if x!=b and ((x in A)==(b in A))]
                    opp=[a for a in D if (a in A)!=(b in A)]
                    for j in range(M):
                        if j not in U:
                            for x in same:f.add(-p,*pairhits(h,k,j,b,None,x))
                        else:
                            for a,x in it.product(opp,same):f.add(-p,*pairhits(h,k,j,b,a,x))
    return f

def verify(f,masks,log,out):
    H=tuple(range(len(masks)));E=tuple(map(Eof,masks));pos=set()
    for line in Path(log).read_text().splitlines():
        if line.startswith('v '):pos.update(int(x) for x in line.split()[1:] if int(x)>0)
    assert pos and all(any((a>0)==(abs(a) in pos) for a in c) for c in f.clauses),'invalid model'
    table={}
    for key,atoms in f.table.items():
        vals=[x for x,v in atoms.items() if v in pos];assert len(vals)==1
        table[key]=vals[0]
    checked=0
    for h,k in it.combinations(H,2):
        D=tuple(x for x in Q if x not in (h,k))
        for w in seqs(D,M):
            if w[0]==w[-1]:continue
            checked+=1
            assert any(table[g,j,(w[(j-1)%M],w[(j+1)%M]) if j in E[g] else (w[(j-1)%M],)]==w[j] for g,j in it.product((h,k),range(M))), (h,k,w)
    Path(out).write_text(json.dumps({'masks':masks,'checked':checked,'tables':[[h,j,list(view),x] for (h,j,view),x in table.items()]},indent=2)+'\n')
    print('SAT literal verification PASS',checked)

def rectangle_formula(overlap):
    """Independent local relaxation for a 4x4 rectangle; no wheel variables."""
    assert overlap in (2,3,4)
    D=tuple(range(6)); B=set(range(4)); A=set(range(overlap))|set(range(4,8-overlap));assert len(A)==4
    f=CNF();X={(a,y):f.var(('X',a,y)) for a,y in it.permutations(D,2)}
    Z={(y,x):f.var(('Z',y,x)) for y,x in it.permutations(D,2)}
    F0={(b,x):f.var(('F0',b,x)) for b in B for x in D if b!=x}
    F1={(x,y):f.var(('F1',x,y)) for x,y in it.permutations(D,2)}
    for x in D:
        f.exactly((X[x,y] for y in D if y!=x),3)
        f.exactly((X[y,x] for y in D if y!=x),3)
        f.one(F1[x,y] for y in D if y!=x)
        # |Z_y|<=2; follows from B size4 and two guesses.
        for a,b,c in it.combinations([y for y in D if y!=x],3):f.add(-Z[x,a],-Z[x,b],-Z[x,c])
    for b in B:
        f.one(F0[b,x] for x in D if b!=x)
        for y in D:
            for u,v in it.combinations([x for x in D if x not in (b,y)],2):
                f.add(-Z[y,u],-Z[y,v],F0[b,u],F0[b,v])
    for a in A:
        for x in D:
            for u,v in it.combinations([y for y in D if y not in (a,x)],2):
                f.add(-X[a,u],-X[a,v],Z[u,x],Z[v,x],F1[x,u],F1[x,v])
    return f

def main():
    p=argparse.ArgumentParser();p.add_argument('case');p.add_argument('cnf');p.add_argument('--verify',nargs=2);p.add_argument('--no-rectangle',action='store_true');p.add_argument('--no-structural',action='store_true');a=p.parse_args()
    if a.case.startswith('rectangle-'):
        f=rectangle_formula(int(a.case.split('-')[1]));masks=None
    else:
        masks=tuple(map(int,a.case.split('-')));f=make(masks,not a.no_rectangle,not a.no_structural)
    f.write(a.cnf);print(a.case,len(f.ids),len(f.clauses))
    if a.verify:assert masks is not None;verify(f,masks,*a.verify)
if __name__=='__main__':main()
