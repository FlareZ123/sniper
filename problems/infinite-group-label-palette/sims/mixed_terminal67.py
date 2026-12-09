"""Exact lower-table closure for terminal-rooted recursive theta blocks.
This standalone checker uses only the companion mixed affine profile module.
"""
from collections import defaultdict, Counter, deque
from functools import lru_cache
from itertools import product, combinations_with_replacement, permutations
import argparse, gc
import affine_mixed67 as c
N=c.N; FULL=(1<<N)-1

def matchdeg(h,d): return c.matches(h,d)

@lru_cache(maxsize=200000)
def adj_union(v):
    z=0
    for p in c.bits(v):z |= c.ADJ[p]
    return z

def mask_planes(A):
    return tuple(sum(adj_union((A[a*N+p]>>(b*N))&FULL)<<(p*N) for p in range(N)) for a,b in product(range(3),repeat=2))

@lru_cache(None)
def margins(n):
    return tuple((a,b,n-a-b) for a in range(n+1) for b in range(n-a+1))

@lru_cache(None)
def pair_encoding(n):
    base=n+1
    W=(1,base,0); Z=(base**2,base**3,0)
    shifts=tuple(a+b for a in W for b in Z)
    M=margins(n)
    P=tuple(tuple(1<<(x[0]+base*x[1]+base**2*y[0]+base**3*y[1]) for y in M) for x in M)
    return shifts,P

PERMS=tuple(permutations(range(3)))
SYMS=tuple(product(PERMS,repeat=2))
@lru_cache(None)
def margin_perm(n,p):
    M=margins(n);idx={x:i for i,x in enumerate(M)};inv=tuple(p.index(i) for i in range(3))
    return tuple(idx[tuple(x[i] for i in inv)] for x in M)

def shapes(m,terminal=True):
    delta=int(not terminal)
    assert m>=3
    return [(n,d,False) for d in (0,1) for n in range(3-d-delta,m+1-d-delta)]

def roots_diag(B):
    R=defaultdict(list);R[0,0]=[c.R0];Q=deque([(0,0,c.R0)]);origin={(0,0,c.R0):None}
    while Q:
        h,s,F=Q.popleft()
        if F not in R[h,s]:continue
        for (e,t),Gs in B.items():
            hp,sp=c.adddeg(h,e),min(2,s+t)
            for j,G in enumerate(Gs):
                H=c.combine(F,G)
                if sp==2 and not c.accept(hp,H):
                    chain=[((h,s),(e,t),j)]
                    while origin[h,s,F] is not None:
                        h0,s0,F0,k,j0=origin[h,s,F];chain.append(((h0,s0),k,j0));h,s,F=h0,s0,F0
                    print('FAIL ROOT',hp,sp,'chain',list(reversed(chain)),flush=True)
                    raise AssertionError(('unaccepted root',hp,sp))
                if c.addmin(R[hp,sp],H):origin[hp,sp,H]=(h,s,F,(e,t),j);Q.append((hp,sp,H))
    return R
def global_types(T,W):
    L=[]
    for A in T+W:c.addmin(L,mask_planes(A))
    return L

def signatures(L):
    n=N*N; bytecount=(n+7)//8;S=[[0]*9 for _ in range(n)]
    for t,P in enumerate(L):
        tb=1<<t
        for e,p in enumerate(P):
            v=p.to_bytes(bytecount,'little')
            for i,b in enumerate(v):
                j=i*8
                for k in c.bits(b):
                    if j+k<n:S[j+k][e]|=tb
    return tuple(tuple(s) for s in S)

