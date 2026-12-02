#!/usr/bin/env python3
"""Finite diagnostics of the multi-signal cycle-cut theorem and forest splitting.
No external libraries. Tests the abstract signed-port model, not geometric reductions.
"""
from random import Random
from collections import deque, Counter
from itertools import product
from separated_excess_agent4 import ok3, local, signed, signed_source
R=Random(41340)

class Flow:
    def __init__(self,n):self.adj=[[] for _ in range(n)]; self.arcs=[]
    def add(self,u,v,c):
        i=len(self.arcs); self.arcs.extend([[u,v,c,c],[v,u,0,0]])
        self.adj[u].append(i); self.adj[v].append(i^1); return i
    def value(self,e):return self.arcs[e][3]-self.arcs[e][2]
    def reachable(self,s):
        seen={s}; queue=[s]
        for u in queue:
            for i in self.adj[u]:
                _,v,c,_=self.arcs[i]
                if c and v not in seen:seen.add(v); queue.append(v)
        return seen
    def maxflow(self,s,t):
        total=0
        while True:
            prev={s:None}; queue=[s]
            for u in queue:
                for i in self.adj[u]:
                    _,v,c,_=self.arcs[i]
                    if c and v not in prev:prev[v]=i; queue.append(v)
                if t in prev:break
            if t not in prev:return total
            v=t; path=[]
            while v!=s:
                e=prev[v]; path.append(e); v=self.arcs[e][0]
            a=min(self.arcs[e][2] for e in path);total+=a
            for e in path:self.arcs[e][2]-=a;self.arcs[e^1][2]+=a

def multi_gate(ins_edges, outs, inject, other):
    """Given required outgoing signed values, compute required incoming signs and fixed root+phase.
    other=(edge, exterior bit, required phase), or an internal port known unselected.
    Returns (incoming requirements, root, phase); the one-in-one-out gate is dynamic.
    """
    k=len(ins_edges); values=[x for e,x in outs]
    assert len(outs)==k+inject and k in (1,2)
    if k==1 and not inject:return [values[0]],None,None
    if k==2:
        if len(set(values))==1:
            a=values[0];return [a,1^a],ins_edges[0],a
        a=int(sum(values)*2>len(values)) # majority; tie -> 0
        root=next(e for e,x in outs if x!=a)
        assert sum(x!=a for x in values)==1
        return [1^a,1^a],root,a
    assert inject and len(outs)==2
    e,b,p=other
    if values[0]==values[1]:
        a=values[0]
        return ([1^a],e,a) if b and p!=a else ([a],ins_edges[0],a)
    a=p if b else 0
    return [1^a],next(e for e,x in outs if x!=a),a

def exhaustive_gates():
    count=0
    for k,j in [(1,0),(2,0),(1,1),(2,1)]:
        for vals in product(range(2),repeat=k+j):
            outs=list(enumerate(vals,10)); ins=list(range(k))
            others=list(product(range(2),repeat=2)) if k==1 else [(0,0)]
            for bb,pp in others:
                req,root,x=multi_gate(ins,outs,j,(8,bb,pp))
                for bs in product(range(2),repeat=k):
                    inp=[(e,b,b^r) for e,b,r in zip(ins,bs,req)]
                    if k==1:inp.append((8,bb,pp))
                    rr,xx=(signed(inp,0,10,vals[0]) if k==1 and not j else (root,x))
                    assert all(ok3(b,p,rr==e,xx) for e,b,p in inp)
                    assert all(xx^int(rr==e)==val for e,val in outs)
                    count+=1
    return count

def cycle_paths(vertices, es, edges, direction):
    k=len(vertices); fw=[edges[e][0]==vertices[i] for i,e in enumerate(es)]; out={}
    for i,v in enumerate(vertices):
        if fw[i] and not fw[(i-1)%k]:
            z=i
            if direction:
                while fw[z]:
                    assert vertices[z] not in out;out[vertices[z]]=es[z];z=(z+1)%k
            else:
                while not fw[(z-1)%k]:
                    assert vertices[z] not in out;out[vertices[z]]=es[(z-1)%k];z=(z-1)%k
    return out

