#!/usr/bin/env python3
"""Exact first-step AM + NoBad CNF with specified strong projection."""
import argparse,itertools
p=argparse.ArgumentParser();p.add_argument('d',type=int);p.add_argument('s',type=int);p.add_argument('k',type=int);p.add_argument('out');p.add_argument('--pair',action='store_true');p.add_argument('--nested',action='store_true');p.add_argument('--contexts',nargs='+',type=int);args=p.parse_args()
d,s,k=args.d,args.s,args.k
n=1<<d; bits=[1<<i for i in range(d)]; sm=(1<<s)-1
# retained projection exactly all singletons and no zero, not necessarily every other projection.
# when s=3 first-step and boundary already force all seven projected corners.
fixed={x:False for x in range(n) if x.bit_count()<k or not (x&sm)}
allowed=[x for x in range(n) if x not in fixed]; aset=set(allowed)
V=lambda x:x+1
var=n; H={}
clauses=[]
def add(*ls):
    seen=set()
    for l in ls:
        if -l in seen:return
        if 1<=abs(l)<=n and abs(l)-1 in fixed:
            if (l>0)==fixed[abs(l)-1]:return
            continue
        seen.add(l)
    clauses.append(sorted(seen,key=lambda x:(abs(x),x)))
for x in fixed:clauses.append([-V(x)])
for i in range(s):add(*(V(x) for x in allowed if x&sm==1<<i))
if args.pair:
    for i,j in itertools.combinations(bits,2):add(*(V(x) for x in allowed if not x&(i|j)))
for i in bits:
    for x in allowed:
        if not x&i and x|i in aset:
            var+=1;H[i,x]=var
            add(-var,V(x));add(-var,V(x|i));add(var,-V(x),-V(x|i))
for x in allowed:
    for y in allowed:
        if x==y:continue
        diff=x^y
        add(-V(x),-V(y),*(V(x^b) for b in bits if b&diff and x^b in aset))
for i in bits:
    hx=[x for x in allowed if (i,x) in H]
    for x in hx:
        for y in hx:
            if x==y:continue
            add(-H[i,x],-H[i,y],*(H[i,x^b] for b in bits if b&(x^y) and (i,x^b) in H))
for free in itertools.combinations(bits,3):
    f=sum(free)
    sub=[x for x in range(n) if x&f==x]
    for context in range(n):
        if context&f:continue
        for m in [0,*free]:
            x=context|m
            add(V(x),*(-V(context|t) for t in sub if t!=m))
if args.nested:
    assert (d,s,k,args.pair,args.contexts)==(6,3,1,False,None)
    clauses.extend([[42],[19],[37]])
if args.contexts is not None:
    assert len(args.contexts)==s and all(0<=x<1<<(d-s) for x in args.contexts)
    clauses.extend([[(1<<i)+(x<<s)+1] for i,x in enumerate(args.contexts)])
with open(args.out,'w') as f:
    f.write(f'p cnf {var} {len(clauses)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in clauses)
print(f'd={d} s={s} k={k}: {var} variables {len(clauses)} clauses')
