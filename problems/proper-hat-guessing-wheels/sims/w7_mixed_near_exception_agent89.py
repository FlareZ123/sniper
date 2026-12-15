#!/usr/bin/env python3
"""Exact W7 three-hub mixed-direction near-exception CNF.

At a permitted exceptional site the rule is arbitrary. At every other
site it independently selects predecessor-only or successor-only.
No fixed-direction theorem, stationary restriction, or guessed partition
is used in this reduction.
"""
import argparse
import itertools as it
import json
from pathlib import Path
from w7_triple_patterns_agent89 import Formula, seqs
Q=tuple(range(8)); H=tuple(range(3)); M=7

def canon(t):
    return min(tuple(sorted((s*j+r)%M for j in t))
               for s in (-1,1) for r in range(M))
def cases():
    # Allow exactly one arbitrary site in each world, which includes
    # every world with no actual two-neighbour dependence.
    C=sorted({canon(t) for t in it.combinations_with_replacement(range(M),3)})
    return {"mixed-"+''.join(map(str,t)):tuple({j} for j in t) for t in C}

def make(E):
    f=Formula(); dirs={}; pre={}; suc={}; exc={}
    for h in H:
        U=tuple(x for x in Q if x!=h)
        for j in range(M):
            if j in E[h]:
                for b,a in it.product(U,repeat=2):
                    A={x:f.var(("exc",h,j,b,a,x)) for x in U if x not in (b,a)}
                    exc[h,j,b,a]=A
                    f.one(A.values())
            else:
                d=f.var(("dir",h,j)); dirs[h,j]=d
                for b in U:
                    # Atom is true iff this orientation is selected AND
                    # the corresponding legal guess is the output.
                    for orient,tab in ((d,pre),(-d,suc)):
                        A={x:f.var(("ord",h,j,orient,b,x)) for x in U if x!=b}
                        tab[h,j,b]=A
                        f.add(-orient,*A.values())
                        for x in A.values(): f.add(-x,orient)
                        for x,y in it.combinations(A.values(),2): f.add(-x,-y)
    def edgehits(h,k,i,j,b,a):
        z=[]
        for w in (h,k):
            if i not in E[w]: z.append(suc[w,i,a][b])
            if j not in E[w]: z.append(pre[w,j,b][a])
        return z
    for h,k in it.combinations(H,2):
        D=tuple(x for x in Q if x not in (h,k)); U=E[h]|E[k]
        runs=[]
        if not U: runs=[list(range(M))]
        else:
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
                z=[]
                for i in range(M):
                    j=(i+1)%M
                    z+=edgehits(h,k,i,j,w[i],w[j])
                    for u in (h,k):
                        if i in E[u]: z.append(exc[u,i,w[(i-1)%M],w[j]][w[i]])
                f.add(*z)
            continue
        # Both endpoints of every compressed edge are ordinary.
        # Each edge checks its source successor-hit and destination
        # predecessor-hit atoms; any boundary hits are checked in the arc.
        reach={}
        for ell,(i,j) in enumerate(zip(run,run[1:])):
            now={(a,b):f.var(("reach",h,k,ell,a,b)) for a,b in it.product(D,repeat=2)}
            if ell==0:
                for a,b in it.permutations(D,2):
                    f.add(*edgehits(h,k,i,j,a,b),now[a,b])
            else:
                for a,u,b in it.product(D,repeat=3):
                    if u!=b:
                        f.add(-reach[a,u],*edgehits(h,k,i,j,u,b),now[a,b])
            reach=now
        arc=[(run[-1]+i)%M for i in range(M-len(run)+2)]
        assert arc[0]==run[-1] and arc[-1]==run[0]
        assert arc[0] not in U and arc[-1] not in U
        for word in seqs(D,len(arc)):
            z=[-reach[word[-1],word[0]]]
            for t,(i,j) in enumerate(zip(arc,arc[1:])):
                z+=edgehits(h,k,i,j,word[t],word[t+1])
            for t,i in enumerate(arc[1:-1],1):
                for w in (h,k):
                    if i in E[w]:
                        z.append(exc[w,i,word[t-1],word[t+1]][word[t]])
            f.add(*z)
    return f,dirs,pre,suc,exc

def verify(data,E,log,out):
    f,dirs,pre,suc,exc=data
    pos=set()
    for l in Path(log).read_text().splitlines():
        if l.startswith("v "): pos.update(int(x) for x in l.split()[1:] if int(x)>0)
    assert pos and all(any((a>0)==(abs(a) in pos) for a in c) for c in f.clauses)
    def extract(A):
        z=[x for x,v in A.items() if v in pos]
        assert len(z)==1
        return z[0]
    table={}
    for h in H:
        U=tuple(x for x in Q if x!=h)
        for j in range(M):
            if j in E[h]:
                for b,a in it.product(U,repeat=2): table[h,j,b,a]=extract(exc[h,j,b,a])
            else:
                p=dirs[h,j] in pos
                for b,a in it.product(U,repeat=2):
                    table[h,j,b,a]=extract(pre[h,j,b] if p else suc[h,j,a])
    count=0
    for h,k in it.combinations(H,2):
        D=tuple(x for x in Q if x not in (h,k))
        for w in seqs(D,M):
            if w[0]==w[-1]: continue
            count+=1
            assert any(table[g,j,w[(j-1)%M],w[(j+1)%M]]==w[j]
                       for g,j in it.product((h,k),range(M))), (h,k,w)
    assert count==3*78120
    Path(out).write_text(json.dumps({"exceptions":[sorted(e) for e in E],
        "directions":[[h,j,"P" if v in pos else "S"] for (h,j),v in dirs.items()],
        "literal_pairs_checked":count,
        "tables":[[h,j,b,a,x] for (h,j,b,a),x in table.items()]},indent=2)+"\n")
    print("SAT literal verification PASS",count)
def main():
    p=argparse.ArgumentParser()
    p.add_argument("--list",action="store_true")
    p.add_argument("case",nargs="?");p.add_argument("cnf",nargs="?")
    p.add_argument("--verify",nargs=2)
    a=p.parse_args(); C=cases()
    if a.list:
        for c in C: print(c)
        return
    E=C[a.case]; data=make(E);f=data[0]
    if a.cnf: f.write(a.cnf)
    print(a.case,[sorted(e) for e in E],len(f.ids),len(f.clauses))
    if a.verify: verify(data,E,*a.verify)
if __name__=="__main__": main()
