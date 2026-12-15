"""Local KKW score bounds for articulation blocks with at most two deficits."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from cap22_profiles109 import Complement,up,down,chord,leaf,floor,prob,non_twin,SLOPES
from laminar109 import weighted

class Local:
    def __init__(self,ordinary,flags=(),rootdeg=0,refine=None,generic=False):
        self.generic=generic
        self.ordinary=tuple(ordinary);self.m=m=len(ordinary);self.k=rootdeg
        self.flags=tuple(flags) if rootdeg else (0,)*m
        assert sum(self.flags)==rootdeg
        self.dc=tuple(m-1-(d-f) for d,f in zip(ordinary,self.flags))
        assert min(self.dc)>=0
        self.core=Complement(self.dc);self.refine=refine
        self.sub=None
        if refine:
            v,neigh=refine;self.v=v;self.neigh=frozenset(neigh);self.idx=tuple(i for i in range(m) if i!=v)
            self.sub=Complement(tuple(self.dc[i]-1+int(i in neigh) for i in self.idx))
            if not self.sub.connected_by_spectrum:self.sub=None
        self.d=tuple(d-f for d,f in zip(ordinary,self.flags))
        self.D=self.ordinary+((rootdeg,) if rootdeg else ())
        self.n=len(self.D)
    def energy(self,x):
        v=self.core.energy(x)
        if self.sub is not None:
            h=x[self.v];q=F(h,self.d[self.v]);y=tuple(x[i]+(q if i in self.neigh else 0) for i in self.idx)
            v=min(v,up(h*h/self.d[self.v]+self.sub.energy(y)))
        return v
    @lru_cache(None)
    def eupper(self,i,j):
        a=self.core.edge(i,j)
        if self.sub is not None:
            if self.v not in (i,j):a=min(a,self.sub.edge(self.idx.index(i),self.idx.index(j)))
            elif (j if i==self.v else i) in self.neigh:
                x=tuple(F(int(l==i)-int(l==j)) for l in range(self.m));a=min(a,self.energy(x))
        return a
    @lru_cache(None)
    def low(self,i,j):
        a=floor(self.D[i],self.D[j])
        if self.D[i]==self.D[j]==8 and i<self.m and j<self.m:
            t=abs(self.flags[i]-self.flags[j])
            if self.refine and self.v not in (i,j):
                x=int(i in self.neigh)-int(j in self.neigh);y=self.flags[i]-self.flags[j];t=(abs(x)+abs(y)+abs(x+y))//2
            a=max(a,non_twin(t))
        return a
    def knownpool(self,i):
        known=();pool=tuple(j for j in range(self.m) if i!=j)
        if self.refine:
            if i==self.v:known=tuple(self.neigh);pool=()
            else:known=(self.v,) if i in self.neigh else ();pool=tuple(j for j in pool if j!=self.v)
        return known,pool
    def upper(self,i,j):
        if j==self.m:
            x=tuple(F(int(h==i))-F(self.flags[h],self.k) for h in range(self.m))
            return min(F(1),up(F(1,self.k)+self.energy(x)))
        return self.eupper(i,j)
    def lowtrace(self,i):
        known,pool=self.knownpool(i);l=sum(self.low(i,j) for j in known)+sum(sorted(self.low(i,j) for j in pool)[:self.d[i]-len(known)])
        if self.flags[i]:l+=self.low(i,self.m)
        return l
    def cutbase(self):
        if self.generic:return up(F(self.n-1,7)+weighted(tuple(sorted(self.D)),floor=1))
        # Every nontrivial cut <=6 must be the two exceptional vertices:
        # sizes >=3 and <=floor(n/2)<=7 have >=8 by degree/simplicity,
        # and a pair with an ordinary vertex has >=8. Verify this explicitly.
        from laminar109 import boundary
        from collections import Counter
        from itertools import product
        cs=Counter(self.D);ds=tuple(sorted(cs));full=tuple(cs[d] for d in ds)
        special=[i for i,d in enumerate(self.D) if d!=8]
        for t in product(*(range(c+1) for c in full)):
            if not 2<=sum(t)<=self.n//2:continue
            comp=tuple(a-b for a,b in zip(full,t));lb=max(2,boundary(t,ds),boundary(comp,ds))
            if lb<8:assert sum(t)==2 and sum(t[:-1])==2 and len(special)==2,(self.D,t,lb)
        z=F(self.n-1,7)+weighted(tuple(sorted(self.D)),floor=8)
        if len(special)==2:
            i,j=special;assert j==self.m or self.k==0
            # Only present edge root-to-defect is fixed, else allow both.
            xs=(self.flags[i],) if j==self.m else (0,1)
            add=F(0)
            for e in xs:
                c=self.D[i]+self.D[j]-2*e
                if c>=8:continue
                mu=(self.D[i]-e)*floor(self.D[i],8)+(self.D[j]-e)*floor(self.D[j],8)
                add=max(add,(F(2,c)-F(1,4))*prob(c,mu))
            z+=add
        return up(z)
    def bound(self):
        base=self.cutbase()+sum(leaf(self.D[i],self.lowtrace(i)) for i in range(self.m))
        if self.k:
            ri=[i for i,x in enumerate(self.flags) if x];rl=sum(self.low(i,self.m) for i in ri);rh=sum(self.upper(i,self.m) for i in ri)
            rh=min(rh,F(self.n-1))
            if self.k==2:
                i,j=ri;Rhi=self.energy(tuple(F(int(l==i)-int(l==j)) for l in range(self.m)))
                Rlo=floor(self.d[i],self.d[j])
                rl=max(rl,2*down((1+Rlo)/(2+Rlo)));rh=min(rh,2*up((1+Rhi)/(2+Rhi)))
            assert rl<=rh
        best=None
        for s in SLOPES:
            z=base+F(self.n-1)*s
            for i in range(self.m):
                known,pool=self.knownpool(i)
                def q(j):
                    lo=self.low(i,j);hi=max(lo,self.upper(i,j));return chord(lo,hi,s)
                z+=(sum(q(j) for j in known)+sum(sorted((q(j) for j in pool),reverse=True)[:self.d[i]-len(known)]))/2
            if self.k:
                if self.k==2:rt=max(mu*mu/2-s*mu+leaf(self.k,mu) for mu in (rl,rh))
                elif self.k==1:
                    rt=1-s+F(2)-F(1,7)
                else:
                    rt=min(sum(chord(self.low(i,self.m),max(self.low(i,self.m),self.upper(i,self.m)),r) for i in ri)+max((r-s)*mu+leaf(self.k,mu) for mu in (rl,rh)) for r in SLOPES)
                z+=rt
            best=z if best is None else min(z,best)
        return up(best)/3


def articulation(A,B):
    """Return local bounds for the only concentrated-port patterns; None otherwise."""
    K=A.K;k=A.k
    if K in A.bs:
        # all ports at one ordinary vertex u in rooted A. The other block is B+u.
        u=A.bs.index(K);assert max(B.bs)==1
        return (Local(tuple(8-b for b in A.bs),A.flags,k),Local((8,)*B.m,B.bs,K))
    if K in B.bs and A.b0==0:
        # all ports at u in free B. Rooted A gains u, degree K, root remains k.
        # Complement of A+u differs by one ordinary vertex; root flags extend with zero.
        assert max(A.bs)==1
        return (Local((8,)*A.m+(K,),A.flags+(0,),k),Local((8,)*(B.m-1),(1,)*(8-K)+(0,)*(B.m-1-(8-K)),8-K))
    if k==2 and A.b0==1 and K-1 in A.bs and sum(A.flags)==1 and A.flags[A.bs.index(K-1)]:
        # u articulation; A ordinary core has u degree 8-K. B+u+root block
        # u connects to K-1 ports; root to its own port and u; may share a port.
        u=A.bs.index(K-1);large=Local(tuple(8-K if i==u else 8 for i in range(A.m)))
        ans=[]
        for j,b in enumerate(B.bs):
            if b and max(x-int(i==j) for i,x in enumerate(B.bs))<=1:
                # after adding u, every B ordinary has degree 8; u has degree K.
                flags=tuple(int(i==j) for i in range(B.m))+(1,)
                ans.append((large,Local((8,)*B.m+(K,),flags,2)))
        return ans
    return None

