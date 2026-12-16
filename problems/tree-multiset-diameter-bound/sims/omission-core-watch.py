#!/usr/bin/env python3
"""Exact branch-core peeling with one live watcher per omission constraint.
All branch shapes of order <= N are enumerated by distinct child recursion.
No bound on the number of root branches is required.
"""
from collections import defaultdict,deque,Counter
import sys,time
N=int(sys.argv[1]) if len(sys.argv)>1 else 18
BITS=6; OFF=N+2; UNIT=1 << (BITS*(OFF+1)); DEP=6
assert N<64
shapes=[];sizes=[];full=[];lookup=defaultdict(list)

def gen_children(target,start=0):
    if target==0:yield ();return
    for i in range(start,len(shapes)):
        n=sizes[i]
        if n>target:break
        for rest in gen_children(target-n,i+1):yield (i,)+rest

def data(t):
    parent=[];dep=[];children=[];paths=[]
    def visit(t,p,d):
        i=len(parent);parent.append(p);dep.append(d);children.append([]);paths.append((paths[p] if p>=0 else ())+ (i,))
        for s in t:children[i].append(visit(shapes[s],i,d+1))
        return i
    visit(t,-1,1);n=len(parent);P=[0]*n
    for i in range(n-1,-1,-1):P[i]=(1 << (BITS*(OFF+dep[i])))+sum(P[j] for j in children[i])
    T=[0]*n;f=set()
    for i in range(n):
        T[i]=(T[parent[i]] if parent[i]>=0 else 0)+(P[i]>>(2*BITS*(dep[i]-1)))
        k=(T[i]<<DEP)|dep[i]
        if k in f:return None
        f.add(k)
    return f,dep,paths,T

def variant(dep,paths,T,s):
    h=dep[s];shifts=[0]
    for j in range(h):shifts.append(shifts[-1]+(1<<(BITS*(OFF+h-2*j))))
    m=set()
    for x in range(len(dep)):
        l=0
        for u,v in zip(paths[s],paths[x]):
            if u!=v:break
            l+=1
        k=((T[x]-shifts[l])<<DEP)|dep[x]
        if k in m:return None
        m.add(k)
    return m

start=time.monotonic()
for n in range(1,N+1):
    good=candidates=0
    for t in gen_children(n-1):
        candidates+=1;res=data(t)
        if res is None:continue
        f=res[0];i=len(shapes);shapes.append(t);sizes.append(n);full.append(f);good+=1
        if n>=3:
            for k in f:lookup[k].append(i)
    print('n',n,'candidates',candidates,'valid',good,'total',len(shapes),'keys',len(lookup),'sec',round(time.monotonic()-start,2),flush=True)

active=bytearray(n>=3 for n in sizes);remaining=sum(active)
watch=defaultdict(list);queue=deque();created=0;rescans=0;tested=0

def kill(i):
    global remaining
    if active[i]:
        active[i]=0;remaining-=1;queue.append(i)

def find(i,m):
    global tested
    seen={i}
    # Iteration order only affects runtime, never the fixed point.
    for k in m:
        for j in lookup.get(k,()):
            if not active[j] or j in seen:continue
            seen.add(j);tested+=1
            if full[i].isdisjoint(full[j]):return j
    return -1

def register(i,s,m):
    global created
    j=find(i,m);created+=1
    if j<0:kill(i);return False
    watch[j].append((i,s));return True

def get_variant(i,s):
    if s==0:return {k-(UNIT<<DEP) for k in full[i]}
    _,dep,paths,T=data(shapes[i]);return variant(dep,paths,T,s)

def propagate():
    global rescans
    while queue:
        j=queue.popleft()
        for i,s in watch.pop(j,()):
            if not active[i]:continue
            rescans+=1;m=get_variant(i,s);assert m is not None
            k=find(i,m)
            if k<0:kill(i)
            else:watch[k].append((i,s))

for i in range(len(shapes)):
    if not active[i]:continue
    register(i,0,get_variant(i,0));propagate()
print('root-neighbor out-core size',remaining,'by order',dict(sorted(Counter(sizes[i] for i,a in enumerate(active) if a).items())),'sec',round(time.monotonic()-start,2),flush=True)
rootcore=remaining
# Pruned branches may stay in lookup; active flags exclude them exactly.
for i in range(len(shapes)):
    if not active[i]:continue
    _,dep,paths,T=data(shapes[i]);n=len(dep)
    for s in range(1,n):
        m=variant(dep,paths,T,s)
        if m is None:continue
        if not register(i,s,m):break
    propagate()
    if i%10000==0:print('processing',i,'remaining',remaining,'sec',round(time.monotonic()-start,2),flush=True)
print('full omission core size',remaining,'by order',dict(sorted(Counter(sizes[i] for i,a in enumerate(active) if a).items())),'registered',created,'rescans',rescans,'compatibility tests',tested,'sec',round(time.monotonic()-start,2),flush=True)
if not remaining:print('EMPTY CORE: no all-essential rooted obstruction with root branch orders <=',N,flush=True)
else:
    print('RESIDUAL',[(i,sizes[i],shapes[i]) for i,a in enumerate(active) if a][:20],flush=True)
