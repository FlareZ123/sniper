#!/usr/bin/env python3
"""Discover integer square-cut certificates on all 142 coloured K5 orbits.
Numerical SDP is only used to discover weights; check each score with integers."""
from itertools import permutations, combinations
from fractions import Fraction
from pathlib import Path
import numpy as np
import cvxpy as cp
import json,sys,gzip,base64
def edges(n): return list(combinations(range(n),2))
def digits(x,n):
    a=[]
    for i in range(n):a.append(x%3);x//=3
    return a
def maps(n,root):
    ee=edges(n);m=len(ee);ps=[p for p in permutations(range(n)) if not root or set(p[:2])=={0,1}]
    cs=[c for c in permutations(range(3)) if not root or c[0]==0]
    mp=[-1]*(3**m);reps=[]
    for i in range(len(mp)):
        if mp[i]>=0 or root and i%3==0:continue
        d=dict(zip(ee,digits(i,m)));orb={sum(c[d[tuple(sorted((p[x],p[y])))]]*3**j for j,(x,y) in enumerate(ee)) for p in ps for c in cs}
        assert min(orb)==i
        for v in orb:assert mp[v]<0;mp[v]=len(reps)
        reps.append(i)
    return mp,reps
def matrices():
    pm,pr=maps(4,True);fm,fr=maps(5,False);assert (len(pr),len(fr))==(81,142)
    T=np.zeros((81,142),dtype=np.int64);S=T.copy();M=np.zeros((3,27,27,142),np.int64)
    rt={(0,0,0):0,(0,0,1):1,(0,1,2):2}
    for k,r in enumerate(fr):
        d=dict(zip(edges(5),digits(r,10)))
        def col(i,j):return d[tuple(sorted((i,j)))]
        for z in range(5):
            U=[i for i in range(5) if i!=z]
            for i,j in combinations(U,2):
                vs=[i,j]+[v for v in U if v not in (i,j)]
                for c in range(3):
                    if c==col(i,j):continue
                    idx=pm[sum((col(vs[x],vs[y])-c)%3*3**l for l,(x,y) in enumerate(edges(4)))]
                    assert idx>=0;T[idx,k]+=1;S[idx,k]+=int(col(i,z)==c==col(j,z))
        for x,y,z,u,v in permutations(range(5)):
            for cp_ in permutations(range(3)):
                t=(cp_[col(x,y)],cp_[col(x,z)],cp_[col(y,z)])
                if t not in rt:continue
                i=sum(cp_[col(w,u)]*3**j for j,w in enumerate((x,y,z)))
                j=sum(cp_[col(w,v)]*3**j for j,w in enumerate((x,y,z)))
                M[rt[t],i,j,k]+=1
    assert np.array_equal(M,M.swapaxes(1,2))
    return T,S,M
def solve(t,T,S,M):
    p,q=t.numerator,t.denominator; A=p*T-q*S
    y=cp.Variable(81,nonneg=True);Q=[cp.Variable((27,27),PSD=True) for i in range(3)];g=cp.Variable()
    # Normalize row scales; full score = A.T@y/q - sum M:Q/120.
    scores=A.T@y/q
    for j in range(3):
        scores=scores-M[j].reshape(729,142).T@cp.reshape(Q[j],(729,),order='C')/120
    prob=cp.Problem(cp.Maximize(g),[scores>=g,cp.sum(y)+sum(cp.trace(x) for x in Q)==1])
    try:prob.solve(solver='CLARABEL',tol_gap_abs=1e-10,tol_feas=1e-10,tol_gap_rel=1e-10,max_iter=500)
    except Exception as e:
        print('clarabel failed',repr(e),flush=True);prob.solve(solver='SCS',eps=1e-7,max_iters=100000)
    print('density',str(t),'status',prob.status,'margin',prob.value,flush=True)
    if y.value is None or not prob.value>0:return
    eig=[np.linalg.eigh((x.value+x.value.T)/2) for x in Q]
    for vscale in (1000,10000,100000):
        psd=[]
        for j,(vals,vecs) in enumerate(eig):
            for i,a in enumerate(vals):
                if a<1e-12:continue
                v=vecs[:,i];v=np.rint(v*vscale).astype(np.int64)
                psd.append((j,v.tolist(),float(a)/(120*vscale*vscale)))
        B=[np.asarray(A[i],dtype=object) for i in range(81)]
        for j,v,a in psd:B.append(-np.einsum('i,ijk,j->k',np.array(v,dtype=np.int64),M[j],np.array(v,dtype=np.int64)).astype(object))
        coeff=[max(0,float(a)/q) for a in y.value]+[a for j,v,a in psd]
        for scale in (10**12,10**14,10**16,10**18,10**20,10**22,10**24):
            w=[round(a*scale) for a in coeff];z=np.zeros(142,dtype=object)
            for i,a in enumerate(w):
                if a:z+=a*B[i]
            margin=int(min(z));print('rationalize',vscale,scale,'margin',margin,flush=True)
            if margin>0:
                cert={'t':[p,q],'pair':[(i,a) for i,a in enumerate(w[:81]) if a],'psd':[(j,v,a) for (j,v,_),a in zip(psd,w[81:]) if a],'margin':margin}
                out=json.dumps(cert,separators=(',',':'));Path('certificate.json').write_text(out)
                enc=base64.b64encode(gzip.compress(out.encode())).decode()
                print('EXACT_CERTIFICATE',str(t),len(enc),flush=True)
                for i in range(0,len(enc),2000):print('CERT64',i,enc[i:i+2000],flush=True)
                return
    print('No exact rounding passed',flush=True)
if __name__=='__main__':solve(Fraction(sys.argv[1]),*matrices())
