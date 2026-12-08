#!/usr/bin/env python3
"""Literal finite-group and cocycle-space checks for the invariant-core theorem."""
from itertools import product, permutations
from collections import Counter, defaultdict

class Group:
    def __init__(self, elems, mul, gens):
        self.el=list(elems); self.n=len(self.el); self.idx={x:i for i,x in enumerate(self.el)}
        self.M=[[self.idx[mul(x,y)] for y in self.el] for x in self.el]
        self.gens=tuple(self.idx[g] for g in gens); self.inv=[row.index(0) for row in self.M]
        self.orders=[]
        for x in range(self.n):
            y=x;k=1
            while y: y=self.M[y][x]; k+=1
            self.orders.append(k)
        self.conj=[[self.M[self.M[g][x]][self.inv[g]] for x in range(self.n)] for g in range(self.n)]
        assert self.generated(self.gens)==frozenset(range(self.n))
    def generated(self, gens):
        s={0};q=[0]
        for x in q:
            for g in gens:
                y=self.M[x][g]
                if y not in s:s.add(y);q.append(y)
        return frozenset(s)
    def pquot_order(self,p):
        N=self.generated([x for x,o in enumerate(self.orders) if o%p]); return self.n//len(N)
    def elementary(self,p):
        candidates=[x for x,o in enumerate(self.orders) if o==p]
        found={frozenset({0}):()}; queue=list(found)
        for E in queue:
            for x in candidates:
                if x in E or any(self.M[x][e]!=self.M[e][x] for e in E):continue
                F=self.generated(found[E]+(x,))
                if F not in found:found[F]=found[E]+(x,);queue.append(F)
        E=max(found,key=len);return E,found[E]


def cyclic(n):return Group(range(n),lambda x,y:(x+y)%n,[1] if n>1 else [])
def elementary(p,d):
    es=list(product(range(p),repeat=d));return Group(es,lambda x,y:tuple((a+b)%p for a,b in zip(x,y)),[tuple(int(i==j) for i in range(d)) for j in range(d)])
def dihedral(n):return Group(product(range(n),range(2)),lambda x,y:((x[0]+(-1)**x[1]*y[0])%n,(x[1]+y[1])%2),[(1,0),(0,1)])
def symmetric(n):
    return Group(permutations(range(n)),lambda x,y:tuple(x[j] for j in y),[(1,0)+tuple(range(2,n)),tuple(range(1,n))+(0,)])
