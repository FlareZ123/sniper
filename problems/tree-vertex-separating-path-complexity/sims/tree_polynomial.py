"""Reference implementation of the unrestricted polynomial tree algorithm.
The table is indexed by outside contexts, not desired exact inside families.
Dependencies: networkx, local laminar_pairing.py. Not tuned for speed.
"""
from dataclasses import dataclass
from itertools import product
import networkx as nx
from laminar_pairing import profile,obstruction,witness

@dataclass(frozen=True)
class Partial:
    completed: tuple
    opened: tuple
    F: frozenset
    e: int
    @property
    def P(self):return profile(len(self.opened),self.F)+(self.e,)

def canonical(P):
    k,m,f,fd,fu,e=P
    D=(1<<m)-1;U=((1<<k)-1)^D
    F={1<<j for j in range(m)}
    for flag,S in ((f,(1<<k)-1),(fd,D),(fu,U)):
        if flag:
            if not S:return None
            F.add(S)
    F=frozenset(F)
    return F if profile(k,F)+(e,)==P else None

def contexts(n,cover):
    ans=[]
    for k in range(n+1):
        for m in range(k+1):
            for flags in product((0,1),repeat=3):
                for e in range(1+int(not cover)):
                    P=(k,m,*flags,e);F=canonical(P)
                    if F is not None:ans.append((P,F))
    return ans

def tops(top,rec,kind):
    val=lambda r: r[1][1] if kind==0 else r[1][0]-r[1][1]
    if val(rec)==0:return top
    return tuple(sorted(top+(rec,),key=lambda r:(-val(r),r[0]))[:2])

def add(state,idx,P,Emax,Smax):
    S,M,e,maxD,maxF,nF,tm,tu=state
    d,m,f,fd,fu,ee=P
    S+=d;M+=m;e+=ee
    if e>Emax or S>Smax:return None
    maxD=max(maxD,d)
    if f:
        if d>maxF:maxF=d;nF=1
        elif d==maxF:nF=min(2,nF+1)
    return S,M,e,maxD,maxF,nF,tops(tm,(idx,P),0),tops(tu,(idx,P),1)

def exceptional(H,tm,tu):
    P=dict(tm+tu)
    for i,A in P.items():
        d,a,f,fd,fu,e=A;u=d-a
        for j,B in P.items():
            if i==j:continue
            D,b,g,gd,gu,ee=B;v=D-b
            if a<2 or a!=v or not fd or not gu:continue
            x=H-a-b;y=H-u-v
            if x==0 or y==0:return True
            if x==y==1 and b>=2 and b==u and gd and fu:return True
    return False

def optimum(T,cover=False):
    if not T:return 0,()
    n=len(T); Emax=int(not cover); CX=contexts(n,cover)
    route={(u,v):frozenset(nx.shortest_path(T,u,v)) for u in T for v in T}
    def make(v,verts,completed,opened):
        F=set();e=0;seen=set()
        for u in verts:
            L=tuple(j for j,p in enumerate(completed) if u in route[p])
            mask=sum(1<<j for j,w in enumerate(opened) if u in route[v,w])
            assert (L,mask) not in seen,(v,u,completed,opened)
            seen.add((L,mask))
            if not L:
                if mask:F.add(mask)
                else:e+=1
        assert e<=Emax
        return Partial(tuple(completed),tuple(opened),frozenset(F),e)
    def dp(v,p):
        children=[dp(w,v) for w in T[v] if w!=p]
        verts={v}.union(*(x[0] for x in children));size=len(verts)
        opts=[]
        for _,tab in children:
            by={}
            for x in tab.values():
                P=x.P
                if P not in by or len(x.completed)<len(by[P].completed):by[P]=x
            opts.append(tuple(by.values()))
        table={}
        for E,Fext in (CX if p is not None else [((0,0,0,0,0,0),frozenset())]):
            k=E[0]
            if not children:
                b=int((k==0 and E[5]>=Emax) or (k>0 and E[2]))
                table[E]=make(v,verts,[(v,v)] if b else [],[v]*k)
                continue
            init=add((0,0,0,0,0,0,(),()),0,E,Emax,2*(k+size))
            cur={init:(0,())}
            for i,ls in enumerate(opts,1):
                nxt={}
                for st,(cost,choices) in cur.items():
                    for x in ls:
                        ns=add(st,i,x.P,Emax,2*(k+size))
                        nc=cost+len(x.completed)
                        if ns is None or nc>size:continue
                        if ns not in nxt or nc<nxt[ns][0]:nxt[ns]=nc,choices+(x,)
                cur=nxt
            best=size+1;recipe=None
            for st,(cost,choices) in cur.items():
                S,M,e,maxD,maxF,nF,tm,tu=st
                for z in range(S%2,min(S,2*(k+size)-S)+1,2):
                    H=(S+z)//2
                    if max(maxD,z)>H or M>H:continue
                    if H and maxF==H and nF>=2:continue
                    if M==H and exceptional(H,tm,tops(tu,(len(children)+1,(z,0,0,0,0,0)),1)):continue
                    for b in (0,1):
                        if H+b==0 and e==Emax:continue
                        if H and maxF==H and b==0:continue
                        val=cost+H-k+b
                        if val<best:
                            best=val;recipe=choices,z,b
            assert recipe is not None,(v,E,size)
            choices,z,b=recipe
            F=[Fext]+[x.F for x in choices]+[frozenset()]
            d=[k]+[len(x.opened) for x in choices]+[z]
            Epair=witness(d,F);assert Epair is not None
            completed=[P for x in choices for P in x.completed]
            if b:completed.append((v,v))
            opened=[None]*k
            def endpoint(a):
                i,j=a
                return v if i==len(choices)+1 else choices[i-1].opened[j]
            for a,c in Epair:
                if c[0]==0:a,c=c,a
                if a[0]==0:opened[a[1]]=endpoint(c)
                else:completed.append((endpoint(a),endpoint(c)))
            assert None not in opened and len(completed)==best
            x=make(v,verts,completed,opened)
            assert x.e+E[5]<=Emax and obstruction([x.P[:5],E[:5]]) is None
            table[E]=x
        return verts,table
    r=max(T,key=lambda v:T.degree(v));_,tab=dp(r,None)
    x=tab[(0,0,0,0,0,0)]
    return len(x.completed),x.completed
