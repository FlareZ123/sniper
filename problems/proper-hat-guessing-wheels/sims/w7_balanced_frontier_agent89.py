#!/usr/bin/env python3
"""W7 exact pair CNFs using balanced tails at adjacent one-sided exceptions.
All masks give *allowed* departures from predecessor-only rules. No quotient
except the first balanced partition for exactly three distinguished hubs.
"""
import argparse
import itertools as it
import json
from pathlib import Path
Q=tuple(range(8)); N=7
class Formula:
    def __init__(self): self.ids={};self.clauses=[];self.table={}
    def var(self,k):
        if k not in self.ids:self.ids[k]=len(self.ids)+1
        return self.ids[k]
    def add(self,*lits):
        c=tuple(dict.fromkeys(lits))
        if not any(-a in c for a in c):self.clauses.append(c)
    def one(self,xs):
        xs=tuple(xs);self.add(*xs)
        for a,b in it.combinations(xs,2):self.add(-a,-b)
    def exact2(self,xs):
        xs=tuple(xs)
        for i in range(len(xs)):self.add(*(v for j,v in enumerate(xs) if j!=i))
        for abc in it.combinations(xs,3):self.add(*(-v for v in abc))
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',len(self.ids),len(self.clauses),file=f)
            for c in self.clauses:print(*c,0,file=f)

def seqs(D,n):
    if n==0:yield ()
    else:
        for p in seqs(D,n-1):
            for x in D:
                if not p or x!=p[-1]:yield p+(x,)
def Eof(mask):return {j for j in range(N) if mask>>j&1}
def independent(E):return not any((j+1)%N in E for j in E)

def make(masks,normalize=True,balanced=True):
    H=tuple(range(len(masks))); E=tuple(map(Eof,masks)); f=Formula()
    assert 2<=len(H)<=8 and all(0<=m<128 for m in masks)
    for h in H:
        D=tuple(x for x in Q if x!=h)
        for j in range(N):
            views=it.product(D,repeat=2) if j in E[h] else ((x,) for x in D)
            for view in views:
                atoms={x:f.var(('g',h,j,view,x)) for x in D if x not in view}
                f.table[h,j,view]=atoms; f.one(atoms.values())
    def hit(h,j,p,n,x):return f.table[h,j,(p,n) if j in E[h] else (p,)][x]
    norm_used=False; nbalanced=0
    for h,k in it.combinations(H,2):
        D=tuple(x for x in Q if x not in (h,k)); U=E[h]|E[k]
        def hits(j,p,n,x):return [hit(w,j,p,n,x) for w in (h,k)]
        first=next((j for j in U if (j+1)%N in U),None) if len(U)==2 else None
        if first is not None:
            j=(first+2)%N
            one_first=any(first not in E[w] for w in (h,k))
            for a in D:
                hs=[hit(w,j,b,None,a) for b in D if b!=a for w in (h,k)]
                f.add(*hs) # column size five impossible
                if one_first:f.exact2(hs)
            if one_first:
                for b in D:
                    f.add(-hit(h,j,b,None,k));f.add(-hit(k,j,b,None,h))
                    for x in D:
                        if x!=b:f.add(-hit(h,j,b,None,x),-hit(k,j,b,None,x))
        iso=independent(U)
        bal=balanced and first is not None and all(any(j not in E[w] for w in (h,k)) for j in U)
        if iso or bal:
            parts=[frozenset((D[0],)+t) for t in it.combinations(D[1:],2)]
            if normalize and len(H)==3 and not norm_used:
                third=next(w for w in H if w not in (h,k))
                part=frozenset([third]+[x for x in D if x!=third][:2])
                if D[0] not in part:part=frozenset(D)-part
                parts=[part];norm_used=True
            ps=[f.var(('part',h,k,tuple(sorted(A)))) for A in parts];f.one(ps)
            if bal:nbalanced+=1
            for p,A in zip(ps,parts):
                same=lambda b,x:(b in A)==(x in A)
                if iso:
                    for b in D:
                        for x in D:
                            if x==b or not same(b,x):continue
                            for j in range(N):
                                if j not in U:f.add(-p,*hits(j,b,None,x))
                                else:
                                    for a in D:
                                        if not same(b,a):f.add(-p,*hits(j,b,a,x))
                else:
                    # Even return: four complete cross factors, and T(a,b) iff same half.
                    for j in ((first+i)%N for i in range(3,N)):
                        for b,x in it.permutations(D,2):
                            if same(b,x):f.add(-p,*hits(j,b,None,x))
                    j0,j1,j2=first,(first+1)%N,(first+2)%N
                    for b,x,y,a in seqs(D,4):
                        if same(b,a):f.add(-p,*hits(j0,b,y,x),*hits(j1,x,a,y),*hits(j2,y,None,a))
            continue
        # All other pairs: exact longest ordinary tail compression (forward support).
        runs=[]
        for s in range(N):
            if s in U or (s-1)%N not in U:continue
            run=[]
            while (s+len(run))%N not in U:run.append((s+len(run))%N)
            runs.append(run)
        run=max(runs,key=lambda r:(len(r),-r[0])) if runs else []
        if len(run)<2:
            for word in seqs(D,N):
                if word[0]!=word[-1]:f.add(*(v for j in range(N) for v in hits(j,word[(j-1)%N],word[(j+1)%N],word[j])))
            continue
        tail=run[1:]; reach=None
        for ell,j in enumerate(tail):
            now={(a,b):f.var(('reach',h,k,ell,a,b)) for a,b in it.product(D,repeat=2)}
            if ell==0:
                for a,b in it.permutations(D,2):f.add(*hits(j,a,None,b),now[a,b])
            else:
                for a,u,b in it.product(D,repeat=3):
                    if u!=b:f.add(-reach[a,u],*hits(j,u,None,b),now[a,b])
            reach=now
        arc=[(tail[-1]+i)%N for i in range(1,N-len(tail)+1)]
        assert arc[-1]==run[0] and arc[-1] not in U
        for word in seqs(D,len(arc)+1):
            clause=[-reach[word[-1],word[0]]]
            for i,j in enumerate(arc,1):clause.extend(hits(j,word[i-1],word[i+1] if i<len(arc) else None,word[i]))
            f.add(*clause)
    f.balanced_pairs=nbalanced
    return f

