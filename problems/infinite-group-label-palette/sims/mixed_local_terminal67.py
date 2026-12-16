"""Per-root-target antichains of complete path mask rows; exact cover."""
from mixed_terminal67 import *

def local_types(L,p):
    A=[];s=p*N
    for P in L:c.addmin(A,tuple((x>>s)&FULL for x in P))
    return A

def local_signatures(A):
    S=[[0]*9 for q in range(N)]
    for t,P in enumerate(A):
        tb=1<<t
        for e,v in enumerate(P):
            for q in c.bits(v):S[q][e]|=tb
    return tuple(tuple(s) for s in S)

def target_local_term(R,L,n,direct):
    rr=[(h,s,A) for (h,s),As in R.items() for A in As]; nr=len(rr)
    M=margins(n);l=len(M); X=margins(n+direct);idx={x:i for i,x in enumerate(X)};zrange=range(3) if direct else [None]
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
    B=[[0]*N for _ in rr];counts=Counter();tc=None;last=None
    for p,(_,i,_,_) in enumerate(c.TGT):
        P=[c.bit(i,c.proj(i,x))&c.MASK[p] for x in X]
        if not any(P):continue
        A=local_types(L,p);S=local_signatures(A);counts[len(A)]+=1
        if last!=len(A):tc=TupleCover(n,len(A));last=len(A)
        COV=[[0]*nr for _ in X]; need=[((1<<nr)-1) if m else 0 for m in P]
        for q in range(N):
            if not any(need):break
            if direct and not (c.ADJ[p]>>q)&1:continue
            if not any(any(C[q]) for C in Q):continue
            V=tc.relation(S[q])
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
        if p%60==0:print('  p',p,'/',N,'local types',len(A), 'tuples',tc.full.bit_count(),flush=True)
    print('  local type counts',dict(sorted(counts.items())),flush=True)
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
        L=global_types(T,W);print('types',len(L),flush=True)
        for n,d,pump in ts:
            assert not pump
            A=target_local_term(R,L,n,d);key=(c.adddeg(0,n+d),2)
            for G in A:c.addmin(Bnew[key],G)
            print('term',n,d,'min',len(Bnew[key]),'empty',sum(not any(x) for x in A),flush=True)
        print('ROUND',rnd,'R',sum(map(len,R.values())),'B',[(k,len(v)) for k,v in Bnew.items()],'T',len(T),'W',len(W),flush=True)
        if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):return R,Bnew,T,W,ts
        B=Bnew;c.IMAGE.clear();gc.collect()
    raise AssertionError('not closed')

def verify_terminal(R,B,T,W,ts):
    c.verify(R,B,T,W);L=global_types(T,W);count=0
    for n,d,pump in ts:
        for A in target_local_term(R,L,n,d):
            assert c.contains(B[c.adddeg(0,n+d),2],A);count+=1
    print('PASS local target-adaptive terminal',count,flush=True)

if __name__=='__main__':
    assert (c.MARKER,c.DIFF,c.PARTDIFF,c.BAL,c.PARTBAL,c.EXACT)==(2,4,4,2,4,4)
    p=argparse.ArgumentParser();p.add_argument('--terminal',type=int,default=4);a=p.parse_args();verify_terminal(*discover_terminal(a.terminal))
