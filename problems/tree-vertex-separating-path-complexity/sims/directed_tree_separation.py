"""Exact directed-path separation on an oriented tree (stdlib solver).
Vertices are hashable; arcs orient the edges of an underlying tree.
Costs nonnegative and capacities upper bounds. Singleton counts once
as a start and once as an end. The optional tests use NetworkX/SciPy.
"""
from collections import defaultdict
from itertools import product
from dataclasses import dataclass
from math import inf

# Profiles (size, marks, full cluster, marked cluster, unmarked cluster, empties).
def profile(d,F,e=0):
    D=sum(1<<j for j in range(d) if 1<<j in F); U=((1<<d)-1)^D
    return d,D.bit_count(),int((1<<d)-1 in F),int(D in F),int(U in F),e

def contexts(K,Emax):
    for k in range(K+1):
        A=(1<<k)-1
        for m in range(k+1):
            D=(1<<m)-1;U=A^D
            for f,fd,fu in product(range(2),repeat=3):
                F=frozenset([1<<j for j in range(m)]+[a for a,b in ((A,f),(D,fd),(U,fu)) if b and a])
                for e in range(Emax+1):
                    P=(k,m,f,fd,fu,e)
                    if profile(k,F,e)==P:yield P,F

# Each side summary: total size, marks, maximum full-flag size,
# capped counts of mark/unmark-positive groups and flag of unique group.
ZERO=(0,0,0,0,0,0,0)
def add_side(S,P):
    n,M,F,cm,fm,cu,fu=S;d,m,f,g,h,_=P
    if m:cm=min(2,cm+1);fm=g if cm==1 else 0
    if d>m:cu=min(2,cu+1);fu=h if cu==1 else 0
    return n+d,M+m,max(F,d if f else 0),cm,fm,cu,fu

def allowed(A,B,H,z0,z1):
    assert A[0]==B[0]==H
    if z0+z1>H or A[1]+B[1]>H:return False
    if H and A[2]==B[2]==H:return False
    if A[1]+B[1]==H:
        for X,Y in ((A,B),(B,A)):
            if X[1]>=2 and X[3]==X[4]==Y[5]==Y[6]==1:return False
    return True

def match(groups):
    """groups = list (side,size,family,is_dummy). Returns pairs of (group,stub)."""
    L=[(i,k) for i,(s,d,F,D) in enumerate(groups) if s==0 for k in range(d)]
    R=[(i,k) for i,(s,d,F,D) in enumerate(groups) if s==1 for k in range(d)]
    assert len(L)==len(R)
    H=len(L)
    def mark(a):return 1<<a[1] in groups[a[0]][2]
    def legal(a,b):return not(mark(a) and mark(b)) and not(groups[a[0]][3] and groups[b[0]][3])
    mate={}
    # Iterative augmenting paths (no recursion dependence).
    for root in L:
        Q=[root];prev={root:None};vis=set();end=None
        for a in Q:
            for b in R:
                if b in vis or not legal(a,b):continue
                vis.add(b)
                if b not in mate:end=(a,b);break
                c=mate[b]
                if c not in prev:prev[c]=(a,b);Q.append(c)
            if end is not None:break
        if end is None:return None
        a,b=end
        while True:
            mate[b]=a
            if prev[a] is None:break
            a,b=prev[a]
    E=[(a,b) for b,a in mate.items()]
    def conflicts(E):
        adj={a:b for a,b in E}; out=[]
        for i,(s,d,F,D) in enumerate(groups):
            if s:continue
            for C in F:
                if C.bit_count()<2:continue
                partners=[adj[i,k] for k in range(d) if C>>k&1];j=partners[0][0]
                if all(b[0]==j for b in partners) and sum(1<<b[1] for b in partners) in groups[j][2]:
                    out.append((i,C,j))
        return out
    while old:=conflicts(E):
        i,C,j=old[0];inside={k for k,(a,b) in enumerate(E) if a[0]==i and C>>a[1]&1}
        done=False
        for k in inside:
            a,b=E[k]
            for l,(c,d) in enumerate(E):
                if l not in inside and legal(a,d) and legal(c,b):
                    E[k]=(a,d);E[l]=(c,b);done=True;break
            if done:break
        if not done:return None
        assert set(conflicts(E))<set(old)
    return E

@dataclass(frozen=True)
class Part:
    cost:object
    closed:tuple
    opened:tuple
    F:frozenset
    e:int
    @property
    def P(self):return profile(len(self.opened),self.F,self.e)

