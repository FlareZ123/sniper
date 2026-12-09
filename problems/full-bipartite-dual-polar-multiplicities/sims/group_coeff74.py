#!/usr/bin/env python3
"""Binary symplectic coupled group-algebra closure; optional literal checks."""
from itertools import combinations, combinations_with_replacement
import argparse

def spaces(d,k):
    for piv in combinations(range(d),k):
        cells=[(i,j) for i,a in enumerate(piv) for j in range(a+1,d) if j not in piv]
        for x in range(1<<len(cells)):
            b=[1<<j for j in piv]
            for i,(r,c) in enumerate(cells):b[r]|=((x>>i)&1)<<c
            yield tuple(b)

def coeff(u,v,d):
    return sum((((u>>i&1)&(v>>j&1))^(((u>>j&1)&(v>>i&1)) if i!=j else 0))<<a
               for a,(i,j) in enumerate(combinations_with_replacement(range(d),2)))

def restrict_masks(W,d):return [coeff(u,v,d) for i,u in enumerate(W) for v in W[i:]]
def restrict_bits(v,masks):return sum(((v&w).bit_count()%2)<<i for i,w in enumerate(masks))

def coordinates(U,W):
    piv=[(w&-w).bit_length()-1 for w in W]
    result=tuple(sum(((u>>j)&1)<<i for i,j in enumerate(piv)) for u in U)
    for u,x in zip(U,result):
        v=0
        for i,w in enumerate(W):
            if x>>i&1:v^=w
        if v!=u:return None
    return result

def null_basis(rows,m):
    a=list(rows);piv=[];r=0
    for j in range(m):
        k=next((k for k in range(r,len(a)) if a[k]>>j&1),None)
        if k is None:continue
        a[r],a[k]=a[k],a[r]
        for k in range(len(a)):
            if k!=r and a[k]>>j&1:a[k]^=a[r]
        piv.append(j);r+=1
    return [(1<<j)^sum(((a[i]>>j)&1)<<t for i,t in enumerate(piv)) for j in range(m) if j not in piv]

class Ring:
    def __init__(self,m):
        self.n=1<<m;self.mask=(1<<self.n)-1
        self.low=[]
        for i in range(m):
            s=1<<i
            self.low.append(self.mask//((1<<s)+1))
    def translate(self,z,v):
        while v:
            t=v&-v;i=t.bit_length()-1;v^=t
            z^=(z&self.low[i])<<(1<<i)
        return z
    def norm(self,B):
        z=1
        for v in B:z^=self.translate(z,v)
        return z

class Model:
    def __init__(self,D):
        self.D=D;self.sp=[W for k in range(D+1) for W in spaces(D,k)]
        self.dim=[len(W) for W in self.sp];self.m=[i*(i+1)//2 for i in self.dim]
        self.rings={m:Ring(m) for m in set(self.m)}
        self.off=[];self.N=0
        for m in self.m:self.off.append(self.N);self.N+=1<<m
        self.masks=[restrict_masks(W,D) for W in self.sp];self.M=D*(D+1)//2
        self.res=[[restrict_bits(1<<a,mask) for a in range(self.M)] for mask in self.masks]
        self.anc=[]
        for T,m in zip(self.sp,self.m):
            d={}
            for h,H in enumerate(self.sp):
                X=coordinates(H,T)
                if X is not None:d[h]=self.rings[m].norm(null_basis(restrict_masks(X,len(T)),m))
            self.anc.append(d)
    def seed(self,s,k):
        out=0;i=self.dim[s]
        for t,j in enumerate(self.dim):
            twice=i+j-k
            if twice<0 or twice%2:continue
            h=twice//2
            if h>min(i,j):continue
            v=0
            for u,norm in self.anc[t].items():
                if self.dim[u]==h and u in self.anc[s]:v^=norm
            out^=v<<self.off[t]
        return out
    def multiply(self,z,a):
        out=0
        for m,o,rs in zip(self.m,self.off,self.res):
            ring=self.rings[m];v=(z>>o)&ring.mask
            if v and rs[a]:out^=(ring.translate(v,rs[a])^v)<<o
        return out
    def coefficient_rank(self,k):
        piv={};queue=[]
        def add(z):
            while z:
                i=z.bit_length()-1
                if i in piv:z^=piv[i]
                else:piv[i]=z;queue.append(z);return
        for s in range(len(self.sp)):add(self.seed(s,k))
        seedrank=len(piv)
        for z in queue:
            for a in range(self.M):add(self.multiply(z,a))
        return len(piv),seedrank
    def literal_ranks(self):
        rows=[0]*self.N
        for t,T in enumerate(self.sp):
            j=len(T)
            if not j:continue
            for s,U in enumerate(self.sp):
                if len(U)!=j-1:continue
                X=coordinates(U,T)
                if X is None:continue
                masks=restrict_masks(X,j)
                for v in range(1<<self.m[t]):
                    a=self.off[t]+v;b=self.off[s]+restrict_bits(v,masks)
                    rows[a]^=1<<b;rows[b]^=1<<a
        def rank(vs):
            piv={}
            for x in vs:
                while x:
                    j=x.bit_length()-1
                    if j in piv:x^=piv[j]
                    else:piv[j]=x;break
            return len(piv)
        B=[1<<i for i in range(self.N)];out=[self.N]
        for k in range(1,2*self.D+2):
            C=[]
            for x in rows:
                y=0
                while x:
                    a=x&-x;x^=a;y^=B[a.bit_length()-1]
                C.append(y)
            B=C;out.append(rank(B))
        return out

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('D',nargs='*',type=int,default=[1,2,3,4]);ap.add_argument('--no-literal',action='store_true');args=ap.parse_args()
    for D in args.D:
        m=Model(D);r=[];s=[]
        for k in range(2*D+2):
            a,b=m.coefficient_rank(k);r.append(a);s.append(b)
        if not args.no_literal:assert r==m.literal_ranks(),(D,r,m.literal_ranks())
        print('D',D,'N',m.N,'projection seeds',len(m.sp),'ranks',r,'seed ranks',s,'Jordan counts',[r[k-1]-2*r[k]+(r[k+1] if k+1<len(r) else 0) for k in range(1,len(r))],flush=True)
