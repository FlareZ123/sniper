#!/usr/bin/env python3
"""Structural corroboration for the split-soft Fourier theorem.

Checks exact integer event coordinates exhaustively for n<=5, and checks
Schur determinants in original grounded coordinates independently against
orthogonal sum/difference factorizations for heterogeneous probabilities.
No simulation or floating-point equality is used as a proof of the theorem.
"""
import argparse
import itertools
import math
import numpy as np


def lattice_check(max_n=5):
    gtested = dtested = 0
    for n in range(2, max_n + 1):
        for a in range(1, n):
            b = n-a
            A = set(range(a)); B = set(range(a,n))
            anchor = n-1
            # Compare the adjusted coordinates with a direct calculation
            # of all margins, for every configuration (all targets at once).
            edges = list(itertools.combinations(range(n),2))
            for mask in range(1 << len(edges)):
                deg = [0]*n; adj = [0]*n; k=0
                for idx,(i,j) in enumerate(edges):
                    bit=(mask>>idx)&1
                    if bit: deg[i]+=1; deg[j]+=1
                    if i in A and j in B:
                        if bit: adj[i]+=1; adj[j]+=1
                    elif i in A:
                        if not bit: adj[i]-=1; adj[j]-=1; k+=1
                    else:
                        if bit: adj[i]+=1; adj[j]+=1; k+=1
                assert adj == [deg[i]-(a-1 if i in A else 0) for i in range(n)]
                assert sum(adj[:a])-sum(adj[a:]) == -2*k
                assert adj[anchor] == sum(adj[:a])-sum(adj[a:anchor])+2*k
                gtested+=1
            arcs = [(i,j) for i in range(n) for j in range(n) if i!=j]
            # Enumerate at most n=4 directed states by default; n=5 is
            # permitted with --directed-five (roughly four million states).
            if n>4 and not ARGS.directed_five: continue
            for mask in range(1 << len(arcs)):
                out = [0]*n; inc = [0]*n; X=[0]*n; Y=[0]*n; k=0
                for idx,(i,j) in enumerate(arcs):
                    bit=(mask>>idx)&1
                    if bit: out[i]+=1; inc[j]+=1
                    if i in A and j in B:
                        if bit: X[i]+=1; X[j]+=1
                    elif i in B and j in A:
                        if bit: Y[i]+=1; Y[j]+=1
                    elif i in A:
                        if not bit: X[i]-=1; Y[j]-=1; k+=1
                    else:
                        if bit: Y[i]+=1; X[j]+=1; k+=1
                assert X == [out[i]-(a-1) if i in A else inc[i] for i in range(n)]
                assert Y == [inc[i]-(a-1) if i in A else out[i] for i in range(n)]
                for Z in X,Y:
                    assert sum(Z[:a])-sum(Z[a:]) == -k
                    assert Z[anchor] == sum(Z[:a])-sum(Z[a:anchor])+k
                dtested+=1
    return gtested,dtested


def logdet(M):
    sign,l=np.linalg.slogdet(M)
    assert sign>0
    return l