def cycle_flow_case():
    k=R.randrange(1,10); sizes=[R.randrange(2,9) for _ in range(k)]; n=sum(sizes)+R.randrange(0,30)
    cycles=[]; z=0
    for size in sizes:cycles.append(list(range(z,z+size)));z+=size
    order=list(range(n));R.shuffle(order);rank={v:i for i,v in enumerate(order)}
    edges=[]; parents=[[] for _ in order]; outgoing=[[] for _ in order]; ces=[]
    def add(u,v):
        e=len(edges);edges.append((u,v,R.randrange(2),R.randrange(2)))
        if u>=0:outgoing[u].append(e)
        if v>=0:parents[v].append(e)
        return e
    for C in cycles:
        es=[]
        for i,u in enumerate(C):
            v=C[(i+1)%len(C)]
            es.append(add(u,v) if rank[u]<rank[v] else add(v,u))
        ces.append(es)
    for v in order:
        while len(parents[v])<2:add(R.choice([-1,-2,-3]+order[:rank[v]]),v)
    B=R.randrange(k)
    for j in range(B):add(R.randrange(n),-10-j)
    s=n+k;t=s+1;F=Flow(t+1); orig={}; sources=[]; injection_arcs={}
    for e,(u,v,hu,hv) in enumerate(edges):
        if u>=0:orig[e]=F.add(u,v if v>=0 else t,1)
    for i,C in enumerate(cycles):
        sources.append(F.add(s,n+i,1))
        for v in C:injection_arcs[i,v]=F.add(n+i,v,k+1)
    val=F.maxflow(s,t);assert val<=B<k
    reach=F.reachable(s);assert t not in reach
    seed=[i for i in range(k) if n+i in reach];assert seed
    Q={v for i in seed for v in cycles[i]};assert Q<=reach
    for v in order:
        if v in reach and any(edges[e][0] in Q for e in parents[v]):Q.add(v)
    boundary=[e for u in Q for e in outgoing[u] if edges[e][1] not in Q]
    assert all(F.value(orig[e])==1 for e in boundary)
    assert all(F.value(orig[e])==0 for v in Q for e in parents[v] if edges[e][0]>=0 and edges[e][0] not in Q)
    signal={e for u in Q for e in outgoing[u] if F.value(orig[e])==1}
    inj={v:i for i in seed for v in cycles[i] if F.value(injection_arcs[i,v])}
    assert len(inj)==sum(F.value(sources[i]) for i in seed)
    assert len(boundary)==len(inj)
    shifts=0
    for v0,i in list(inj.items()):
        v=v0
        while not any(e in signal for e in parents[v]):
            pre=[e for e in ces[i] if edges[e][1]==v]
            if not pre:break
            e=pre[0];u=edges[e][0];assert e not in signal and u in Q and u not in inj
            signal.add(e);del inj[v];inj[u]=i;v=u;shifts+=1
    for v in Q:assert sum(e in signal for e in outgoing[v])==sum(e in signal for e in parents[v])+int(v in inj)
    designated={}; alt={}
    for i in seed:
        C=cycles[i]; es=ces[i]; direction=True
        iv=[v for v,j in inj.items() if j==i];assert len(iv)<=1
        if iv:
            v=iv[0];inc=[e for e in parents[v] if e in signal]
            if not inc:
                se=next(e for e in outgoing[v] if e in signal)
                a=next(e for e in es if edges[e][0]==v and e!=se);alt[v]=a
                direction=edges[a][0]==C[es.index(a)]
            elif len(inc)==1:
                e=next(e for e in parents[v] if e not in signal)
                if e in es:direction=edges[e][0]!=C[es.index(e)]
        designated.update(cycle_paths(C,es,edges,direction))
        if iv and iv[0] in alt:assert designated[iv[0]]==alt[iv[0]]
    fixed_in={e:(R.randrange(2),R.randrange(2)) for v in Q for e in parents[v] if edges[e][0] not in Q}
    fixed_out={e:(R.randrange(2),R.randrange(2)) for e in boundary}
    want={e:edges[e][2]^p^(1^b) for e,(b,p) in fixed_out.items()};plan={};gatecounts=Counter()
    for v in reversed(order):
        if v not in Q:continue
        inc=[e for e in parents[v] if e in signal];outs=[(e,want[e]) for e in outgoing[v] if e in signal]
        if not outs:continue
        j=int(v in inj);assert len(outs)==len(inc)+j
        gatecounts[(len(inc),j)]+=1
        if not inc:assert j and v in alt;plan[v]=(None,None);continue
        other=None
        if len(inc)==1:
            e=next(e for e in parents[v] if e not in signal)
            if edges[e][0] not in Q:
                b,p=fixed_in[e];other=(e,b,p^edges[e][3])
            else:
                # Any other parent of an injecting cycle vertex must be zero.
                if j:assert designated.get(edges[e][0])!=e
                other=(e,0,0)
        req,rr,xx=multi_gate(inc,outs,j,other);plan[v]=(rr,xx)
        for e,r in zip(inc,req):
            assert e not in want;want[e]=r^edges[e][2]^edges[e][3]
    phase={};root={}
    for v in order:
        if v not in Q:continue
        ins=[]
        for e in parents[v]:
            u,w,hu,hv=edges[e];b,x=(int(root[u]==e),phase[u]^hu) if u in Q else fixed_in[e]
            ins.append((e,b,x^hv))
        inc=[e for e in parents[v] if e in signal];outs=[e for e in outgoing[v] if e in signal]
        if not outs:root[v],phase[v]=local(ins,True,designated.get(v))
        elif not inc:root[v],phase[v]=signed_source(ins,outs[0],alt[v],want[outs[0]])
        elif len(inc)==1 and v not in inj:root[v],phase[v]=signed(ins,inc[0],outs[0],want[outs[0]])
        else:
            if len(inc)==1 and v in inj:
                e,b,p=next(z for z in ins if z[0] not in signal)
                if edges[e][0] in Q:assert not b
            root[v],phase[v]=plan[v]
        assert all(ok3(b,p,root[v]==e,phase[v]) for e,b,p in ins)
        assert all(phase[v]^int(root[v]==e)==want[e] for e in outs)
    for e,(b,y) in fixed_out.items():
        u,v,hu,hv=edges[e];assert ok3(root[u]==e,phase[u]^hu,b,y)
    return (len(Q),len(seed),len(boundary),sum(edges[e][1]>=0 for e in boundary),shifts,
            *(gatecounts[p] for p in [(0,1),(1,0),(2,0),(1,1),(2,1)]))

