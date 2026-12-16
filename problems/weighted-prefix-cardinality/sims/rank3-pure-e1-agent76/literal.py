#!/usr/bin/env python3
"""Literal finite-check SAT encoding with exact allowed scalar profiles.
The profile MDD is optional, but drastically reduces large weighted adder CNFs.
All row conflicts are necessary consequences of literal UD up to reversal.
"""
from collections import defaultdict
from itertools import combinations
import argparse,json,os,subprocess,time
from scalar import ud, words, row

CADICAL = 'cadical'

class CNF:
    # DIMACS variable 1 is the forced truth constant; -1 is false.
    def __init__(self):self.n=1;self.cs=[(1,)];self.cache={}
    def var(self):self.n+=1;return self.n
    def clause(self,*l):
        if 1 in l:return
        s=set(l)-{-1}
        if any(-x in s for x in s):return
        self.cs.append(tuple(sorted(s)))
    def AND(self,a,b):
        if a==1 or b==-1:return b
        if b==1 or a==-1:return a
        if a==b:return a
        if a==-b:return -1
        key=('and',*sorted((a,b)))
        if key in self.cache:return self.cache[key]
        v=self.var();self.clause(-v,a);self.clause(-v,b);self.clause(v,-a,-b);self.cache[key]=v;return v
    def OR(self,a,b):return -self.AND(-a,-b)
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cs)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cs)

def disj(f,xs):
    xs=list(xs)
    while len(xs)>1:
        xs=[f.OR(xs[k],xs[k+1]) if k+1<len(xs) else xs[k] for k in range(0,len(xs),2)]
    return xs[0] if xs else -1

def card(f,vs,maximum):
    # at least k selected, k<=maximum+1; exact iff consecutive thresholds.
    a=[1]+[-1]*(maximum+1)
    for i,x in enumerate(vs):
        for k in range(min(i+1,maximum+1),0,-1):
            a[k]=f.OR(a[k],f.AND(x,a[k-1]))
    return [f.AND(a[k],-a[k+1]) for k in range(maximum+1)]

