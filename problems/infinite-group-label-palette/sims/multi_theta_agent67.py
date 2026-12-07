"""Finite lower-table certificates for internally rooted multitheta blocks.
Independent exact closure verifier; all counts and bit operations are integers.
Depends on pinned affine_cactus_agent19.py and theta_transfer_agent67.py.
"""
from collections import defaultdict, Counter
from itertools import product
import argparse, gc
import affine_cactus_agent19 as c
import theta_transfer_agent67 as t

N=c.N

def masks(T,W):
    U=t.common_masks(T,W)
    # P allows a target pair if each path relation admits SOME matching
    # (the two orientations can differ across paths). Base colors still use U.
    P=[row[:] for row in U]
    for A in T+W:
        M=t.common_masks([A],[])
        for p,q in product(range(N),repeat=2):
            if P[p][q] and not t.filler(p,q,M[p][q]): P[p][q]=0
    return U,P

def shapes(m):
    if m>0:
        assert m>=3
        return [(n,d,False) for d in (False,True) for n in range(2-int(d),m-int(d))]
    # Distinguished path contains the parent attachment. Terminal block
    # degree n+d+1. Low degree 3 checked directly, high base degree 4..7.
    return [(2,False,False),(1,True,False)]+[(n,d,True) for d in (False,True) for n in range(3-int(d),7-int(d))]

def base_tables(R,T,W,S):
    U,P=masks(T,W) if any(pump for _,_,pump in S) else (t.common_masks(T,W),None)
    for n,d,pump in S:
        A=t.bundle_tables(R,P if pump else U,n,d,False)
        yield (n,d,pump),A

def discover(S):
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
        J=[]
        for shape,A in base_tables(R,T,W,S):
            J=t.antichain(J+A)
            print('base',shape,'cases',len(A),'minima',len(J),flush=True)
        V=t.two_sided_walks(T,J)
        for A in V: c.addmin(Bnew[2,2],c.close(A))
        print('round',rnd,'R',sum(map(len,R.values())),'B',sum(map(len,Bnew.values())),
              'T',len(T),'W',len(W),'J',len(J),'V',len(V),flush=True)
        if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):
            return R,Bnew,T,W,J,V
        B=Bnew; c.IMAGE.clear(); gc.collect()
    raise AssertionError('not closed')

def verify(R,B,T,W,J,V,S):
    c.verify(R,B,T,W)
    count=Counter(); groups=defaultdict(list)
    for A in V: groups[c.walk_end(A)].append(A)
    def covered(A):return c.contains(groups[c.walk_end(A)],A) or c.contains(groups[-1],A)
    for shape,A in base_tables(R,T,W,S):
        for C in A:
            assert covered(C);count['internal']+=1
    for A in V:
        assert c.contains(B[2,2],c.close(A)); count['theta-close']+=1
        for D in T:
            assert covered(c.comp(A,D));count['right']+=1
            assert covered(c.comp(D,A));count['left']+=1
    print('PASS multitheta',dict(count),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-paths',type=int,default=4)
    S=shapes(p.parse_args().max_paths); verify(*discover(S),S)