def forest_split_case():
    # A directed tree with arbitrary exits. Remove one branching source on a path
    # between two exit leaves, treating new outgoing arcs into removed vertices as exits.
    n=R.randrange(1,100);adj=[[] for _ in range(n)];tail=[];head=[]
    def add(u,v):
        e=len(tail);tail.append(u);head.append(v)
        adj[u].append((v,e))
        if v>=0:adj[v].append((u,e))
    for v in range(1,n):
        u=R.randrange(v);add(u,v) if R.randrange(2) else add(v,u)
    k=R.randrange(0,30)
    for i in range(k):add(R.randrange(n),-1-i)
    active=set(range(n));removed=[]
    def comps():
        out=[];seen=set()
        for v in active:
            if v in seen:continue
            C={v};queue=[v];seen.add(v)
            for u in queue:
                for w,e in adj[u]:
                    if w in active and w not in seen:seen.add(w);C.add(w);queue.append(w)
            exits=[e for u in C for w,e in adj[u] if w not in active and tail[e]==u]
            out.append((C,exits))
        return out
    while True:
        CC=comps();pot=sum(max(0,len(ex)-1) for C,ex in CC)
        bad=next(((C,ex) for C,ex in CC if len(ex)>=2),None)
        if bad is None:break
        C,ex=bad;a,b=ex[:2];u=tail[a];v=tail[b]
        prev={u:None};queue=[u]
        for w in queue:
            for x,e in adj[w]:
                if x in C and x not in prev:prev[x]=(w,e);queue.append(x)
        path=[b];vv=[v];w=v
        while w!=u:
            p,e=prev[w];path.append(e);vv.append(p);w=p
        path.append(a);path.reverse();vv.reverse()
        cut=next(w for j,w in enumerate(vv) if tail[path[j]]==w and tail[path[j+1]]==w)
        active.remove(cut);removed.append(cut)
        assert sum(max(0,len(ex)-1) for C,ex in comps())<pot
    assert len(removed)<=max(0,k-1)
    return len(removed)

if __name__=='__main__':
    print('PASS exhaustive multi-signal gates:',exhaustive_gates())
    total=[0]*10
    for _ in range(20000):
        for j,x in enumerate(cycle_flow_case()):total[j]+=x
    print('PASS 20000 random cycle-cut flows; units,seeds,boundary,internal-cut,shifts,gate01,gate10,gate20,gate11,gate21=',total)
    print('PASS 20000 forest-split trials; removed=',sum(forest_split_case() for _ in range(20000)))
