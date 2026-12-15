#!/usr/bin/env python3
"""Literal unit-graph verification of the subcubic Metric Dimension reduction.
Every resolution check uses actual selected vertices. Finite diagnostics only.
"""
from array import array
from collections import deque
from itertools import product, combinations
import argparse

class Graph:
    def __init__(self):self.adj=[];self.h=[];self.names=[]
    def node(self,h,name=''):
        v=len(self.adj);self.adj.append([]);self.h.append(h);self.names.append(name);return v
    def edge(self,u,v):
        assert u!=v and v not in self.adj[u] and abs(self.h[u]-self.h[v])==1
        self.adj[u].append(v);self.adj[v].append(u)
    def radial(self,u,target,tag):
        d=1 if target>=self.h[u] else -1;out={self.h[u]:u}
        for h in range(self.h[u]+d,target+d,d):
            v=self.node(h,(tag,h));self.edge(u,v);u=v;out[h]=v
        return out
    def fanout(self,root,labels,target,tag):
        direction=1 if target>=self.h[root] else -1;result={}
        def go(v,ls):
            if len(ls)==1:result[ls[0]]=self.radial(v,target,tag)[target];return
            assert abs(target-self.h[v])>0
            mid=len(ls)//2
            for child_labels in (ls[:mid],ls[mid:]):
                x=self.node(self.h[v]+direction,tag);self.edge(v,x);go(x,child_labels)
        go(root,list(labels));return result
    def bfs(self,s):
        d=array('i',[-1])*len(self.adj);d[s]=0;q=deque([s]);adj=self.adj
        while q:
            u=q.popleft();x=d[u]+1
            for v in adj[u]:
                if d[v]<0:d[v]=x;q.append(v)
        assert -1 not in d
        return d

