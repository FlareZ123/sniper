#!/usr/bin/env python3
"""Necessary 11-label projection of a short paired regular six-cycle.
All four possible sites are forced by A35; no residual clique, degree, or
host-order assumptions are imposed. Test Q(h,v) at the repeated omitted h.
"""
from itertools import combinations
from pathlib import Path
import argparse, hashlib, subprocess, json

class CNF:
    def __init__(self): self.ids={}; self.cs=[]
    def var(self,*name):
        if name not in self.ids:self.ids[name]=len(self.ids)+1
        return self.ids[name]
    def add(self,*lits):self.cs.append(lits)
    def unit(self,*lits):
        for x in lits:self.add(x)
    def am(self,vs,k):
        for xs in combinations(vs,k+1):self.add(*(-x for x in xs))
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',len(self.ids),len(self.cs),file=f)
            for c in self.cs:print(*c,0,file=f)

N=11; V=range(N); center=10
# p0,p1,p2=0,1,2; h,k=3,4; a0,a1,a2=5,6,7; h',k'=8,9.
def make(shift):
    c=CNF();v=center;A=(0,1,2,3,4);B=(5,6,7,8,9)
    def E(i,j):return c.var('E',*sorted((i,j)))
    def Q(i,j):return c.var('Q',i,j)
    def F(i,j,k):return c.var('F',*sorted((i,j)),k)
    def G(i,j,k):return c.var('G',i,*sorted((j,k)))
    def exact(i,j,ks):
        assert len(set(ks))==2 and i not in ks and j not in ks
        c.unit(E(i,j),*(F(i,j,k) for k in ks))
    def fullgroup(i,ls):
        assert len(set(ls))==5 and i not in ls
        c.unit(*(Q(i,j) for j in ls))
        c.unit(*(G(i,j,k) for j,k in combinations(ls,2)))
    def tournament(a0,a1,a2,h,k):
        return {a0:(a1,h),a1:(a2,h),a2:(a0,k),h:(a2,k),k:(a0,a1)}
    t={**tournament(0,1,2,3,4),**tournament(5+shift,5+(shift+1)%3,5+(shift+2)%3,8,9)}
    marks={1,3,5+(shift+1)%3,8}
    for i,j in combinations(V,2):
        fs=[F(i,j,k) for k in V if k not in (i,j)]
        for f in fs:c.add(-f,E(i,j))
        c.am(fs,2)
    for i in V:
        W=[j for j in V if j!=i]
        for j in W:
            c.add(-Q(i,j),E(i,j))
            if i not in marks:c.add(-E(i,j),Q(i,j))
            for k in W:
                if k!=j:c.add(-Q(i,j),-F(i,j,k),G(i,j,k))
            c.am([G(i,j,k) for k in W if k!=j],4)
            # Three incoming flags from regular sources cannot occur: all
            # those sources are in the target's single regular five-group.
            for ks in combinations([k for k in W if k!=j],3):
                c.add(*(-Q(i,k) for k in ks), *(-F(i,k,j) for k in ks))
        for j,k in combinations(W,2):
            g=G(i,j,k);c.add(-g,Q(i,j));c.add(-g,Q(i,k))
            c.add(-g,F(i,j,k),F(i,k,j));c.add(-g,-F(i,j,k),-F(i,k,j))
        for j,k,l in combinations(W,3):
            gs=[G(i,j,k),G(i,j,l),G(i,k,l)]
            for z in range(3):c.add(gs[z],*(-gs[x] for x in range(3) if x!=z))
    fullgroup(v,A);fullgroup(v,B)
    for x,ks in t.items():exact(v,x,ks)
    cyc=[0,5,1,6,2,7]
    for i,x in enumerate(cyc):
        pre,nxt,red=cyc[(i-1)%6],cyc[(i+1)%6],cyc[(i+2)%6]
        z,=set(t[x])-{red}
        fullgroup(x,[v,pre,nxt,red,z])
        exact(x,nxt,[v,red]);exact(x,red,[pre,z]);exact(x,z,[pre,nxt])
    c.unit(Q(3,v))
    return c

def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--dir',required=True)
    ap.add_argument('--cadical',default='cadical');ap.add_argument('--checker',required=True)
    args=ap.parse_args();d=Path(args.dir);d.mkdir(exist_ok=True,parents=True)
    rows=[]
    for shift in range(3):
        c=make(shift);p=d/f'short6-{shift}.cnf';c.write(p);proof=p.with_suffix('.lrat')
        r=subprocess.run([args.cadical,'--quiet','--lrat','--no-binary',str(p),str(proof)],capture_output=True,text=True,timeout=60)
        assert r.returncode==20,(shift,r.returncode,r.stdout,r.stderr)
        check=subprocess.run([args.checker,str(p),str(proof)],capture_output=True,text=True,timeout=120)
        assert check.returncode==0 and 'PASS Lean Std.LRAT:' in check.stdout,(shift,check.stdout,check.stderr)
        row=dict(shift=shift,variables=len(c.ids),clauses=len(c.cs),cnf_sha256=digest(p),lrat_sha256=digest(proof),checker=check.stdout.strip())
        print(json.dumps(row),flush=True);rows.append(row)
    (d/'manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
    print('PASS all three necessary projections')
if __name__=='__main__':main()
