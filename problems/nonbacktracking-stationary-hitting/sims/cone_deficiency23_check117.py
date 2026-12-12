#!/usr/bin/env python3
"""D=23: exact all-order cone certificate, using the all-degree diameter bound.

Usage: python3 cone_deficiency23_check117.py SUPPORT_BINARY MEANS23
MEANS23 must be complete stdout from cone_mean_exact117 23 26 530.
"""
from cone_deficiency22_check117 import *
from cone_prism_pole117 import check as prism_check

def two23(binary):
    counts=[0]*7;surv=[]
    for s,S,K,N,P in ag.all_two(23):
        if s-1-S[0]!=23 or s-1-S[1]<2:continue
        # Both induced class complements are nonempty; cross incidence
        # is not complete. Minimum complement degree is at least two.
        if N[0]<=P[0][0]+1 or N[1]<=P[1][1]+1 or N[0]<=P[1][0] or N[1]<=P[0][1]:continue
        counts[0]+=1
        if not moore(N,P):continue
        counts[1]+=1;R=dc.quotient(s,S,K,N,P)
        if R is None:continue
        counts[2]+=1
        if ag.global_gate(s,S,K,N,P,R):continue
        counts[3]+=1
        if not all(dc.overlap_gate(s,S,K,N,P,R,j)for j in range(2)):continue
        counts[4]+=1
        if not all(dc.interval_gate(s,S,K,N,P,R,j)for j in range(2)):continue
        counts[5]+=1
        if any(ag.column_gate(s,S,K,N,P,R,j)for j in range(2)):continue
        counts[6]+=1;surv.append((s,S,K,N,P))
    assert counts==[22,18,18,17,8,7,7]
    choices=[
        (32,(8,17),(16,16),1,19,10,3),
        (32,(8,17),(4,28),0,263,23,2),
        (44,(20,29),(18,26),1,859,133,5),
        (44,(20,27),(22,22),1,859,262,5),
        (33,(9,14),(24,9),1,41,21,2),
        (48,(24,29),(10,38),0,227,136,4)]
    cases={(s,S,N):(s,S,K,N,P)for s,S,K,N,P in surv}
    assert set(cases)=={x[:3]for x in choices}|{(32,(8,11),(12,20))}
    for s,S,N,i,p,beta,m in choices:
        assert pole(*cases[s,S,N],i,p,beta)==m
        assert not list(all_support(binary,m,p,beta))
    assert cases[32,(8,11),(12,20)][-1]==[(3,5),(3,8)]
    print('two-class counts',counts,'six empty pole supports; final prism case',flush=True)
    prism_check()

def upper_matrix(N,ps,g,D,U,C,steps):
    n=len(N);R=[[max(U[j])for j in range(n)]for i in range(n)]
    for _ in range(steps):
        M=[row[:]for row in R]
        for i,j in product(range(n),repeat=2):
            candidates=[]
            for pi,pj in product(ps[i],ps[j]):
                if N[j]-(i==j)-pi[j]<=0 or N[i]-(i==j)-pj[i]<=0:continue
                b=g[i]+sum(pi[r]*C[i][r]for r in range(n));v=Q(0)
                for r in range(n):
                    lo=max(0,pi[r]+pj[r]-N[r]+(r==i)+(r==j))
                    hi=min(pi[r],pj[r])
                    v+=C[i][r]*(pi[r]*R[r][j]+(hi if U[r][j]>R[r][j] else lo)*(U[r][j]-R[r][j]))
                candidates.append(v/b)
            if candidates:M[i][j]=min(M[i][j],max(candidates))
        R=[[min(M[i][j],M[j][i])for j in range(n)]for i in range(n)]
    return R

def multi23(path):
    cnt,seen=multi_cases(23,path)
    ps=[[(0,2,0)],[(1,0,2),(0,2,1)],[(0,3,4)]]
    assert cnt==[22512,49,18,2] and seen=={
      (26,104,(2,3,7),(2,17,7)):ps,
      (26,104,(2,3,7),(6,12,8)):ps}
    s=26;S=(2,3,7)
    for N in [(2,17,7),(6,12,8)]:
        l,m,n=N;ps=[[(0,2,0)],[(1,0,2)]+([(0,2,1)]if m>2*l else []),[(0,3,4)]]
        t,K,eta,q,a,g,d,D,U,C=scalars(s,S,N,ps)
        L=lower_matrix(N,ps,g,D,U,C,6)
        if N==(2,17,7):
            fL=2*C[0][1]/(g[0]+2*C[0][1])
            fA=2*C[1][2]/(g[1]+C[0][1]+2*C[1][2]-C[0][1]*fL)
            fB=C[1][2]/(g[1]+C[1][2])
            T=n*g[2]+C[1][2]*(4*l*(1-fA)+(m-2*l)*(1-fB))
            margin=(D[2]+4*U[2][2]+(n-5)*L[2][2])*T-n
            assert margin==Q(28992982449258178160286115048541,176432396747309088634161554522112)>0
            print('multiclass first strict Schur margin',margin)
        else:
            assert m==2*l
            bL=g[0]+2*C[0][1];bM=g[1]+C[0][1]+2*C[1][2]
            V=bL*U[0][1]/C[0][1]-D[1]
            E=(2*(D[1]-V)-2/bM)*bM*bM/C[1][2]**2
            assert E==Q(153495,872053)>0
            R=upper_matrix(N,ps,g,D,U,C,6)
            lo=min(L[2][2],U[2][2]);hi=max(R[2][2],U[2][2])
            gaps=[2*j*D[2]+2*j*(j-1)*lo-2*j*j*hi-E for j in (1,2)]
            assert gaps==[Q(3205264870117031555,31115805759951563915264),Q(12715086464592191705933767,147442245593530485612478464)]
            assert min(gaps)>0
            print('multiclass second star energy gaps',gaps)
    print('multiclass counts',cnt,'all excluded',flush=True)

if __name__=='__main__':
    two23(sys.argv[1]);multi23(sys.argv[2])
    print('PASS: no noncomplete locally uniform cone of maximum complement degree 23')
