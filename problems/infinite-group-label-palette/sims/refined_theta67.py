"""Refined path-type joint margins for multitheta block-tree certificates.
All type intersections are sound lower bounds; discovery is not evidence until verify().
"""
from collections import defaultdict, Counter, deque
from functools import lru_cache
from itertools import product
import argparse, gc
import affine_cactus_agent19 as c
import theta_transfer_agent67 as t
N=c.N
FULL=t.FULL

def path_masks(T,W,scheme):
    if scheme=='all':
        groups=[T+W]
    elif scheme=='length':
        groups=[T,W]
    elif scheme=='end':
        groups=[[A for A in T+W if c.walk_end(A)==d] for d in range(8)]
    elif scheme=='end3':
        groups=[[A for A in T+W if c.walk_end(A)==d] for d in (2,3)]+[[A for A in T+W if c.walk_end(A)>=4]]
    elif scheme=='leaf':
        groups=[[A for A in T if c.walk_end(A)==2],[A for A in T if c.walk_end(A)!=2],W]
    else: raise ValueError(scheme)
    groups=[g for g in groups if g]
    assert all(any(A in g for g in groups) for A in T+W)
    return [t.common_masks(g,[]) for g in groups]

def margins(n): return t.margins(n)

@lru_cache(maxsize=20000)
def multi_margins(ns,masks):
    # Partition into types, then join all endpoint margin pairs, not marginals.
    if not any(ns): return frozenset({((0,0,0),(0,0,0))})
    j=next(i for i,n in enumerate(ns) if n)
    n=ns[j]; p=ns[:j]+(0,)+ns[j+1:]
    return frozenset((c.plus(x,u),c.plus(y,v)) for x,y in multi_margins(p,masks)
                     for u,v in t.pair_margins(n,masks[j]))

@lru_cache(maxsize=20000)
def margin_relation(ns,masks):
    M=margins(sum(ns)); idx={m:i for i,m in enumerate(M)}
    A=[0]*len(M)
    for x,y in multi_margins(ns,masks): A[idx[x]] |= 1<<idx[y]
    return tuple(A)

def build_K(U,ns,direct,pumps=()):
    n=sum(ns); M=margins(n); l=len(M)
    K=[0]*(N*l)
    for p,q in product(range(N),repeat=2):
        if direct and not (c.ADJ[p]>>q)&1: continue
        masks=tuple(A[p][q] for A in U)
        if any(n0 and not m for n0,m in zip(ns,masks)): continue
        if any(not t.filler(p,q,masks[j]) for j in pumps): continue
        for a,bb in enumerate(margin_relation(ns,masks)): K[p*l+a] |= bb<<(q*l)
    return K

def term_tables(R,U,ns,direct,pumps=()):
    n=sum(ns); rr=[(h,s,F) for (h,s),Fs in R.items() for F in Fs]
    M=margins(n); l=len(M); K=build_K(U,ns,direct,pumps)
    zs=range(3) if direct else [None]; Q=[]
    for z in zs:
        k=c.E[z] if z is not None else (0,0,0)
        X=[c.plus(x,k) for x in M]
        P=[tuple(c.bit(i,c.proj(i,x))&c.MASK[p] for x in X)
           for p,(_,i,_,_) in enumerate(c.TGT)]
        C=[]
        for h,s,F in rr:
            out=0
            for q,(e,i,y,_) in enumerate(c.TGT):
                if e!=c.adddeg(h,n+direct): continue
                for j,x in enumerate(X):
                    if F[q]&c.bit(i,c.valsub(i,y,c.proj(i,x))): out|=1<<(q*l+j)
            C.append(out)
        Q.append((P,C))
    B=[]
    for f in range(len(rr)):
        L=[]
        for p in range(N):
            v=0
            for P,C in Q:
                for a,m in enumerate(P[p]):
                    if m and K[p*l+a]&C[f]: v|=m
            L.append(v)
        B.append(tuple(L))
    return B

def internal_tables(R,U,ns,direct,pumps=()):
    n=sum(ns); rr=[(h,s,F) for (h,s),Fs in R.items() for F in Fs]; nr=len(rr)
    M=margins(n); l=len(M); K=build_K(U,ns,direct,pumps)
    @lru_cache(maxsize=200000)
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
                if F[p]&c.bit(i,c.valsub(i,q,c.proj(i,w))): C[zid][a][j]|=1<<(l*p+k)
    D=[sum(((1<<l)-1)<<(l*p) for p in c.bits(row)) for row in c.ADJ]
    S=[[[[image(C[z][a][f]&D[r]) for r in range(N)] for a in range(3)]
          for z in range(len(zs))] for f in range(nr)]
    ppack=lru_cache(maxsize=200000)(t.packer(l)); J=[]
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

def comps(n,k):
    if k==1:
        yield (n,); return
    for a in range(n+1):
        for b in comps(n-a,k-1): yield (a,)+b