def wreath(p,L):
    d=p*L; es=[(v,k) for v in product(range(p),repeat=d) for k in range(p)]
    def mul(x,y):
        v,k=x;w,j=y;return (tuple((v[i]+w[(i//p)*p+(i%p-k)%p])%p for i in range(d)),(k+j)%p)
    return Group(es,mul,[(tuple(int(i==j*p) for i in range(d)),0) for j in range(L)]+[((0,)*d,1)])


def homs(G,H):
    # Propagate generator assignments over right Cayley graph; every edge checked.
    todo=[];seen={0};queue=[0]
    for x in queue:
        for j,g in enumerate(G.gens):
            y=G.M[x][g];todo.append((x,j,y))
            if y not in seen:seen.add(y);queue.append(y)
    allowed=[[h for h,o in enumerate(H.orders) if G.orders[g]%o==0] for g in G.gens]
    for ims in product(*allowed):
        f=[-1]*G.n;f[0]=0
        for x,j,y in todo:
            z=H.M[f[x]][ims[j]]
            if f[y]<0:f[y]=z
            elif f[y]!=z:break
        else:yield tuple(f)


def coords(H,T,p):
    B=[];span={0:()}
    for x in sorted(T):
        if x in span:continue
        old=span;span={};y=0
        for i in range(p):
            for a,c in old.items():span[H.M[a][y]]=c+(i,)
            y=H.M[y][x]
        B.append(x)
    assert set(span)==set(T)
    return tuple(B),span,{c:x for x,c in span.items()}


def null_basis(rows,n,p):
    # Incremental elimination to echelon form, then back substitution.
    piv={}
    for row in rows:
        v=[x%p for x in row]
        for j in sorted(piv):
            if v[j]:
                c=v[j]; w=piv[j];v=[(a-c*b)%p for a,b in zip(v,w)]
        j=next((j for j,x in enumerate(v) if x),None)
        if j is not None:
            c=pow(v[j],-1,p);piv[j]=[(c*x)%p for x in v]
    B=[]
    for i in range(n):
        if i in piv:continue
        v=[0]*n;v[i]=1
        for j in sorted(piv,reverse=True):v[j]=-sum(a*b for a,b in zip(piv[j][j+1:],v[j+1:]))%p
        B.append(v)
    return B


def cocycles(G, matrices, t, p):
    def rows():
        for g in range(G.n):
            for h in range(G.n):
                gh=G.M[g][h]
                for i in range(t):
                    row=[0]*(G.n*t);row[gh*t+i]+=1;row[g*t+i]-=1
                    for j in range(t):row[h*t+j]-=matrices[g][j][i]
                    yield row
    return null_basis(rows(),G.n*t,p)


def vp(n,p):
    k=0
    while n%p==0:n//=p;k+=1
    return k


def check_pair(G,H,p):
    E,EB=H.elementary(p);r=len(EB);n=G.pquot_order(p)
    def stratum(f):
        T=tuple(x for x in sorted(E) if all(H.conj[h][x] in E for h in f))
        return T,tuple(tuple(H.conj[h][x] for x in T) for h in f)
    D=defaultdict(list)
    for f in homs(G,H):D[stratum(f)].append(f)
    checks=0;maps=0
    for (T,act),fs in D.items():
        f=fs[0];B,coord,decode=coords(H,T,p);t=len(B)
        mats=[tuple(coord[H.conj[h][b]] for b in B) for h in f]
        Z=cocycles(G,mats,t,p);dim=len(Z)
        assert (n-1)*t<=n*dim
        exponent=r-t+dim;assert exponent*n>=(n-1)*r
        assert len(fs)%p**exponent==0
        # All E-conjugators: exactly core elements have their cancelling twist in T.
        for e in E:
            z=tuple(H.M[H.conj[h][e]][H.inv[e]] for h in f)
            assert all(x in T for x in z)==(e in T)
            if e in T:
                for g in range(G.n):
                    assert H.M[z[g]][H.conj[e][f[g]]]==f[g]
        # Generate one complete combined-action orbit from elementary generators.
        Zgens=[tuple(decode[tuple(v[g*t:(g+1)*t])] for g in range(G.n)) for v in Z]
        orbit={f};q=[f]
        for h in q:
            moves=[tuple(H.conj[e][x] for x in h) for e in EB]
            moves += [tuple(H.M[y][x] for y,x in zip(z,h)) for z in Zgens]
            for k in moves:
                if k not in orbit:orbit.add(k);q.append(k)
        assert len(orbit)==p**exponent and orbit.issubset(set(fs))
        checks+=1;maps+=len(fs)
    assert n*vp(maps,p)>=(n-1)*r
    return checks,maps


def check_sharp(P,p):
    n=P.n;D=Counter();cached={}
    for f in homs(P,P):
        ker=tuple(g for g in range(n) if f[g]==0)
        if ker not in cached:
            mats=[]
            for g in range(n):
                mat=[[int(P.M[f[g]][j]==i) for i in range(n)] for j in range(n)]
                mats.append(mat)
            cached[ker]=len(cocycles(P,mats,n,p))
        d=cached[ker]
        assert d==n-1 if len(ker)==1 else d>=n
        D[d]+=1
    b=D[n-1];assert b>0
    for L in (vp(b,p)+1,vp(b,p)+2,vp(b,p)+5):
        total=sum(c*p**(L*d) for d,c in D.items())
        assert vp(total,p)==L*(n-1)+vp(b,p)
    return len(cached),sum(D.values())


if __name__=='__main__':
    C2,C3,C4,C6=map(cyclic,(2,3,4,6));E2=elementary(2,2);D8=dihedral(4);S3=symmetric(3)
    cases=[(G,H,p) for G in (C2,C3,C4,C6,E2,D8,S3) for H in (D8,dihedral(8),S3,symmetric(4)) for p in (2,3)]
    cases += [(C2,wreath(2,L),2) for L in (1,2)] + [(C3,wreath(3,1),3),(E2,wreath(2,2),2)]
    totals=[check_pair(*c) for c in cases]
    print('literal group/source/prime cases:',len(cases),'strata:',sum(a for a,b in totals),'homomorphisms:',sum(b for a,b in totals))
    results=[check_sharp(P,p) for P,p in [(C2,2),(C3,3),(C4,2),(cyclic(8),2),(E2,2),(D8,2),(elementary(2,3),2),(elementary(3,2),3)]]
    print('sharp wreath modules: 8 sources,',sum(a for a,b in results),'kernel types,',sum(b for a,b in results),'endomorphisms, 24 exact valuation checks')
