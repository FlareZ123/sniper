"""Finite universal lower-table certificate for recursive theta blocks.
Run in the same directory as affine_cactus_agent19.py (stdlib only).
Python 3.11+, assertions enabled. Default certifies three-path theta blocks.
Parent attachment is an internal vertex of a constituent path.
--max-paths 0 or >3 is experimental and may fail to close.
"""
from collections import defaultdict, deque, Counter
from functools import lru_cache
from itertools import product
import argparse
import affine_cactus_agent19 as c

N=c.N
FULL=(1<<N)-1

@lru_cache(maxsize=200000)
def adj_union(v):
    z=0
    for p in c.bits(v): z |= c.ADJ[p]
    return z

def common_masks(T,W):
    U=[[511]*N for p in range(N)]
    for p in range(N):
        for a,b in product(range(3),repeat=2):
            v=FULL
            for A in T+W:
                v &= adj_union((A[a*N+p]>>(b*N))&FULL)
                if not v: break
            off=511^(1<<(3*a+b))
            for q in c.bits(FULL^v): U[p][q]&=off
    return U

@lru_cache(None)
def margins(n):
    return tuple((a,b,n-a-b) for a in range(n+1) for b in range(n-a+1))

@lru_cache(None)
def pair_margins(n,mask):
    if n==0: return frozenset({((0,0,0),(0,0,0))})
    pairs=[(a,b) for a,b in product(range(3),repeat=2) if mask>>(3*a+b)&1]
    return frozenset((c.plus(x,c.E[a]),c.plus(y,c.E[b]))
                     for x,y in pair_margins(n-1,mask) for a,b in pairs)

def filler(p,q,mask):
    i,j=c.TGT[p][1],c.TGT[q][1]
    if i<0 or j<0: return False
    a,b=[x for x in range(3) if x!=i]
    x,y=[x for x in range(3) if x!=j]
    g=(1<<(3*a+x))|(1<<(3*b+y))
    h=(1<<(3*a+y))|(1<<(3*b+x))
    return mask&g==g or mask&h==h

