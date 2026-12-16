"""Exact local-cost weak/covered target separation on arbitrary trees.
Nonnegative endpoint, singleton, edge, vertex costs; endpoint occurrence and load caps.
Nontrivial endpoints counted once, a singleton counts as two endpoint occurrences.
Uses laminar_pairing.py and tree_polynomial.py. Networkx dependency.
"""
from dataclasses import dataclass
from math import inf
import networkx as nx
from laminar_pairing import profile,obstruction,witness
from tree_polynomial import contexts,exceptional,tops

@dataclass(frozen=True)
class Partial:
    cost: object
    completed: tuple
    opened: tuple
    F: frozenset
    e: int
    @property
    def P(self):return profile(len(self.opened),self.F)+(self.e,)

def add_coarse(st,P,K,Emax):
    S,M,e,maxD,maxF,nF=st;d,m,f,fd,fu,ee=P
    S+=d;M+=m;e+=ee
    if S>2*K or M>K or e>Emax:return None
    maxD=max(maxD,d)
    if f:
        if d>maxF:maxF=d;nF=1
        elif d==maxF:nF=min(2,nF+1)
    return S,M,e,maxD,maxF,nF

def add_sat(st,idx,P,K,Emax):
    c=add_coarse(st[:6],P,K,Emax)
    if c is None:return None
    cm,cu,tm,tu=st[6:];d,m,*_=P
    cm=min(4,cm+int(m>0));cu=min(4,cu+int(d>m))
    tm=tops(tm,(idx,P),0) if cm<4 else ()
    tu=tops(tu,(idx,P),1) if cu<4 else ()
    if cm>=3 and cu>=3 and max(cm,cu)>=4:tm=tu=()
    return c+(cm,cu,tm,tu)

def dominates(x,y):
    a,m,f,fd,fu,e=x.P;b,n,g,gd,gu,h=y.P
    return a==b and x.cost<=y.cost and m<=n and f<=g and e<=h and (m<n or (fd<=gd and fu<=gu))

def optimum(T,targets=None,cover=False,endpoint_cost=None,singleton_cost=None,
            edge_cost=None,vertex_cost=None,endpoint_cap=None,edge_cap=None,vertex_cap=None):
    if not T:return 0,()
    R=set(T if targets is None else targets);K=max(0,len(R)-int(not cover));Emax=int(not cover)
    ec=endpoint_cost or {};sc=singleton_cost or {};wc=edge_cost or {};vc=vertex_cost or {}
    cp=endpoint_cap or {};ce=edge_cap or {};cv=vertex_cap or {}
    def ep(v):return ec.get(v,1)
    def single(v):return sc.get(v,2*ep(v))
    def edge(u,v):return wc.get(frozenset((u,v)),0)
    def vt(v):return vc.get(v,0)
    def cap(v):return cp.get(v,2*K)
    def ecap(u,v):return min(K,ce.get(frozenset((u,v)),K))
    def vcap(v):return min(K,cv.get(v,K))
    CX=contexts(K,cover)
    route={(u,v):frozenset(nx.shortest_path(T,u,v)) for u in T for v in T}
    def make(v,verts,cost,completed,opened):
        F=set();e=0;seen=set()
        for u in verts & R:
            L=tuple(j for j,p in enumerate(completed) if u in route[p])
            mask=sum(1<<j for j,w in enumerate(opened) if u in route[v,w])
            assert (L,mask) not in seen,(v,u,completed,opened)
            seen.add((L,mask))
            if not L:
                if mask:F.add(mask)
                else:e+=1
        assert e<=Emax
        return Partial(cost,tuple(completed),tuple(opened),frozenset(F),e)
    def dp(v,p):
        kids=[(w,*dp(w,v)) for w in T[v] if w!=p]
        verts={v}.union(*(x[1] for x in kids))
        opts=[]
        for w,_,tab in kids:
            by={}
            for x in tab.values():
                P=x.P
                if P not in by or x.cost<by[P].cost:by[P]=x
            ls=list(by.values())
            opts.append((w,[x for i,x in enumerate(ls) if not any(i!=j and dominates(y,x) for j,y in enumerate(ls))]))
        base=(0,0,0,0,0,0);coarse={base:(0,())};sat={base+(0,0,(),()):(0,())}
        for i,(w,ls) in enumerate(opts,1):
            nxt={};nxs={}
            for table,nt,reg in ((coarse,nxt,False),(sat,nxs,True)):
                for st,(cost,choices) in table.items():
                    for x in ls:
                        ns=add_sat(st,i,x.P,K,Emax) if reg else add_coarse(st,x.P,K,Emax)
                        if ns is None:continue
                        nc=cost+x.cost+len(x.opened)*edge(v,w)
                        if ns not in nt or nc<nt[ns][0]:nt[ns]=nc,choices+(x,)
            coarse,sat=nxt,nxs
        table={}
        for E,Fext in (CX if p is not None else [((0,0,0,0,0,0),frozenset())]):
            k=E[0]
            if p is not None and k>ecap(v,p):continue
            best=inf;recipe=None
            for agg,reg in ((coarse,False),(sat,True)):
                for st,(cost,choices) in agg.items():
                    s=add_sat(st,0,E,K,Emax) if reg else add_coarse(st,E,K,Emax)
                    if s is None:continue
                    S,M,e,maxD,maxF,nF=s[:6]
                    zz=[2*M-S] if reg else range(S%2,min(S,2*K-S)+1,2)
                    for z in zz:
                        if z<0 or z>S or (S+z)%2:continue
                        H=(S+z)//2
                        if H>vcap(v) or max(maxD,z)>H or M>H or (M==H)!=reg:continue
                        if H and maxF==H and nF>=2:continue
                        if reg:
                            s2=add_sat(s,len(kids)+1,(z,0,0,0,0,0),K,Emax)
                            assert s2 is not None
                            if exceptional(H,s2[-2],s2[-1]):continue
                        for b in (0,1):
                            if H+b>vcap(v) or z+2*b>cap(v):continue
                            if v in R:
                                if H+b==0 and e==Emax:continue
                                if H and maxF==H and b==0:continue
                            val=cost+z*ep(v)+b*single(v)+(H+b)*vt(v)
                            if val<best:best=val;recipe=choices,z,b
            if recipe is None:continue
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
            assert None not in opened
            x=make(v,verts,best,completed,opened)
            assert x.e+E[5]<=Emax and obstruction([x.P[:5],E[:5]]) is None
            table[E]=x
        return verts,table
    r=max(T,key=lambda v:T.degree(v));_,tab=dp(r,None)
    x=tab.get((0,0,0,0,0,0))
    if x is None:return inf,()
    dummy=object();blocks=[set(R)|({dummy} if cover else set())]
    blocks=[B for B in blocks if B];chosen=[]
    for path in x.completed:
        nxt=[];changed=False
        for B in blocks:
            A=B & route[path];C=B-A
            if A and C:changed=True
            if A:nxt.append(A)
            if C:nxt.append(C)
        if changed:chosen.append(path);blocks=nxt
        if len(blocks)==len(R)+int(cover):break
    assert len(blocks)==len(R)+int(cover) and len(chosen)<=K
    cost=0
    for u,v in chosen:
        V=route[u,v]
        cost+=(single(u) if u==v else ep(u)+ep(v))+sum(vt(w) for w in V)
        cost+=sum(edge(a,b) for a,b in T.edges if a in V and b in V)
    assert cost==x.cost,(cost,x.cost)
    return cost,tuple(chosen)
