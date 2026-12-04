#!/usr/bin/env python3
"""Leaf-aware graph CNF for the odd matching-marker residue of WOWII 384b.
All constraints are necessary in an actual reduced failure. No solver is imported.
"""
from itertools import combinations,product
from math import comb
from functools import lru_cache
import sys

class CNF:
    def __init__(self):
        self.n=1; self.cs=[]; self.T=self.var(); self.add(self.T)
    def var(self):
        self.n+=1; return self.n
    def add(self,*lits):
        s=set(lits)
        if any(-l in s for l in s): return
        self.cs.append(tuple(dict.fromkeys(lits)))
    def AND(self,*l):
        l=tuple(dict.fromkeys(l));T=self.T
        if -T in l or any(-x in l for x in l): return -T
        l=tuple(x for x in l if x!=T)
        if not l:return T
        if len(l)==1:return l[0]
        v=self.var()
        for x in l:self.add(-v,x)
        self.add(v,*(-x for x in l));return v
    def OR(self,*l):return -self.AND(*(-x for x in l))
    def total(self,l,cap=None):
        # Exact truncated unary totalizer; output j-1 iff >= j inputs true.
        if not l:return []
        if cap is None:cap=len(l)
        if len(l)==1:return list(l)[:cap]
        a=self.total(l[:len(l)//2],cap);b=self.total(l[len(l)//2:],cap)
        r=[self.var() for _ in range(min(cap,len(a)+len(b)))]
        for i in range(len(a)+1):
            for j in range(len(b)+1):
                k=i+j
                if 1<=k<=len(r):self.add(*([-a[i-1]] if i else []),*([-b[j-1]] if j else []),r[k-1])
                if k<len(r):self.add(*([a[i]] if i<len(a) else []),*([b[j]] if j<len(b) else []),-r[k])
        for x,y in zip(r,r[1:]):self.add(x,-y)
        return r
    def ge(self,u,k):return self.T if k<=0 else u[k-1] if k<=len(u) else -self.T
    def le(self,u,k):return -self.ge(u,k+1)
    def eq(self,u,k):return self.AND(self.ge(u,k),self.le(u,k))
    def require_ge(self,x,y,offset=0):
        for k in range(len(y)+1):self.add(-self.ge(y,k),self.ge(x,k+offset))
    def finish(self):return [(1,v) for v in range(2,self.n+1)]+self.cs
    def dimacs(self,path):
        cs=self.finish()
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(cs)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in cs)

@lru_cache(None)
def ebound(n,heavy,exception,marked,used,minexception=0,guard=0):
    best=-1
    for j in range(min(n,heavy)+1):
        for k in range(minexception,min(n-j,exception)+1):
            if guard==1 and j==n:continue
            if guard==2 and j+k==n:continue
            v=n-j-k;R=(2-used)*k+(1-used)*v
            U=min(j+marked,2-used)*k+min(j+marked,1-used)*v
            best=max(best,comb(j,2)+j*marked+min((R+U)//2,comb(k+v,2)+(k+v)*(j+marked)))
    return best

class LeafModel:
    def __init__(self,h,m,prof,near=None,extra_cuts=0,global_tri=True,branch=None):
        self.h=h;self.m=m;self.q=q=(h+1)//2-m;self.w=w=h-2*m;assert w==2*q-1
        self.prof=prof;self.F=F=CNF();self.E={uv:F.var() for uv in combinations(range(h),2)}
        self.A=A=tuple(range(q));self.B=B=tuple(range(q,w));self.P=P=tuple(range(w,h));self.W=W=tuple(range(w))
        a,u,z,b,s,t=prof
        self.cls=cls=[k for k,n in enumerate([a,u,z,s,q-a-u-z-s,b,t,q-1-b-t,2*m]) for _ in range(n)]
        assert len(cls)==h and all(c<5 for c in cls[:q]) and all(5<=c<8 for c in cls[q:w])
        self.pairs=pairs=[(w+2*j,w+2*j+1) for j in range(m)]
        self.units=units=[(v,) for v in W]+pairs
        for x,y in pairs:F.add(self.edge(x,y))
        self.leaf=L=[F.var() for _ in range(h)];F.add(*L)
        for x,y in combinations(L,2):F.add(-x,-y)
        # One-marker side type, if requested. No marker label sorting in a mixed branch.
        if branch is not None:
            assert m==1 and branch in ('AA','AB','AM','BB','BM','MM')
            for v,br in zip(P,branch):
                for side,absent in ((A,br=='B'),(B,br=='A')):
                    if absent:
                        for x in side:F.add(-self.edge(v,x))
                    else:F.add(*(self.edge(v,x) for x in side))
        self.I=[];self.C=[];self.PN=[];self.ties=[];crossmarked=[];ownmarked=[];degree=[]
        fixed=[(1,2,0),(1,1,1),(2,2,0),None,None,(1,2,0),None,None]
        for v in W:
            side,other=(A,B) if v in A else (B,A)
            il=[self.edge(v,x) for x in side if x!=v];cl=[self.edge(v,x) for x in other];pl=[self.edge(v,x) for x in P]
            it,ct,pt=F.total(il),F.total(cl),F.total(pl)
            self.I.append(it);self.C.append(ct);self.PN.append(pt)
            cm=F.total(cl+pl,4);om=F.total(il+pl,2);crossmarked.append(cm);ownmarked.append(om)
            degree.append(F.total(il+cl+pl))
            F.add(F.ge(degree[-1],3));F.require_ge(ct,it,int(v in B))
            if m==1 and v in B:F.add(F.ge(ct,2)) # cross-degree-one obstruction
            tie=F.AND(*(F.OR(-F.ge(ct,k),F.ge(it,k)) for k in range(1,len(ct)+1)))
            self.ties.append(tie)
            typ=cls[v]
            if fixed[typ] is not None:
                for cnt,k in zip((it,ct,pt),fixed[typ]):F.add(F.eq(cnt,k))
            else:
                F.add(F.ge(cm,3));F.add(F.ge(om,2) if typ in (3,6) else F.le(om,1))
                if typ==6:
                    F.add(*(self.edge(v,x) for x in A if cls[x] in (0,1,2)))
                    for k in range(len(it)+1):
                        F.add(-F.eq(it,k),-F.eq(ct,k+1),*(self.edge(v,x) for x in A if cls[x]==0))
        for x,y in combinations(A,2):F.add(-self.ties[x],-self.ties[y],self.edge(x,y))
        for x in A:
            for y in B:
                for k in range(len(self.I[y])+1):F.add(-self.ties[x],-self.edge(x,y),-F.ge(self.I[y],k),F.ge(self.C[y],k+2))
        tight3=[v for v in W if cls[v] in (0,1,5)]
        for x,y in combinations(tight3,2):F.add(-self.edge(x,y))
        # All tied A vertices: exact minimum-tight, then minimum-heavy flip condition.
        for x in A:
            if cls[x] in (0,4):continue
            xt=int(cls[x] in (1,2));xh=int(cls[x]==3)
            newtight=[];newheavy=[]
            for y in B:
                edge=self.edge(x,y);cm=crossmarked[y];om=ownmarked[y]
                newtight.append(F.AND(edge,F.eq(cm,3)))
                newheavy.append(F.OR(F.AND(edge,F.ge(cm,4),F.ge(om,1)),F.AND(-edge,F.T if cls[y]==6 else -F.T)))
            gs=F.total(newtight);hs=F.total(newheavy);g0=a+u+z-b-xt
            F.add(-self.ties[x],F.ge(gs,g0));F.add(-self.ties[x],F.le(gs,max(0,(4 if xt else 5)-a-u-z-b)))
            if g0>=0:F.add(-self.ties[x],-F.eq(gs,g0),F.ge(hs,s-xh))
        # Actual high triangles (one extra low triangle at each marked endpoint).
        Ts=[[] for _ in range(h)];alltri=[]
        for x,y,z0 in combinations(range(h),3):
            tr=F.AND(self.edge(x,y),self.edge(x,z0),self.edge(y,z0));alltri.append(tr)
            for v in (x,y,z0):Ts[v].append(tr)
        self.tau=[]
        for v in range(h):
            typ=cls[v]
            if typ in (0,1,5):U=3
            elif typ==2:U=4 if u else 5 if z>=2 else 6
            elif typ in (4,7):U=comb((len(B) if v in A else len(A))+1,2)
            else:U=comb(h-1,2)+int(v in P)
            U=min(U,h+1)
            ts=F.total(Ts[v]+([F.T] if v in P else []),U+(U<h+1))
            if U<h+1:F.add(F.le(ts,U))
            self.tau.append(ts[:U]);F.add(F.ge(ts,2))
            d=degree[v] if v in W else F.total([self.edge(v,x) for x in range(h) if x!=v])
            for r in range(2,U+1):
                lo=next(k for k in range(1,h) if comb(k,2)+int(v in P)>=r)
                F.add(-F.ge(ts,r),F.ge(d,lo))
        for x,y in combinations(range(h),2):
            X,Y=self.tau[x],self.tau[y]
            for r in range(2,min(len(X),len(Y),h)+1):F.add(-F.ge(X,r),-F.ge(Y,r),F.ge(X,r+1),F.ge(Y,r+1))
            if cls[x]==cls[y] and y==x+1 and y<w:F.require_ge(Y,X)
        if branch is None or branch[0]==branch[1]:
            for x,y in pairs:F.require_ge(self.tau[y],self.tau[x])
        for (x,_),(y,_) in zip(pairs,pairs[1:]):F.require_ge(self.tau[y],self.tau[x])
        for r in range(3,h+2):
            lo=h+2-r;F.add(F.ge(F.total([F.ge(X,r) for X in self.tau],lo),lo))
        if global_tri:
            need=(h*(h+3)//2-2*m+2)//3;F.add(F.ge(F.total(alltri,need),need))
        if len(tight3)==2:
            for r in (2,3):F.add(*(F.eq(self.tau[x],r) for x in tight3))
        # Local triangle budgets inherited from the odd matching rank relaxation.
        for v in range(h):
            typ=cls[v]
            if typ<8:
                if typ in (0,1,2,5):continue
                it,ct,pt=self.I[v],self.C[v],self.PN[v]
                ownH=(s if v in A else t)-int(typ in (3,6));oppH=t if v in A else s
                ownE=u+z if v in A else 0;oppE=0 if v in A else u+z
                counts=(it,ct,pt);caps=[]
                for i,c,e in product(*(range(len(C)+1) for C in counts)):
                    if c<i+int(v in B) or c+e<3 or ((i+e>=2)!=(typ in (3,6))):continue
                    if v in A:
                        if c==i and i<u+z:cap=0
                        else:
                            E1=ebound(i,ownH,ownE,e,1,u+z if c==i else 0);E2=ebound(c,oppH,oppE,e,0)
                            cap=0 if min(E1,E2)<0 else min(comb(i+c+e,2),i*c+E1+E2+comb(e,2))
                    else:
                        if typ==6 and (a+u+z==0 or (c==i+1 and not a)):cap=0
                        else:
                            E1=ebound(i,ownH,0,e,1);E2=ebound(c,oppH,0 if c==i+1 else oppE,e,0,0,(2 if c==i+1 else 1) if typ==6 else 0)
                            cap=0 if min(E1,E2)<0 else min(comb(i+c+e,2),i*c+E1+E2+comb(e,2))
                    caps.append(((i,c,e),cap))
            else:
                counts=(F.total([self.edge(v,x) for x in A]),F.total([self.edge(v,x) for x in B]),F.total([self.edge(v,x) for x in P if x!=v]));caps=[]
                for i,c,e in product(*(range(len(C)+1) for C in counts)):
                    if e<1:continue
                    cap=1+min(comb(i+c+e,2),i*c+ebound(i,s,u+z,e,1)+ebound(c,t,0,e,1)+comb(e,2));caps.append(((i,c,e),cap))
            eqs=[[F.eq(C,k) for k in range(len(C)+1)] for C in counts]
            for vals,cap in caps:
                if cap<len(self.tau[v]):F.add(*(-eqs[j][k] for j,k in enumerate(vals)),F.le(self.tau[v],cap))
        # Optional further maximum-cut constraints; all are necessary.
        self.cutseen=set();self.basecut={uv for uv in combinations(W,2) if (uv[0] in A)!=(uv[1] in A)}
        for k in range(3,extra_cuts+1):
            for X in combinations(W,k):self.add_cut(set(A)^set(X))
        self.Sseen=set()
        for U in combinations(range(len(units)),q+1):
            na=sum(v in A for v in U);nb=sum(v in B for v in U)
            if near is None or q-na<=near or q-1-nb<=near:self.add_set(U)
    def edge(self,x,y):return self.E[min(x,y),max(x,y)]
    def add_cut(self,S):
        F=self.F;W=self.W;q=self.q;S=set(S)
        if 0 in S:S=set(W)-S
        mask=sum(1<<v for v in S)
        if mask in self.cutseen:return
        self.cutseen.add(mask);alt={uv for uv in combinations(W,2) if (uv[0] in S)!=(uv[1] in S)}
        if alt==self.basecut:return
        lhs=F.total([self.E[e] for e in sorted(self.basecut-alt)]);rhs=F.total([self.E[e] for e in sorted(alt-self.basecut)])
        F.require_ge(lhs,rhs,int(max(len(S),len(W)-len(S))>q))
    def add_set(self,U):
        U=tuple(U);assert len(U)==self.q+1
        if U in self.Sseen:return
        self.Sseen.add(U);F=self.F;S=set(v for j in U for v in self.units[j]);outside=set(range(self.h))-S
        fail=[]
        for v in sorted(S):
            if v<self.w:
                orig_out=set(self.B if v in self.A else self.A)|set(self.P);lost=len(orig_out&S)
                lower=2 if self.cls[v] in (0,1,2,5) else 3
                if lower-lost>=2:continue
            witness=F.var();fail.append(witness);ls=[self.edge(v,x) for x in sorted(outside)]+[self.leaf[v]]
            if v<self.w:
                for x,y in combinations(ls,2):F.add(-witness,-x,-y)
            else:
                for x in ls:F.add(-witness,-x)
        F.add(*fail)

if __name__=='__main__':
 h,m=map(int,sys.argv[1:3]);prof=tuple(map(int,sys.argv[3].split(',')));out=sys.argv[4]
 near=None if len(sys.argv)<6 or sys.argv[5]=='all' else int(sys.argv[5]);cuts=int(sys.argv[6]) if len(sys.argv)>6 else 0
 M=LeafModel(h,m,prof,near,cuts);M.F.dimacs(out)
 print('MODEL',h,m,prof,'vars',M.F.n,'clauses',len(M.F.finish()),'sets',len(M.Sseen),'cuts',len(M.cutseen))
