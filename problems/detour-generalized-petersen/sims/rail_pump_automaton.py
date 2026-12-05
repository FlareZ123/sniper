#!/usr/bin/env python3
"""Finite-state proof: every nonconstant binary input cycle of length >=3
has a 2-column through strip (free output mask), hence a 4-column identity strip.
The state pairs four cut ports, or joins a port to a left/right terminal.
"""
from collections import deque
from functools import lru_cache

# state encoding length 4: wrap A,B; current A,B. -1 absent;
# 0..3 paired port; 4=attached left terminal; 5=attached right terminal.
# completed left-right paths have already been checked and discarded.
def components(edges, surviving):
    """Return canonical surviving-port matching, rejecting every component
    without exactly two endpoints, or with two same-colored terminals.
    `surviving` maps graph nodes to new port index or terminal color 4/5.
    """
    adj={}
    for u,v in edges:
        adj.setdefault(u,[]).append(v);adj.setdefault(v,[]).append(u)
    if any(len(ns)!=(1 if v in surviving else 2) for v,ns in adj.items()):return None
    if not set(surviving)<=set(adj):return None
    out=[-1]*4;seen=set()
    for v in adj:
        if v in seen:continue
        todo=[v];seen.add(v);ends=[]
        while todo:
            u=todo.pop()
            if u in surviving:ends.append(surviving[u])
            for w in adj[u]:
                if w not in seen:seen.add(w);todo.append(w)
        if len(ends)!=2:return None
        a,b=ends
        if a<4:out[a]=b
        if b<4:out[b]=a
        if a>=4 and b>=4 and a==b:return None
    return tuple(out)


def expand(state):
    edges=[];surv={}
    for i,j in enumerate(state):
        if j==-1:continue
        if i<2:surv[i]=i
        if 0<=j<4 and i<j:edges.append((i,j))
        if j>=4:edges.append((i,4+i));surv[4+i]=j
    return edges,surv

@lru_cache(None)
def trans(state,bit):
    result=[]
    u=int(state[2]!=-1);v=int(state[3]!=-1)
    for h in (0,1):
        a=2-bit-h
        if a not in (0,1):continue
        for right in (0,1):
            b=2-right-h
            if b not in (0,1):continue
            z=2-u-a;w=2-v-b
            if z not in (0,1) or w not in (0,1):continue
            edges,surv=expand(state)
            # row outer A,B = 8,9; inner A,B =10,11
            # current ports 2,3 disappear; outgoing 12,13 become ports 2,3.
            if bit:edges.append((14,8));surv[14]=4
            if right:edges.append((15,9));surv[15]=5
            if h:edges.append((8,9))
            if a:edges.append((8,10))
            if b:edges.append((9,11))
            if u:edges.append((2,10))
            if v:edges.append((3,11))
            if z:edges.append((10,12));surv[12]=2
            if w:edges.append((11,13));surv[13]=3
            # all row vertices must occur (degree constraints give degree two)
            assert all(any(i in e for e in edges) for i in range(8,12))
            nex=components(edges,surv)
            if nex is not None:result.append((nex,(h,right,a,b,z,w)))
    return tuple(result)

@lru_cache(None)
def accept(state):
    if any((state[i]==-1)!=(state[i+2]==-1) for i in range(2)):return False
    edges,surv=expand(state)
    for i in range(2):
        surv.pop(i,None)
        if state[i]!=-1:edges.append((i,i+2))
    return components(edges,surv)==(-1,)*4

INITIAL=frozenset((2 if m&1 else -1,3 if m&2 else -1,0 if m&1 else -1,1 if m&2 else -1) for m in range(4))

def check():
    # Language inclusion by complete determinization reachable from INITIAL.
    # Track length truncated at 3 and seen alphabet. A rejected nonconstant
    # word would reach a subset with no accepting NFA state.
    init=(INITIAL,0,0);prev={init:None};todo=deque([init]);allstates=set(INITIAL);maxsize=0;good=0
    while todo:
        node=todo.popleft();S,n,seen=node;maxsize=max(maxsize,len(S));allstates|=S
        if n==3 and seen==3:
            good+=1
            if not any(map(accept,S)):
                word=[];cur=node
                while prev[cur] is not None:cur,bit=prev[cur];word.append(str(bit))
                raise ValueError('rejected '+''.join(reversed(word)))
        for bit in (0,1):
            T=frozenset(t for s in S for t,_ in trans(s,bit));nex=(T,min(3,n+1),seen|1<<bit)
            if nex not in prev:prev[nex]=(node,bit);todo.append(nex)
    print('AUTOMATON_PASS','states',len(allstates),'product_subsets',len(prev),'nonconstant_long',good,'max_subset',maxsize)
    return len(allstates),len(prev),good,maxsize

def construct(bits):
    # Recover one accepted transition sequence, giving omitted-inner edges
    # for the two columns. Reflect it to a 4-column identity strip.
    layers=[{s:None for s in INITIAL}]
    for bit in bits:
        nxt={}
        for s in sorted(layers[-1]):
            for t,flags in trans(s,bit):nxt[t]=(s,flags)
        layers.append(nxt)
    state=next((s for s in sorted(layers[-1]) if accept(s)),None)
    if state is None:return None
    es=[0,0]
    for i in range(len(bits)-1,-1,-1):
        state,flags=layers[i+1][state]
        if not flags[4]:es[0]|=1<<i
        if not flags[5]:es[1]|=1<<i
    return (*es,*reversed(es))

if __name__=='__main__':
    check()
