#!/usr/bin/env python3
"""Fixed-matrix halving recursion for odd-height binary cyclic AU scalar criterion.
Uses polynomial-basis GF(2^d), exact arithmetic. A singular frontier is not a rejection.
"""
import au_odd_lattice81 as L
import sys

def study(f,ms):
    d=L.deg(f);Q=1<<d
    assert d%2==0 and L.irreducible(f)
    def mul(a,b):return L.mod(L.mul(a,b),f)
    def sqrt(a):return L.pow2(a,d-1,f)
    def sq(a):return mul(a,a)
    def inv(a):
        assert a
        r=1;b=a;e=Q-2
        while e:
            if e&1:r=mul(r,b)
            b=sq(b);e>>=1
        assert mul(a,r)==1
        return r
    def rref(A,inverse=False):
        A=[row[:]+([int(i==j) for j in range(len(A))] if inverse else []) for i,row in enumerate(A)]
        n=len(A);m=len(A[0]) if n else 0;r=0
        for j in range(n):
            v=next((i for i in range(r,n) if A[i][j]),None)
            if v is None:continue
            A[v],A[r]=A[r],A[v];z=inv(A[r][j]);A[r]=[mul(z,a) for a in A[r]]
            for i in range(n):
                if i!=r and A[i][j]:
                    z=A[i][j];A[i]=[x^mul(z,y) for x,y in zip(A[i],A[r])]
            r+=1
        return r,([row[n:] for row in A] if inverse and r==n else None)
    lam=[L.pow2(2,i,f) for i in range(d)]
    def conj(x):return [L.pow2(x,i,f) for i in range(d)]
    def disp(E):return [[mul(lam[i]^lam[j],E[i][j]) for j in range(d)] for i in range(d)]
    def down(E):return [[sqrt(mul(E[i][j],inv(lam[i]^lam[j]))) if i!=j else 0 for j in range(d)] for i in range(d)]
    def matvec(A,v):
        out=[]
        for row in A:
            z=0
            for a,b in zip(row,v):z^=mul(a,b)
            out.append(z)
        return out
    def base(E):
        F=disp(E);rank,_=rref(F)
        if rank!=2:return []
        xs=set()
        for j in range(d):
            y=matvec(F,conj(1<<j));assert y==conj(y[0]);xs.add(y[0])
        nonzero=sorted(x for x in xs if x)
        assert len(nonzero)>=2
        u,v=nonzero[:2];plane=[u,v,u^v];out=[]
        for p in plane:
            for q in plane:
                if p==q:continue
                pp,qq=conj(p),conj(q)
                assert all(F[i][j]==(mul(pp[i],qq[j])^mul(qq[i],pp[j])) for i in range(d) for j in range(d))
                out.append((mul(p,inv(q)),inv(q)))
        return out
    results=[]
    for m in ms:
        E=[[int(i!=j) for j in range(d)] for i in range(d)];typ='R';j=m;ops=[];steps=[]
        while True:
            if typ=='R' and j==0:
                candidates=base(E);status='six' if candidates else 'zero';break
            if j%2==0:
                E=down(E);j//=2;ops.append('square');steps.append('half');continue
            # Wrong parity: inverse switch, or test necessary singular nullity.
            rank,Einv=rref(E,True)
            if rank<d:
                t=j+1 if typ=='R' else j-1
                if t==0:status='zero';candidates=[];break
                power=(t&-t)*2
                status='zero' if (d-rank)%power else 'singular frontier'
                candidates=[];steps.append(('singular',typ,j,d-rank,power));break
            E=Einv;typ,j=('I',j+1) if typ=='R' else ('R',j-1)
            ops.append('inverse');steps.append('switch')
        for op in reversed(ops):
            if op=='square':candidates=[(sq(b),sq(q)) for b,q in candidates]
            else:candidates=[(b,inv(q)) for b,q in candidates]
        # Cross-check full interpolation lattice; independently reconstruct exact rho.
        expected=[]
        if d<=12:
            for eta in range(2,Q):
                v=L.pair(f,eta,m)
                if v:
                    a,b=v;beta=sq(eta);df=sum(1<<(i-1) for i in range(1,d+1,2) if (f>>i)&1)
                    u=L.mod(a,f);assert u
                    rho=1
                    for _ in range(m):rho=mul(rho,df)
                    rho=mul(rho,inv(u));expected.append((beta,rho))
            if status!='singular frontier':assert sorted(candidates)==sorted(expected),(hex(f),m,candidates,expected,steps)
        results.append((2*m+1,status,len(expected) if d<=12 else None,steps))
    return results
if __name__=='__main__':
    d=int(sys.argv[1]);count=int(sys.argv[2]);ms=list(map(int,sys.argv[3:])) if len(sys.argv)>3 else list(range(1,((1<<d.bit_length())-1)//2+1))
    n=0
    for f in range((1<<d)+1,1<<(d+1),2):
        if L.irreducible(f):
            print(hex(f),study(f,ms),flush=True);n+=1
            if n==count:break
