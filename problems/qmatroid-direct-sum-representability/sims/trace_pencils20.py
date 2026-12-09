#!/usr/bin/env python3
"""Independent exact trace-pencil audit for known q=3,4 degree-nine witnesses.
Use a coordinate dual of the multiplication image; no trace primitive required.
"""
from itertools import product, combinations
from collections import Counter, defaultdict

class Field:
    def __init__(self,q):
        self.q=q
        self.add=[[a^b if q==4 else (a+b)%q for b in range(q)] for a in range(q)]
        def mul(a,b):
            if q!=4:return a*b%q
            c=0
            while b:
                if b&1:c^=a
                b>>=1; a<<=1
                if a&4:a^=7
            return c
        self.mul=[[mul(a,b) for b in range(q)] for a in range(q)]
        self.neg=[next(b for b in range(q) if self.add[a][b]==0) for a in range(q)]
        self.inv=[0]+[next(b for b in range(1,q) if mul(a,b)==1) for a in range(1,q)]
    def dot(self,a,b):
        s=0
        for x,y in zip(a,b):s=self.add[s][self.mul[x][y]]
        return s
    def scale(self,a,s):return tuple(self.mul[s][x] for x in a)
    def plus(self,a,b):return tuple(self.add[x][y] for x,y in zip(a,b))
    def norm(self,a):return self.scale(a,self.inv[next(x for x in a if x)])
    def points(self,n):
        for i in range(n):
            for tail in product(range(self.q),repeat=n-i-1):yield (0,)*i+(1,)+tail
    def rref(self,rows,n):
        rows=[list(r) for r in rows]; p=[]; k=0
        for j in range(n):
            l=next((i for i in range(k,len(rows)) if rows[i][j]),None)
            if l is None:continue
            rows[k],rows[l]=rows[l],rows[k]
            rows[k]=list(self.scale(rows[k],self.inv[rows[k][j]]))
            for i in range(len(rows)):
                if i!=k and rows[i][j]:
                    rows[i]=list(self.plus(rows[i],self.scale(rows[k],self.neg[rows[i][j]])))
            p.append(j);k+=1
            if k==len(rows):break
        return tuple(tuple(r) for r in rows[:k]),p
    def null(self,rows,n):
        rr,p=self.rref(rows,n);out=[]
        for j in range(n):
            if j in p:continue
            v=[0]*n;v[j]=1
            for i,k in enumerate(p):v[k]=self.neg[rr[i][j]]
            out.append(tuple(v))
        return tuple(out)
    def span(self,basis):
        return [self.lincomb(c,basis) for c in self.points(len(basis))]
    def lincomb(self,c,basis):
        v=(0,)*len(basis[0])
        for x,r in zip(c,basis):v=self.plus(v,self.scale(r,x))
        return v
    def digits(self,c,n):return tuple((c//self.q**i)%self.q for i in range(n))
    def extmul(self,a,b,mod):
        n=len(mod)-1;z=[0]*(2*n-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):z[i+j]=self.add[z[i+j]][self.mul[x][y]]
        for i in range(2*n-2,n-1,-1):
            v=self.neg[z[i]]
            for j in range(n):z[i-n+j]=self.add[z[i-n+j]][self.mul[v][mod[j]]]
        return tuple(z[:n])

def audit(q,modcode,A,B):
    F=Field(q);mod=F.digits(modcode,10)
    A=[F.digits(x,9) for x in A];B=[F.digits(x,9) for x in B]
    I=[tuple(int(i==j) for j in range(4)) for i in range(4)]
    M=[[F.extmul(a,b,mod) for b in B] for a in A]
    def prod(a,b):return F.lincomb(a,[F.lincomb(b,row) for row in M])
    P=list(F.points(4)); assert len({F.norm(prod(a,b)) for a in P for b in P})==len(P)**2
    lines=sorted({F.rref((a,b),4)[0] for a,b in combinations(P,2)})
    H={}
    for U in lines:
        H0=F.null([prod(a,b) for a in U for b in I],9)
        assert len(H0)==1
        h=F.norm(H0[0]);H[h]=U
    N=Counter(); tang=Counter(); roots=Counter(); t_by_pencil=Counter(); rank3=Counter()
    for h in H:
        T=[[F.dot(h,m) for m in row] for row in M]
        U=F.null(list(zip(*T)),4); V=F.null(T,4)
        N[4-len(U)]+=1
        if len(U)!=2:continue
        assert len(V)==2
        us=[F.norm(x) for x in F.span(U)];vs=[F.norm(x) for x in F.span(V)]
        count=0
        for a,b in product(us,vs):
            key=(a,b);roots[key]+=1
            u=next(x for x in us if x!=a);v=next(x for x in vs if x!=b)
            rows=[prod(a,w) for w in I]+[prod(w,b) for w in I]
            R,p=F.rref(rows,9);assert len(R)==7
            # Tangency iff uv lies in the cross-star image.
            if len(F.rref([*R,prod(u,v)],9)[0])==7:
                count+=1;t_by_pencil[key]+=1
        tang[count]+=1
        assert count<=4*q
    rootdist=Counter(roots.values());rootdist[0]=len(P)**2-len(roots)
    assert sum(k*v for k,v in rootdist.items())==N[2]*(q+1)**2
    for k,n in roots.items():
        t=t_by_pencil[k]
        # Rank-one forms, if present, may contribute further roots of the same cubic.
        assert t<=n
    print(f'q={q} lines={len(lines)} trace_rank_counts={dict(sorted(N.items()))}',flush=True)
    print('  rank2_tangent_hist=',dict(sorted(tang.items())),flush=True)
    print('  pencil_rank2_root_hist=',dict(sorted(rootdist.items())),flush=True)
    print('  total_tangencies=',sum(k*v for k,v in tang.items()),'all_rank2_pencils=',rootdist[q+1],flush=True)
    return F,M,lines,H

if __name__=='__main__':
    audit(3,3**9+2*3**3+3**2+1,[1,15231,3897,675],[1,5160,2952,9801])
    audit(4,513983,[1,4,16,64],[102,259,1059,4110])
