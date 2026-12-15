"""Independent exact coefficient audit, A106. SymPy 1.14.0.
All polynomial identities calculated in a rational-function field.
"""
from sympy import QQ, factor
from sympy.polys.fields import field
from functools import lru_cache

K,w,u,z=field('w,u,z', QQ)

def prod(xs):
    v=K.one
    for x in xs: v*=x
    return v

def rising(x,k): return prod(x+i for i in range(k))

def determinant(M):
    M=[list(r) for r in M]; d=K.one
    for i in range(len(M)):
        k=next((k for k in range(i,len(M)) if M[k][i]),None)
        if k is None: return K.zero
        if k!=i: M[k],M[i]=M[i],M[k];d=-d
        q=M[i][i];d*=q
        for k in range(i+1,len(M)):
            if M[k][i]:
                c=M[k][i]/q
                for l in range(i+1,len(M)): M[k][l]-=c*M[i][l]
                M[k][i]=K.zero
    return d

def solve(M,r):
    M=[list(row)+[v] for row,v in zip(M,r)];n=len(M)
    for i in range(n):
        k=next(k for k in range(i,n) if M[k][i]);M[i],M[k]=M[k],M[i]
        q=M[i][i];M[i]=[x/q for x in M[i]]
        for k in range(n):
            if k!=i and M[k][i]:
                q=M[k][i];M[k]=[x-q*y for x,y in zip(M[k],M[i])]
    return [row[-1] for row in M]

class System:
    def __init__(self,a,b,t,cap=None):
        self.a,self.b,self.n=a,b,a+b
        self.cap=cap
        self.A={1:K.zero};self.B={1:b*(a-b)*t};self.f={0:K.one}
        self.A2=a*(a*a-1)*t*t/6
        self.B2=b*(b*b-1)*t*t/6-b*(b-1)*(a-b)**2*t*t/2
        self.pivots=[]
    def rows(self,j): return list(range(max(0,j-self.cap) if self.cap else 0,j))
    def row(self,j,s):
        i=self.a-1-s;y=self.b-j+s
        @lru_cache(None)
        def T(which,l,h):
            if l==0:return K.one
            if l<h:return K.zero
            C=self.A if which==0 else self.B
            return sum((C.get(k,K.zero)*T(which,l-k,h) for k in range(1,l+1)),K.zero)
        ans=(i-y)*self.f.get(j,K.zero)
        for l in range(1,j+1):
            f=self.f.get(j-l,K.zero)
            if not f: continue
            N=self.n-1-j
            if l>=s+1:
                c=T(0,l,s+1)
                if c: ans+=f*rising(N,l)*(i-y+l)/rising(i+1,l)*c
            if l>=j-s:
                c=T(1,l,j-s)
                if c: ans+=f*rising(N,l)*(i-y-l)/rising(y+1,l)*c
        return ans
    def mat(self,j,unk,rows):
        tabs=[self.A,self.B,self.f]
        for k in unk: tabs[k][j]=K.zero
        base=[self.row(j,s) for s in rows]
        M=[[] for s in rows]
        for k in unk:
            tabs[k][j]=K.one
            for i,s in enumerate(rows):M[i].append(self.row(j,s)-base[i])
            tabs[k][j]=K.zero
        return M,base
    def step(self,j,unk,rows):
        M,base=self.mat(j,unk,rows)
        d=determinant(M);assert d, (j,unk,rows)
        self.pivots.append((j,tuple(rows),d))
        sol=solve(M,[-v for v in base])
        for k,v in zip(unk,sol):[self.A,self.B,self.f][k][j]=v
        assert all(not self.row(j,s) for s in rows)
    def augmented(self,j,unk,rows):
        M,base=self.mat(j,unk,rows)
        return determinant([r+[v] for r,v in zip(M,base)])
    def residual(self,j,rows):return [self.row(j,s) for s in rows]

def info(x): return factor(x.as_expr())

def setup(locus,t,cap=None):
    b=(1+2*w-w*w)/2 if locus=='E' else (16-w*w-3*w)/6
    s=System(b+w,b,t,cap)
    s.step(1,[2],[0])
    return s
