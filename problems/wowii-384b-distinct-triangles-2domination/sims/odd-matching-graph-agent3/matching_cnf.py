"""Exact necessary-condition CNF for the odd matching-marker residue of WOWII 384b.
All variables are deterministic; no solver imported. See proof for soundness.
"""
from itertools import combinations
from math import comb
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
        # |x| >= |y|+offset, where x and y are exact unary count outputs.
        for k in range(len(y)+1):self.add(-self.ge(y,k),self.ge(x,k+offset))
    def finish(self):return [(1,v) for v in range(2,self.n+1)]+self.cs
    def dimacs(self,path):
        cs=self.finish()
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(cs)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in cs)

class Model:
    def __init__(self,h,m,prof,all_sets=True,global_cut=True):
        self.h=h;self.m=m;self.q=q=(h+1)//2-m;self.w=w=h-2*m;assert w==2*q-1
        self.prof=prof;self.F=F=CNF();self.E={uv:F.var() for uv in combinations(range(h),2)}
        self.A=A=tuple(range(q));self.B=B=tuple(range(q,w));self.P=P=tuple(range(w,h));self.W=W=tuple(range(w))
        a,u,z,b,s,t=prof
        self.cls=cls=[k for k,n in enumerate([a,u,z,s,q-a-u-z-s,b,t,q-1-b-t,2*m]) for _ in range(n)]
        assert len(cls)==h and all(c<5 for c in cls[:q]) and all(5<=c<8 for c in cls[q:w])
        self.pairs=pairs=[(w+2*j,w+2*j+1) for j in range(m)]
        self.units=units=[(v,) for v in W]+pairs
        for x,y in pairs:F.add(self.edge(x,y))
        self.I=[];self.C=[];self.PN=[];self.ties=[]
        fixed=[(1,2,0),(1,1,1),(2,2,0),None,None,(1,2,0),None,None]
        for v in W:
            side,other=(A,B) if v in A else (B,A)
            il=[self.edge(v,x) for x in side if x!=v];cl=[self.edge(v,x) for x in other];pl=[self.edge(v,x) for x in P]
            it,ct,pt=F.total(il),F.total(cl),F.total(pl)
            self.I.append(it);self.C.append(ct);self.PN.append(pt)
            F.require_ge(ct,it,int(v in B))
            tie=F.AND(*(F.OR(-F.ge(ct,k),F.ge(it,k)) for k in range(1,len(ct)+1)))
            self.ties.append(tie)
            typ=cls[v]
            if fixed[typ] is not None:
                for cnt,k in zip((it,ct,pt),fixed[typ]):F.add(F.eq(cnt,k))
            else:
                F.add(F.ge(F.total(cl+pl,3),3))
                F.add(F.ge(F.total(il+pl,2),2) if typ in (3,6) else F.le(F.total(il+pl,2),1))
                if typ==6:
                    F.add(*(self.edge(v,x) for x in A if cls[x] in (0,1,2)))
                    # If B's cut margin is one, its guard must be strict.
                    for k in range(len(it)+1):
                        F.add(-F.eq(it,k),-F.eq(ct,k+1),*(self.edge(v,x) for x in A if cls[x]==0))
        for x,y in combinations(A,2):F.add(-self.ties[x],-self.ties[y],self.edge(x,y))
        # Degree-based exact triangle count using unary totalizer. Include every triangle;
        # tighten known small degree types via explicit safe caps.
        Ts=[[] for _ in range(h)];alltri=[]
        for x,y,z0 in combinations(range(h),3):
            tr=F.AND(self.edge(x,y),self.edge(x,z0),self.edge(y,z0))
            alltri.append(tr)
            for v in (x,y,z0):Ts[v].append(tr)
        self.tau=[]
        for v in range(h):
            typ=cls[v]
            if typ in (0,1,5):U=3
            elif typ==2:U=4 if u else 5 if z>=2 else 6
            elif typ==4 or typ==7:
                # i+e<=1, hence at most (size of opposite side)+1 neighbors.
                U=comb((len(B) if v in A else len(A))+1,2)
            else:U=comb(h-1,2)+(v in P)
            ts=F.total(Ts[v]+([F.T] if v in P else []),U+1);F.add(F.le(ts,U));ts=ts[:U]
            self.tau.append(ts);F.add(F.ge(ts,2))
        for x,y in combinations(range(h),2):
            X,Y=self.tau[x],self.tau[y]
            for r in range(2,min(len(X),len(Y))+1):F.add(-F.ge(X,r),-F.ge(Y,r),F.ge(X,r+1),F.ge(Y,r+1))
            if cls[x]==cls[y] and y==x+1 and y<w:
                # Sort equal-class vertices by triangle counts (distinct).
                F.require_ge(Y,X,1)
        # Sort each marked pair by triangle count, and pairs by smaller label.
        for x,y in pairs:F.require_ge(self.tau[y],self.tau[x],1)
        for (x,_),(y,_) in zip(pairs,pairs[1:]):F.require_ge(self.tau[y],self.tau[x],1)
        # Hall threshold constraints from h distinct integers >=2.
        for r in range(3,h+2):
            lo=h+2-r
            F.add(F.ge(F.total([F.ge(X,r) for X in self.tau],lo),lo))
        # Sum of high-only triangle incidences >= sum 2..h+1 minus 2m.
        need=(h*(h+3)//2-2*m+2)//3
        F.add(F.ge(F.total(alltri,need),need))
        # Every W maximum cut is balanced; enforce chosen cut globally maximal.
        if global_cut:
            base={uv for uv in combinations(W,2) if (uv[0] in A)!=(uv[1] in A)}
            for mask in range(1<<(w-1)):
                # Orient vertex 0 outside candidate side; every cut represented once.
                S={i+1 for i in range(w-1) if mask>>i&1}
                alt={uv for uv in combinations(W,2) if (uv[0] in S)!=(uv[1] in S)}
                if alt==base:continue
                lhs=F.total([self.E[e] for e in sorted(base-alt)])
                rhs=F.total([self.E[e] for e in sorted(alt-base)])
                F.require_ge(lhs,rhs,int(max(len(S),w-len(S))>q))
        self.Sseen=set()
        if all_sets:
            for U in combinations(range(len(units)),q+1):self.add_set(U)
    def edge(self,x,y):return self.E[min(x,y),max(x,y)]
    def add_set(self,U):
        U=tuple(U);assert len(U)==self.q+1
        if U in self.Sseen:return
        self.Sseen.add(U);F=self.F
        S=set(v for j in U for v in self.units[j]);outside=set(range(self.h))-S
        fail=[]
        for v in sorted(S):
            witness=F.var();fail.append(witness)
            ls=[self.edge(v,x) for x in sorted(outside)]
            if v<self.w:
                for x,y in combinations(ls,2):F.add(-witness,-x,-y)
            else:
                for x in ls:F.add(-witness,-x)
        F.add(*fail)

if __name__=='__main__':
    h,m=map(int,sys.argv[1:3]);prof=tuple(map(int,sys.argv[3].split(',')));out=sys.argv[4]
    M=Model(h,m,prof);M.F.dimacs(out)
    print('MODEL',h,m,prof,'vars',M.F.n,'clauses',len(M.F.finish()),'sets',len(M.Sseen))
