"""Sparse necessary-condition strengthening of matching_cnf.Model.
All added constraints are necessary; UNSAT of this relaxation excludes a profile.
"""
from itertools import combinations,product
from math import comb
from functools import lru_cache
from rank_cnf import RankModel as Model
import sys

@lru_cache(None)
def ebound(n,heavy,exception,marked,used,minexception=0,guard=0):
    # Number of edges among n W-neighbors on one side and from these to marked neighbors.
    best=0
    for j in range(min(n,heavy)+1):
        for k in range(minexception,min(n-j,exception)+1):
            if guard==1 and j==n:continue
            if guard==2 and j+k==n:continue
            v=n-j-k
            R=(2-used)*k+(1-used)*v
            U=min(j+marked,2-used)*k+min(j+marked,1-used)*v
            best=max(best,comb(j,2)+j*marked+min((R+U)//2,comb(k+v,2)+(k+v)*(j+marked)))
    return best

class Sparse(Model):
    def __init__(self,h,m,prof,near=2,flips=2):
        super().__init__(h,m,prof,all_sets=False,global_cut=False)
        F=self.F;A=self.A;B=self.B;P=self.P;W=self.W;cls=self.cls;q=self.q
        a,u,z,b,s,t=prof
        self.cutseen=set();self.basecut={uv for uv in combinations(W,2) if (uv[0] in A)!=(uv[1] in A)}
        # For a degree-three tight pair distinct labels 2 and 3 imply nonadjacency.
        tight3=[v for v in W if cls[v] in (0,1,5)]
        for x,y in combinations(tight3,2):F.add(-self.edge(x,y))
        # A tie's B-neighbors have margin >=2.
        for x in A:
            for y in B:
                for k in range(len(self.I[y])+1):
                    F.add(-self.ties[x],-self.edge(x,y),-F.ge(self.I[y],k),F.ge(self.C[y],k+2))
        # Explicit guard-incidence saturation, logically implied by the cut classes.
        tights=[x for x in A if cls[x] in (0,1,2)];bheavy=[x for x in B if cls[x]==6]
        slack=2*a+u+2*z-t
        if tights:
            extras=[]
            for y in B:
                ct=F.total([self.edge(x,y) for x in tights])
                extras.extend(ct[1:] if y in bheavy else ct)
            F.add(F.le(F.total(extras,slack+1),slack))
        if len(tight3)==2:
            for r in (2,3):F.add(*(F.eq(self.tau[x],r) for x in tight3))
        # Exact tight/heavy counts after flipping a tied tight on the larger side.
        # The chosen maximum cut minimizes first the number of tight vertices, then heavy ones.
        for x in A:
            if cls[x] not in (1,2):continue
            newtight=[];newheavy=[]
            for y in B:
                edge=self.edge(x,y)
                crossmarked=F.total([self.edge(y,v) for v in A+P],4)
                ownmarked=F.total([self.edge(y,v) for v in B+P if v!=y],2)
                newtight.append(F.AND(edge,F.eq(crossmarked,3)))
                # With edge: crossmarked decreases 1, ownmarked increases 1.
                adjheavy=F.AND(edge,F.ge(crossmarked,4),F.ge(ownmarked,1))
                nonadjheavy=F.T if cls[y]==6 else -F.T
                newheavy.append(F.OR(adjheavy,F.AND(-edge,nonadjheavy)))
            gs=F.total(newtight);hs=F.total(newheavy)
            g0=a+u+z-b-1
            F.add(F.ge(gs,g0));F.add(F.le(gs,max(0,4-a-u-z-b)))
            if g0>=0:F.add(-F.eq(gs,g0),F.ge(hs,s))
        # Conditional local upper bounds on triangles, using W class budgets.
        for v in range(h):
            typ=cls[v]
            if typ<8:
                if typ in (0,1,2,5):continue # already have the exact tight cap
                side,other=(A,B) if v in A else (B,A)
                it,ct,pt=self.I[v],self.C[v],self.PN[v]
                ownH=(s if v in A else t)-int(typ in (3,6));oppH=t if v in A else s
                ownE=u+z if v in A else 0;oppE=0 if v in A else u+z
                counts=(it,ct,pt);caps=[]
                for i,c,e in product(*(range(len(C)+1) for C in counts)):
                    if c<i+int(v in B) or c+e<3 or ((i+e>=2)!=(typ in (3,6))):continue
                    if v in A:
                        if c==i and i<u+z:cap=0
                        else:cap=min(comb(i+c+e,2),i*c+ebound(i,ownH,ownE,e,1,u+z if c==i else 0)+ebound(c,oppH,oppE,e,0)+comb(e,2))
                    else:
                        if typ==6 and (a+u+z==0 or (c==i+1 and not a)):cap=0
                        else:cap=min(comb(i+c+e,2),i*c+ebound(i,ownH,0,e,1)+ebound(c,oppH,0 if c==i+1 else oppE,e,0,0,(2 if c==i+1 else 1) if typ==6 else 0)+comb(e,2))
                    caps.append(((i,c,e),cap))
            else:
                counts=(F.total([self.edge(v,x) for x in A]),F.total([self.edge(v,x) for x in B]),F.total([self.edge(v,x) for x in P if x!=v]));caps=[]
                for i,c,e in product(*(range(len(C)+1) for C in counts)):
                    if e<1:continue
                    cap=1+min(comb(i+c+e,2),i*c+ebound(i,s,u+z,e,1)+ebound(c,t,0,e,1)+comb(e,2))
                    caps.append(((i,c,e),cap))
            eqs=[[F.eq(C,k) for k in range(len(C)+1)] for C in counts]
            for vals,cap in caps:
                if cap<len(self.tau[v]):F.add(*(-eqs[j][k] for j,k in enumerate(vals)),F.le(self.tau[v],cap))
        # All alternative cuts obtained by flipping at most 'flips' vertices.
        for k in range(1,flips+1):
            for X in combinations(W,k):self.add_cut(set(A)^set(X))
        # Unit sets close to either side. The family is a subset of all q+1 sets;
        # any actual failure must satisfy these constraints, so a refutation is safe.
        for U in combinations(range(len(self.units)),q+1):
            na=sum(v in A for v in U);nb=sum(v in B for v in U)
            if q-na<=near or q-1-nb<=near:self.add_set(U)
    def add_cut(self,S):
        F=self.F;W=self.W;q=self.q
        S=set(S)
        if 0 in S:S=set(W)-S
        mask=sum(1<<v for v in S)
        if mask in self.cutseen:return
        self.cutseen.add(mask)
        alt={uv for uv in combinations(W,2) if (uv[0] in S)!=(uv[1] in S)}
        if alt==self.basecut:return
        lhs=F.total([self.E[e] for e in sorted(self.basecut-alt)])
        rhs=F.total([self.E[e] for e in sorted(alt-self.basecut)])
        F.require_ge(lhs,rhs,int(max(len(S),len(W)-len(S))>q))
    def add_set(self,U):
        U=tuple(U);assert len(U)==self.q+1
        if U in self.Sseen:return
        self.Sseen.add(U);F=self.F
        S=set(v for j in U for v in self.units[j]);outside=set(range(self.h))-S
        fail=[]
        for v in sorted(S):
            if v<self.w:
                orig_out=set(self.B if v in self.A else self.A)|set(self.P)
                lost=len(orig_out&S)
                lower=2 if self.cls[v] in (0,1,2,5) else 3
                if lower-lost>=2:continue
            witness=F.var();fail.append(witness)
            ls=[self.edge(v,x) for x in sorted(outside)]
            if v<self.w:
                for x,y in combinations(ls,2):F.add(-witness,-x,-y)
            else:
                for x in ls:F.add(-witness,-x)
        F.add(*fail)

if __name__=='__main__':
 h,m=map(int,sys.argv[1:3]);prof=tuple(map(int,sys.argv[3].split(',')));out=sys.argv[4]
 M=Sparse(h,m,prof,int(sys.argv[5]) if len(sys.argv)>5 else 2,int(sys.argv[6]) if len(sys.argv)>6 else 2);M.F.dimacs(out)
 print('MODEL',h,m,prof,'vars',M.F.n,'clauses',len(M.F.finish()),'sets',len(M.Sseen),'cuts',len(M.cutseen))