class TupleCover:
    def __init__(self,n,L):
        self.n=n;self.L=L
        ts=list(combinations_with_replacement(range(L),n));self.full=(1<<len(ts))-1
        self.pos=[[0]*L for _ in range(n)]
        for k,tt in enumerate(ts):
            for j,t in enumerate(tt):self.pos[j][t]|=1<<k
        self.shifts,self.codes=pair_encoding(n)
        self.codes=tuple(tuple(b.bit_length()-1 for b in a) for a in self.codes)
        self.margin=margins(n);self.l=len(self.margin)
        self.pos_union=lru_cache(maxsize=120000)(self.pos_union)
        self.raw=lru_cache(maxsize=256)(self.raw)
        self.relation=lru_cache(maxsize=256)(self.relation)
        self.canon=lru_cache(maxsize=40000)(self.canon)
    def pos_union(self,j,s):
        a=0
        for t in c.bits(s):a|=self.pos[j][t]
        return a
    def raw(self,sig):
        D={0:self.full}
        for j in range(self.n):
            allow=[(self.shifts[e],self.pos_union(j,v)) for e,v in enumerate(sig) if v]
            E={}
            for k,v in D.items():
                for shift,m in allow:
                    w=v&m
                    if w:E[k+shift]=E.get(k+shift,0)|w
            D=E
        return tuple(tuple(D.get(k,0) for k in row) for row in self.codes)
    def canon(self,sig):
        return min((tuple(sig[3*a.index(i//3)+b.index(i%3)] for i in range(9)),j) for j,(a,b) in enumerate(SYMS))
    def relation(self,sig):
        cf,j=self.canon(sig);a,b=SYMS[j];x,y=margin_perm(self.n,a),margin_perm(self.n,b);R=self.raw(cf)
        return tuple(tuple(R[i][j] for j in y) for i in x)

def target_adaptive_term(R,L,S,n,direct):
    rr=[(h,s,A) for (h,s),As in R.items() for A in As]; nr=len(rr)
    tc=TupleCover(n,len(L)); M=tc.margin;l=len(M); X=margins(n+direct);idx={x:i for i,x in enumerate(X)};zrange=range(3) if direct else [None]
    Z=[]; Q=[]
    for z in zrange:
        k=c.E[z] if z is not None else (0,0,0);Y=[c.plus(x,k) for x in M]
        Z.append(tuple(idx[y] for y in Y));C=[[0]*l for _ in range(N)]
        for f,(h,s,A) in enumerate(rr):
            for q,(e,i,y,_) in enumerate(c.TGT):
                if not matchdeg(c.adddeg(h,n+direct),e):continue
                for j,x in enumerate(Y):
                    if A[q]&c.bit(i,c.valsub(i,y,c.proj(i,x))):C[q][j]|=1<<f
        Q.append(C)
    B=[[0]*N for _ in rr]
    for p,(_,i,_,_) in enumerate(c.TGT):
        P=[c.bit(i,c.proj(i,x))&c.MASK[p] for x in X]
        if not any(P):continue
        COV=[[0]*nr for _ in X]; need=[((1<<nr)-1) if m else 0 for m in P]
        for q in range(N):
            if not any(need):break
            if direct and not (c.ADJ[p]>>q)&1:continue
            if not any(any(C[q]) for C in Q):continue
            V=tc.relation(S[p*N+q])
            for z,C in enumerate(Q):
                CQ=C[q];ZX=Z[z]
                if not any(CQ):continue
                for a,row in enumerate(V):
                    k=ZX[a];F=need[k]
                    if not F:continue
                    CK=COV[k]
                    for j,v in enumerate(row):
                        if not v:continue
                        for f in c.bits(CQ[j]&F):
                            w=CK[f]|v;CK[f]=w
                            if w==tc.full:
                                B[f][p]|=P[k];need[k]&=~(1<<f);F&=~(1<<f)
                        if not F:break
        if p%60==0:print('  p',p,'/',N,'type tuples',tc.full.bit_count(),flush=True)
    print('  coverage caches',tc.raw.cache_info(),tc.relation.cache_info(),flush=True)
    return [tuple(A) for A in B]

def discover_terminal(maxpaths=3):
    R,B,T,W=c.discover();ts=shapes(maxpaths,True)
    for rnd in range(20):
        R=roots_diag(B);T=[];Bnew=defaultdict(list)
        for (h,s),Fs in R.items():
            for A in Fs:c.addmin(Bnew[1,min(2,s+1)],c.bridge(h,A));c.addmin(T,c.trans(h,A))
        W=c.walks(T,W)
        for A in W:c.addmin(Bnew[2,2],c.close(A))
        for k,Fs in B.items():
            for A in Fs:c.addmin(Bnew[k],A)
        L=global_types(T,W);S=signatures(L);print('types',len(L),'signatures',len(set(S)),flush=True)
        for n,d,pump in ts:
            assert not pump
            A=target_adaptive_term(R,L,S,n,d);key=(c.adddeg(0,n+d),2)
            for G in A:c.addmin(Bnew[key],G)
            print('term',n,d,'min',len(Bnew[key]),'empty',sum(not any(x) for x in A),flush=True)
        print('ROUND',rnd,'R',sum(map(len,R.values())),'B',[(k,len(v)) for k,v in Bnew.items()],'T',len(T),'W',len(W),flush=True)
        if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):return R,Bnew,T,W,ts
        B=Bnew;c.IMAGE.clear();gc.collect()
    raise AssertionError('not closed')

def verify_terminal(R,B,T,W,ts):
    c.verify(R,B,T,W);L=global_types(T,W);S=signatures(L);count=0
    for n,d,pump in ts:
        for A in target_adaptive_term(R,L,S,n,d):
            assert c.contains(B[c.adddeg(0,n+d),2],A);count+=1
    print('PASS target-adaptive terminal',count,flush=True)


# Literal test of the bitset tuple DP and its color-permutation acceleration.
def check_tuple_cover():
    import random
    rng=random.Random(67);cases=0
    for n in (1,2,3,4):
        for _ in range(60):
            l=rng.randrange(1,6);tc=TupleCover(n,l)
            sig=tuple(rng.randrange(1<<l) for _ in range(9))
            expected=[[0]*len(tc.margin) for _ in tc.margin];idx={x:i for i,x in enumerate(tc.margin)}
            for k,tt in enumerate(combinations_with_replacement(range(l),n)):
                for es in product(*(tuple(e for e,v in enumerate(sig) if v>>t&1) for t in tt)):
                    x=tuple(sum(e//3==i for e in es) for i in range(3));y=tuple(sum(e%3==i for e in es) for i in range(3))
                    expected[idx[x]][idx[y]]|=1<<k
            assert tc.relation(sig)==tuple(map(tuple,expected));cases+=1
    print('PASS literal tuple coverage',cases,flush=True)

if __name__=='__main__':
    assert (c.MARKER,c.DIFF,c.PARTDIFF,c.BAL,c.PARTBAL,c.EXACT)==(2,4,4,2,4,4)
    p=argparse.ArgumentParser();p.add_argument('--terminal',type=int,default=3);a=p.parse_args()
    check_tuple_cover();verify_terminal(*discover_terminal(a.terminal))
