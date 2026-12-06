#!/usr/bin/env python3
"""Independent exhaustive projective-product diagnostic; the theorem is analytic."""
from itertools import product
class Field:
    def __init__(self,p,mod=None):
        mod=mod or [0,1]; d=len(mod)-1; q=p**d; self.q=q
        D=[[(x//p**i)%p for i in range(d)] for x in range(q)]
        def enc(a): return sum(x*p**i for i,x in enumerate(a))
        def mul(x,y):
            a=[0]*(2*d-1)
            for i,v in enumerate(D[x]):
                for j,w in enumerate(D[y]): a[i+j]=(a[i+j]+v*w)%p
            for i in range(len(a)-1,d-1,-1):
                for j in range(d): a[i-d+j]=(a[i-d+j]-a[i]*mod[j])%p
            return enc(a[:d])
        self.add=[[enc([(a+b)%p for a,b in zip(D[x],D[y])]) for y in range(q)] for x in range(q)]
        self.mul=[[mul(x,y) for y in range(q)] for x in range(q)]
        self.neg=[next(y for y in range(q) if self.add[x][y]==0) for x in range(q)]
        self.inv=[0]+[next(y for y in range(q) if self.mul[x][y]==1) for x in range(1,q)]
    def sum(self,xs):
        v=0
        for x in xs: v=self.add[v][x]
        return v
    def pmul(self,a,b):
        v=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): v[i+j]=self.add[v[i+j]][self.mul[x][y]]
        while len(v)>1 and v[-1]==0: v.pop()
        return tuple(v)
    def rank(self,rows):
        R=[list(v) for v in rows if any(v)]
        if not R: return 0
        r=0
        for j in range(len(R[0])):
            h=next((h for h in range(r,len(R)) if R[h][j]),None)
            if h is None: continue
            R[r],R[h]=R[h],R[r]
            c=self.inv[R[r][j]]; R[r]=[self.mul[c][x] for x in R[r]]
            for h in range(r+1,len(R)):
                c=self.neg[R[h][j]]
                if c: R[h]=[self.add[x][self.mul[c][y]] for x,y in zip(R[h],R[r])]
            r+=1
            if r==len(R): break
        return r

def projective(q,n):
    for i in range(n):
        for tail in product(range(q),repeat=n-i-1): yield (0,)*i+(1,)+tail

def check(F):
    q=F.q; A,M,N=F.add,F.mul,F.neg
    a,b=next((a,b) for a,b in product(range(q),repeat=2) if all(F.sum([M[M[x][x]][x],M[a][x],b]) for x in range(q)))
    # f=X^3+(a+1)X-b, g=Xf+X^2.
    f=(N[b],A[a][1],0,1,0); g=(0,N[b],A[A[a][1]][1],0,1)
    B=[tuple(F.sum(M[c][v[j]] for c,v in zip(co,[(1,0,0,0,0),f,g])) for j in range(5)) for co in projective(q,3)]
    seen=set()
    for u in projective(q,3):
        for v in B:
            z=F.pmul(u,v); w=tuple(M[F.inv[z[-1]]][x] for x in z)
            assert w not in seen,(q,a,b,u,v,w)
            seen.add(w)
    assert len(seen)==(q*q+q+1)**2
    return a,b,len(seen)
if __name__=='__main__':
    total=0
    for p,h in [(p,None) for p in (2,3,5,7,11,13,17,19)]+[(2,[1,1,1]),(2,[1,1,0,1]),(3,[1,0,1]),(5,[2,0,1])]:
        F=Field(p,h); out=check(F); print('cubic',F.q,out,flush=True); total+=out[-1]
    print('total distinct projective products:',total)
