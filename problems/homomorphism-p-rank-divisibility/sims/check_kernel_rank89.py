#!/usr/bin/env python3
"""Literal finite group, endomorphism and cocycle calculations for kernel-rank bounds.
Uses NumPy only for modular row reduction; no group/cohomology software.
The cocycle matrices come directly from the Cayley graph equations.
"""
from itertools import product
from collections import Counter
from math import ceil
import numpy as np


def vp(a,p):
    v=0
    assert a>0
    while a%p==0:
        a//=p; v+=1
    return v


def rankmod(A,p):
    A=np.asarray(A,dtype=np.int64)%p
    r=0
    for j in range(A.shape[1]):
        piv=np.flatnonzero(A[r:,j])
        if not len(piv): continue
        i=r+int(piv[0]); A[[r,i]]=A[[i,r]]
        A[r]=A[r]*pow(int(A[r,j]),-1,p)%p
        A[r+1:]=(A[r+1:]-A[r+1:,j:j+1]*A[r])%p
        r+=1
        if r==A.shape[0]: break
    return r


class Group:
    def __init__(self,name,p,coords,mul,gens):
        self.name=name; self.p=p; self.n=len(coords)
        idx={a:i for i,a in enumerate(coords)}
        self.T=[[idx[mul(a,b)] for b in coords] for a in coords]
        self.gens=[idx[g] for g in gens]; self.d=len(gens)
        self.inv=[row.index(0) for row in self.T]
        self.tree=self.wordtree(self.gens)
        assert len(self.tree)==self.n-1
        self.orders=[]
        for a in range(self.n):
            b=a; k=1
            while b: b=self.T[b][a]; k+=1
            self.orders.append(k)
        self.center=frozenset(a for a in range(self.n) if all(self.T[a][b]==self.T[b][a] for b in self.gens))
        self.derived=self.closure([self.comm(a,b) for a in range(self.n) for b in self.gens])

    def comm(self,a,b):
        T=self.T
        return T[T[T[self.inv[a]][self.inv[b]]][a]][b]

    def power(self,a,k):
        x=0
        for _ in range(k): x=self.T[x][a]
        return x

    def wordtree(self,gens):
        seen={0}; queue=[0]; tree=[]
        for g in queue:
            for i,a in enumerate(gens):
                b=self.T[g][a]
                if b not in seen:
                    seen.add(b); queue.append(b); tree.append((b,g,i))
        return tree

    def closure(self,gens):
        return frozenset([0]+[b for b,g,i in self.wordtree(list(gens))])

    def subgroups(self):
        unit=frozenset([0]); seen={unit}; queue=[(unit,())]
        for H,gs in queue:
            for a in range(1,self.n):
                if a in H: continue
                hs=gs+(a,); K=self.closure(hs)
                if K not in seen:
                    seen.add(K); queue.append((K,hs))
        return seen

    def normals(self):
        return sorted([K for K in self.subgroups() if all(self.T[self.T[self.inv[g]][k]][g] in K for g in self.gens for k in K)],key=lambda K:(len(K),tuple(sorted(K))))

    def dr(self,K):
        phi=self.closure([self.power(a,self.p) for a in K]+[self.comm(a,b) for a in K for b in K])
        return vp(len(K)//len(phi),self.p)

    def endos(self):
        T=self.T; res=[]
        for tup in product(*[[x for x in range(self.n) if self.orders[g]%self.orders[x]==0] for g in self.gens]):
            f=[0]*self.n
            for b,g,i in self.tree: f[b]=T[f[g]][tup[i]]
            if any(f[T[g][a]]!=T[f[g]][tup[i]] for g in range(self.n) for i,a in enumerate(self.gens)): continue
            K=frozenset(g for g in range(self.n) if f[g]==0)
            res.append((K,frozenset(f),tuple(f)))
        return res

    def quotient_perms(self,K):
        coset=[-1]*self.n; reps=[]
        for g in range(self.n):
            if coset[g]!=-1: continue
            k=len(reps); reps.append(g)
            for x in K: coset[self.T[g][x]]=k
        return [[coset[self.T[g][x]] for x in reps] for g in range(self.n)]

    def cocycle_dim(self,actions):
        t=actions[0].shape[0]; D=t*self.d; p=self.p
        vals=np.zeros((self.n,t,D),dtype=np.int64)
        for b,g,i in self.tree:
            vals[b]=vals[g]; vals[b,:,i*t:(i+1)*t]+=actions[g]
        rows=[]
        for g in range(self.n):
            for i,a in enumerate(self.gens):
                A=vals[self.T[g][a]]-vals[g]; A[:,i*t:(i+1)*t]-=actions[g]
                rows.append(A)
        return D-rankmod(np.vstack(rows),p)

    def module_tests(self,K):
        perms=self.quotient_perms(K); q=len(perms[0]); p=self.p; dK=self.dr(K)
        # Matrices act on columns: left-translation permutation basis.
        I=np.eye(q,dtype=np.int64)
        regular=[I[a,:].T for a in perms]
        assert self.cocycle_dim(regular)==q+dK-1
        checks=1
        if q>1:
            # Augmentation ideal, basis e_i-e_last; quotient by invariant line.
            aug=[(A[:-1,:-1]-A[:-1,-1:])%p for A in regular]
            quo=[(A[:-1,:-1]-A[-1:,:-1])%p for A in regular]
            for actions in (aug,quo):
                t=q-1; z=self.cocycle_dim(actions)
                assert z>=t+ceil((dK-1)*t/q),(self.name,K,t,z,dK,q)
                checks+=1
        return checks


def two_gen(name,p,a,u,b):
    # <y,x | y^(p^a)=1, x^p=y^b, xyx^-1=y^u>.
    m=p**a
    return Group(name,p,list(product(range(m),range(p))),lambda v,w:((v[0]+pow(u,v[1],m)*w[0]+b*((v[1]+w[1])//p))%m,(v[1]+w[1])%p),[(1,0),(0,1)])


def heis(p):
    return Group('Heisenberg-'+str(p),p,list(product(range(p),repeat=3)),lambda a,b:((a[0]+b[0])%p,(a[1]+b[1])%p,(a[2]+b[2]+a[0]*b[1])%p),[(1,0,0),(0,1,0)])


def direct_d8_c2():
    return Group('D8xC2',2,list(product(range(4),range(2),range(2))),lambda a,b:((a[0]+(-1)**a[1]*b[0])%4,(a[1]+b[1])%2,(a[2]+b[2])%2),[(1,0,0),(0,1,0),(0,0,1)])


def class2_order32():
    return Group('Class2-derived-C2^2',2,list(product(range(2),repeat=5)),lambda a,b:tuple((a[i]+b[i]+(a[0]*b[i-2] if i>=3 else 0))%2 for i in range(5)),[(1,0,0,0,0),(0,1,0,0,0),(0,0,1,0,0)])


def main():
    groups=[two_gen('D8',2,2,3,0),two_gen('Q8',2,2,3,2),two_gen('D16',2,3,7,0),two_gen('Q16',2,3,7,4),two_gen('SD16',2,3,3,0),heis(3),two_gen('Modular27',3,2,4,0),direct_d8_c2(),class2_order32()]
    allK=allmaps=allmod=allorbits=alltrans=0
    for G in groups:
        p,n=G.p,G.n
        normals=G.normals(); dr={K:G.dr(K) for K in normals}
        E=G.endos(); A=[f for K,Q,f in E if len(K)==1]; c=vp(len(A),p)
        a={K:vp(len(A)//sum(all(G.T[G.inv[g]][f[g]] in K for g in G.gens) for f in A),p) for K in normals}
        Z1=frozenset(z for z in G.center if G.orders[z]<=p)
        phi=G.closure([G.power(g,p) for g in range(n)]+list(G.derived)); m=G.dr(frozenset(range(n)))-vp(len(G.closure(list(phi)+list(Z1)))//len(phi),p)
        for K in normals:
            # Quotient center and central transvection bound.
            q=n//len(K)
            zq=sum(all(G.comm(g,h) in K for h in G.gens) for g in range(n))//len(K)
            assert a[K]>=vp(q//zq,p)
            assert a[K]>=m*vp(len(Z1)//len(Z1&K),p)
        B=min(a[K]+int(dr[K]>=2) for K in normals if len(K)>1)
        noncyclic_center=G.dr(G.center)>=2; noncyclic_derived=G.dr(G.derived)>=2
        if noncyclic_center or noncyclic_derived: assert B>=1
        mc=sum(len(K)==n//p and dr[K]==1 for K in normals)
        # Direct endomorphism sum of exact regular-quotient cocycle counts.
        # Group identical exponents first to keep the arithmetic compact.
        for L in sorted({max(1,c-1),c,c+1}):
            r=L*n
            sums=Counter(r+(r//(n//len(K)))*(dr[K]-1) for K,Q,f in E)
            z=vp(sum(mul*p**ex for ex,mul in sums.items()),p)
            v=r-L+c
            assert z>=r+min(B,c-L)
            if L>c or (L==c-1 and (noncyclic_center or noncyclic_derived)):
                assert z==v
            if L==c and z!=v:
                assert mc%p
            alltrans+=1
        for ap in (1,2,3,c*n//p):
            r=ap*p
            z=vp(p**(G.d*r)+(p-1)*sum(p**(r+ap*(dr[K]-1)) for K in normals if len(K)==n//p),p)
            if mc%p: assert z==r
            alltrans+=1
        num_mod=sum(G.module_tests(K) for K in normals)
        allK+=len(normals); allmaps+=len(E); allmod+=num_mod; allorbits+=len(A)*len(normals)
        print(f'{G.name}: |P|={n}, Aut={len(A)}, c={c}, B={B}, cyclic-max={mc}, normal={len(normals)}, endos={len(E)}, cocycle matrices={num_mod}: PASS',flush=True)
    print(f'PASS: {len(groups)} groups, {allK} normal kernels, {allmaps} literal endomorphisms, {allorbits} automorphism/kernel tests, {allmod} independent cocycle-matrix checks, {alltrans} exact witness valuations')


if __name__=='__main__': main()
