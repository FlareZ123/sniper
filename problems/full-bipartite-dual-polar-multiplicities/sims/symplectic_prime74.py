#!/usr/bin/env python3
"""Odd symplectic signed determinant prime layer ranks and Jordan frontier.

Coefficient closure in Sym^((p-1)/2)(exterior^D F_p^(2D)), sparse by torus
weights. All extension degrees use powers of these prime layer-pair ranks.
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import product, combinations
from math import comb, factorial
import argparse, time


def add(v,w,a,p):
    if a:
        for k,b in w.items():
            c=(v.get(k,0)+a*b)%p
            if c:v[k]=c
            elif k in v:del v[k]


class Basis:
    def __init__(self,p):self.p=p;self.rows={}
    def insert(self,v):
        v=dict(v)
        while v:
            k=min(v)
            if k not in self.rows:
                a=pow(v[k],-1,self.p)
                v={m:b*a%self.p for m,b in v.items()}
                self.rows[k]=v
                return v
            add(v,self.rows[k],-v[k],self.p)
        return None


def replace(S,src,dst):
    if not ((S>>src)&1) or ((S>>dst)&1):return S,0
    T=S^(1<<src)
    parity=((S&((1<<src)-1)).bit_count()+(T&((1<<dst)-1)).bit_count())%2
    return T|(1<<dst),(-1)**parity


def root_maps(n):
    # Coordinates 0..n-1 are e; n..2n-1 are f. Pairwise simple
    # replacements in each root commute, and share the parameter xi.
    subsets=[sum(1<<j for j in c) for c in combinations(range(2*n),n)]
    roots=[]
    def append(moves,shift):
        M={}
        for S in subsets:
            terms={(0,S):1}
            for src,dst,sign in moves:
                out=dict(terms)
                for (d,T),a in terms.items():
                    U,b=replace(T,src,dst)
                    if b:out[d+1,U]=out.get((d+1,U),0)+a*b*sign
                terms=out
            M[S]=tuple((d,T,a) for (d,T),a in terms.items() if a)
        roots.append((M,tuple(shift)))
    for j in range(n):
        for l in range(n):
            if j==l:continue
            v=[0]*n;v[j]=-1;v[l]=1
            append([(n+j,n+l,1),(l,j,-1)],v)
    for j in range(n):
        for l in range(j,n):
            v=[0]*n;v[j]-=1;v[l]-=1
            moves=[(n+j,l,1)] if j==l else [(n+j,l,1),(n+l,j,1)]
            append(moves,v)
    return roots


@lru_cache(maxsize=300000)
def weight(n,m):return tuple(sum(((S>>(n+j))&1)-((S>>j)&1) for S in m) for j in range(n))


roots={}
@lru_cache(maxsize=300000)
def coeff_monomial(m,op,n,p):
    M=roots[n][op][0]
    terms={(0,()):1}
    for S in m:
        out={}
        for (d,T),a in terms.items():
            for e,U,b in M[S]:
                k=d+e,tuple(sorted(T+(U,)))
                c=(out.get(k,0)+a*b)%p
                if c:out[k]=c
                elif k in out:del out[k]
        terms=out
    out=defaultdict(dict)
    for (d,T),a in terms.items():
        if d:out[d][T]=a
    return tuple((d,tuple(v.items())) for d,v in out.items())


def layer_space(n,i,p):
    assert p%2
    h=(p-1)//2
    if n not in roots:roots[n]=root_maps(n)
    out={};queue=deque()
    def insert(w,v):
        if not v:return
        z=out.setdefault(w,Basis(p)).insert(v)
        if z is not None:queue.append((w,z))
    S=sum(1<<(n+j) for j in range(i))+sum(1<<j for j in range(i,n))
    seed=(S,)*h
    insert(weight(n,seed),{seed:1})
    while queue:
        w,v=queue.popleft()
        for op,(M,shift) in enumerate(roots[n]):
            if any(not -h<=x+d<=h for x,d in zip(w,shift)):continue
            outd=defaultdict(dict)
            for mon,a in v.items():
                for d,z in coeff_monomial(mon,op,n,p):
                    add(outd[d],dict(z),a,p)
            for d,z in outd.items():
                if not z:continue
                w2=tuple(x+d*y for x,y in zip(w,shift))
                assert weight(n,next(iter(z)))==w2
                insert(w2,z)
    return out


def dim(V):return sum(len(b.rows) for b in V.values())


@lru_cache(maxsize=300000)
def pairing_factor(n,m,p):
    h=(p-1)//2
    val=pow(factorial(h),-1,p)
    for S in set(m):val=val*factorial(m.count(S))%p
    for S in m:
        invs=sum(j-(S&((1<<j)-1)).bit_count() for j in range(2*n) if (S>>j)&1)
        val=val*(-1)**invs%p
    return val


def rank_pair(n,p,U,V):
    mask=(1<<(2*n))-1;total=0
    for w,B in U.items():
        w2=tuple(-a for a in w)
        if w2 not in V:continue
        right=list(V[w2].rows.values());col=defaultdict(dict)
        for j,v in enumerate(right):
            for m,a in v.items():col[m][j]=a
        R=Basis(p)
        for u in B.rows.values():
            row={}
            for m,a in u.items():
                mc=tuple(sorted(mask^S for S in m))
                add(row,col[mc],a*pairing_factor(n,m,p),p)
            R.insert(row)
        total+=len(R.rows)
    return total


def correction_rank(n,R,f=1):
    C=0
    for e in (0,1):
        eta=(n-e)%2
        m=(n-e-eta)//2
        if m<1:continue
        I=e+2*m;J=eta+2*m
        C+=R[I][J]**f
        C+=sum(R[e+2*a][eta+2*(m-a)]**f for a in range(1,m))
    return C


def table(n,p):
    start=time.monotonic()
    V=[layer_space(n,i,p) for i in range(n+1)]
    dims=[dim(v) for v in V]
    R=[[rank_pair(n,p,u,v) for v in V] for u in V]
    assert R==[list(a) for a in zip(*R)]
    assert all(R[i][j]==0 for i in range(n+1) for j in range(n+1) if i+j<n)
    assert all(R[i][j]-(R[i-1][j] if i else 0)-(R[i][j-1] if j else 0)+(R[i-1][j-1] if i and j else 0)>=0 for i in range(n+1) for j in range(n+1))
    if n==2:assert R[2][2]==(p*p+1)//2
    # Literal rank of the threshold pairing on the direct sum of layer
    # feature spaces, rather than the rank-profile simplification.
    if sum(dims)<=4000:
        M=Basis(p);mask=(1<<(2*n))-1
        cols=defaultdict(dict);k=0
        for j,space in enumerate(V):
            for bb in space.values():
                for v in bb.rows.values():
                    for mon,c in v.items():cols[j,mon][k]=c
                    k+=1
        for i,space in enumerate(V):
            for bb in space.values():
                for u in bb.rows.values():
                    row={}
                    for mon,a in u.items():
                        mc=tuple(sorted(mask^S for S in mon));s=a*pairing_factor(n,mon,p)
                        for j in range(n+2-i,n+1,2):add(row,cols[j,mc],s,p)
                    M.insert(row)
        assert len(M.rows)==correction_rank(n,R)
    print(f'D={n} p={p} dims={dims} R={R} C={correction_rank(n,R)} rank A^D={n-1+correction_rank(n,R)} seconds={time.monotonic()-start:.3f}',flush=True)
    return R


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--n',type=int,default=3);ap.add_argument('--p',type=int,default=3);ap.add_argument('--tests',action='store_true');a=ap.parse_args()
    if a.tests:
        for p,hi in [(3,6),(5,4),(7,3),(11,2)]:
            for n in range(2,hi+1):table(n,p)
    else:table(a.n,a.p)
