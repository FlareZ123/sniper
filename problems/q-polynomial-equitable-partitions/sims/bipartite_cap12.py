#!/usr/bin/env python3
"""Exact certificates for binary-cap bipartite Q-graphs (Agent 12).
No numerical eigensolver or graph isomorphism package is used.
All graph claims follow from the construction and the rank/partition lemmas
in bipartite-five-eigenvalue-agent12.md; this code checks finite hypotheses.
"""
from collections import Counter
from itertools import combinations
from random import Random
import sys

S5=(1,2,4,8,15)
S17=(7,10,12,14,15,21,23,28,30,35,39,42,46,49,55,58,60)
T17=(3,12,14,20,22,25,27,28,29,34,37,40,48,50,55,58,61)

def dot(x,y): return (x&y).bit_count()&1

def rank2(rows):
    piv={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return len(piv)

def check_cap(a,S):
    N=1<<a;U=set(S)
    assert len(U)==len(S) and all(0<s<N for s in S)
    D={s^t for s in S for t in S}
    assert U.isdisjoint(D) and U|D==set(range(N))
    assert rank2(S)==a
    walsh=[sum(1-2*dot(x,s) for s in S) for x in range(N)]
    near=[x for x in range(1,N) if walsh[x]==2-len(S)]
    # Label invariants: number of minimal binary circuits of length 4 or 5
    # containing each label (for these lengths every zero-sum subset is
    # minimal, since there are no dependencies of length <=3).
    inv={s:[0,0] for s in S}
    for j,k in enumerate((4,5)):
        for C in combinations(S,k):
            v=0
            for s in C:v^=s
            if v==0:
                for s in C:inv[s][j]+=1
    return Counter(walsh[1:]),near,{s:tuple(c) for s,c in inv.items()}

def labels(S,T,seed):
    L=len(S);R=Random(seed)
    phi=[];psi=[[None]*L for _ in range(L)]
    for i in range(L):
        x=list(S);R.shuffle(x);phi.append(x)
    for j in range(L):
        x=list(T);R.shuffle(x)
        for i in range(L):psi[i][j]=x[i]
    sign=[[R.randrange(2) for j in range(L)] for i in range(L)]
    return phi,psi,sign

def translation_rank(a,phi,psi):
    L=len(phi)
    return rank2((phi[i][j]<<(a*i))^(psi[i][j]<<(a*(L+j))) for i in range(L) for j in range(L))

def distinguish_blocks(phi,psi,si,ti):
    L=len(phi);C=[[(si[phi[i][j]],ti[psi[i][j]]) for j in range(L)]for i in range(L)]
    r=[0]*L;c=[0]*L
    sizes=[]
    for _ in range(2*L):
        rs=[(r[i],tuple(sorted((C[i][j],c[j]) for j in range(L)))) for i in range(L)]
        cs=[(c[j],tuple(sorted((C[i][j],r[i]) for i in range(L)))) for j in range(L)]
        u={z:k for k,z in enumerate(sorted(set(rs)))};v={z:k for k,z in enumerate(sorted(set(cs)))}
        rr=[u[z] for z in rs];cc=[v[z] for z in cs]
        sizes.append((len(u),len(v)))
        if len(u)==len(v)==L:return True,sizes
        if len(set(r))==len(u) and len(set(c))==len(v):return False,sizes
        r,c=rr,cc
    return False,sizes

def local_plane(a,S,s1,s2,t0):
    N=1<<a
    for t1 in range(N):
        if not (dot(t0,s1)*dot(t1,s2)^dot(t0,s2)*dot(t1,s1)):continue
        if all(dot(t0,s) or dot(t1,s) for s in S):return (0,t0,t1,t0^t1)
    raise AssertionError('no plane')

def explicit_partition(a,S,T,phi,psi,sign,nearS,nearT):
    """Check every local 4-point coset and both signs; quotient theorem analytic."""
    N=1<<a;L=len(S);planes=[];bits=[]
    for i in range(L):
        s1,s2=phi[i][i],phi[i][(i+1)%L]
        W=local_plane(a,S,s1,s2,nearS[0]);planes.append(W)
        bits.append([(dot(x,s1),dot(x,s2))for x in range(N)])
    for j in range(L):
        i0=j;i1=(j-1)%L;s1,s2=psi[i0][j],psi[i1][j]
        W=local_plane(a,T,s1,s2,nearT[0]);planes.append(W)
        bits.append([(dot(x,s1)^sign[i0][j],dot(x,s2)^sign[i1][j])for x in range(N)])
    for b,W in enumerate(planes):
        assert len(set(W))==4
        S0=S if b<L else T
        assert all(sum(dot(w,s) for w in W)==2 for s in S0)
        seen=set()
        for x in range(N):
            if x in seen:continue
            cell={x^w for w in W};assert len(cell)==4 and not seen&cell
            assert {bits[b][y] for y in cell}=={(0,0),(0,1),(1,0),(1,1)}
            seen|=cell
        assert len(seen)==N
    return planes

def exact_small_graph(a,S,T,phi,psi,sign,planes):
    """Independent integer full-matrix spectral and partition checks for small N."""
    import numpy as np
    N=1<<a;L=len(S);m=L*N;n=2*m;k=m//2;theta=N//2;r=L*L
    B=np.array([[(1+(1-2*(sign[i][j]^dot(x,phi[i][j])^dot(y,psi[i][j]))))//2 for j in range(L) for y in range(N)]for i in range(L)for x in range(N)],dtype=np.int64)
    assert (B.sum(0)==k).all() and (B.sum(1)==k).all()
    M=2*B-1
    assert np.array_equal(M@M.T@M,N*N*M)
    assert np.trace(M@M.T)==r*N*N
    P=M@M.T;Q=M.T@M
    # N^2-scaled P and Q, cubic annihilation (half-density a=0).
    assert not (P*P@P).any() and not (Q*Q@Q).any()
    vals=sorted(set(int(P[i,j]) for i in range(m) for j in range(m)if i!=j)|set(int(Q[i,j]) for i in range(m)for j in range(m)if i!=j))
    assert len(vals)>2
    A=np.block([[np.zeros_like(B),B],[B.T,np.zeros_like(B)]])
    cells=[];signs=[[]for _ in range(4)]
    for b,W in enumerate(planes):
        seen=set()
        for x in range(N):
            if x in seen:continue
            c={x^w for w in W};seen|=c;cells.append([b*N+y for y in sorted(c)])
        if b<L:
            i=b;s1,s2=phi[i][i],phi[i][(i+1)%L];e1=e2=0
        else:
            j=b-L;i0=j;i1=(j-1)%L;s1,s2=psi[i0][j],psi[i1][j];e1,e2=sign[i0][j],sign[i1][j]
        for x in range(N):signs[2*(dot(x,s1)^e1)+(dot(x,s2)^e2)].append(b*N+x)
    def equitable(part):
        H=np.zeros((n,len(part)),dtype=np.int64)
        for j,c in enumerate(part):H[c,j]=1
        assert (H.sum(1)==1).all()
        AH=A@H;assert np.array_equal(AH,H@np.array([AH[c[0]] for c in part]))
        return H
    assert (equitable(cells).T@equitable(signs)==1).all()
    return vals

def certify(a,S,T,seed,check_matrix=False):
    hs,ns,si=check_cap(a,S);ht,nt,ti=check_cap(a,T);assert ns and nt
    assert len(S)==len(T);L=len(S);N=1<<a
    phi,psi,sign=labels(S,T,seed)
    disc,refine=distinguish_blocks(phi,psi,si,ti)
    rank=translation_rank(a,phi,psi)
    planes=explicit_partition(a,S,T,phi,psi,sign,ns,nt)
    print(dict(a=a,L=L,n=2*L*N,degree=L*N//2,theta=N//2,r=L*L,zero_multiplicity=2*(L*N-L*L-1),seed=seed,WalshS=sorted(hs.items()),WalshT=sorted(ht.items()),nearS=ns,nearT=nt,side_swap_impossible=hs!=ht,refinement=refine,all_blocks_fixed=disc,translation_rank=rank,translation_vars=2*a*L,trivial_automorphism=hs!=ht and disc and rank==2*a*L,orthogonal_partitions=(4,L*N//2)))
    if check_matrix:print('matrix offdiag sign-Gram values:',exact_small_graph(a,S,T,phi,psi,sign,planes))
    return hs!=ht and disc and rank==2*a*L

if __name__=='__main__':
    certify(4,S5,S5,12,True)
    for seed in range(100):
        if certify(6,S17,T17,seed):break
    else:raise AssertionError('no asymmetric witness')
