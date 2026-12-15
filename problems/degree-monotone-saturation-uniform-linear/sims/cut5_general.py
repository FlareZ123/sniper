#!/usr/bin/env python3
"""Boundary-signature model for cubic matching cuts, allowing port adjacencies.
The argument contracts only actual nonempty interior paths, with no bound on
shore order. See five-cut-signatures-agent141.md. Python stdlib; external CaDiCaL.
"""
from functools import lru_cache
from itertools import permutations, product, combinations
from pathlib import Path
import sys
import os
import subprocess
import time
import cut_signature141 as c
M=c.M; P=c.PORTS; FULL=c.FULL; E=list(combinations(P,2)); I={e:i for i,e in enumerate(E)}

def edges(mask): return tuple(e for i,e in enumerate(E) if mask>>i&1)
def edgebit(a,b): return 1 << I[tuple(sorted((a,b)))] if a!=b else 0
def has(mask,a,b):return bool(mask&edgebit(a,b))

@lru_cache(None)
def graphsig(words,adj):
    if not adj:return c.forestsig(words)
    v=[]; ed=[]
    for w in words:
        q=len(v);v.extend(w)
        ed.extend((q+i,q+i+1) for i in range(len(w)-1))
    loc={x:i for i,x in enumerate(v) if x<M}
    for a,b in edges(adj):
        x=tuple(sorted((loc[a],loc[b])))
        if x not in ed:ed.append(x)
    dg=[0]*len(v)
    for a,b in ed:dg[a]+=1;dg[b]+=1
    if max(dg)>2:return -1
    # Every component of the path/port-edge union is a path or a cycle.
    A=[[] for _ in v]
    for a,b in ed:A[a].append(b);A[b].append(a)
    seen=set();choices=[]
    for s in range(len(v)):
        if s in seen:continue
        stack=[s];comp={s}
        while stack:
            x=stack.pop()
            for y in A[x]:
                if y not in comp:comp.add(y);stack.append(y)
        seen|=comp
        tips=[x for x in comp if len(A[x])<2]
        if tips:
            w=[];x=min(tips);prev=-1
            while True:
                w.append(v[x]); nxt=[y for y in A[x] if y!=prev]
                if not nxt:break
                assert len(nxt)==1
                prev,x=x,nxt[0]
            assert len(w)==len(comp)
            choices.append(c.wordsigs(tuple(w)))
        else:
            w=[];x=min(comp);prev=-1;start=x
            while True:
                w.append(v[x]);y=next(y for y in A[x] if y!=prev)
                if y==start:break
                prev,x=x,y
            assert len(w)==len(comp)
            sig=set()
            for i in range(len(w)):sig.update(c.wordsigs(tuple(w[i:]+w[:i])))
            choices.append(tuple(sig))
    out=0
    for t in product(*choices):
        m=0;q=[]
        for u,p in t:
            assert not m&u;m|=u;q+=p
        if m.bit_count()-2*len(q)>2:continue
        out|=1<<c.SI[(m,tuple(sorted(q)))]
    return out

@lru_cache(None)
def sidewords(side,root,omit,X,adj):
    rs,ri=divmod(root,M);os,oi=divmod(omit,M)
    ends=[]
    for j in range(len(X)+1):
        s=rs^(j&1)
        if s==side:ends.append((ri if j==0 else X[j-1], X[j] if j<len(X) else -1))
    U=[i for i in P if i not in X and not(side==os and i==oi) and not(side==rs and i==ri)]
    out=set()
    for p in permutations(U):
        for lengths in c.comps(len(U),len(ends)):
            choices=[];z=0
            for (a,b),l in zip(ends,lengths):
                mid=p[z:z+l];z+=l
                if a==b:
                    if mid:break
                    choices.append(((a,),));continue
                row=(a,)+mid+(() if b<0 else (b,))
                gaps=[((),(M,)) if has(adj,i,j) else ((M,),) for i,j in zip(row,row[1:])]
                W=[]
                for g in product(*gaps):
                    w=(row[0],)
                    for block,i in zip(g,row[1:]):w+=block+(i,)
                    if b<0:
                        if not ((side!=os and w[-1]==oi) or (side==os and has(adj,w[-1],oi))):W.append(w)
                        W.append(w+(M,))
                    else:W.append(w)
                choices.append(W)
            else:
                for words in product(*choices):
                    if not any(M in w for w in words):continue
                    if side==os:words=words+((oi,),)
                    assert sorted(x for w in words for x in w if x<M)==list(P)
                    w=c.canonical(words)
                    if graphsig(w,adj)>=0:out.add(w)
    return tuple(sorted(out))

