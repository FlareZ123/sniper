#!/usr/bin/env python3
"""Exact 3-hub q8 W7 exception-pattern CNF. No external Python dependencies."""
import argparse
import itertools as it
import json
from pathlib import Path

Q = tuple(range(8))
H = tuple(range(3))
M = 7
CASES = [("singletons", ({0},{1},{2}))] + [
    (f"empty-single-{i}{j}", (set(),{0},{i,j}))
    for i,j in it.combinations(range(M),2)]

class Formula:
    def __init__(self):
        self.ids = {}
        self.clauses = []
        self.table = {}
    def var(self, key):
        if key not in self.ids:
            self.ids[key] = len(self.ids)+1
        return self.ids[key]
    def add(self, *lits):
        z = tuple(dict.fromkeys(lits))
        if not any(-a in z for a in z):
            self.clauses.append(z)
    def one(self, xs):
        xs = tuple(xs)
        self.add(*xs)
        for a,b in it.combinations(xs,2):
            self.add(-a,-b)
    def write(self, path):
        with open(path,"w") as f:
            f.write(f"p cnf {len(self.ids)} {len(self.clauses)}\n")
            for c in self.clauses:
                f.write(" ".join(map(str,c))+" 0\n")

def seqs(D,n):
    if n==0:
        yield ()
    else:
        for p in seqs(D,n-1):
            for x in D:
                if not p or x!=p[-1]:
                    yield p+(x,)

def independent(E):
    return not any((j+1)%M in E for j in E)

def make(E):
    f=Formula()
    for h in H:
        U=tuple(x for x in Q if x!=h)
        for j in range(M):
            views=it.product(U,repeat=2) if j in E[h] else ((x,) for x in U)
            for view in views:
                atoms={}
                for x in U:
                    if x not in view:
                        atoms[x]=f.var(("g",h,j,view,x))
                f.table[h,j,view]=atoms
                f.one(atoms.values())
    def hit(h,j,p,n,x):
        view=(p,n) if j in E[h] else (p,)
        return f.table[h,j,view][x]
    def pairhits(h,k,j,p,n,x):
        return [hit(h,j,p,n,x),hit(k,j,p,n,x)]
    pairs=list(it.combinations(H,2))
    norm=next(((h,k) for h,k in pairs if independent(E[h]|E[k])),None)
    for h,k in pairs:
        D=tuple(x for x in Q if x not in (h,k))
        U=E[h]|E[k]
        if independent(U):
            # Inherited isolated-exception theorem. Complete exact characterization:
            # every ordinary edge is cross-class miss; a block of one exception
            # plus its following ordinary vertex has only within-class misses.
            # The latter is forced because any opposite-class block edge, joined
            # to the guaranteed remaining balanced blocks, closes an odd cycle.
            Achoices=[frozenset((D[0],)+t) for t in it.combinations(D[1:],2)]
            if (h,k)==norm:
                third=next(x for x in H if x not in (h,k))
                others=[x for x in D if x!=third]
                A=frozenset([third]+others[:2])
                if D[0] not in A:
                    A=frozenset(D)-A
                Achoices=[A]   # relabel the five nonhub colours
            ps=[f.var(("partition",h,k,tuple(sorted(A)))) for A in Achoices]
            f.one(ps)
            for p,A in zip(ps,Achoices):
                for b in D:
                    same=[x for x in D if x!=b and ((x in A)==(b in A))]
                    opp=[a for a in D if (a in A)!=(b in A)]
                    for j in range(M):
                        if j not in U:
                            for x in same:
                                f.add(-p,*pairhits(h,k,j,b,None,x))
                        else:
                            for a,x in it.product(opp,same):
                                f.add(-p,*pairhits(h,k,j,b,a,x))
            continue
        # Exact adjacent one-sided row-regularity cut.
        if len(U)==2:
            first=next((j for j in U if (j+1)%M in U),None)
            if first is not None and (first not in E[h] or first not in E[k]):
                j=(first+2)%M
                for b in D:
                    for w in (h,k):
                        other=k if w==h else h
                        f.add(-hit(w,j,b,None,other))
                    for x in D:
                        if x!=b:
                            f.add(-hit(h,j,b,None,x),-hit(k,j,b,None,x))
        # Choose the longest run of common ordinary sites; keep its first
        # vertex in the explicit arc so the last arc rule never needs a
        # successor from inside the compressed run.
        runs=[]
        for start in range(M):
            if start in U or (start-1)%M not in U: continue
            r=[]
            while (start+len(r))%M not in U:
                r.append((start+len(r))%M)
            runs.append(r)
        run=max(runs,key=lambda r:(len(r),-r[0])) if runs else []
        if len(run)<2:
            for w in seqs(D,M):
                if w[0]==w[-1]: continue
                f.add(*(v for j in range(M) for v in pairhits(
                    h,k,j,w[(j-1)%M],w[(j+1)%M],w[j])))
            continue
        tail=run[1:]
        reach={}
        for ell,j in enumerate(tail):
            now={(a,b):f.var(("reach",h,k,ell,a,b)) for a,b in it.product(D,repeat=2)}
            if ell==0:
                for a,b in it.permutations(D,2):
                    f.add(*pairhits(h,k,j,a,None,b),now[a,b])
            else:
                for a,u,b in it.product(D,repeat=3):
                    if u!=b:
                        f.add(-reach[a,u],*pairhits(h,k,j,u,None,b),now[a,b])
            reach=now
        arc=[(tail[-1]+i)%M for i in range(1,M-len(tail)+1)]
        assert arc[-1]==run[0] and arc[-1] not in U
        for word in seqs(D,len(arc)+1):
            clause=[-reach[word[-1],word[0]]]
            for i,j in enumerate(arc,1):
                n=word[i+1] if i<len(arc) else None
                clause.extend(pairhits(h,k,j,word[i-1],n,word[i]))
            f.add(*clause)
    return f

