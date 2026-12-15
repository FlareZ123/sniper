#!/usr/bin/env python3
"""Discover a W5 joint-event density dual, then replay it with exact integers.

Usage: python generate_w5_joint129.py OUTPUT.b64 [FIVE_CENTER_PATCH_COUNT=3]
Requires numpy/scipy for discovery only; the checker is standard-library.
No solver result is itself a proof. The emitted certificate must pass replay.
"""
import base64,collections as co,functools as ft,gzip,itertools as it,json,sys,time
from fractions import Fraction
import numpy as np
import scipy.sparse as sp
import scipy.optimize as so
from check_w5_state_overlap129 import T as S,Z,REL,add,sub,neg,event,EF,canonical as canon_ev,compatible,verify

# Shape canonicalization. The permutation order is immaterial to min(), but
# the sorted shape and word orders determine the discovery master.
PERMS=[]
for switch in (False,True):
    for sa,sb in it.product((False,True),repeat=2):
        p=list(range(6))
        if sa:p[0],p[1]=p[1],p[0]
        if sb:p[3],p[4]=p[4],p[3]
        if switch:p=[(i+3)%6 for i in p]
        PERMS.append(tuple(p))
TRANS=[]
for p in PERMS:
    B=S[p[3]];cols=[sub(S[p[i]],B) for i in (0,1,2,4)]
    for flip in (False,True):TRANS.append((B,cols,flip))

def normal(P):
    p=tuple(sorted(P));return tuple((s,sub(x,p[0][1])) for s,x in p) if p else ()

@ft.lru_cache(None)
def vertex_images(v):
    s,x=v;out=[]
    for B,cols,flip in TRANS:
        y=tuple(sum(x[i]*cols[i][j] for i in range(4))+(B[j] if s==0 else 0) for j in range(4))
        out.append((s^flip,neg(y) if flip else y))
    return tuple(out)

@ft.lru_cache(400000)
def canon(P):return min(normal(p) for p in zip(*(vertex_images(v) for v in P))) if P else ()
def canonical(P):return canon(normal(P))

def cycle(p,q):
    x=Z;P=[]
    for i,j in zip(p,q):
        P.append((1,x));y=add(x,S[i]);P.append((0,y));x=sub(y,S[j])
    assert x==Z and len(set(P))==len(P)
    return canonical(P)

def base_shapes():
    C=sorted({cycle(p,q) for p in set(it.permutations([0,0,1,1,2])) for q in set(it.permutations([3,3,4,4,5]))})
    H=sorted({cycle((a,b,c),(c,a,b)) for a,b,c in it.permutations(range(6),3)})
    St=canonical([(1,Z)]+[(0,s) for s in S]);return C,H,St

def shapes(k=3):
    C,H,St=base_shapes()
    return sorted({canonical(Q) for P in C+H+[St] for Q in it.combinations(P,k)})

def sidecycles():
    C,_,_=base_shapes();return sorted({canonical(tuple(v for v in P if v[0]==0)) for P in C})

# Enumerate all partially specified occupied-state words. The value 7 here
# means unspecified, not empty. Boolean lattice Mobius inversion produces
# complete-word inequalities, with 7 now interpreted as empty.
def partial(P):
    n=len(P);evs=[[event(v,s) for s in range(7)] for v in P];compat={}
    for i,j in it.combinations(range(n),2):
        compat[i,j]=tuple(sum(1<<b for b in range(8) if a==7 or b==7 or compatible(evs[i][a][0],evs[j][b][0],sub(evs[j][b][1],evs[i][a][1]))) for a in range(8))
    def visit(a,dom):
        i=len(a)
        if i==n:yield tuple(a);return
        for s in range(8):
            if not dom[i]>>s&1:continue
            ds=dom[:]
            for j in range(i+1,n):
                ds[j]&=compat[i,j][s]
                if not ds[j]:break
            else:yield from visit(a+[s],ds)
    return evs,visit([],[255]*n)

def solve(Ps,limit=900):
    start=time.time();ids={():0};rows=[];cols=[];vals=[];nr=0;blocks=[]
    for p,P in enumerate(Ps):
        evs,words=partial(P);L=list(words);idx={w:i for i,w in enumerate(L)};mids=[]
        for w in L:
            K=canon_ev(tuple(evs[i][s] for i,s in enumerate(w) if s<7));mids.append(ids.setdefault(K,len(ids)))
        for w,col in zip(L,mids):
            active=[i for i,s in enumerate(w) if s<7];m=len(active);u=list(w)
            for r in range(1<<m):
                for j,i in enumerate(active):u[i]=w[i] if r>>j&1 else 7
                rows.append(nr+idx[tuple(u)]);cols.append(col);vals.append(-1 if (m-r.bit_count())%2==0 else 1)
        blocks.append((P,L,nr,mids));nr+=len(L)
        if p%20==0:print('build',p,'words',nr,'variables',len(ids),'sec',round(time.time()-start,1),flush=True)
    A=sp.coo_matrix((np.array(vals,dtype=np.float64),(rows,cols)),shape=(nr,len(ids))).tocsr();del rows,cols,vals
    A.sum_duplicates();A.eliminate_zeros();obj=np.zeros(len(ids))
    for i,m in [(0,4),(2,2),(6,1)]:obj[ids[canon_ev(((i,Z),))]]=-m
    bounds=[(0.,1.)]*len(ids);bounds[0]=(1.,1.)
    print('solve',A.shape,A.nnz,flush=True)
    res=so.linprog(obj,A_ub=A,b_ub=np.zeros(nr),bounds=bounds,method='highs-ipm',options={'time_limit':limit})
    assert res.success,res.message
    print('numerical density',-res.fun,flush=True)
    return res,ids,blocks,A,obj

def certificate(res,ids,blocks,A,obj):
    D=10**12;w=np.rint(-res.ineqlin.marginals*D).astype(np.int64);assert w.min()>=0
    C=co.Counter();P=[];rows=[]
    for patch,L,off,mids in blocks:
        local=[]
        for i,word in enumerate(L):
            wi=int(w[off+i])
            if wi:local.append((sum(s*8**j for j,s in enumerate(word)),wi))
        if local:
            p=len(P);P.append(patch);rows.extend((p,i,x) for i,x in local)
    # Python integer accumulation; no machine-width or floating-point sum.
    for i in np.flatnonzero(w):
        for j,c in zip(A.indices[A.indptr[i]:A.indptr[i+1]],A.data[A.indptr[i]:A.indptr[i+1]]):
            assert c==int(c);C[int(j)]+=int(c)*int(w[i])
    for j in np.flatnonzero(obj):C[int(j)]+=int(obj[j])*D
    upper=-C[0]+sum(max(0,-v) for j,v in C.items() if j)
    return {'scale':D,'shapes':P,'rows':rows,'upper':upper}

if __name__=='__main__':
    out=sys.argv[1];k=int(sys.argv[2]) if len(sys.argv)>2 else 3
    assert 0<=k<=18
    cert=certificate(*solve(sidecycles()[:k]+shapes(3)))
    # Replay from serialized data with the independent expansion checker.
    raw=json.dumps(cert,separators=(',',':')).encode();encoded=base64.b64encode(gzip.compress(raw,mtime=0))+b'\n'
    with open(out,'wb') as f:f.write(encoded)
    bound=verify(json.loads(gzip.decompress(base64.b64decode(encoded))))
    assert bound>217 if k==8 else bound>=119 if k==3 else bound>=87
    print('CERTIFICATE PASS',out,'bytes',len(encoded),'bound',bound,flush=True)