@lru_cache(None)
def packer(l):
    # Project each nonempty lane (p,m) to bit p. All operations
    # distribute over bitwise OR, so checking every singleton suffices.
    lane=sum(1<<(l*i) for i in range(256))
    even=[sum(((1<<(1<<j))-1)<<(2*l*(1<<j)*i)
              for i in range(256//(2*(1<<j)))) for j in range(8)]
    def pack(v):
        a=v; k=1
        while 2*k<=l: a|=a>>k; k*=2
        if k<l: a|=a>>(l-k)
        v=a&lane
        for j,e in enumerate(even):
            k=1<<j; v=(v&e)|((v&(e<<(l*k)))>>((l-1)*k))
        return v
    assert pack(0)==0
    assert all(pack(1<<i)==1<<(i//l) for i in range(l*N))
    return pack

def bundle_tables(R,U,n,direct,pump=False):
    rr=[(h,s,F) for (h,s),Fs in R.items() for F in Fs]; nr=len(rr)
    M=margins(n); l=len(M); idx={m:i for i,m in enumerate(M)}
    @lru_cache(None)
    def rel(mask):
        A=[0]*l
        for a,b in pair_margins(n,mask): A[idx[a]] |= 1<<idx[b]
        return A
    K=[0]*(N*l)
    for p,q in product(range(N),repeat=2):
        mask=U[p][q]
        if not mask or (direct and not (c.ADJ[p]>>q)&1): continue
        if pump and not filler(p,q,mask): continue
        for a,bb in enumerate(rel(mask)): K[p*l+a] |= bb<<(q*l)
    @lru_cache(None)
    def image(v):
        o=0
        for i in c.bits(v): o|=K[i]
        return o
    zs=list(range(3)) if direct else [None]
    C=[[[0]*nr for _ in range(3)] for _ in zs]
    for j,(h,s,F) in enumerate(rr):
        for p,(d,i,q,_) in enumerate(c.TGT):
            if d!=c.adddeg(h,n+1+direct): continue
            for a,zid,k in product(range(3),range(len(zs)),range(l)):
                w=c.plus(c.E[a],M[k]); z=zs[zid]
                if z is not None: w=c.plus(w,c.E[z])
                if F[p]&c.bit(i,c.valsub(i,q,c.proj(i,w))):
                    C[zid][a][j]|=1<<(l*p+k)
    D=[sum(((1<<l)-1)<<(l*p) for p in c.bits(row)) for row in c.ADJ]
    S=[[[[image(C[z][a][f]&D[r]) for r in range(N)]
          for a in range(3)] for z in range(len(zs))] for f in range(nr)]
    ppack=lru_cache(maxsize=200000)(packer(l)); J=[]
    for f,g in product(range(nr),repeat=2):
        A=[]
        for a in range(3):
            for r in range(N):
                row=0
                for b in range(3):
                    v=0
                    for z in range(len(zs)): v|=S[f][z][a][r]&C[z][b][g]
                    row|=ppack(v)<<(b*N)
                A.append(row)
        J.append(tuple(A))
    return J

def antichain(tables):
    groups=defaultdict(list)
    for A in tables: c.addmin(groups[c.walk_end(A)],A)
    return [A for L in groups.values() for A in L]

def two_sided_walks(T,J):
    groups=defaultdict(list)
    for A in J: c.addmin(groups[c.walk_end(A)],A)
    Q=deque((d,A) for d,L in groups.items() for A in L); seen=set()
    while Q:
        d,A=Q.popleft()
        if A in seen: continue
        seen.add(A)
        if A not in groups[d]: continue
        for B in T:
            for C in (c.comp(A,B),c.comp(B,A)):
                e=c.walk_end(C)
                if c.addmin(groups[e],C): Q.append((e,C))
    return [A for L in groups.values() for A in L]

def shapes_for(m):
    if m==0:
        return [(1,True,False),(2,False,False),(2,True,False)]+[
          (n,d,True) for n in range(3,7) for d in (False,True)]
    assert m>=3
    return [(n,d,False) for d in (False,True)
            for n in range(2-int(d),m-int(d))]

def bases(R,T,W,shapes):
    U=common_masks(T,W); assert any(v for row in U for v in row)
    J=[]; count=0
    for n,d,pump in shapes:
        A=bundle_tables(R,U,n,d,pump); count+=len(A)
        J=antichain(J+A)
        print('base shape',n,d,pump,'cases',len(A),'minima so far',len(J),flush=True)
    return J,count

def discover(shapes):
    R,B,T,W=c.discover()
    for rnd in range(20):
        R=c.roots(B); Bnew=defaultdict(list); T=[]
        for (h,s),Fs in R.items():
            for F in Fs:
                c.addmin(Bnew[1,min(2,s+1)],c.bridge(h,F)); c.addmin(T,c.trans(h,F))
        W=c.walks(T,W)
        for A in W: c.addmin(Bnew[2,2],c.close(A))
        for k,Fs in B.items():
            for F in Fs: c.addmin(Bnew[k],F)
        J,count=bases(R,T,W,shapes); V=two_sided_walks(T,J)
        for A in V: c.addmin(Bnew[2,2],c.close(A))
        print('round',rnd,'R',sum(map(len,R.values())),'B',sum(map(len,Bnew.values())),
              'T',len(T),'W',len(W),'J',len(J),'V',len(V),flush=True)
        if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):
            return R,Bnew,T,W,J,V
        B=Bnew
    raise AssertionError('not closed')

def verify(R,B,T,W,J,V,shapes):
    c.verify(R,B,T,W)
    U=common_masks(T,W); count=Counter()
    groups=defaultdict(list)
    for A in V: groups[c.walk_end(A)].append(A)
    def covered(A): return c.contains(groups[c.walk_end(A)],A) or c.contains(groups[-1],A)
    for n,d,pump in shapes:
        for A in bundle_tables(R,U,n,d,pump):
            assert covered(A); count['bundle']+=1
    for A in V:
        assert c.contains(B[2,2],c.close(A)); count['theta-close']+=1
        for D in T:
            assert covered(c.comp(A,D)); count['right']+=1
            assert covered(c.comp(D,A)); count['left']+=1
    print('PASS theta',dict(count),'R',sum(map(len,R.values())),
          'B',sum(map(len,B.values())),'T',len(T),'W',len(W),
          'J',len(J),'V',len(V),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--max-paths',type=int,default=3)
    a=p.parse_args(); sh=shapes_for(a.max_paths)
    verify(*discover(sh),sh)