def build(r,S,m,profiles,mode=2):
    f=CNF();V={'a'*r:1};fixed=['a'*r];positive=[];by=defaultdict(list)
    if m<=S:V['b'*m]=1;fixed.append('b'*m);positive.append('b'*m)
    caps={(t,i):max(p[t-1][i-1] for p in profiles) for t in range(1,S+1) for i in range(1,4)}
    for t in range(1,S+1):
        for i in (1,2,3):
            if caps[t,i]==0:continue
            for w in words(t,i):
                if row(w,r)==('b'*t,0) and m<=t and t%m==0:continue
                if not ud(fixed+[w]):continue
                V[w]=f.var();by[t,i].append(V[w]);positive.append(w)
    # Exact Sardinas-Patterson reachability certificate. Any actual UD code
    # gives an assignment by taking precisely its reachable nonempty residuals.
    R={w[k:] for w in V for k in range(1,len(w))}
    R={s:f.var() for s in sorted(R)}
    for w,v in V.items():
        for u,x in V.items():
            if w!=u and w.startswith(u):f.clause(-v,-x,R[w[len(u):]])
    for s,z in R.items():
        for w,v in V.items():
            if s==w:f.clause(-z,-v)
            elif s.startswith(w):f.clause(-z,-v,R[s[len(w):]])
            elif w.startswith(s):f.clause(-z,-v,R[w[len(s):]])
    forbidden=set()
    def forbid(xs):
        xs=frozenset(xs)-{1}
        if xs in forbidden:return
        if len(xs)>1 and any(frozenset(q) in forbidden for k in range(1,len(xs)) for q in combinations(xs,k)):return
        forbidden.add(xs);f.clause(*[-x for x in sorted(xs)])
    # Pair incompatibilities via the exact full SP algorithm with fixed markers.
    vs=[w for w in positive if V[w]!=1]
    for u,v in combinations(vs,2):
        if not ud(fixed+[u,v]):forbid([V[u],V[v]])
    rows=defaultdict(list)
    for w in positive:rows[row(w,r)].append((V[w],))
    if m<=S:
        for t in range(2,2*S//m+1):
            rows['b'*(t*m),0].append((1,))
    if mode>=1:
        for u in positive:
            for v in positive:
                # Pure-b repeats have already been inserted as explicit realizations.
                if V[u]==V[v]==1:continue
                a,b=V[u],V[v]
                if frozenset([a,b])-{1} in forbidden:continue
                for k in range(0,7,r):
                    core,p=row(u+'a'*k+v,r)
                    # No need to bound the rank or B of these valid consequences.
                    rows[core,p].append((a,b))
    for rr in rows.values():
        for a,b in combinations(rr,2):forbid(a+b)
    if mode>=2:
        # Three-factor realizations only at low rank and moderate b-degree;
        # each is distinct from the existing 1/2-factor entries.
        rr3=defaultdict(list)
        bc={w:w.count('b') for w in positive}
        for u in positive:
            for v in positive:
                if bc[u]+bc[v]>S:continue
                a,b=V[u],V[v]
                if frozenset([a,b])-{1} in forbidden:continue
                for w in positive:
                    if bc[u]+bc[v]+bc[w]>S:continue
                    if V[u]==V[v]==V[w]==1:continue
                    xs=frozenset([a,b,V[w]])-{1}
                    if any(frozenset(q) in forbidden for k in range(1,len(xs)+1) for q in combinations(xs,k)):continue
                    for p in range(0,4,r):
                        for q in range(0,4,r):
                            core,i=row(u+'a'*p+v+'a'*q+w,r)
                            if core.count('a')+i<=3:rr3[core,i].append(tuple(xs))
        for key,rr in rr3.items():
            for a in rr:
                for b in rows.get(key,()):forbid(a+b)
            for a,b in combinations(rr,2):forbid(a+b)
    print('literal constraints',len(V),len(R),len(forbidden),len(f.cs),flush=True)
    # Counts in a shared multi-valued decision diagram. Each accepting path
    # spells exactly one surviving profile; every survivor has a path.
    keys=[(t,i) for t in range(1,S+1) for i in range(1,4)]
    # Rank 3 at the largest b-degree tends to have the largest range.
    # Sort by t then increasing rank, to expose small-degree restrictions first.
    eqs=[card(f,by[k],caps[k]) for k in keys]
    vecs=sorted(set(tuple(p[t-1][i-1] for t,i in keys) for p in profiles))
    cache={}
    def rec(k,vs):
        if k==len(keys):return 1
        gr=defaultdict(list)
        for v in vs:gr[v[0]].append(v[1:])
        branches=tuple((a,rec(k+1,b)) for a,b in sorted(gr.items()))
        key=k,branches
        if key not in cache:cache[key]=disj(f,[f.AND(eqs[k][a],b) for a,b in branches])
        return cache[key]
    f.clause(rec(0,vecs));print('MDD',len(vecs),'profiles',len(cache),'nodes',flush=True)
    return f,V

def main():
    p=argparse.ArgumentParser();p.add_argument('r',type=int);p.add_argument('h',type=int);p.add_argument('S',type=int);p.add_argument('m',type=int);p.add_argument('j',type=int);p.add_argument('--profiles',required=True);p.add_argument('--dir',default='certificates');p.add_argument('--timeout',type=int,default=300);p.add_argument('--mode',type=int,default=2);p.add_argument('--proof',action='store_true');p.add_argument('--solver',default=CADICAL);a=p.parse_args()
    profiles=[]
    for line in open(a.profiles):
        S,m,j,p=json.loads(line)
        if (S,m,j)==(a.S,a.m,a.j):profiles.append(tuple(tuple(x) for x in p))
    assert profiles
    start=time.monotonic();f,V=build(a.r,a.S,a.m,profiles,a.mode);os.makedirs(a.dir,exist_ok=True);root=f'{a.dir}/r{a.r}-h{a.h}-s{a.S}-m{a.m}-j{a.j}';f.write(root+'.cnf');print(root,f.n,len(f.cs),'build',time.monotonic()-start,flush=True)
    cmd=[a.solver,'-t',str(a.timeout),root+'.cnf']
    if a.proof:cmd+=['--lrat','--no-binary','--check=true',root+'.lrat']
    q=subprocess.run(cmd,capture_output=True,text=True);open(root+'.log','w').write(q.stdout+q.stderr);print(root,q.returncode,[s for s in q.stdout.splitlines() if s.startswith('s ')],time.monotonic()-start,flush=True)
    if q.returncode==10:
        true={int(x) for line in q.stdout.splitlines() if line.startswith('v ') for x in line.split()[1:]};print([w for w,v in V.items() if v in true])
    return q.returncode
if __name__=='__main__':main()