def shapes(m,k,terminal):
    # Exact small sizes first. For the unbounded case use per-type residues;
    # choose a base with both terminal block degrees >=4, and require common
    # matching in every type whose multiplicity may be increased by four.
    delta=int(not terminal)
    if m>0:
        for d in (False,True):
            for n in range(3-int(d)-delta,m+1-int(d)-delta):
                for ns in comps(n,k): yield ns,d,()
    else:
        for d in (False,True):
            floor=4-int(d)-delta
            for n in range(3-int(d)-delta,floor):
                for ns in comps(n,k): yield ns,d,()
            # Residues 0..3, including zero for absent type. Pumped types
            # may occur with base 0: a common matching covers those paths.
            # We can conservatively enumerate exact pumped support P. Choose
            # the lexicographically first available pumped type to raise the
            # total by 4 whenever the residue total is below the floor.
            for ns in product(range(4),repeat=k):
                for pm in range(1<<k):
                    P=tuple(j for j in range(k) if pm>>j&1)
                    q=list(ns)
                    if sum(q)<floor:
                        if not P: continue
                        q[P[0]]+=4
                    # If a type does not pump it can also have multiplicity
                    # <=3. If total was raised in P, extra may be zero: the
                    # requirement remains conservative for that count case.
                    yield tuple(q),d,P

def roots_diag(B):
    # Same discovery as A19, but emit a witness chain on invariant failure.
    R=defaultdict(list); R[0,0]=[c.R0]; Q=deque([(0,0,c.R0)]); origin={(0,0,c.R0):None}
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
                        h0,s0,F0,k,j0=origin[h,s,F]; chain.append(((h0,s0),k,j0)); h,s,F=h0,s0,F0
                    print('FAIL ROOT',hp,sp,'chain',list(reversed(chain)),flush=True)
                    raise AssertionError(('unaccepted root',hp,sp))
                if c.addmin(R[hp,sp],H):
                    origin[hp,sp,H]=(h,s,F,(e,t),j); Q.append((hp,sp,H))
    return R

def improve(R,B,T,W,scheme,mi,mt):
    U=path_masks(T,W,scheme); k=len(U)
    Bnew=defaultdict(list)
    for (h,s),Fs in R.items():
        for F in Fs: c.addmin(Bnew[1,min(2,s+1)],c.bridge(h,F))
    for A in W: c.addmin(Bnew[2,2],c.close(A))
    for key,Fs in B.items():
        for F in Fs: c.addmin(Bnew[key],F)
    tshapes=sorted(set(shapes(mt,k,True))) if mt>=0 else []
    ishapes=sorted(set(shapes(mi,k,False))) if mi>=0 else []
    for ns,d,pm in tshapes:
        A=term_tables(R,U,ns,d,pm); key=(c.adddeg(0,sum(ns)+d),2)
        for F in A: c.addmin(Bnew[key],F)
        print('term',ns,d,pm,'min',len(Bnew[key]),'empty',sum(not any(x) for x in A),flush=True)
    J=[]
    for ns,d,pm in ishapes:
        A=internal_tables(R,U,ns,d,pm); J=t.antichain(J+A)
        fail=sum(not c.accept(2,c.close(x)) for x in A)
        print('internal',ns,d,pm,'min',len(J),'no root',fail,flush=True)
    V=t.two_sided_walks(T,J)
    for A in V: c.addmin(Bnew[2,2],c.close(A))
    return Bnew,J,V,tshapes,ishapes

def discover(scheme,mi,mt):
    R,B,T,W=c.discover()
    for rnd in range(20):
        R=roots_diag(B); T=[]
        for (h,s),Fs in R.items():
            for F in Fs: c.addmin(T,c.trans(h,F))
        W=c.walks(T,W)
        Bnew,J,V,ts,ins=improve(R,B,T,W,scheme,mi,mt)
        print('ROUND',rnd,'R',sum(map(len,R.values())),'B',[(k,len(v)) for k,v in Bnew.items()],
              'T',len(T),'W',len(W),'J',len(J),'V',len(V),flush=True)
        if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):
            return R,Bnew,T,W,J,V,ts,ins
        B=Bnew; c.IMAGE.clear(); gc.collect()
    raise AssertionError('not closed')

def verify(R,B,T,W,J,V,ts,ins,scheme):
    c.verify(R,B,T,W); U=path_masks(T,W,scheme); count=Counter()
    for ns,d,pm in ts:
        for F in term_tables(R,U,ns,d,pm):
            assert c.contains(B[c.adddeg(0,sum(ns)+d),2],F); count['terminal']+=1
    groups=defaultdict(list)
    for A in V: groups[c.walk_end(A)].append(A)
    def covered(A):return c.contains(groups[c.walk_end(A)],A) or c.contains(groups[-1],A)
    for ns,d,pm in ins:
        for A in internal_tables(R,U,ns,d,pm): assert covered(A); count['internal']+=1
    for A in V:
        assert c.contains(B[2,2],c.close(A)); count['theta-close']+=1
        for D in T:
            assert covered(c.comp(A,D)); count['right']+=1
            assert covered(c.comp(D,A)); count['left']+=1
    print('PASS refined',dict(count),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--scheme',default='length'); p.add_argument('--internal',type=int,default=-1); p.add_argument('--terminal',type=int,default=3)
    a=p.parse_args(); verify(*discover(a.scheme,a.internal,a.terminal),a.scheme)
