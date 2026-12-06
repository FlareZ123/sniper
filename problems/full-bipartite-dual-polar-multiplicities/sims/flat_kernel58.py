#!/usr/bin/env python3
"""Exact diagnostics for all-family flat restriction and full Terwilliger kernel.
Uses the existing chart_restriction58.py (standard library only).
The theorem is analytic; the small-field graph tests do not establish it.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import product
from math import isqrt, prod
from chart_restriction58 import Charts, gauss, mu, qint
import sys

@lru_cache(None)
def size(q,E,n):
    return E**n*q**(n*(n-1)//2)

def diff(C,a,b):
    return tuple(tuple(tuple(C.f.sub(x,y) for x,y in zip(u,v)) for u,v in zip(aa,bb)) for aa,bb in zip(a,b))

def rho(C,a,b):
    w,m=diff(C,a,b);n=len(m)
    return len(C.f.rref(tuple(u+v for u,v in zip(w,m)),C.wdim+n))

@lru_cache(None)
def ext(q,E,k,d,r):
    """Histogram of full kernel dimension for lifts of a prescribed d-chart."""
    N=[size(q,E,i) for i in range(k+1)]
    moment=[]
    for u in range(k+1):
        val=0
        for v in range(min(d-r,u)+1):
            g=gauss(q,k-d,u-v)
            if g:
                val+=gauss(q,d-r,v)*g*q**((d-v)*(u-v))*(N[k-u]//N[d-v])
        moment.append(val)
    out=tuple(sum(mu(q,u-l)*gauss(q,u,l)*moment[u] for u in range(l,k+1)) for l in range(k+1))
    assert min(out)>=0 and sum(out)==N[k]//N[d],(q,E,k,d,r,out)
    return out

@lru_cache(None)
def nz(q,kind,n,a,s):
    """Totally zero s-spaces of a nondegenerate form of the specified type.
    a is anisotropic dimension for symmetric odd field; ignored otherwise.
    'even-nonalt' uses the canonical alternating hyperplane.
    """
    if s<0 or s>n:return 0
    if s==0:return 1
    if kind=='even-nonalt':
        rad=(n+1)%2
        return sum(gauss(q,rad,v)*nz(q,'alt',n-1-rad,0,s-v)*q**((rad-v)*(s-v)) for v in range(min(rad,s)+1))
    w=(n-a)//2 if kind=='odd-sym' else n//2
    if s>w:return 0
    def lines(m):
        if kind=='alt':return qint(q,m)
        if kind=='herm':
            r=isqrt(q);assert r*r==q
            return (r**m-(-1)**m)*(r**(m-1)-(-1)**(m-1))//(q-1)
        # split off hyperbolic planes from a-dimensional anisotropic kernel
        z=1
        for j in range(a+2,m+1,2):z=q*z+(q-1)*q**(j-2)
        return (z-1)//(q-1)
    v=prod(lines(n-2*j) for j in range(s));den=prod(qint(q,j) for j in range(1,s+1))
    assert v%den==0
    return v//den

def det(C,m):
    a=[list(row) for row in m];f=C.f;z=1;n=len(a)
    for j in range(n):
        i=next((i for i in range(j,n) if a[i][j]),None)
        if i is None:return 0
        if i!=j:a[i],a[j]=a[j],a[i];z=f.neg(z)
        p=a[j][j];z=f.mul(z,p)
        for i in range(j+1,n):
            c=f.mul(a[i][j],f.inv[p]);a[i]=[f.sub(x,f.mul(c,y)) for x,y in zip(a[i],a[j])]
    return z

def profile(C,a,b):
    """Formula for counts by (restriction dimension, rank of lift difference).
    Tiny-field tests extract invariant subspaces via vector enumeration; in
    general the same dimensions and form type are found by Gaussian elimination.
    """
    w,m=diff(C,a,b);h=len(m);q=C.q;f=C.f
    def mult(v,rows):return tuple(f.sum(f.mul(x,u[j]) for x,u in zip(v,rows)) for j in range(len(rows[0]) if rows else 0))
    def form(v,z):return f.sum(f.mul(x,C.bar(y)) for x,y in zip(mult(v,m),z))
    H=f.rref([v for v in product(range(q),repeat=h) if not any(mult(v,w))],h)
    hv=[v for v in product(range(q),repeat=h) if f.rref(H+(v,),h)==H]
    R0=f.rref([v for v in hv if not any(form(v,z) for z in H)],h)
    R=f.rref([v for v in hv if not any(mult(v,m))],h)
    rad,r0=len(R0),len(R);n=len(H)-rad
    span=R0;comp=[]
    for v in H:
        t=f.rref(span+(v,),h)
        if len(t)>len(span):comp.append(v);span=t
    mat=tuple(tuple(form(v,z) for z in comp) for v in comp)
    assert len(comp)==n and det(C,mat)!=0
    an=0
    if C.family=='Q':kind='alt'
    elif C.family=='H':kind='herm'
    elif q%2==0:
        kind='alt' if all(not mat[j][j] for j in range(n)) else 'even-nonalt'
    else:
        kind='odd-sym'
        if n%2:an=1
        elif n:
            disc=det(C,mat)
            if (n//2)%2:disc=f.neg(disc)
            an=0 if disc in {f.mul(x,x) for x in range(1,q)} else 2
    out={}
    for d in range(h+1):
        moments=[]
        for u in range(d+1):
            v0=0
            for v in range(min(rad,u)+1):
                z=nz(q,kind,n,an,u-v)
                if not z:continue
                for t in range(min(r0,v)+1):
                    g=gauss(q,rad-r0,v-t)
                    j=gauss(q,h-2*u+t,d-u)
                    if g and j:v0+=gauss(q,r0,t)*g*q**((r0-t)*(v-t)+(rad-v)*(u-v))*z*j
            moments.append(v0)
        for l in range(d+1):
            v=sum(mu(q,u-l)*gauss(q,u,l)*moments[u] for u in range(l,d+1))
            assert v>=0
            if v:out[d,d-l]=v
        assert sum(v for (dd,_),v in out.items() if dd==d)==gauss(q,h,d)
    return out

def accum(out,poly,scalar,shift=0):
    while len(out)<len(poly)+shift:out.append(0)
    for i,c in enumerate(poly):out[i+shift]+=scalar*c

@lru_cache(None)
def lattice(q,E,D,k,i,j,h,word):
    """Entry polynomial in z on the raw weighted quotient lattice.
    F=(q-1)*flat, A=(q-1)*full adjacency for integer coefficients.
    """
    n,alpha=D-k,i-k;state={(alpha,alpha):(1,)}
    for op in word:
        nxt={}
        for beta in range(n+1):
            for gamma in range(max(0,alpha+beta-n),min(alpha,beta)+1):
                v=[];rank=beta+k
                if op in ('R','A'):
                    w=1 if op=='R' else q-1
                    accum(v,state.get((beta-1,gamma),()),w*qint(q,beta-gamma))
                    accum(v,state.get((beta-1,gamma-1),()),w*q**(beta-gamma)*qint(q,gamma))
                if op in ('L','A'):
                    w=(1 if op=='L' else q-1)*E*q**rank
                    accum(v,state.get((beta+1,gamma+1),()),w*qint(q,alpha-gamma))
                    accum(v,state.get((beta+1,gamma),()),w*q**(alpha-gamma)*qint(q,n-alpha-beta+gamma))
                if op in ('F','A'):
                    accum(v,state.get((beta,gamma),()),1-E)
                    accum(v,state.get((beta,gamma),()),q**rank,1)
                if isinstance(op,int) and rank==op:accum(v,state.get((beta,gamma),()),1)
                while v and v[-1]==0:v.pop()
                if v:nxt[beta,gamma]=tuple(v)
        state=nxt
    return state.get((j-k,h-k),())

@lru_cache(None)
def radial(q,E,k,m):
    """Radial entries of z^m where z=((q-1)A+(E-1)I)/q^k."""
    if not m:return (Fraction(1),)+(Fraction(0),)*k
    x=radial(q,E,k,m-1);out=[]
    for r in range(k+1):
        c=qint(q,r);a=(E-1)*c;b=E*q**r*qint(q,k-r)
        y=(E-1)*x[r]+(q-1)*(a*x[r]+(c*x[r-1] if r else 0)+(b*x[r+1] if r<k else 0))
        out.append(y/q**k)
    return tuple(out)

@lru_cache(None)
def averaged(q,E,k,d,r,poly):
    e=ext(q,E,k,d,r)
    return sum(c*sum(e[l]*x for l,x in enumerate(reversed(radial(q,E,k,m)))) for m,c in enumerate(poly) if c)

def entry(q,E,D,i,j,h,P,word):
    v=0
    for k in range(h+1):
        p=lattice(q,E,D,k,i,j,h,word)
        if not p:continue
        for (d,r),c in P.items():
            if d<=k:
                v+=c*gauss(q,h-d,k-d)*mu(q,k-d)*size(q,E,d)*averaged(q,E,k,d,r,p)
    return Fraction(v,size(q,E,i))

def check(case):
    C=Charts(*case);q,E,D=C.q,C.E,C.D;N=len(C.vertices)
    flat=[[] for _ in range(N)];up=[[] for _ in range(N)];down=[[] for _ in range(N)]
    amb=[C.ambient(s,a) for s,a in C.vertices]
    for b,(t,c) in enumerate(C.vertices):
        for s in C.sub[t]:
            if len(s)+1==len(t):
                a=C.index[s,C.restrict(t,c,s)];up[a].append(b);down[b].append(a)
        for a,(s,x) in enumerate(C.vertices):
            if len(s)==len(t):
                actual=len(C.f.rref(amb[a]+amb[b],2*D+C.wdim))==D+1
                pred=s==t and rho(C,x,c)==1
                assert actual==pred
                if pred:flat[b].append(a)
    restrictions=extensions=profiles=entries=0
    for a,(s,x) in enumerate(C.vertices):
        for t in C.sub[s]:
            u=C.restrict(s,x,t);j=len(t);i=len(s)
            got=Counter(C.restrict(s,C.vertices[b][1],t) for b in flat[a])
            want=Counter({v:q**(i-j) for v in C.charts[t] if rho(C,u,v)==1})
            stay=(E-1)*qint(q,i-j)
            if stay:want[u]=stay
            assert got==want,(case,s,t,x,got,want)
            restrictions+=1
    for s in C.spaces:
        # Sample literal charts of each rank; all prescribed restriction charts.
        for x in C.charts[s][::max(1,len(C.charts[s])//3)]:
            for t in C.sub[s]:
                j=len(t);i=len(s);u=C.restrict(s,x,t);hist={}
                for y in C.charts[s]:
                    v=C.restrict(s,y,t);hist.setdefault(v,Counter())[i-rho(C,x,y)]+=1
                for v,cs in hist.items():
                    assert tuple(cs[l] for l in range(i+1))==ext(q,E,i,j,rho(C,u,v))
                    extensions+=1
    words=[(),('F',),('F','F'),('A',),('A',)*2,('A',)*3,('A',)*4,('R','F','L'),('F','R','F','L'),('A',1,'A','R'),('L','F','R','F')]
    sources=list(range(N)) if N<=20 else [C.index[s,x] for i in range(D+1) for s in [next(s for s in C.spaces if len(s)==i)] for x in C.charts[s][::max(1,len(C.charts[s])//3)]]
    cache={}
    for a in sources:
        s,x=C.vertices[a];i=len(s);sigs=[]
        for t,y in C.vertices:
            I=C.inter[s,t];h=len(I);xx=C.restrict(s,x,I);yy=C.restrict(t,y,I)
            key=diff(C,xx,yy)
            if key not in cache:
                p=profile(C,xx,yy)
                literal=Counter((len(J),rho(C,C.restrict(I,xx,J),C.restrict(I,yy,J))) for J in C.sub[I])
                assert p==literal,(case,xx,yy,p,literal)
                cache[key]=p;profiles+=1
            sigs.append((len(t),h,cache[key]))
        for word in words:
            v=[0]*N;v[a]=1
            for op in word:
                nv=[0]*N
                for z,c in enumerate(v):
                    if not c:continue
                    if op in ('A','R'):
                        for b in up[z]:nv[b]+=c*(q-1 if op=='A' else 1)
                    if op in ('A','L'):
                        for b in down[z]:nv[b]+=c*(q-1 if op=='A' else 1)
                    if op in ('F','A'):
                        for b in flat[z]:nv[b]+=c*(q-1)
                    if isinstance(op,int) and len(C.vertices[z][0])==op:nv[z]+=c
                v=nv
            for b,(j,h,p) in enumerate(sigs):
                got=entry(q,E,D,i,j,h,p,word)
                assert got==v[b],(case,word,a,b,got,v[b]);entries+=1
    print(case,'vertices',N,'restriction',restrictions,'extensions',extensions,'profiles',profiles,'entries',entries,flush=True)
    return restrictions,extensions,profiles,entries

if __name__=='__main__':
    cases=[('S',2,2,0),('S',2,3,0),('S',3,2,0),('Q',2,2,0),('Q',2,2,1),('Q',2,2,2),('Q',2,3,0),('Q',2,3,1),('Q',3,2,1),('Q',3,2,2),('H',4,2,0),('H',4,2,1),('S',4,2,0)]
    if len(sys.argv)>1:cases=[cases[int(sys.argv[1])]]
    totals=[0]*4
    for case in cases:
        for i,v in enumerate(check(case)):totals[i]+=v
    print('PASS',len(cases),'cases',totals)