def verify(f,E,log,out):
    pos=set()
    for l in Path(log).read_text().splitlines():
        if l.startswith("v "):
            pos.update(int(x) for x in l.split()[1:] if int(x)>0)
    assert pos,"missing solver model"
    # Check every CNF clause independently; unlisted variables are false.
    assert all(any((a>0)==(abs(a) in pos) for a in c) for c in f.clauses)
    table={}
    for key,atoms in f.table.items():
        vals=[x for x,v in atoms.items() if v in pos]
        assert len(vals)==1,(key,vals)
        table[key]=vals[0]
    count=0
    for h,k in it.combinations(H,2):
        D=tuple(x for x in Q if x not in (h,k))
        for w in seqs(D,M):
            if w[0]==w[-1]: continue
            count+=1
            ok=False
            for g,j in it.product((h,k),range(M)):
                view=(w[(j-1)%M],w[(j+1)%M]) if j in E[g] else (w[(j-1)%M],)
                if table[g,j,view]==w[j]:
                    ok=True; break
            assert ok,(h,k,w)
    data={"exceptions":[sorted(e) for e in E],"literal_pairs_checked":count,
          "tables":[[h,j,list(view),x] for (h,j,view),x in table.items()]}
    Path(out).write_text(json.dumps(data,indent=2)+"\n")
    print("SAT literal verification PASS",count)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--list",action="store_true")
    p.add_argument("case",nargs="?")
    p.add_argument("cnf",nargs="?")
    p.add_argument("--verify",nargs=2,metavar=("LOG","JSON"))
    a=p.parse_args()
    if a.list:
        for c,_ in CASES: print(c)
        return
    E=dict(CASES)[a.case]
    f=make(E)
    if a.cnf: f.write(a.cnf)
    print(a.case,[sorted(e) for e in E],len(f.ids),len(f.clauses))
    if a.verify: verify(f,E,*a.verify)
if __name__=="__main__":
    main()