def optimum(vertices,arcs,targets=None,cover=False,start_cost=None,end_cost=None,
            singleton_cost=None,vertex_cost=None,edge_cost=None,start_cap=None,
            end_cap=None,vertex_cap=None,edge_cap=None,no_singletons=()):
    V=list(vertices);A=set(arcs);N={v:[] for v in V}
    if not V:return 0,()
    for a,b in A:N[a].append(b);N[b].append(a)
    R=set(V if targets is None else targets);Emax=int(not cover);K=max(0,len(R)-Emax)
    sc=start_cost or {};tc=end_cost or {};bc=singleton_cost or {};vc=vertex_cost or {};ec=edge_cost or {}
    cs=start_cap or {};ct=end_cap or {};cv=vertex_cap or {};ce=edge_cap or {};ns=set(no_singletons)
    def start(v):return sc.get(v,1)
    def end(v):return tc.get(v,1)
    def single(v):return bc.get(v,start(v)+end(v))
    def arc(u,v):return (u,v) if (u,v) in A else (v,u)
    def side(v,w):return int((v,w) in A) # 0 incoming, 1 outgoing
    # Underlying routes, and actual directed-path check.
    route={};directed=set()
    for u in V:
        Q=[u];prev={u:None};route[u,u]=frozenset([u]);directed.add((u,u))
        for a in Q:
            for b in N[a]:
                if b in prev:continue
                prev[b]=a;Q.append(b);route[u,b]=route[u,a]|{b}
                if (u,a) in directed and (a,b) in A:directed.add((u,b))
        assert len(Q)==len(V)
    CX=list(contexts(K,Emax))
    def make(v,p,W,cost,closed,opened):
        assert all(path in directed for path in closed)
        if p is not None:
            assert all(((v,u) if side(v,p)==0 else (u,v)) in directed for u in opened)
        seen=set();F=set();e=0
        for u in W&R:
            L=tuple(j for j,path in enumerate(closed) if u in route[path]);mask=sum(1<<j for j,w in enumerate(opened) if u in route[v,w])
            assert (L,mask) not in seen;seen.add((L,mask))
            if not L:
                if mask:F.add(mask)
                else:e+=1
        assert e<=Emax
        return Part(cost,tuple(closed),tuple(opened),frozenset(F),e)
    def dp(v,p):
        kids=[(w,*dp(w,v)) for w in N[v] if w!=p];W={v}.union(*(x[1] for x in kids))
        agg={(ZERO,ZERO,0):(0,())}
        def add(st,s,P):
            X=list(st);X[s]=add_side(X[s],P);X[2]+=P[5]
            if X[s][0]>K or X[0][1]+X[1][1]>K or X[2]>Emax:return None
            return tuple(X)
        for w,_,tab in kids:
            reps={}
            for x in tab.values():
                if x.P not in reps or x.cost<reps[x.P].cost:reps[x.P]=x
            nxt={}
            for st,(cost,choices) in agg.items():
                for x in reps.values():
                    q=add(st,side(v,w),x.P)
                    if q is None:continue
                    z=cost+x.cost+len(x.opened)*ec.get(arc(v,w),0)
                    if q not in nxt or z<nxt[q][0]:nxt[q]=(z,choices+(x,))
            agg=nxt
        table={}
        for E,Fext in (CX if p is not None else [((0,0,0,0,0,0),frozenset())]):
            k=E[0];sd=0 if p is None else side(v,p)
            if p is not None and k>ce.get(arc(v,p),K):continue
            best=inf;recipe=None
            for st,(cost,choices) in agg.items():
                q=add(st,sd,E)
                if q is None:continue
                X,Y,e=q;nx,ny=X[0],Y[0]
                for H in range(max(nx,ny),min(nx+ny,K,cv.get(v,K))+1):
                    z0,z1=H-nx,H-ny
                    a=add_side(X,(z0,0,0,0,0,0));b=add_side(Y,(z1,0,0,0,0,0))
                    if not allowed(a,b,H,z0,z1):continue
                    for singlebit in (0,1):
                        if singlebit and v in ns:continue
                        if H+singlebit>min(K,cv.get(v,K)):continue
                        if z0+singlebit>cs.get(v,K) or z1+singlebit>ct.get(v,K):continue
                        if v in R:
                            if H+singlebit==0 and e==Emax:continue
                            if H and not singlebit and (a[2]==H or b[2]==H):continue
                        z=cost+z0*start(v)+z1*end(v)+singlebit*single(v)+(H+singlebit)*vc.get(v,0)
                        if z<best:best=z;recipe=choices,z0,z1,singlebit
            if recipe is None:continue
            choices,z0,z1,singlebit=recipe
            groups=[(sd,k,Fext,False)]+[(side(v,w),len(x.opened),x.F,False) for (w,_,_),x in zip(kids,choices)]+[(0,z0,frozenset(),True),(1,z1,frozenset(),True)]
            pairs=match(groups);assert pairs is not None
            closed=[t for x in choices for t in x.closed];opened=[None]*k
            if singlebit:closed.append((v,v))
            def endpoint(a):
                i,j=a
                return v if i>len(choices) else choices[i-1].opened[j]
            for a,b in pairs:
                if a[0]==0:opened[a[1]]=endpoint(b)
                elif b[0]==0:opened[b[1]]=endpoint(a)
                else:closed.append((endpoint(a),endpoint(b)))
            assert None not in opened
            x=make(v,p,W,best,closed,opened);assert x.e+E[5]<=Emax
            # The external side is opposite the local open direction in the subtree.
            assert match([(0,k,x.F,False),(1,k,Fext,False)]) is not None
            table[E]=x
        return W,table
    root=max(V,key=lambda v:len(N[v]));_,tab=dp(root,None);x=tab.get((0,0,0,0,0,0))
    if x is None:return inf,()
    # Greedy signature refinement removes unnecessary/repeated paths.
    dummy=object();blocks=[set(R)|({dummy} if cover else set())];blocks=[B for B in blocks if B];chosen=[]
    for path in x.closed:
        nxt=[];changed=False
        for B in blocks:
            a=B&route[path];b=B-a
            if a and b:changed=True
            if a:nxt.append(a)
            if b:nxt.append(b)
        if changed:chosen.append(path)
        blocks=nxt
        if len(blocks)==len(R)+int(cover):break
    assert len(blocks)==len(R)+int(cover) and len(chosen)<=K
    cost=sum((single(a) if a==b else start(a)+end(b))+sum(vc.get(w,0) for w in route[a,b])+sum(ec.get((u,v),0) for u,v in A if u in route[a,b] and v in route[a,b]) for a,b in chosen)
    assert cost==x.cost,(cost,x.cost)
    return cost,tuple(chosen)