@lru_cache(None)
def patterns(root,omit,adj):
    rs,ri=divmod(root,M);os,oi=divmod(omit,M)
    result={}
    for k in range(1,M):
        for X in permutations([i for i in P if i!=oi],k):
            if ri in X and X[0]!=ri:continue
            for A,B in product(sidewords(0,root,omit,X,adj[0]),sidewords(1,root,omit,X,adj[1])):
                a,b=graphsig(A,adj[0]),graphsig(B,adj[1]);assert a>=0 and b>=0
                if not(c.cm(a)&b):result.setdefault((a,b),(root,omit,A,B,X))
    keys=sorted(result,key=lambda p:(p[0].bit_count()+p[1].bit_count(),p))
    keep=[]
    for a,b in keys:
        if any(x&a==x and y&b==y for x,y in keep):continue
        keep.append((a,b))
    return {p:result[p] for p in keep}

def boundary_adj(adj):
    A=[set() for _ in range(2*M)]
    for a,b in edges(adj[0])+tuple((i+M,j+M) for i,j in edges(adj[1]))+tuple((i,i+M) for i in P):
        A[a].add(b);A[b].add(a)
    return A

def demands(adj,reciprocity=True):
    A=boundary_adj(adj)
    for a,b in combinations(range(2*M),2):
        if b in A[a]:continue
        if reciprocity and A[a]&A[b]:
            yield (a,b,1)
            yield (b,a,1)
        else:yield (a,b,0)

@lru_cache(None)
def demand(a,b,one,adj):
    if one:return patterns(a,b,adj)
    return {**patterns(a,b,adj),**patterns(b,a,adj)}

def make_cnf(adj,reciprocity=True,forceA=(),forceB=()):
    clauses=[]
    for i,comp in enumerate(c.COMPAT):
        while comp:
            low=comp&-comp;comp-=low;j=low.bit_length()-1
            clauses.append((-(i+1),-(len(c.SIGS)+j+1)))
    clauses.extend((i+1,) for i in forceA)
    clauses.extend((len(c.SIGS)+i+1,) for i in forceB)
    var=2*len(c.SIGS); nopts=0;dcounts=[]
    for a,b,one in demands(adj,reciprocity):
        row=[]
        for x,y in demand(a,b,one,adj):
            var+=1;row.append(var)
            for k,mask in enumerate((x,y)):
                while mask:
                    low=mask&-mask;mask-=low;j=low.bit_length()-1
                    clauses.append((-var,k*len(c.SIGS)+j+1))
        clauses.append(tuple(row));nopts+=len(row);dcounts.append((a,b,one,len(row)))
    return (var,clauses),dcounts

@lru_cache(None)
def valid(adj):
    A=boundary_adj(adj)
    if max(map(len,A))>3:return False
    def dfs(s,v,seen):
        for u in A[v]:
            if u==s and 3<=len(seen)<=6:return True
            if u not in seen and len(seen)<6 and dfs(s,u,seen|{u}):return True
        return False
    return not any(dfs(i,i,{i}) for i in range(2*M))

def perm(mask,p):
    return sum(edgebit(p[a],p[b]) for a,b in edges(mask))

def classes():
    F=[m for m in range(1<<len(E)) if valid((m,0))]
    perms=list(permutations(P));seen=set();out=[]
    permtab={m:tuple(perm(m,p) for p in perms) for m in F}
    for a,b in product(F,repeat=2):
        if (a,b) in seen:continue
        if not valid((a,b)):continue
        orbit=set(zip(permtab[a],permtab[b]));orbit|={(y,x) for x,y in orbit}
        seen|=orbit
        out.append(min(orbit))
    return tuple(sorted(out,key=lambda a:(sum(x.bit_count() for x in a),a)))

def clear():
    for f in (graphsig,sidewords,patterns,demand,c.forestsig,c.wordsigs,c.cm):f.cache_clear()

if __name__=='__main__':
    C=classes();print('classes',len(C),flush=True)
    if len(sys.argv)<3 or sys.argv[2]=='classes':
        for i,(a,b) in enumerate(C):print(i,a,b,edges(a),edges(b))
    else:
        idx=int(sys.argv[2]);adj=C[idx];print('case',idx,adj,edges(adj[0]),edges(adj[1]),flush=True)
        t=time.monotonic();cnf,rows=make_cnf(adj)
        out=Path(os.environ.get('CUT141_OUT','.'));out.mkdir(parents=True,exist_ok=True)
        path=out/f'general{M}-{idx}.cnf';c.write_cnf(path,cnf)
        print('rows',rows,'time',time.monotonic()-t,flush=True)
        solver=sys.argv[3] if len(sys.argv)>3 else 'cadical'
        q=subprocess.run([solver,'-q',str(path)],stdout=subprocess.PIPE,text=True)
        print('RESULT',idx,adj,q.returncode,q.stdout.splitlines()[0],flush=True)
        if q.returncode not in (10,20):sys.exit(1)
