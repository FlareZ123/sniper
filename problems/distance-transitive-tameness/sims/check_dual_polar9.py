"""Literal finite-field neighbor/witness diagnostics for classical dual polar graphs.
Finite check, not an all-parameter proof. Prime fields and quadratic extensions.
Vertices are complete vector sets, so witness distance uses literal intersections.
"""
from itertools import product

class Field:
    def __init__(self,p,ext=False):
        self.p=p; self.order=p*p if ext else p; self.ext=ext
        if ext:
            self.a,self.b=next((a,b) for a,b in product(range(p),repeat=2)
                if all((x*x+a*x+b)%p for x in range(p)))
        q=self.order
        self.add_table=[[self.add_raw(x,y) for y in range(q)] for x in range(q)]
        self.mul_table=[[self.mul_raw(x,y) for y in range(q)] for x in range(q)]
        self.neg=[next(y for y in range(q) if self.add_table[x][y]==0) for x in range(q)]
        self.inv=[0]+[next(y for y in range(1,q) if self.mul_table[x][y]==1) for x in range(1,q)]
        self.conj=[self.pow(x,p) if ext else x for x in range(q)]
    def add_raw(self,x,y):
        if not self.ext:return (x+y)%self.p
        p=self.p;return (x%p+y%p)%p+p*((x//p+y//p)%p)
    def mul_raw(self,x,y):
        p=self.p
        if not self.ext:return x*y%p
        x0,x1=x%p,x//p;y0,y1=y%p,y//p;z=x1*y1
        return (x0*y0-self.b*z)%p+p*((x0*y1+x1*y0-self.a*z)%p)
    def add(self,x,y):return self.add_table[x][y]
    def mul(self,x,y):return self.mul_table[x][y]
    def sum(self,xs):
        z=0
        for x in xs:z=self.add(z,x)
        return z
    def pow(self,x,e):
        y=1
        for _ in range(e):y=self.mul(y,x)
        return y

class Polar:
    def __init__(self,p,k,kind,anis=0):
        self.f=Field(p,kind=='hermitian');self.k=k;self.kind=kind;self.anis=anis
        self.q=self.f.order;self.n=2*k+anis
        self.E=[self.unit(2*k+i) for i in range(anis)]
        if kind=='orthogonal' and anis==2:
            self.c=next(c for c in range(p) if all((x*x+x+c)%p for x in range(p)))
    def unit(self,i):return tuple(int(j==i) for j in range(self.n))
    def lincomb(self,basis,cs):
        f=self.f
        return tuple(f.sum(f.mul(c,b[j]) for c,b in zip(cs,basis)) for j in range(self.n))
    def Q(self,x):
        f=self.f;k=self.k
        a=f.sum(f.mul(x[i],x[k+i]) for i in range(k))
        if self.anis>=1:a=f.add(a,f.mul(x[2*k],x[2*k]))
        if self.anis==2:
            z,w=x[2*k:];a=f.sum([a,f.mul(z,w),f.mul(self.c,f.mul(w,w))])
        return a
    def pair(self,x,y):
        f=self.f;k=self.k
        if self.kind=='orthogonal':
            return f.sum([self.Q(self.lincomb([x,y],[1,1])),f.neg[self.Q(x)],f.neg[self.Q(y)]])
        if self.kind=='symplectic':
            return f.sum(f.sum([f.mul(x[i],y[k+i]),f.neg[f.mul(x[k+i],y[i])]]) for i in range(k))
        return f.sum([f.sum(f.sum([f.mul(f.conj[x[i]],y[k+i]),f.mul(f.conj[x[k+i]],y[i])]) for i in range(k)),
                      f.sum(f.mul(f.conj[x[i]],y[i]) for i in range(2*k,self.n))])
    def singular(self,x):return self.Q(x)==0 if self.kind=='orthogonal' else self.pair(x,x)==0
    def space(self,bs):
        out=frozenset(self.lincomb(bs,c) for c in product(range(self.q),repeat=len(bs)))
        assert len(out)==self.q**len(bs)
        return out
    def valid(self,bs):return all(self.singular(x) for x in bs) and all(self.pair(x,y)==0 for x in bs for y in bs)
    def projective(self,d):
        for p in range(d):
            for c in product(range(self.q),repeat=d-p-1):yield (0,)*p+(1,)+c,p
    def neighbors(self,choice):
        f=self.f;k=self.k
        A=[self.unit(i+k*choice[i]) for i in range(k)]
        dual=[self.lincomb([self.unit(i+k*(1-choice[i]))],[f.neg[1] if self.kind=='symplectic' and choice[i] else 1]) for i in range(k)]
        S=set()
        for h,p in self.projective(k):
            H=[self.lincomb([A[i],A[p]],[1,f.neg[h[i]]]) for i in range(k) if i!=p]
            u=A[p];w=self.lincomb(dual,[f.conj[a] for a in h] if self.kind=='hermitian' else h)
            assert self.valid(H) and self.pair(u,w)==1
            for a in H:assert self.pair(a,u)==0 and self.pair(a,w)==0
            # Enumerate all projective lines in the residue and filter by the actual form.
            for c,_ in self.projective(2+self.anis):
                x=self.lincomb([u,w]+self.E,c)
                if c==(1,)+(0,)*(1+self.anis) or not self.singular(x):continue
                X=H+[x];assert self.valid(X)
                xs=self.space(X);assert xs not in S
                S.add(xs)
        return self.space(A),list(S)
    def dist(self,X,Y):
        t=len(X&Y);e=0
        while t>1:
            assert t%self.q==0;t//=self.q;e+=1
        return self.k-e

def perfect(left,right,edges):
    if len(left)!=len(right):return False
    R={}
    def aug(i,seen):
        for j in edges[i]:
            if j in seen:continue
            seen.add(j)
            if j not in R or aug(R[j],seen):R[j]=i;return True
        return False
    return all(aug(i,set()) for i in range(len(left)))

def check(p,k,kind,anis):
    graph=Polar(p,k,kind,anis);q=graph.q
    Q=p**(1+2*anis) if kind=='hermitian' else p if kind=='symplectic' else p**anis
    qint=lambda d:(q**d-1)//(q-1)
    A,L=graph.neighbors([0]*k);assert len(L)==Q*qint(k)
    counts=[0,0]
    for d in range(1,k+1):
        B,R=graph.neighbors([0]*(k-d)+[1]*d);assert graph.dist(A,B)==d
        l=[[],[],[]];r=[[],[],[]]
        for X in L:l[graph.dist(X,B)-d+1].append(X)
        for Y in R:r[graph.dist(A,Y)-d+1].append(Y)
        exp=[qint(d),(Q-1)*qint(d),Q*(qint(k)-qint(d))]
        assert list(map(len,l))==exp==list(map(len,r)),(p,k,kind,anis,d,list(map(len,l)),exp)
        for i in (1,2):
            ed=[[j for j,Y in enumerate(r[i]) if graph.dist(X,Y)==d+i-2] for X in l[i]]
            assert perfect(l[i],r[i],ed),(p,k,kind,anis,d,i)
            counts[0]+=len(l[i])*len(r[i]);counts[1]+=sum(map(len,ed))
    return k,counts

def main():
    cases=[]
    for p in (2,3):
        for k in (1,2,3):
            cases.append((p,k,'symplectic',0))
            for anis in (0,1,2):cases.append((p,k,'orthogonal',anis))
    for p,k in ((2,1),(2,2),(2,3),(3,1),(3,2)):
        for anis in (0,1):cases.append((p,k,'hermitian',anis))
    for k in (1,2):cases.append((5,k,'symplectic',0))
    totals=[0,0,0]
    for p,k,kind,anis in cases:
        n,c=check(p,k,kind,anis);totals[0]+=n;totals[1]+=c[0];totals[2]+=c[1]
        print(p,k,kind,anis,n,c,flush=True)
    print('PASS configurations',len(cases),'distance cases',totals[0],'literal pair tests',totals[1],'witness edges',totals[2],flush=True)
if __name__=='__main__':main()
