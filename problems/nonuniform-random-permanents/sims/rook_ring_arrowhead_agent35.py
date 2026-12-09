"""Finite-ring arrowhead support: exact sparse matching checks and linear construction."""
from functools import lru_cache
from rook_shared_ferrers_agent35 import stair

class Ring:
    # Z/m or F_p[x]/x^d; d=1 gives Z/m (composite allowed).
    def __init__(self,m,d=1): self.m=m; self.d=d; self.q=m**d
    def digits(self,a):return [(a//self.m**i)%self.m for i in range(self.d)]
    def pack(self,a):return sum((x%self.m)*self.m**i for i,x in enumerate(a))
    def add(self,a,b):return self.pack([x+y for x,y in zip(self.digits(a),self.digits(b))])
    def neg(self,a):return self.pack([-x for x in self.digits(a)])
    def mul(self,a,b):
        x,y=self.digits(a),self.digits(b)
        return self.pack([sum(x[j]*y[i-j] for j in range(i+1)) for i in range(self.d)])

class Poly:
    def __init__(self,R,t):self.r=R;self.t=t;self.Z=(0,)*t;self.O=(1,)+(0,)*(t-1);self.z=self.trim([0,1])
    def trim(self,x):return tuple(x[:self.t])+(0,)*max(0,self.t-len(x))
    def add(self,a,b):return tuple(self.r.add(x,y) for x,y in zip(a,b))
    def neg(self,a):return tuple(self.r.neg(x) for x in a)
    def scale(self,a,s):return tuple(self.r.mul(x,s) for x in a)
    def mul(self,a,b):
        c=list(self.Z)
        for i,x in enumerate(a):
            for j,y in enumerate(b[:self.t-i]):c[i+j]=self.r.add(c[i+j],self.r.mul(x,y))
        return tuple(c)
    def inv1(self,a):
        assert a[0]==1
        out=[1]+[0]*(self.t-1)
        for i in range(1,self.t):
            for j in range(1,i+1):out[i]=self.r.add(out[i],self.r.neg(self.r.mul(a[j],out[i-j])))
        return tuple(out)
    def rook(self,A,rows=None,cols=None):
        n=len(A); rmask=(1<<n)-1 if rows is None else sum(1<<i for i in rows)
        cmask=(1<<n)-1 if cols is None else sum(1<<i for i in cols)
        nb=[sum(1<<j for j,x in enumerate(row) if x) for row in A]
        cn=[sum(1<<i for i,row in enumerate(A) if row[j]) for j in range(n)]
        def bits(m):
            while m:
                x=m&-m;yield x.bit_length()-1;m^=x
        def shift(P,k):return self.trim((0,)*k+P)
        @lru_cache(None)
        def go(r,c):
            d=min(r.bit_count(),c.bit_count())
            if not d:return self.O
            rr=1<<next(bits(r));cc=0
            while True:
                nc=cc
                for i in bits(rr):nc|=nb[i]&c
                nr=rr
                for j in bits(nc):nr|=cn[j]&r
                if nr==rr and nc==cc:break
                rr,cc=nr,nc
            if rr!=r or cc!=c:
                d1=min(rr.bit_count(),cc.bit_count());d2=min((r^rr).bit_count(),(c^cc).bit_count())
                return shift(self.mul(go(rr,cc),go(r^rr,c^cc)),d-d1-d2)
            i=max(bits(r),key=lambda i:(nb[i]&c).bit_count())
            j=max(bits(c),key=lambda j:(cn[j]&r).bit_count())
            if (nb[i]&c).bit_count()>=(cn[j]&r).bit_count():
                rr=r^(1<<i);out=shift(go(rr,c),d-min(rr.bit_count(),c.bit_count()))
                for j in bits(nb[i]&c):out=self.add(out,self.scale(go(rr,c^(1<<j)),A[i][j]))
            else:
                cc=c^(1<<j);out=shift(go(r,cc),d-min(r.bit_count(),cc.bit_count()))
                for i in bits(cn[j]&r):out=self.add(out,self.scale(go(r^(1<<i),cc),A[i][j]))
            return out
        return go(rmask,cmask)

def blockdiag(blocks):
    n=sum(map(len,blocks));A=[[0]*n for _ in range(n)];k=0
    for B in blocks:
        for i,row in enumerate(B):A[k+i][k:k+len(B)]=row
        k+=len(B)
    return A

def corrected_tree(R):
    d=R.d;m=R.m;bits=bin(m-1)[2:];n=d+len(bits)
    A=[[int(i==j) for j in range(n)] for i in range(n)]
    for i in range(1,d):A[i][i-1]=m
    for j,b in enumerate(bits):
        i=d+j
        for k in range(d,i):A[i][k]=1
        if b=='1':
            for k in range(1,d):A[i][k]=1
    return A

def shared(T,k):
    b=len(T);A=blockdiag([T]*k+[[[1]]]*k)
    for i in range(k):
        for j in range(i,k):A[i*b][k*b+j]=1
    return A

def coefficients(P,G,incoming,allowed):
    n=len(G);N=list(range(n));RG=P.rook(G);C={i:P.rook(G,[j for j in N if j!=i],N) for i in incoming}
    base=P.mul(P.z,RG)
    for c in C.values():base=P.add(base,P.mul(P.z,c))
    rs=[]
    for v in allowed:
        cols=[j for j in N if j!=v];M=P.rook(G,N,cols);vpol=P.mul(P.z,M)
        for i in incoming:vpol=P.add(vpol,P.rook(G,[j for j in N if j!=i],cols))
        rs.append(vpol)
    return base,rs

def check(R,t,G,incoming,allowed,S,expected=True):
    P=Poly(R,t);base,rs=coefficients(P,G,incoming,allowed)
    n=len(G);B=[r+[int(i in incoming)] for i,r in enumerate(G)]
    vals={base:()}
    for vpol in rs:
        new={}
        for q,ws in vals.items():
            for s in S:new.setdefault(P.add(q,P.scale(vpol,s)),ws+(s,))
        vals=new
    assert len(vals)==R.q**t if expected else len(vals)<=R.q**t
    for q,ws in vals.items():
        row=[0]*(n+1)
        for v,s in zip(allowed,ws):row[v]=s
        assert P.rook(B+[row])==q
    return len(vals),n+1

def additive(R,t,S,lam):
    delta=(-lam)%R.m;k=t-1;blocks=[[[1]]]*(lam+delta)+[stair(k)]*lam
    G=blockdiag(blocks);incoming=list(range(lam+delta));allowed=list(range(lam))+list(range(lam+delta,len(G)))
    return check(R,t,G,incoming,allowed,S)

def general(R,t,S,ell):
    T=corrected_tree(R);b=len(T);k=t-1;delta=(-ell)%R.m;d=R.d
    P=Poly(R,t);C=P.rook(T,list(range(1,b)),list(range(b)));assert C[0]==1
    for v in range(d):assert P.rook(T,list(range(1,b)),[j for j in range(b) if j!=v])[0]==R.m**v
    G=blockdiag([T]*ell+[[[1]]]*delta+([blockdiag([shared(T,k),T])]*ell if k else []))
    incoming=[i*b for i in range(ell)]+list(range(ell*b,ell*b+delta));allowed=[i*b+v for i in range(ell) for v in range(d)]
    gsize=(k+1)*b+k
    if k:
        for j in range(ell):
            off=ell*b+delta+j*gsize
            allowed += [off+i*b+v for i in range(k) for v in range(d)]
            allowed += [off+k*b+k+v for v in range(d)]
    return check(R,t,G,incoming,allowed,S)

if __name__=='__main__':
    total=0
    for m,t in [(2,1),(2,2),(2,3),(3,2),(3,3),(4,2),(5,2),(6,2)]:
        c,n=additive(Ring(m),t,[0,1],m-1);total+=c;print('Z/m',m,'t',t,'n',n,'targets',c,flush=True)
    for m,d,t,ell in [(2,2,2,1),(2,3,2,1),(3,2,2,2)]:
        c,n=general(Ring(m,d),t,[0,1],ell);total+=c;print('truncated ring',m,d,'t',t,'n',n,'targets',c,flush=True)
    print('total',total)
