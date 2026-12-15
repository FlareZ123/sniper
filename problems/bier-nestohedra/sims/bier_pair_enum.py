#!/usr/bin/env python3
"""Exact recursive pair-only and full Bier-cut census up to ground permutations.
Completeness: see pair-only-recursion-agent108.md. Usage: python bier_pair_enum.py N.
Requires networkx, g++ (or prebuilt shared object from adjacent C++ source).
"""
import collections, ctypes, functools, itertools, json, pathlib, subprocess, sys, time
import networkx as nx
HERE=pathlib.Path(__file__).resolve().parent
SO=HERE/'bier_pair_enum.so'
if not SO.exists() or SO.stat().st_mtime < (HERE/'bier_pair_enum.cpp').stat().st_mtime:
    subprocess.run(['g++','-O3','-shared','-fPIC',str(HERE/'bier_pair_enum.cpp'),'-o',str(SO)],check=True)
lib=ctypes.CDLL(str(SO)); lib.cuts.argtypes=[ctypes.c_int,ctypes.c_int,ctypes.POINTER(ctypes.c_uint32),ctypes.c_int,ctypes.POINTER(ctypes.c_uint32),ctypes.c_int];lib.cuts.restype=ctypes.c_int

def pop(x):return x.bit_count()
@functools.lru_cache(None)
def partitions(n,lo=1):
    if n==0:return ((),)
    return tuple((i,)+p for i in range(lo,n+1) for p in partitions(n-i,i))
@functools.lru_cache(None)
def shapes(n,budget):
    if n==1:return ((),)
    res=[]
    for p in partitions(n):
        if len(p)<2 or (len(p)>2 and not budget):continue
        for cs in itertools.product(*(shapes(i,budget-(len(p)>2)) for i in p)):
            if sum(nonbinary(c) for c in cs)+(len(p)>2)>budget:continue
            if any(p[i]==p[i+1] and cs[i]>cs[i+1] for i in range(len(p)-1)):continue
            res.append(cs)
    return tuple(res)
@functools.lru_cache(None)
def nonbinary(t):return (len(t)>2)+sum(map(nonbinary,t))
def build(t):
    if not t:return {1},1
    B=set();m=0
    for c in t:
        C,k=build(c);B.update(x<<m for x in C);m+=k
    B.add((1<<m)-1);return B,m

def pairdata(B,U):
    vs=sorted(B-{U});m=len(vs);adj=[0]*m
    for i,a in enumerate(vs):
        for j in range(i):
            b=vs[j];u=a|b
            if u!=a and u!=b and u in B:
                adj[i]|=1<<j;adj[j]|=1<<i
    return vs,adj

def higher(B,vs,adj):
    # An r>=3 minimal nonface is a pairwise disjoint cover of a block,
    # without any proper subcover of >=2 blocks in B.
    hs=[];m=len(vs)
    def visit(i,u,mask):
        for j in range(i,m):
            a=vs[j]
            if a&u or adj[j]&mask:continue
            new=u|a; nm=mask|(1<<j)
            if new in B and mask:
                if pop(nm)>=3:
                    sub=(nm-1)&nm;minimal=True
                    while sub:
                        if pop(sub)>=2:
                            su=0;tmp=sub
                            while tmp:
                                b=tmp&-tmp;su|=vs[b.bit_length()-1];tmp-=b
                            if su in B:minimal=False;break
                        sub=(sub-1)&nm
                    if minimal:hs.append(nm)
                continue
            visit(j+1,new,nm)
    visit(0,0,0)
    return hs

def cut(n,B,U,full=False):
    vs,adj=pairdata(B,U);m=len(vs);k=m-n
    if k<0:return False
    hs=higher(B,vs,adj) if full else []
    return bool(lib.cuts(m,k,(ctypes.c_uint32*m)(*adj),len(hs),(ctypes.c_uint32*len(hs))(*hs),int(full)))

def graph(B,n,U):
    g=nx.Graph();g.add_nodes_from((i,{'c':'ground'}) for i in range(n))
    for a in B:
        if a==U or pop(a)==1:continue
        j=n+a;g.add_node(j,c='block'+str(pop(a)));g.add_edges_from((i,j) for i in range(n) if a>>i&1)
    return g
class Iso:
    def __init__(self):self.buckets=collections.defaultdict(list);self.count=0
    def add_graph(self,g):
        h=nx.weisfeiler_lehman_graph_hash(g,node_attr='c')
        for old in self.buckets[h]:
            if nx.is_isomorphic(g,old,node_match=lambda a,b:a['c']==b['c']):return False
        self.buckets[h].append(g);self.count+=1;return True
    def add(self,B,n,U):return self.add_graph(graph(B,n,U))

def sphere_graph(B,U):
    vs,adj=pairdata(B,U);m=len(vs)
    hyper=[(1<<i)|(1<<j) for i in range(m) for j in range(i) if adj[i]>>j&1]
    hyper.extend(higher(B,vs,adj))
    g=nx.Graph();g.add_nodes_from((i,{'c':'vertex'}) for i in range(m))
    for h in hyper:
        z=m+h;g.add_node(z,c='nonface'+str(pop(h)));g.add_edges_from((i,z) for i in range(m) if h>>i&1)
    return g

def adds(B,U,arity):
    for a in range(1,U):
        if a in B:continue
        if any(a&b and a|b not in B and a|b!=a for b in B):continue
        subs=[b for b in B if a&b==b]
        maximal=[b for b in subs if not any(b!=c and b&c==b for c in subs)]
        if (len(maximal)==2 if arity==2 else len(maximal)>=3):yield B|{a}

def census(n):
    if not 2<=n<=14:raise ValueError('2<=n<=14 (bitset C++ limit)')
    U=(1<<n)-1;iso=Iso();spheres=Iso();queue=[];flag=[];fullcount=0;bad=[];byk=collections.Counter();t=time.time()
    def add(B,from_flag=False):
        nonlocal fullcount
        if len(B)-1>2*n:return
        if not cut(n,B,U):return
        if not iso.add(B,n,U):return
        queue.append(B)
        if from_flag:flag.append(B)
        byk[len(B)-1-n]+=1
        if cut(n,B,U,True):
            fullcount+=1
            spheres.add_graph(sphere_graph(B,U))
        else:
            bad.append(sorted(B));print('COUNTEREXAMPLE',n,sorted(B),flush=True)
    for t0 in shapes(n,1):
        B,_=build(t0);add(B,not nonbinary(t0))
    print('n',n,'laminar seeds',len(queue),'binary',len(flag),flush=True)
    for B in flag[:]:
        for C in adds(B,U,2):add(C,True)
    for B in flag[:]:
        if len(B)-1!=2*n-1:continue
        for C in adds(B,U,2):add(C)
    print('n',n,'all seeds',len(queue),flush=True)
    for j,B in enumerate(queue):
        if len(B)-1==2*n:continue
        for C in adds(B,U,3):add(C)
        if j%1000==999:print('progress',j+1,'queue',len(queue),'sec',round(time.time()-t,2),flush=True)
    res={'n':n,'pair_only_building_sets':len(queue),'full_building_sets':fullcount,'abstract_sphere_types':spheres.count,'by_k':dict(sorted(byk.items())),'counterexamples':bad,'seconds':round(time.time()-t,2)}
    print(json.dumps(res),flush=True)
    return res
if __name__=='__main__':
    for n in map(int,sys.argv[1:]):census(n)
