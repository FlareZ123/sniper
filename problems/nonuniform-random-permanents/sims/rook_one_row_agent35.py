"""Independent exact matching-DP checks for one-row rook support."""
from functools import lru_cache

class Field:
    def __init__(self,p,mod):
        self.p=p;self.mod=mod;self.f=len(mod);self.q=p**self.f
    def digits(self,a):return [(a//self.p**i)%self.p for i in range(self.f)]
    def enc(self,a):return sum((x%self.p)*self.p**i for i,x in enumerate(a))
    def add(self,a,b):return self.enc(x+y for x,y in zip(self.digits(a),self.digits(b)))
    def neg(self,a):return self.enc(-x for x in self.digits(a))
    def mul(self,a,b):
        p,f=self.p,self.f; c=[0]*(2*f-1)
        for i,x in enumerate(self.digits(a)):
            for j,y in enumerate(self.digits(b)):c[i+j]+=x*y
        for i in range(2*f-2,f-1,-1):
            for j,m in enumerate(self.mod):c[i-f+j]-=c[i]*m
        return self.enc(c[:f])
    def inv(self,a):return next(b for b in range(1,self.q) if self.mul(a,b)==1)

def check(p,mod):
    F=Field(p,mod); f=F.f; a=F.add; b=F.mul; neg=F.neg; Z=(0,)*p; O=(1,)+(0,)*(p-1); z=(0,1)+(0,)*(p-2)
    L=lambda X,Y:tuple(a(x,y) for x,y in zip(X,Y))
    def scale(X,c):return tuple(b(x,c) for x in X)
    def mul(X,Y):
        C=list(Z)
        for i,x in enumerate(X):
            for j,y in enumerate(Y[:p-i]):C[i+j]=a(C[i+j],b(x,y))
        return tuple(C)
    def inv(X):
        assert X[0]; Y=[F.inv(X[0])]+[0]*(p-1)
        for k in range(1,p):
            for j in range(1,k+1):Y[k]=a(Y[k],b(X[j],Y[k-j]))
            Y[k]=b(neg(Y[k]),Y[0])
        assert mul(X,Y)==O
        return tuple(Y)
    W=L(O,z); iw=inv(W)
    def rook(A,rows=None,cols=None):
        rows=tuple(range(len(A))) if rows is None else tuple(rows);cols=tuple(range(len(A))) if cols is None else tuple(cols)
        d=min(len(rows),len(cols))
        @lru_cache(None)
        def go(i,mask):
            if i==len(rows):
                k=d-mask.bit_count();return tuple(int(k==j) for j in range(p))
            out=go(i+1,mask)
            for j,c in enumerate(cols):
                w=A[rows[i]][c]
                if w and not(mask>>j&1):out=L(out,scale(go(i+1,mask|1<<j),w))
            return out
        return go(0,0)
    def graph(m):
        n=f+m; A=[[int(i==j) for j in range(n)] for i in range(n)]
        for i in range(1,f):A[i][i-1]=p
        for i in range(f,n):A[0][i]=1
        return A
    T=graph(0); R=rook(T); C=rook(T,range(1,f),range(f)); M=[rook(T,range(f),[i for i in range(f) if i!=v]) for v in range(f)]; D=[rook(T,range(1,f),[i for i in range(f) if i!=v]) for v in range(f)]
    assert R[0]==1 and C[0]==sum(p**i for i in range(f));assert [x[0] for x in D]==[p**i for i in range(f)]
    U=mul(z,mul(iw,mul(C,inv(R)))); A=[mul(iw,mul(L(mul(d,R),scale(mul(z,mul(C,m)),p-1)),mul(inv(R),inv(R)))) for d,m in zip(D,M)]
    V=[]; checks=0
    for m in range(p):
        G=graph(m); n=len(G); G_R=rook(G); Wm=O
        for _ in range(m):Wm=mul(Wm,W)
        assert G_R==mul(Wm,L(R,scale(mul(z,mul(iw,C)),m)));checks+=1
        for v in range(f):
            G_M=rook(G,range(n),[i for i in range(n) if i!=v]);assert G_M==mul(Wm,L(M[v],scale(mul(iw,D[v]),m))); checks+=1
            Fv=mul(G_M,inv(G_R)); F0=mul(M[v],inv(R)); diff=L(Fv,scale(F0,p-1));assert diff==scale(mul(A[v],inv(L(O,scale(U,m)))),m);checks+=1
            if m:V.append([j for x in diff[:p-1] for j in F.digits(x)])
            H=[row+[0] for row in G]+[[int(i==v) for i in range(n)]+[1]]
            assert rook(H)==L(mul(W,G_R),mul(z,G_M));checks+=1
    dim=f*(p-1);assert len(V)==dim
    rank=0
    for j in range(dim):
        pivot=next((k for k in range(rank,dim) if V[k][j]),None)
        if pivot is None:continue
        V[rank],V[pivot]=V[pivot],V[rank];c=pow(V[rank][j],-1,p);V[rank]=[x*c%p for x in V[rank]]
        for k in range(rank+1,dim):
            c=V[k][j];V[k]=[(x-c*y)%p for x,y in zip(V[k],V[rank])]
        rank+=1
    assert rank==dim
    return checks,rank

if __name__=='__main__':
    total=0
    for p,mod in [(2,[0]),(2,[1,1]),(2,[1,1,0]),(3,[0]),(3,[1,0]),(3,[1,2,0]),(5,[0]),(5,[2,0]),(7,[0]),(7,[1,0])]:
        c,r=check(p,mod);total+=c;print(p,len(mod),c,r,'PASS')
    print('total identities',total)
