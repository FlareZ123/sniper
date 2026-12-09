#!/usr/bin/env python3
import itertools, sys, pathlib
from collections import defaultdict
Q=range(6)
V={}; C=[]
def var(key):
    if key not in V:V[key]=len(V)+1
    return V[key]
def add(*ls):C.append(tuple(ls))
def ex1(xs):
    add(*xs)
    for a,b in itertools.combinations(xs,2):add(-a,-b)
def at_least_ind(xs,k,name):
    # output indicator for cardinality >=k (exact Tseitin recurrence)
    # build thresholds only up to k
    prev={0:True}
    for i,x in enumerate(xs,1):
        cur={0:True}
        for j in range(1,min(i,k)+1):
            v=var(('count',name,i,j)); a=prev.get(j,False); b=prev.get(j-1,False)
            # v iff (a or (x and b))
            def cl(*args):
                if any(t is True for t in args):return
                add(*(t for t in args if t is not False))
            def neg(t):return not t if isinstance(t,bool) else -t
            cl(neg(a),v)
            cl(-x,neg(b),v)
            cl(-v,a,x)
            cl(-v,a,b)
            cur[j]=v
        prev=cur
    return prev.get(k,False)
# U(v,w,a,u), T(u,w,b,v), R(u,v,w), F(u,b,a), G(v,a,b)
def U(v,w,a,u):return var(('U',v,w,a,u))
def T(u,w,b,v):return var(('T',u,w,b,v))
def R(u,v,w):return var(('R',u,v,w))
def F(u,b,a):return var(('F',u,b,a))
def G(v,a,b):return var(('G',v,a,b))
for v,w,a in itertools.product(Q,repeat=3):
    if v!=w:ex1([U(v,w,a,u) for u in Q if u not in (v,w,a)])
for u,w,b in itertools.product(Q,repeat=3):
    if u!=w:ex1([T(u,w,b,v) for v in Q if v not in (u,w,b)])
for u,v in itertools.permutations(Q,2):ex1([R(u,v,w) for w in Q if w not in (u,v)])
for u,b in itertools.product(Q,repeat=2):ex1([F(u,b,a) for a in Q if a not in (u,b)])
for v,a in itertools.product(Q,repeat=2):ex1([G(v,a,b) for b in Q if b not in (v,a)])
for u,v,w,a,b in itertools.product(Q,repeat=5):
    if len({u,v,w})==3 and u!=a and a!=b and b!=v:
        add(U(v,w,a,u),T(u,w,b,v),R(u,v,w),F(u,b,a),G(v,a,b))
print('base',len(V),len(C),flush=True)
# dominant target variables, exactly equivalent to >=4 of 5 votes
DF={};DG={};DD=[]
for fn,name,ds in [(F,'F',DF),(G,'G',DG)]:
    for u in Q:
        row=[]
        for v in Q:
            if v==u:continue
            d=var(('dom',name,u,v));ds[u,v]=d;row.append(d)
            xs=[fn(u,b,v) for b in Q if b!=v]
            for x,y in itertools.combinations(xs,2):add(-d,x,y)
            for ys in itertools.combinations(xs,4):add(d,*(-x for x in ys))
        d=var(('hasDom',name,u));DD.append(d);add(-d,*row)
        for x in row:add(-x,d)
        for x,y in itertools.combinations(row,2):add(-x,-y)
for xs in itertools.combinations(DD,3):add(*xs)
# symmetry breaking: there exists dominant F row, color perm normalizes row, target and F(0,1)
add(DF[0,1]);add(F(0,1,2))
Zs=defaultdict(list)
for u,v,w in itertools.permutations(Q,3):
    Rv=R(u,v,w)
    S=[U(v,w,a,u) for a in Q if a!=u]
    B=[T(u,w,b,v) for b in Q if b!=v]
    for x in S+B:add(-Rv,-x)
    ge4=at_least_ind(S+B,4,('cover4',u,v,w));ge5=at_least_ind(S+B,5,('cover5',u,v,w))
    add(Rv,ge4);add(-ge5)
    s=U(v,w,v,u);t=T(u,w,u,v)
    z=var(('zero',u,v,w));Zs[w].append(z)
    add(-z,-Rv);add(-z,-s);add(-z,-t);add(z,Rv,s,t)
    # zero-special => all four of one side, with corresponding dominant target
    fs=var(('zeroF',u,v,w));gs=var(('zeroG',u,v,w))
    add(-z,fs,gs);add(-fs,z);add(-gs,z);add(-fs,-gs)
    add(-fs,DF[u,v]);add(-gs,DG[v,u])
    for a in Q:
        if a not in (u,v):add(-fs,U(v,w,a,u))
    for b in Q:
        if b not in (v,u):add(-gs,T(u,w,b,v))
for w,zs in Zs.items():add(at_least_ind(zs,5,('perRoofZero',w)))
path=pathlib.Path(sys.argv[1] if len(sys.argv)>1 else 'house-structural.cnf')
with path.open('w') as f:
    f.write(f'p cnf {len(V)} {len(C)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in C)
print('structural',len(V),len(C),flush=True)
