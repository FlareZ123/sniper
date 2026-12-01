#!/usr/bin/env python3
"""Deterministic exact certificate for reversible ratios, no LP/MILP solver.
Requires C++17 and SymPy. Run python verify_cactus_certificate.py [m].
"""
from pathlib import Path
from collections import Counter
from functools import lru_cache
from math import gcd,lcm
from fractions import Fraction
import ast,base64,hashlib,subprocess,tempfile,sys
import sympy as sp
HERE=Path(__file__).resolve().parent
@lru_cache(None)
def factors(z):
    z=abs(z);assert z>0;f={};p=2
    while p*p<=z:
        k=0
        while z%p==0:z//=p;k+=1
        if k:f[p]=k
        p=3 if p==2 else p+2
    if z>1:f[z]=1
    return f

def verify_branch(m,a,b,n,code):
    # The descriptor is a rooted block tree. Independently expand the actual
    # graph, then enumerate ordinary subsets of its vertex set.
    edges=[];num=0
    def build(desc):
        nonlocal num
        assert isinstance(desc,tuple)
        root=num;num+=1
        for block in desc:
            assert isinstance(block,tuple) and len(block) in (1,3,5,7)
            kids=[build(c) for c in block]
            for u,v in zip([root]+kids,kids):edges.append((u,v))
            if len(kids)>1:edges.append((kids[-1],root))
        return root
    assert build(ast.literal_eval(code))==0 and num==n
    assert len(set(tuple(sorted(e)) for e in edges))==len(edges)
    adj=[[] for _ in range(n)]
    for u,v in edges:assert u!=v;adj[u].append(v);adj[v].append(u)
    # Independent Tarjan block decomposition: each block is a bridge or even cycle.
    disc=[-1]*n;low=[0]*n;stack=[];clock=0
    def visit(u,parent):
        nonlocal clock
        disc[u]=low[u]=clock;clock+=1
        for v in adj[u]:
            if v==parent:continue
            if disc[v]<0:
                stack.append((u,v));visit(v,u);low[u]=min(low[u],low[v])
                if low[v]>=disc[u]:
                    block=[]
                    while True:
                        e=stack.pop();block.append(e)
                        if e==(u,v):break
                    deg=Counter(w for e in block for w in e)
                    assert len(block)==1 or (len(block)>=4 and len(block)%2==0 and all(d==2 for d in deg.values()))
            elif disc[v]<disc[u]:stack.append((u,v));low[u]=min(low[u],disc[v])
    visit(0,-1);assert clock==n and not stack
    nb=[(1<<i)|sum(1<<v for v in adj[i]) for i in range(n)]
    F=(1<<n)-1;union=[0]*(F+1);powers=[(-m)**j for j in range(n+1)];D=T=0
    for s in range(F+1):
        if s:union[s]=union[s&(s-1)]|nb[(s&-s).bit_length()-1]
        if union[s]&(F^1)==F^1:
            w=powers[s.bit_count()];T+=w
            if union[s]==F:D+=w
    assert D and T and Fraction(D,T)==Fraction(a,b) and a!=b

def check(exe,line):
    m,n,p,nrows,nsupport,total,cost,sha,b64=line.split();m,n,p,nrows,nsupport,total,cost=map(int,(m,n,p,nrows,nsupport,total,cost))
    if len(sys.argv)>1 and m!=int(sys.argv[1]):return
    out=subprocess.check_output([str(exe),str(m),str(n),str(p),'8'])
    assert hashlib.sha256(out).hexdigest()==sha
    rows=out.decode().splitlines();assert len(rows)==nrows
    bits=base64.b64decode(b64);assert len(bits)==(nrows+7)//8
    ids=[i for i in range(8*len(bits)) if bits[i//8]>>(i%8)&1];assert len(ids)==nsupport and max(ids)<nrows
    branches=[];vals=[]
    for i in ids:
        a,b,k,code=rows[i].split(' ',3);a,b,k=map(int,(a,b,k));assert 1<=k<=n
        verify_branch(m,a,b,k,code);branches.append((a,b,k));v=Counter(factors(a));v.subtract(factors(b));vals.append({q:e for q,e in v.items() if e})
    print('independently evaluated',m,len(branches),'actual cactus branches',flush=True)
    ps=sorted(set().union(*vals));A=sp.Matrix([[v.get(q,0) for v in vals] for q in ps]+[[1]*nsupport]);target=sp.Matrix([0]*len(ps)+[1]);sol,params=A.gauss_jordan_solve(target);assert len(params)==0 and A*sol==target and all(x>0 for x in sol)
    mult=[int(x*lcm(*(int(y.q) for y in sol))) for x in sol];g=gcd(*mult);mult=[k//g for k in mult]
    if sum(k for k,(a,b,_) in zip(mult,branches) if a<0)%2:mult=[2*k for k in mult]
    assert sum(mult)==total and sum(k*r[2] for k,r in zip(mult,branches))==cost
    assert all(sum(k*v.get(q,0) for k,v in zip(mult,vals))==0 for q in ps)
    assert sum(k for k,(a,b,_) in zip(mult,branches) if a<0)%2==0
    print('EXACT nontrivial product 1:',m,'support',nsupport,'multiplicity',total,'branch cost',cost,flush=True)
with tempfile.TemporaryDirectory() as td:
    exe=Path(td)/'cactus'
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/'cactus_search.cpp'),'-o',str(exe)],check=True)
    for line in (HERE/'cactus_certificate_index.txt').read_text().splitlines():check(exe,line)
