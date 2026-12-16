#!/usr/bin/env python3
"""Exact diagnostic for the modular-cycle core theorem; no floating point."""
from collections import Counter, deque
from itertools import combinations_with_replacement, permutations
from math import gcd
from random import Random


def cycle(v):
    return list(zip(v, v[1:] + v[:1]))


def bounded_bezout(v):
    g=gcd(*v); j0=next(j for j,z in enumerate(v) if z); mod=abs(v[j0])
    target=g%mod; prev={0:None}; queue=deque([0])
    while target not in prev:
        x=queue.popleft()
        for j,z in enumerate(v):
            for sign in (-1,1):
                y=(x+sign*z)%mod
                if y not in prev:
                    prev[y]=(x,j,sign); queue.append(y)
    co=[0]*len(v); x=target
    while x:
        x,j,sign=prev[x]; co[j]+=sign
    value=sum(a*b for a,b in zip(v,co))
    co[j0]+=(g-value)//v[j0]
    assert sum(a*b for a,b in zip(v,co))==g
    assert sum(map(abs,co))<=2*max(map(abs,v))+1
    return g,co


def ceildiv(a,b):
    return -(-a//b)


class Core:
    def __init__(self, P, Q, k):
        self.P, self.Q, self.k = P, Q, k
        self.W = W = sum(a for a,b in P)
        self.T = T = sum(a for a,b in Q)
        assert W == sum(b for a,b in P) and T == sum(b for a,b in Q)
        assert all(a > 0 and b > 0 for a,b in P+Q)
        B = max(max(a,b) for a,b in P+Q)
        self.B = B
        self.j0 = j0 = next(j for j,(a,b) in enumerate(P) if a == 1)
        self.j1 = next(j for j,(a,b) in enumerate(P) if b == 1)
        self.c = c = P[j0][1]
        assert c >= 2 and P[self.j1][0] >= 2
        self.d0, lam = bounded_bezout([b-c*a for a,b in P])
        d0 = self.d0
        assert d0 > 0 and gcd(c,d0) == 1
        self.inv = pow(c,-1,d0) if d0 > 1 else 0
        self.theta = theta = lam[:]
        theta[j0] -= sum(a*z for (a,b),z in zip(P,lam))
        assert sum(a*z for (a,b),z in zip(P,theta)) == 0
        assert sum(b*z for (a,b),z in zip(P,theta)) == d0
        assert max(map(abs,theta)) <= (B+1)*(2*B*B+1)
        self.delta = [b-c*a for a,b in Q]
        self.steps = [d0]+[(-self.inv*z)%d0 for z in self.delta]
        self.D, self.beta = bounded_bezout(self.steps)
        assert self.D == gcd(d0,*self.delta)
        self.buf = sum(abs(a)*b for a,b in zip(self.beta,self.steps))
        assert self.buf<=2*d0*d0+d0
        self.H = H = (k+1)*d0+T
        self.C = C = max(1, W-1+ceildiv(H+(c-1)*(W-1),d0)*max(map(abs,theta)))
        self.L0 = L0 = T+W*(k-1)*C
        self.L = L0+self.buf+k*d0
        self.G = G = self.L+k*d0
        J = max(G-1,W-1)
        R = max(G,T+W*(k-1)*J)
        loss = (k-1)*(B*G+G*(B-1)*(W-1))
        U = B*(B+1)//2
        self.s = max(1,ceildiv(k*(R+loss)-T,W),ceildiv(k*(U-1)+1-T,W))
        self.N = self.s*W+T
        self.good = (c-1)%self.D == 0
        self.edges = self.growth = self.moves = 0

    def allocate(self, alloc):
        A, B = [0]*self.k, [0]*self.k
        for (u,v),i in zip(self.Q,alloc):
            A[i] += u; B[i] += v
        return A,B

    def literal(self, counts, alloc):
        assert len(counts) == self.k and len(alloc) == len(self.Q)
        assert all(len(row) == len(self.P) and min(row) >= 0 for row in counts)
        assert all(sum(row[j] for row in counts)==self.s for j in range(len(self.P)))
        A,B = self.allocate(alloc)
        x = [A[i]+sum(a*z for (a,b),z in zip(self.P,row)) for i,row in enumerate(counts)]
        y = [B[i]+sum(b*z for (a,b),z in zip(self.P,row)) for i,row in enumerate(counts)]
        assert sum(x)==sum(y)==self.N
        assert all((v-self.c*u)%self.D==0 for u,v in zip(x,y))
        self.edges += 1
        return x,y

    def edge(self, x, y, alloc):
        A,B = self.allocate(alloc)
        r = max(range(self.k),key=lambda i:x[i])
        counts = [[0]*len(self.P) for _ in x]
        for i in range(self.k):
            if i==r: continue
            X,Y=x[i]-A[i],y[i]-B[i]
            if x[i]==0:
                assert X==Y==0
                continue
            assert x[i]>=self.L0 and y[i]>=self.L0 and abs(Y-X)<=self.H
            t,u=divmod(X,self.W); v=Y-t*self.W
            assert (v-self.c*u)%self.d0==0
            q=(v-self.c*u)//self.d0
            corr=[q*z for z in self.theta]; corr[self.j0]+=u
            assert max(map(abs,corr))<=self.C
            counts[i]=[t+z for z in corr]
        counts[r]=[self.s-sum(row[j] for row in counts) for j in range(len(self.P))]
        assert self.literal(counts,alloc)==(x,y)

    def nearby(self,x,alloc,right=True):
        A,B=self.allocate(alloc)
        K=[b-self.c*a for a,b in zip(A,B)]
        r=max(range(self.k),key=lambda i:x[i]); y=x[:]
        for i in range(self.k):
            if i==r or x[i]==0: continue
            target=self.c*x[i]+K[i] if right else self.inv*(x[i]-K[i])
            y[i]+=(target-x[i])%self.d0
        y[r]=self.N-sum(y[i] for i in range(self.k) if i!=r)
        assert min(y)>=0
        assert all((v-self.c*u-K[i])%self.d0==0 for i,(u,v) in enumerate(zip(x,y) if right else zip(y,x)))
        return y

    def transfer(self,x,p,q):
        assert self.good and x[p]>=self.L and x[q]>=self.L+self.D
        start=x[:]
        for j,(mult,step) in enumerate(zip(self.beta,self.steps)):
            if step==0: continue
            sign=1 if mult>=0 else -1
            for _ in range(abs(mult)):
                R=[q]*len(self.Q); S=R[:]
                if j: S[j-1]=p
                if sign<0: R,S=S,R
                y=self.nearby(x,R)
                z=x[:]; z[p]+=sign*step; z[q]-=sign*step
                self.edge(x,y,R); self.edge(z,y,S)
                x=z; self.moves+=1
        wanted=start[:]; wanted[p]+=self.D; wanted[q]-=self.D
        assert x==wanted
        return x

    def grow(self,x,right):
        """right=False: initial F side. End on left at a central content."""
        start=x[:]; r=max(range(self.k),key=lambda i:x[i]); alloc=[r]*len(self.Q)
        steps=0
        while any(0<a<self.G for a in x):
            j=self.j1 if right else self.j0
            counts=[[0]*len(self.P) for _ in x]
            for i,a in enumerate(x):
                if i==r: continue
                if a<self.G: t,u=0,a
                else: t,u=divmod(a,self.W)
                counts[i]=[t]*len(self.P); counts[i][j]+=u
            counts[r]=[self.s-sum(row[j] for row in counts) for j in range(len(self.P))]
            u,v=self.literal(counts,alloc)
            assert (v if right else u)==x
            x=u if right else v
            right=not right; steps+=1; self.growth+=1
            assert x[r]>=self.G and steps<=self.G
        if right:
            y=self.nearby(x,alloc,right=False)
            self.edge(y,x,alloc); x=y
        assert all((a==0)==(b==0) and (b==0 or b>=self.L) and (a-b)%self.D==0 for a,b in zip(start,x))
        return x


def modular_symmetry(weights):
    B=max(weights)
    for d in range(2,B*B):
        counts=Counter(a%d for a in weights)
        for c in range(2,d):
            if gcd(c,d)==1 and Counter(c*a%d for a in weights)==counts:
                return True
    return False


def literal_bad_pairing(weights):
    for other in set(permutations(weights)):
        c=other[weights.index(1)]
        d=gcd(*(b-c*a for a,b in zip(weights,other)))
        if d and (c-1)%d: return True
    return False


def main():
    rays=0
    for n in range(2,7):
        for w in combinations_with_replacement(range(1,5),n):
            if w[0]!=1: continue
            assert modular_symmetry(w)==literal_bad_pairing(w)
            rays+=1
    rng=Random(9120261207)
    cores=good=bad=edges=growth=moves=profiles=0
    # Include proper nontrivial residue classes and cores whose exceptional
    # slot occurs only once, not repeated in the growing base.
    cases=[(cycle([1,2]),cycle([2]),3), (cycle([1,3]),cycle([3]),4),
           (cycle([1,4,2]),[],3), (cycle([1,4,2]),cycle([3]),3)]
    for _ in range(250):
        B=rng.randrange(2,9); k=rng.randrange(2,6)
        v=[1]+rng.sample(list(range(2,B+1)),rng.randrange(1,B))
        P=cycle(v); Q=[]
        for _ in range(rng.randrange(0,5)):
            Q+=cycle(rng.sample(list(range(1,B+1)),rng.randrange(1,B+1)))
        cases.append((P,Q,k))
    for P,Q,k in cases:
        core=Core(P,Q,k); cores+=1
        if not core.good:
            assert core.D>1 and gcd(core.c,core.D)==1
            assert all((b-core.c*a)%core.D==0 for a,b in P+Q)
            assert modular_symmetry([a for a,b in P+Q]); bad+=1
            continue
        good+=1
        for trial in range(7):
            # Boundary profiles, zero support coordinates, and arbitrary
            # central profiles.  Each check constructs actual slot quotas.
            if trial<4:
                x=[rng.randrange(0,5) for _ in range(k-1)]; x+=[core.N-sum(x)]
                rng.shuffle(x)
            else:
                cuts=sorted([0,core.N]+[rng.randrange(core.N+1) for _ in range(k-1)])
                x=[b-a for a,b in zip(cuts,cuts[1:])]
            for side in [False,True]:
                y=core.grow(x,side); profiles+=1
                act=[i for i in range(k) if y[i]>0]
                for p in act:
                    for q in act:
                        if p!=q and y[q]>=core.L+core.D:
                            core.transfer(y,p,q)
        edges+=core.edges; growth+=core.growth; moves+=core.moves
    print(f"residue-multiset equivalences {rays}; cores {cores}, aligned {good}, modular failures {bad}; profiles {profiles}; literal edges {edges}, growth {growth}, elementary even moves {moves}: PASS")

if __name__ == '__main__': main()
