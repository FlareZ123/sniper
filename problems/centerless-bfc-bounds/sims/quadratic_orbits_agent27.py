#!/usr/bin/env python3
"""Exact counts of GammaL_a(4)-orbits of subspaces of quadratic forms.
Uses conjugacy-class sums over GL_a(4), GL_a(2), a<=4.
All arithmetic exact; no external dependencies. See companion proof.
"""
from itertools import product
from functools import lru_cache
from math import prod
import argparse


def mul4(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&4: a^=7
    return z


class Field:
    def __init__(self,q):
        self.q=q
        self.mul=[[mul4(i,j) for j in range(q)] for i in range(q)]
        self.inv=[0]+[next(j for j in range(1,q) if self.mul[i][j]==1) for i in range(1,q)]

    def pmul(self,a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): c[i+j]^=self.mul[x][y]
        return tuple(c)

    def pmod(self,a,b):
        r=list(a)
        for k in range(len(r)-len(b),-1,-1):
            z=r[k+len(b)-1]
            if z:
                for j,v in enumerate(b): r[k+j]^=self.mul[z][v]
        return tuple(r[:len(b)-1])

    def irreducibles(self,n):
        out=[]
        for d in range(1,n+1):
            for a in product(range(self.q),repeat=d):
                if a[0]==0: continue
                f=a+(1,)
                if not any(len(g)-1<=d//2 and not any(self.pmod(f,g)) for g in out):
                    out.append(f)
        return out

    def matmul(self,A,B):
        n=len(A); T=self.mul; C=[[0]*n for _ in range(n)]
        for i,row in enumerate(A):
            out=C[i]
            for k,x in enumerate(row):
                if x:
                    r=B[k]; m=T[x]
                    for j,y in enumerate(r): out[j]^=m[y]
        return C

    def rank(self,A):
        A=[r[:] for r in A]; n=len(A); m=len(A[0]) if n else 0; t=0; T=self.mul
        for j in range(m):
            i=next((k for k in range(t,n) if A[k][j]),None)
            if i is None: continue
            A[t],A[i]=A[i],A[t]; r=A[t]; z=self.inv[r[j]]; mz=T[z]
            for k in range(j,m): r[k]=mz[r[k]]
            for i in range(t+1,n):
                v=A[i][j]
                if v:
                    mz=T[v]; row=A[i]
                    for k in range(j,m): row[k]^=mz[r[k]]
            t+=1
            if t==n: break
        return t

    def evalpoly(self,f,powers):
        n=len(powers[0]); C=[[0]*n for _ in range(n)]
        for x,A in zip(f,powers):
            if x:
                rowmul=self.mul[x]
                for i in range(n):
                    for j in range(n): C[i][j]^=rowmul[A[i][j]]
        return C

    def symmetric_square(self,A):
        n=len(A); pairs=[(i,j) for i in range(n) for j in range(i,n)]
        C=[[0]*len(pairs) for _ in pairs]; M=self.mul
        for k,(i,j) in enumerate(pairs):
            for l,(u,v) in enumerate(pairs):
                C[l][k]=M[A[u][i]][A[v][j]]
                if u!=v: C[l][k]^=M[A[v][i]][A[u][j]]
        return C


@lru_cache(None)
def partitions(n,cap=None):
    if n==0: return ((),)
    if cap is None: cap=n
    return tuple((i,)+p for i in range(min(cap,n),0,-1) for p in partitions(n-i,i))


def conjugate(p):
    return tuple(sum(x>=i for x in p) for i in range(1,max(p,default=0)+1))


@lru_cache(None)
def aut_order(Q,p):
    cp=conjugate(p)
    exp=sum(x*x for x in cp)
    factors=[]
    for i,c in enumerate(cp):
        m=c-(cp[i+1] if i+1<len(cp) else 0)
        exp-=m*(m+1)//2
        factors.extend(Q**j-1 for j in range(1,m+1))
    return Q**exp*prod(factors)


def gl_order(q,n):
    return prod(q**n-q**i for i in range(n))


def class_types(irr,n,i=0):
    if n==0:
        yield (); return
    for k in range(i,len(irr)):
        f=irr[k]; d=len(f)-1
        if d>n: break
        for s in range(1,n//d+1):
            for part in partitions(s):
                for rest in class_types(irr,n-d*s,k+1): yield ((f,part),)+rest


def class_matrix(F,typ,n):
    A=[[0]*n for _ in range(n)]; offset=0
    for f,part in typ:
        for j in part:
            h=(1,)
            for _ in range(j): h=F.pmul(h,f)
            d=len(h)-1
            for i in range(d-1): A[offset+i+1][offset+i]=1
            for i in range(d): A[offset+i][offset+d-1]=h[i]
            offset+=d
    assert offset==n
    return A


def primary_types(F,M,irr):
    n=len(M); powers=[[[int(i==j) for j in range(n)] for i in range(n)],M]
    for _ in range(2,max(len(f)-1 for f in irr)+1): powers.append(F.matmul(powers[-1],M))
    types=[]
    for f in irr:
        d=len(f)-1; A=F.evalpoly(f,powers); dim=n-F.rank(A)
        if not dim: continue
        assert dim%d==0
        cols=[dim//d]; prev=dim; B=A
        while prev<n:
            B=F.matmul(B,A); dim=n-F.rank(B)
            if dim==prev: break
            assert dim>prev and (dim-prev)%d==0
            cols.append((dim-prev)//d); prev=dim
        assert all(cols[i]>=cols[i+1] for i in range(len(cols)-1))
        types.append((d,conjugate(tuple(cols))))
    assert sum(d*sum(part) for d,part in types)==n, (types,n)
    return types


@lru_cache(None)
def submodule_counts(Q,lam):
    l=conjugate(lam); out=[0]*(sum(lam)+1); out[0]=1
    for k in range(1,sum(lam)+1):
        for mu in partitions(k):
            m=conjugate(mu)
            if len(m)>len(l) or any(x>y for x,y in zip(m,l)): continue
            h=sum(x*y for x,y in zip(l,m)); exp=h; c=1
            for i,mi in enumerate(m):
                longer=m[i+1] if i+1<len(m) else 0
                b=mi-longer; exp-=b*l[i]
                for j in range(b): c*=Q**l[i]-Q**(longer+j)
            inj=Q**exp*c; aut=aut_order(Q,mu)
            assert inj%aut==0
            out[k]+=inj//aut
    return tuple(out)


def fixed_counts(q,n,types):
    out=[1]+[0]*n
    for d,part in types:
        poly=submodule_counts(q**d,part); nxt=[0]*(n+1)
        for i,c in enumerate(out):
            if c:
                for j,v in enumerate(poly):
                    if i+d*j<=n: nxt[i+d*j]+=c*v
        out=nxt
    return out


def gaussian(q,n,k):
    if k<0 or k>n: return 0
    return prod(q**(n-i)-1 for i in range(k))//prod(q**(k-i)-1 for i in range(k))


def linear_orbit_counts(q,a,verbose=True):
    F=Field(q); irr=F.irreducibles(a); n=a*(a+1)//2; order=gl_order(q,a)
    total=[0]*(n+1); mass=0; nc=0
    for typ in class_types(irr,a):
        nc+=1
        cen=prod(aut_order(q**(len(f)-1),part) for f,part in typ)
        assert order%cen==0
        size=order//cen; mass+=size
        M=F.symmetric_square(class_matrix(F,typ,a))
        types=primary_types(F,M,irr)
        fixed=fixed_counts(q,n,types)
        assert fixed[0]==fixed[-1]==1 and all(0<=v<=gaussian(q,n,i) for i,v in enumerate(fixed))
        if len(typ)==1 and len(typ[0][0])==2 and typ[0][1]==(1,)*a:
            assert fixed==[gaussian(q,n,i) for i in range(n+1)]
        for i,c in enumerate(fixed): total[i]+=size*c
    assert mass==order and all(c%order==0 for c in total)
    out=[c//order for c in total]
    if verbose: print(f'q={q} a={a} GL_order={order} classes={nc} orbits={out}',flush=True)
    return out


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--a',nargs='+',type=int,default=[1,2,3,4]); args=ap.parse_args()
    for a in args.a:
        assert 1<=a<=4
        f4=linear_orbit_counts(4,a); f2=linear_orbit_counts(2,a)
        assert all((u+v)%2==0 for u,v in zip(f4,f2))
        orb=[(u+v)//2 for u,v in zip(f4,f2)]
        print(f'a={a}: semilinear orbit counts by rank {orb}',flush=True)
        for b in range(1,5):
            c=sum(orb[:b+1]); met=min(a,b)+1
            print(f'  b={b}: total={c}, metabelian={met}, nonmetabelian={c-met}',flush=True)

if __name__=='__main__': main()