def make(codes,edges,pattern=None):
    k=len(codes);flat=sum((tuple(x) for x in codes),());W=max(flat)+1
    assert list(flat)==sorted(set(flat)) and min(flat)>0
    assert len({b-a for a,b in combinations(flat,2)})==len(flat)*(len(flat)-1)//2
    if pattern is None:pattern=list(combinations(range(1,k+1),2))
    specs=[('sign',i,0,()) for i in range(1,k+1)]
    specs += [('pair',i,0,tuple(W-w for w in range(1,W) if w not in codes[i-1])) for i in range(1,k+1)]
    for i,j in pattern:
        bad=tuple(v-u for u in codes[i-1] for v in codes[j-1] if (u,v) not in edges)
        specs.append(('pair',i,j,bad))
    real=[];byterm={(i,x):[] for i in range(k+1) for x in 'AB'}
    for g,(typ,i,j,bad) in enumerate(specs):
        for col in ((i,) if typ=='sign' else (i,j)):
            for side in 'AB':
                rid=(g,col,side);real.append(rid);byterm[(col,side)].append(rid)
    G=Graph();O=G.node(0,'O');r=len(real)
    labels=[('g',g) for g in range(len(specs))]+[('b',rid) for rid in real]
    R=(len(labels)-1).bit_length();a=R+1;T=a+1;U=T+W+1;Hs=a+W+1
    K=a+2*W+4;H0=K+R+1;Lmax=2*(W+1);B=U
    M=H0+B+Lmax+2;A=M-K
    D=max(1,max((len(rs)-1).bit_length() for rs in byterm.values()));Mstar=M+D+2
    leaves=G.fanout(O,labels,R,'root fanout')
    marks=[O]+list(leaves.values());ports={};baseports={};hair_roots={};g_arcs={}
    for g,(typ,i,j,bad) in enumerate(specs):
        split=G.radial(leaves[('g',g)],a,('split',g))[a]
        if typ=='sign':
            p=G.radial(split,M,('signA',i));q=G.radial(split,M,('signB',i))
            ports[(g,i,'A')]=p[M];ports[(g,i,'B')]=q[M];hair_roots[q[Hs]]=W;g_arcs[g]=(p,q)
        else:
            P=G.radial(split,T,('P',g));Q=G.radial(split,U,('Q',g))
            pa=G.radial(P[T],M,('PAi',g));pb=G.radial(P[T],M,('PAj',g));qa=G.radial(Q[U],M,('QBi',g));qb=G.radial(Q[U],M,('QBj',g))
            ports[(g,i,'A')]=pa[M];ports[(g,j,'A')]=pb[M];ports[(g,i,'B')]=qa[M];ports[(g,j,'B')]=qb[M]
            for d in bad:
                assert 1<=d<W and pa[T+d] not in hair_roots;hair_roots[pa[T+d]]=W
            g_arcs[g]=(P,Q,pa,pb,qa,qb)
    for rid in real:
        p=G.radial(leaves[('b',rid)],M,('base',rid));baseports[rid]=p[M];marks.append(p[A])
    terms={}
    for terminal,rs in byterm.items():
        root=G.node(M+D+1,('merge',terminal));parents=G.fanout(root,rs,M+1,('merge fanout',terminal))
        for rid in rs:G.edge(parents[rid],ports[rid]);G.edge(parents[rid],baseports[rid])
        t=G.node(Mstar,('terminal',terminal));G.edge(root,t);terms[terminal]=t
    selectors={}
    for i in range(k+1):
        L=2*(W+(i==0));copies=[]
        for c in range(2):
            path=[terms[(i,'A')]]
            for z in range(1,L):
                v=G.node(Mstar+min(z,L-z),('selector',i,c,z));G.edge(path[-1],v);path.append(v)
            G.edge(path[-1],terms[(i,'B')]);path.append(terms[(i,'B')]);copies.append(path)
        selectors[i]=copies
    marks.append(selectors[0][0][1]);assert len(marks)==len(set(marks))
    core_n=len(G.adj);forced=[];hairverts={}
    for v in marks:
        h=G.h[v];f=G.node(h+1,('fork',v));x=G.node(h+2,('forkleaf1',v));y=G.node(h+2,('forkleaf2',v));G.edge(v,f);G.edge(f,x);G.edge(f,y);forced.append(x)
    for v,l in hair_roots.items():
        p=G.radial(v,G.h[v]+l,('hair',v));hairverts[v]=[p[G.h[v]+d] for d in range(l+1)]
    n=len(G.adj);e=sum(map(len,G.adj))//2
    assert max(map(len,G.adj))<=3 and e-n+1==2*r and 2*r==12*k+8*len(pattern)
    assert list(G.bfs(O))==G.h
    for rid in real:assert G.adj[ports[rid]][-1]==G.adj[baseports[rid]][-1]
    return dict(G=G,W=W,k=k,codes=codes,edges=edges,pattern=pattern,selectors=selectors,forced=forced,core_n=core_n,hair_roots=hair_roots,hairverts=hairverts,specs=specs,g_arcs=g_arcs,a=a,T=T,U=U,Hs=Hs,K=K,H0=H0,M=M,A=A,R=R,Mstar=Mstar,budget=len(forced)+k,c=2*r)

