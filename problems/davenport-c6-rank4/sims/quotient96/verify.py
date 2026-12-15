#!/usr/bin/env python3
"""Independent verifier: 625-bit subset masks, not cardinality/height profiles."""
import argparse
from functools import lru_cache
from pathlib import Path

N=625
V=[tuple((a//5**i)%5 for i in range(4)) for a in range(N)]
encode=lambda x:sum(y*5**i for i,y in enumerate(x))
ADD=[[encode((x+y)%5 for x,y in zip(a,b)) for b in V] for a in V]
MUL=[[encode((k*x)%5 for x in a) for a in V] for k in range(14)]
MASKS=[[(sum(1<<a for a in range(N) if V[a][j]<5-k),sum(1<<a for a in range(N) if V[a][j]>=5-k)) for k in range(5)] for j in range(4)]

def translate(a,bits):
    for j,k in enumerate(V[a]):
        if k:
            low,high=MASKS[j][k]
            bits=((bits&low)<<(k*5**j))|((bits&high)>>((5-k)*5**j))
    return bits

def values(bits):
    while bits:
        t=bits&-bits; bits-=t; yield t.bit_length()-1

def parse_domains(path):
    for ln in Path(path).read_text().splitlines():
        a=list(map(int,ln.split())); i,S,k=a[:3]; F=a[3:3+k]; n=a[3+k]; rest=a[4+k:]; assert len(rest)==2*n
        D=rest[::2]; assert 0<S<N and all(0<=x<N for x in F+D) and len(set(D))==n
        assert 0 not in F and S not in F and not(set(D)&(set(F)|{0,S}))
        yield i,S,F,D

def parse_cert(path):
    for ln in Path(path).read_text().splitlines():
        a=list(map(int,ln.split())); i,h,g,k=a[:4]; assert 0<h<N and 0<g<=30 and len(a)==4+k*g
        C=[tuple(a[4+j*g:4+(j+1)*g]) for j in range(k)]
        assert len(set(C))==k and all(all(0<=x<=12 for x in c) and 1<=sum(c)<=12 for c in C)
        yield i,h,g,C

def antichain(xs):
    out=[]
    for s in sorted(set(xs),key=int.bit_count):
        if not any(t&s==t for t in out): out.append(s)
    return tuple(out)

def verify_case(case,cert):
    i,S,F,D=case; ic,h,g,C=cert; assert i==ic
    p=next(j for j in range(4) if V[h][j]); inv=pow(V[h][p],-1,5)
    def q(a): return ADD[a][MUL[(-V[a][p]*inv)%5][h]]
    groups={}
    for a in D: groups.setdefault(q(a),[]).append(a)
    keys=sorted(groups); assert len(keys)==g
    ds=[sorted(groups[k]) for k in keys]; B=sum(1<<a for a in set(F)|{0,S})
    caps=[min(c[j]-1 for c in C if c[j] and sum(c)==c[j]) for j in range(g)]
    @lru_cache(None)
    def profiles(j,n):
        out=[]; G=ds[j]
        def dfs(k,left,s):
            if not left: out.append(s); return
            for u in range(k,len(G)):
                t=translate(G[u],s)
                if not t&B: dfs(u,left-1,s|t)
        dfs(0,n,1)
        return antichain(out)
    def merge(s,t):
        out=s
        for x in values(t^1):
            z=translate(x,s)
            if z&B: return None
            out|=z
        return out
    @lru_cache(None)
    def feasible(c):
        js=sorted((j for j in range(g) if c[j]),key=lambda j:len(profiles(j,c[j])))
        def dfs(k,s):
            if k==len(js):return True
            for t in profiles(js[k],c[js[k]]):
                z=merge(s,t)
                if z is not None and dfs(k+1,z):return True
            return False
        return dfs(0,1)
    for c in C:
        assert not feasible(c), ('false obstruction',i,c)
    possible=[set() for _ in range(g+1)]; possible[g]={(0,0)}
    for j in range(g-1,-1,-1):
        possible[j]={(n+k,ADD[z][MUL[k][keys[j]]]) for n,z in possible[j+1] for k in range(min(caps[j],13-n)+1)}
    target=q(S); count=0
    def dfs(j,n,z,c):
        nonlocal count
        if (n,z) not in possible[j]:return
        if j==g:
            assert n==0 and z==0
            count+=1
            assert any(all(x>=y for x,y in zip(c,b)) for b in C), ('uncovered',i,c)
            return
        for k in range(min(n,caps[j])+1): dfs(j+1,n-k,ADD[z][MUL[(-k)%5][keys[j]]],c+(k,))
    dfs(0,13,target,())
    return count,len(C),max(caps),max(sum(c) for c in C)

def main():
    p=argparse.ArgumentParser();p.add_argument('domains');p.add_argument('certificate');p.add_argument('--lo',type=int,default=0);p.add_argument('--hi',type=int,default=10**9);a=p.parse_args()
    domains=list(parse_domains(a.domains)); certs=list(parse_cert(a.certificate)); assert len(domains)==len(certs) and [x[0] for x in domains]==list(range(len(domains)))
    total=0; obs=0; caps=0; length=0; n=0
    for case,cert in zip(domains,certs):
        if not a.lo<=case[0]<a.hi:continue
        count,k,cap,L=verify_case(case,cert); total+=count;obs+=k;caps=max(caps,cap);length=max(length,L);n+=1
        print(case[0],count,k,cap,L,flush=True)
    print(f'PASS cases {n} covered {total} obstructions {obs} maxcap {caps} maxlen {length}')
if __name__=='__main__':main()
