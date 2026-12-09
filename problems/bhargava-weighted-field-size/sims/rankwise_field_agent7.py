#!/usr/bin/env python3
"""Independent exact regression for strict marginal-tree rank matroid criterion."""
from itertools import combinations, product
from functools import lru_cache
from random import Random

@lru_cache(None)
def subsets(n,k):
    return tuple(sum(1<<i for i in I) for I in combinations(range(n),k))

def cols(mask,n):
    return [i for i in range(n) if (mask>>i)&1]

def nonzero_det(rows,mask,n,q):
    I=cols(mask,n); k=len(rows)
    a=[[r[i] for i in I] for r in rows]
    for i in range(k):
        p=next((j for j in range(i,k) if a[j][i]),None)
        if p is None: return False
        a[i],a[p]=a[p],a[i]
        u=pow(a[i][i],-1,q)
        for j in range(i+1,k):
            v=a[j][i]*u%q
            for t in range(i+1,k): a[j][t]=(a[j][t]-v*a[i][t])%q
    return True

@lru_cache(None)
def all_matroids(n,k,q):
    # Every rank-k row space has one RREF matrix, hence this is exhaustive.
    ans=set(); count=0
    for piv in combinations(range(n),k):
        free=[(i,j) for i in range(k) for j in range(piv[i]+1,n) if j not in piv]
        a=[[int(j==piv[i]) for j in range(n)] for i in range(k)]
        for z in product(range(q),repeat=len(free)):
            for (i,j),v in zip(free,z): a[i][j]=v
            ans.add(frozenset(S for S in subsets(n,k) if nonzero_det(a,S,n,q)))
            count+=1
    return ans,count

def uniform(q,r,b):
    # For q=2,3, projective line and dual minors suffice to exclude
    # all larger nontrivial uniform matroids. U_2,4 over F3 exists.
    return min(r,b-r)<=1 or b<=q+1

class Node:
    def __init__(self,children=None,w=None,delta=0):
        self.children=children or []
        self.w=w
        self.delta=delta
    def fill(self,leaf_counter):
        if not self.children:
            self.mask=1<<leaf_counter[0]; leaf_counter[0]+=1
            self.A=[self.w]; self.B=[]; self.blocks=[];return
        for c in self.children:c.fill(leaf_counter)
        self.mask=sum(c.mask for c in self.children)
        self.B=sorted((x for c in self.children for x in c.A),reverse=True)
        self.A=[x+self.delta*j for j,x in enumerate(self.B)]
        self.blocks=[]
        i=0
        while i<len(self.B):
            j=i+1
            while j<len(self.B) and self.B[j]==self.B[i]: j+=1
            self.blocks.append((i,j-i,self.B[i]));i=j
    def value(self,S):
        if not self.children:return self.w if S&self.mask else 0
        k=(S&self.mask).bit_count()
        return self.delta*k*(k-1)//2+sum(c.value(S) for c in self.children)
    def nodes(self):
        yield self
        for c in self.children:yield from c.nodes()

def randtree(rng,n,root=True):
    if n==1:return Node(w=rng.randint(-2,2))
    cuts=sorted(rng.sample(range(1,n),rng.randint(1,min(3,n-1))))
    sizes=[b-a for a,b in zip([0]+cuts,cuts+[n])]
    return Node([randtree(rng,s,False) for s in sizes],delta=0 if root else -rng.randint(1,3))

def predict(v,I,q):
    I=sorted(set(I)); assert len(I)<=2 and I[-1]-I[0]<=1
    if not v.children:return True
    ok=True
    for l,b,t in v.blocks:
        J=sorted(set(min(b,max(0,k-l)) for k in I))
        if len(J)==1:ok &= uniform(q,J[0],b)
        else:ok &= uniform(q,J[-1],b+1)
    # For a child, entries above cutoff are fixed; at most one entry
    # is tied at cutoff. Any subset of the boundary block is possible.
    for c in v.children:
        C=set()
        for k in I:
            if k==0:C.add(0);continue
            t=v.B[k-1]; l=sum(x>t for x in v.B);b=sum(x==t for x in v.B)
            j=k-l;a=sum(x>t for x in c.A);e=int(t in c.A)
            assert c.A.count(t)<=1
            if e and j<b:C.update((a,a+1))
            else:C.add(a+e)
        ok &= predict(c,C,q)
    return ok

def check(seed=20261204):
    rng=Random(seed); cases=0; expos=0; checks=0; mismatch=0
    for q,nmax in [(2,6),(3,5)]:
        for n in range(1,nmax+1):
            for k in range(n+1):
                reps,count=all_matroids(n,k,q)
                print(f'F{q} n={n} rank={k}: {count} RREF spaces, {len(reps)} distinct matroids')
            for it in range(160):
                v=randtree(rng,n);v.fill([0]);cases+=1
                for k in range(n+1):
                    ss=subsets(n,k); best=max(v.value(s) for s in ss)
                    bases=frozenset(s for s in ss if v.value(s)==best)
                    for u in v.nodes():
                        I=set((s&u.mask).bit_count() for s in bases)
                        assert len(I)<=2 and max(I)-min(I)<=1
                        expos+=1
                    actual=bases in all_matroids(n,k,q)[0]; pred=predict(v,{k},q)
                    assert actual==pred,(q,n,k,bases,pred,actual)
                    checks+=1
    print('PASS',cases,'trees,',checks,'individual rank representability decisions,',expos,'subtree exposure checks')

if __name__=='__main__':check()