def verify(f,masks,log,out):
    H=tuple(range(len(masks)));E=tuple(map(Eof,masks));pos=set()
    for line in Path(log).read_text().splitlines():
        if line.startswith('v '):pos.update(int(x) for x in line.split()[1:] if int(x)>0)
    assert pos and all(any((a>0)==(abs(a) in pos) for a in c) for c in f.clauses)
    table={}
    for key,atoms in f.table.items():
        vals=[x for x,v in atoms.items() if v in pos];assert len(vals)==1;table[key]=vals[0]
    checked=0
    for h,k in it.combinations(H,2):
        D=tuple(x for x in Q if x not in (h,k))
        for word in seqs(D,N):
            if word[0]==word[-1]:continue
            checked+=1
            assert any(table[w,j,(word[(j-1)%N],word[(j+1)%N]) if j in E[w] else (word[(j-1)%N],)]==word[j] for w,j in it.product((h,k),range(N))), (h,k,word)
    Path(out).write_text(json.dumps({'masks':masks,'checked':checked,'tables':[[h,j,list(view),x] for (h,j,view),x in table.items()]},indent=2)+'\n')
    print('SAT literal verification PASS',checked)

def main():
    p=argparse.ArgumentParser();p.add_argument('case');p.add_argument('cnf');p.add_argument('--verify',nargs=2);p.add_argument('--no-normalize',action='store_true');p.add_argument('--no-balanced',action='store_true');a=p.parse_args()
    masks=tuple(map(int,a.case.split('-')));f=make(masks,not a.no_normalize,not a.no_balanced)
    f.write(a.cnf);print(a.case,len(f.ids),len(f.clauses),'balanced pairs',f.balanced_pairs,flush=True)
    if a.verify:verify(f,masks,*a.verify)
if __name__=='__main__':main()