def check(inst,zs,copies,pre=None):
    G=inst['G'];k=inst['k'];W=inst['W'];codes=inst['codes'];edges=inst['edges'];n=len(G.adj);m=inst['core_n'];heights=G.h
    if pre is None:pre=[G.bfs(v) for v in inst['forced']]
    extra=[G.bfs(inst['selectors'][i][copies[i-1]][zs[i-1]]) for i in range(1,k+1)]
    ds=pre+extra;ws=[W-z for z in zs];w=[W]+ws
    expected=all(x in codes[i] for i,x in enumerate(ws)) and all((ws[i-1],ws[j-1]) in edges for i,j in inst['pattern'])
    for g,(typ,i,j,bad) in enumerate(inst['specs']):
        if typ=='sign' and w[i]<=0:
            p,q=inst['g_arcs'][g]
            if w[i]==0:x,y=p[inst['a']+1],q[inst['a']+1]
            else:x,y=inst['hairverts'][q[inst['Hs']]][-w[i]],p[inst['Hs']-w[i]]
            assert all(d[x]==d[y] for d in ds),('sign witness',w,g,G.names[x],G.names[y]);assert not expected
        if typ=='pair' and w[i]>0 and w[j]>0 and w[j]-w[i] in bad:
            P,Q,pa,pb,qa,qb=inst['g_arcs'][g]
            x=inst['hairverts'][pa[inst['T']+w[j]-w[i]]][w[i]];y=Q[inst['T']+w[j]]
            assert all(d[x]==d[y] for d in ds),('pair witness',w,g,G.names[x],G.names[y]);assert not expected
    # Literal core interval criterion; the fork depth is a common vector offset.
    groups={};interval_ok=True
    for v in range(m):
        key=tuple(d[v]-heights[v] for d in ds);groups.setdefault(key,[]).append((heights[v],heights[v]+inst['hair_roots'].get(v,0),v))
    for q in groups.values():
        q.sort();hi=-1
        for lo,end,v in q:
            if lo<=hi:interval_ok=False;break
            hi=max(hi,end)
        if not interval_ok:break
    assert interval_ok==expected,('interval failure',ws,copies,interval_ok,expected)
    seen={};resolved=True
    for v in range(n):
        key=tuple(d[v] for d in ds)
        if key in seen:resolved=False;pair=(seen[key],v);break
        seen[key]=v
    assert resolved==expected,('literal full failure',ws,copies,resolved,expected,tuple(G.names[v] for v in pair) if not resolved else '')
    return expected

def prodcodes(sizes):
    N=sum(sizes);C=2*N*N+1;seq=[C*t+t*t for t in range(1,N+1)];out=[];j=0
    for s in sizes:out.append(tuple(seq[j:j+s]));j+=s
    return tuple(out)

def cases(full=False):
    checks=yes=vertices=0
    def run(codes,edges,choices=None,pattern=None):
        nonlocal checks,yes,vertices
        inst=make(codes,edges,pattern);G=inst['G'];W=inst['W'];k=inst['k'];pre=[G.bfs(v) for v in inst['forced']]
        if choices is None:choices=product(product(range(1,2*W),repeat=k),product(range(2),repeat=k))
        local=0
        for zs,cs in choices:
            yes+=check(inst,zs,cs,pre);checks+=1;local+=1;vertices+=len(G.adj)
        print('instance',codes,'allowed',len(edges),'pattern',inst['pattern'],'n',len(G.adj),'c',inst['c'],'budget',inst['budget'],'choices',local,flush=True)
    for edges in (set(),{(1,2)}):run(((1,),(2,)),edges)
    for mask in range(4):
        es=[(1,4),(2,4)];edges={p for i,p in enumerate(es) if mask>>i&1};run(((1,2),(4,)),edges)
    c=((1,),(2,),(4,));es=list(combinations((1,2,4),2));W=5
    for mask in range(8):
        edges={p for i,p in enumerate(es) if mask>>i&1};valid=tuple(W-x[0] for x in c);bad=(W,valid[1],valid[2]);neg=(W+1,valid[1],valid[2]);wrong=(1,valid[1],valid[2])
        run(c,edges,[(zs,cs) for zs in (valid,bad,neg,wrong) for cs in ((0,0,0),(1,0,1))])
    run(c,{(1,2),(2,4)},[(tuple(W-x[0] for x in c),(0,1,0))],[(1,2),(2,3)])
    for sizes in ((1,1),(2,1)) + (((1,1,1),(2,2)) if full else ()):
        c=prodcodes(sizes);k=len(c);W=max(sum(c,()))+1;allpairs={(u,v) for i,j in combinations(range(k),2) for u in c[i] for v in c[j]}
        valid=tuple(W-x[0] for x in c);other=tuple(W-x[-1] for x in c);bad=(W,)+valid[1:];neg=(W+1,)+valid[1:];wrong=(1,)+valid[1:]
        choices=[(z,tuple(i%2 for i in range(k))) for z in (valid,other,bad,neg,wrong)]
        run(c,allpairs,choices);run(c,allpairs-{(c[0][0],c[1][0])},choices)
    print('PASS literal subcubic graph choices',checks,'yes',yes,'aggregate graph vertices',vertices,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--full',action='store_true');args=ap.parse_args();cases(args.full)