def covariance_check(n,a,weights):
    u=np.r_[np.ones(a),-np.ones(n-a)]
    # Orthogonal basis of u^perp, constructed independently by complete QR.
    O=np.linalg.qr(u.reshape(-1,1),mode='complete')[0][:,1:]
    Q=np.zeros((n,n)); G=np.zeros((n,n)); D=np.zeros((2*n-1,2*n-1))
    U0=np.zeros((n-1,n-1)); Uminus=np.zeros_like(U0); b0=np.zeros(n-1)
    V=0.0
    for i in range(n):
        for j in range(i+1,n):
            w=weights[i,j]
            if (i<a)!=(j<a):
                z=np.zeros(n); z[i]=z[j]=1
                Q += w*np.outer(z,z)
                zg=np.r_[0.,z[:-1]]
                G += w*np.outer(zg,zg)
                for k in (0,1):
                    v=np.zeros(2*n-1); v[1+k*(n-1):1+(k+1)*(n-1)]=z[:-1]
                    D += w*np.outer(v,v)
            else:
                sign=-1. if i<a else 1.
                f=sign*O[i,:]; g=sign*O[j,:]
                z=f+g; U0+=w*np.outer(z,z); Uminus+=w*np.outer(f-g,f-g)
                b0+=w*z; V+=w
                zg=np.zeros(n); zg[0]=1
                for k in (i,j):
                    if k<n-1: zg[1+k]=sign
                G += w*np.outer(zg,zg)
                for l,r in ((i,j),(j,i)):
                    v=np.zeros(2*n-1); v[0]=1
                    if l<n-1: v[1+l]=sign
                    if r<n-1: v[n+r]=sign
                    D += w*np.outer(v,v)
    QC=O.T@Q@O
    Up=U0-np.outer(b0,b0)/V
    gp=logdet(QC+Up); gm=logdet(QC+Uminus)
    # Jacobian in going from grounded to orthogonal coordinates.
    eg=abs(logdet(G)-(math.log(V)+gp-math.log(n)))
    ed=abs(logdet(D)-(math.log(2*V)+gp+gm-2*math.log(n)))
    # Gaussian prefactor ratio from direct determinants.
    direct=0.5*math.log(2*math.pi)+logdet(G)-0.5*logdet(D)
    predicted=0.5*math.log(math.pi*V)+0.5*(gp-gm)
    er=abs(direct-predicted)
    assert max(eg,ed,er)<1e-7*max(1,n), (n,eg,ed,er)
    return max(eg,ed,er),gp-gm,V


def random_covariances(seed):
    rng=np.random.default_rng(seed)
    maxerr=0.; cases=0
    for n in (6,9,16,24,40,64):
        for a in (n//3,n//2):
            for scale in (1e-4,0.01,0.1,1.):
                for mode in ('diffuse','concentrated','logistic'):
                    W=np.zeros((n,n))
                    for i in range(n):
                        for j in range(i+1,n):
                            cross=(i<a)!=(j<a)
                            if cross: w=rng.uniform(.09,.25)
                            elif mode=='concentrated': w=scale*(.2 if (i%7==0 or j%7==0) else 1e-5)
                            elif mode=='logistic':
                                q=scale*rng.uniform(.005,.2); w=q*(1-q)
                            else: w=scale*rng.uniform(.0001,.24)
                            W[i,j]=W[j,i]=w
                    err,_,_=covariance_check(n,a,W)
                    maxerr=max(maxerr,err); cases+=1
    return cases,maxerr


def homogeneous_limits():
    # An exactly computable balanced split family: p_cross=1/2, q_def=q.
    # In L, the within-side zero-sum subspaces have eigenvalues a/4 +
    # (a-2)w for U0 and a/4 + a*w for Uminus (a=b).
    # The remaining all-ones direction is a positive high mode; the
    # rank-one subtraction in Uplus concerns the signed defect rows.
    # We use direct matrices for modest n and report the exact logdet ratio.
    for n in (16,32,64,96):
        a=n//2
        for q in (n**-1.5, n**-0.5):
            W=np.full((n,n),q*(1-q)); W[:a,a:]=W[a:,:a]=.25
            np.fill_diagonal(W,0.)
            err,logratio,V=covariance_check(n,a,W)
            print('homogeneous n=%d q=%.6g V=%.6g log-det-ratio=%+.6g err=%.3g'%(n,q,V,logratio,err))


if __name__=='__main__':
    P=argparse.ArgumentParser(); P.add_argument('--seed',type=int,default=490116); P.add_argument('--directed-five',action='store_true'); ARGS=P.parse_args()
    print('exact graph and directed lattice cases:',*lattice_check())
    print('heterogeneous covariance checks, maximum log-det error:',*random_covariances(ARGS.seed))
    homogeneous_limits()
