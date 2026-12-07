#!/usr/bin/env python3
"""Independent exact signed tensor-disk tests of the periodic differential.
G=(Z/p)^e, q=p^e, K=F_p[t]/f. Coordinates are base-p digits.
For each disk degree parity and vertical starting parity, solve the q-1
intermediate equations, then record the final scalar. Test u^p=0, exactness
of every intermediate word-degree orbit complex, and signed d*u=u*d.
No external libraries. Finite tests, not the general spectral-sequence proof.
"""
from itertools import product
from functools import lru_cache

class Field:
    def __init__(self,p,e,poly):
        self.p=p;self.e=e;self.q=p**e; self.poly=poly
        self.digits=[tuple((a//p**i)%p for i in range(e)) for a in range(self.q)]
        self.add_table=[[sum((x+y)%p*p**i for i,(x,y) in enumerate(zip(self.digits[a],self.digits[b]))) for b in range(self.q)] for a in range(self.q)]
        self.neg_table=[sum((-x)%p*p**i for i,x in enumerate(v)) for v in self.digits]
        self.mul_table=[[self._mul(a,b) for b in range(self.q)] for a in range(self.q)]
        self.inv_table=[0]+[next(b for b in range(1,self.q) if self.mul_table[a][b]==1) for a in range(1,self.q)]
    def _mul(self,a,b):
        p,e=self.p,self.e; c=[0]*(2*e-1)
        for i,x in enumerate(self.digits[a]):
            for j,y in enumerate(self.digits[b]): c[i+j]=(c[i+j]+x*y)%p
        for i in range(2*e-2,e-1,-1):
            for j,x in enumerate(self.poly):c[i-e+j]=(c[i-e+j]-c[i]*x)%p
        return sum(c[i]*p**i for i in range(e))
    def add(self,a,b):return self.add_table[a][b]
    def neg(self,a):return self.neg_table[a]
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):return self.mul_table[a][b]
    def inv(self,a):return self.inv_table[a]


def make_disk(p,e,poly,degree_parity):
    F=Field(p,e,poly); q=F.q
    masks=[[a for a in range(1<<q) if a.bit_count()==j] for j in range(q+1)]
    indexes=[{a:i for i,a in enumerate(L)} for L in masks]
    trans=[[F.add(a,p**i) for a in range(q)] for i in range(e)]
    sign=lambda x: 1 if x%2==0 else p-1
    def perm(a,i):
        b=0; odd=[]
        for pos in range(q):
            dest=trans[i][pos]
            bit=a>>pos&1
            b|=bit<<dest
            if (degree_parity if bit else 1-degree_parity):odd.append(dest)
        inv=sum(x>y for k,x in enumerate(odd) for y in odd[k+1:])
        return b,sign(inv)
    def dcol(a):
        out={}; parity=0
        for pos in range(q):
            if a>>pos&1:out[a^(1<<pos)]=sign(parity)
            parity^=(degree_parity if a>>pos&1 else 1-degree_parity)
        return out
    @lru_cache(None)
    def ucol(a):
        out={}
        for i in range(e):
            b,s=perm(a,i); c=p**i
            out[b]=F.add(out.get(b,0),F.mul(c,s))
            out[a]=F.sub(out.get(a,0),c)
        return {k:v for k,v in out.items() if v}
    def apply(col,v):
        out={}
        for a,x in v.items():
            for b,c in col(a).items():out[b]=F.add(out.get(b,0),F.mul(x,c))
        return {k:v for k,v in out.items() if v}
    def upow(v,k):
        for _ in range(k):v=apply(ucol,v)
        return v
    @lru_cache(None)
    def mat(j,k):
        L=masks[j]; M=[[0]*len(L) for _ in L]; I=indexes[j]
        for t,a in enumerate(L):
            for b,c in upow({a:1},k).items():M[I[b]][t]=c
        return M
    def eliminate(M,b=None):
        n=len(M);m=len(M[0]);A=[row[:]+([] if b is None else [b[i]]) for i,row in enumerate(M)];rank=0;piv=[]
        for j in range(m):
            k=next((k for k in range(rank,n) if A[k][j]),None)
            if k is None:continue
            A[rank],A[k]=A[k],A[rank]
            A[rank]=[F.mul(x,F.inv(A[rank][j])) for x in A[rank]]
            for k in range(n):
                if k==rank or not A[k][j]:continue
                c=A[k][j];A[k]=[F.sub(x,F.mul(c,y)) for x,y in zip(A[k],A[rank])]
            piv.append(j);rank+=1
            if rank==n:break
        if b is None:return rank
        assert all(not A[k][-1] for k in range(rank,n)), 'inconsistent lift'
        x=[0]*m
        for k,j in enumerate(piv):x[j]=A[k][-1]
        return x
    # Verify all columns directly; this also checks the Koszul convention.
    for j,L in enumerate(masks):
        for a in L:
            v={a:1};assert not upow(v,p)
            assert apply(dcol,apply(ucol,v))==apply(ucol,apply(dcol,v))
            assert not apply(dcol,apply(dcol,v))
        if j not in (0,q):
            assert eliminate(mat(j,1))+eliminate(mat(j,p-1))==len(L)
    result=[]
    for start in range(2):
        # total degree n=s-jabs, where jabs=q(i-1)+j. For a lift from
        # degree j+1 to j, vertical degree falls by one. Correct vertical
        # sign (-1)^jabs and horizontal coefficient to cancel.
        v={(1<<q)-1:1}; chains=[v]
        for j in range(q-1,0,-1):
            s=(start-(q-j))%2
            k=1 if s==0 else p-1
            # jabs parity = q*(degree_parity-1)+j mod 2.
            sg=sign(1+q*(degree_parity-1)+j)
            b=apply(dcol,v)
            x=eliminate(mat(j,k),[F.mul(sg,b.get(a,0)) for a in masks[j]])
            v={a:c for a,c in zip(masks[j],x) if c};chains.append(v)
        d=apply(dcol,v)
        assert set(d)=={0} and d[0]!=0, ('zero differential',p,e,degree_parity,start,d)
        result.append((start,d[0],chains))
    return result

if __name__=='__main__':
    for p,e,poly in [(2,1,[0]),(2,2,[1,1]),(2,3,[1,1,0]),(3,1,[0]),(3,2,[1,0]),(5,1,[0])]:
        for parity in [0,1]:
            a=make_disk(p,e,poly,parity)
            print('PASS',p,e,parity,[(s,c,[len(v) for v in chains]) for s,c,chains in a],flush=True)
            if p==2 and e==2 and parity==1: print('GF4 certificate:',a[0],flush=True)
