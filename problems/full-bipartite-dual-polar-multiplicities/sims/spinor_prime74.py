#!/usr/bin/env python3
"""Pure-spinor prime layer ranks for split orthogonal modular opposition.

No finite-field vertex enumeration. Each layer is a coefficient-operator
orbit in Sym^(p-1)(exterior parity); extension degrees take tensor powers.
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import product
from math import comb, factorial
import argparse, time


def add(v,w,a,p):
    if a:
        for k,b in w.items():
            c=(v.get(k,0)+a*b)%p
            if c:v[k]=c
            elif k in v:del v[k]


class Basis:
    def __init__(self,p): self.p=p;self.rows={}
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


def contraction(S,j):
    if not (S>>j)&1:return 0,0
    return S^(1<<j),(-1)**((S&((1<<j)-1)).bit_count())


def wedge(S,j):
    if (S>>j)&1:return 0,0
    return S|(1<<j),(-1)**((S&((1<<j)-1)).bit_count())


def root_maps(n):
    result=[]
    for j in range(n):
        for l in range(n):
            if j==l:continue
            M={}
            for S in range(1<<n):
                T,a=contraction(S,j);U,b=wedge(T,l)
                if a*b:M[S]=(U,a*b)
            result.append((M,j,l,False))
    for j in range(n):
        for l in range(j+1,n):
            M={}
            for S in range(1<<n):
                T,a=contraction(S,l);U,b=contraction(T,j)
                if a*b:M[S]=(U,a*b)
            result.append((M,j,l,True))
    return result


def weight(n,m):return tuple(sum((S>>j)&1 for S in m) for j in range(n))


@lru_cache(maxsize=200000)
def coeff_monomial(m,op_id,n,p):
    M=roots[n][op_id][0]
    counts={S:m.count(S) for S in set(m)}
    source=[(S,c) for S,c in counts.items() if S in M]
    out=defaultdict(dict)
    for es in product(*(range(c+1) for S,c in source)):
        d=sum(es)
        if not d:continue
        cur=dict(counts);a=1
        for (S,c),e in zip(source,es):
            T,s=M[S];cur[S]-=e;cur[T]=cur.get(T,0)+e
            a=a*comb(c,e)*s**e%p
        key=tuple(sorted(S for S,c in cur.items() for _ in range(c)))
        z=(out[d].get(key,0)+a)%p
        if z:out[d][key]=z
        elif key in out[d]:del out[d][key]
    return tuple((d,tuple(v.items())) for d,v in out.items() if v)


roots={}
def layer_space(n,i,p,m=None):
    if m is None:m=n
    h=p-1
    roots.setdefault(n,root_maps(n))
    out={};queue=deque()
    def insert(w,v):
        if not v:return
        z=out.setdefault(w,Basis(p)).insert(v)
        if z is not None:queue.append((w,z))
    seed=((1<<i)-1,)*h
    insert(weight(n,seed),{seed:1})
    while queue:
        w,v=queue.popleft()
        for op,(M,j,l,contract) in enumerate(roots[n]):
            if not w[j]:continue
            if contract:
                if not w[l]:continue
            elif j>=m or w[l]>=h:continue
            outd=defaultdict(dict)
            for mon,a in v.items():
                for d,z in coeff_monomial(mon,op,n,p):
                    add(outd[d],dict(z),a,p)
            for d,z in outd.items():
                if not z:continue
                w2=list(w);w2[j]-=d;w2[l]+= -d if contract else d
                assert weight(n,next(iter(z)))==tuple(w2)
                insert(tuple(w2),z)
    return out


def dim(V):return sum(len(b.rows) for b in V.values())


def pairing_factor(n,m,p):
    h=p-1
    inv=pow(factorial(h),-1,p)
    val=inv
    for S in set(m):val=val*factorial(m.count(S))%p
    # B(e_S,e_complement)=top(reverse(e_S) wedge e_complement)
    for S in m:
        k=S.bit_count()
        invs=sum(j-(S&((1<<j)-1)).bit_count() for j in range(n) if (S>>j)&1)
        val=val*(-1)**(k*(k-1)//2+invs)%p
    return val


def rank_pair(n,p,U,V):
    h=p-1;mask=(1<<n)-1;total=0
    for w,B in U.items():
        w2=tuple(h-a for a in w)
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


def table(n,p,m=None):
    if m is None:m=n
    start=time.monotonic()
    V=[layer_space(n,i,p,m) for i in range(m+1)]
    dims=[dim(v) for v in V]
    R=[[rank_pair(n,p,u,v) for v in V] for u in V]
    assert R==[list(a) for a in zip(*R)]
    for i in range(m+1):
        for j in range(m+1):
            if i+j<n or (i+j-n)%2:assert R[i][j]==0
            if p==2:
                assert R[i][j]==sum(comb(n,k) for k in range(n+1) if k<=i and n-k<=j and (k-i)%2==0 and (n-k-j)%2==0)
        if p==2:assert dims[i]==sum(comb(n,k) for k in range(i+1) if (i-k)%2==0)
        if i>=2:assert dims[i]>=dims[i-2]
    print(f'n={n} p={p} m={m} dims={dims} R={R} seconds={time.monotonic()-start:.3f}',flush=True)
    return dims,R


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--n',type=int,default=4);ap.add_argument('--p',type=int,default=3);ap.add_argument('--m',type=int);ap.add_argument('--tests',action='store_true');a=ap.parse_args()
    if a.tests:
        for p in (2,3,5,7):
            for n in range(2,{2:8,3:7,5:6,7:5}[p]):
                dims,R=table(n,p)
                for d in (1,2):
                    if n-d>=0:
                        ds,rs=table(n,p,n-d)
                        assert ds==dims[:n-d+1] and rs==[x[:n-d+1] for x in R[:n-d+1]]
                if n==3:assert R[2][1]==p*(p+1)//2
                if n==4:assert R[2][2]==(2*p**3+p)//3
    else:table(a.n,a.p,a.m)
