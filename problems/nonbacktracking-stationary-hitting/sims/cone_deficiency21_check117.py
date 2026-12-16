#!/usr/bin/env python3
"""Exact all-order D=21 certificate. See q1-cone-deficiency21-agent117.md.
Requires existing A8 gate modules, compiled cone_support_extend8, and complete
stdout of cone_mean_exact117 21 over s=24..48398. No floating point decisions.
"""
from fractions import Fraction as Q
from itertools import product, combinations
from subprocess import check_output
import sys
import cone_augmented_gate8 as ag
import cone_defect_certificate8 as dc
import cone_mean_certificate8 as mc

def scalars(s,S,N,ps):
    t=Q(1,s); K=Q(sum(k*n for k,n in zip(S,N)),s); eta=1/(K+1)
    q=[Q(1,k+1) for k in S]; h=2*t/(K+2); a=[1-t-x for x in q]
    g=[1/x for x in a]; d=[1/x for x in q]
    D=[(1-t-x)*(x+t-h) for x in q]
    U=[[(1-2*t)*(t-h/2)+(x-t)*(y-t) for y in q] for x in q]
    C=[[1/(1-x-y) for y in q] for x in q]
    return t,K,eta,q,a,g,d,D,U,C

def moore(N,P):
    F=[[N[j]-(i==j)-P[i][j] for j in range(2)] for i in range(2)]
    return all(N[j]-(i==j)<=F[i][j]+sum(F[i][r]*(F[r][j]-(i==j))
               for r in range(2)) for i,j in product(range(2),repeat=2))

def mod(a,p):
    a=Q(a); assert a.denominator%p
    return a.numerator*pow(a.denominator,-1,p)%p

def pole(s,S,N,P,i,p,beta):
    o=1-i; t,K,eta,q,a,g,d,D,U,C=scalars(s,S,N,P)
    B=[g[j]+sum(P[j][r]*C[j][r] for r in range(2)) for j in range(2)]
    Lam=[B[j]+C[j][j] for j in range(2)]
    Qii=a[i]*(q[i]+Q(N[i],s)*a[i])/(1-t)
    v=lambda x: dc.val(x,p)
    assert v(B[o])==-1 and v(B[i])>=0 and P[o][o]>0
    assert min(v(c) for row in C for c in row)>=0 and v(C[i][i])==0
    assert v(U[o][o])==0 and min(v(D[i]),v(U[i][i]),v(Qii))>=0
    assert mod(-Lam[i]/C[i][i],p)==beta
    return N[i]-1-P[i][i]

def kernel(M,p):
    A=[[x%p for x in row] for row in M]; n=len(A[0]); r=0; piv=[]
    for j in range(n):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None: continue
        A[r],A[k]=A[k],A[r]; z=pow(A[r][j],-1,p); A[r]=[z*x%p for x in A[r]]
        for k in range(len(A)):
            if k!=r and A[k][j]:
                z=A[k][j]; A[k]=[(x-z*y)%p for x,y in zip(A[k],A[r])]
        piv.append(j); r+=1
    out=[]
    for j in range(n):
        if j in piv: continue
        x=[0]*n; x[j]=1
        for k,b in enumerate(piv): x[b]=-A[k][j]%p
        out.append(x)
    return out

def decode(n,code):
    A=[[0]*n for _ in range(n)]
    for h,(i,j) in enumerate(combinations(range(n),2)):
        A[i][j]=A[j][i]=code>>h&1
    return A

def signatures(A,x,p):
    n=len(x); deg=list(map(sum,A))
    return {(deg[i],deg[j],sum(A[i][k]*A[j][k] for k in range(n)),
             x[j]*pow(x[i],-1,p)%p) for i in range(n) for j in range(n) if A[i][j]}

def support_census(binary,m,p,beta,expected):
    raw=check_output([binary,str(m),str(m-1),str(beta),str(p)],text=True)
    hits=[tuple(map(int,line.split())) for line in raw.splitlines()]
    assert len(set(hits))==len(hits) and set(hits)==set(expected)
    types=[]
    for n,code in hits:
        A=decode(n,code)
        ker=kernel([[A[i][j]-beta*(i==j) for j in range(n)] for i in range(n)]+[[1]*n],p)
        assert len(ker)==1 and all(ker[0]) and n==m
        types.append((code,A,ker[0]))
    return types

def triangle_exclude(types,p):
    sigs=[(code,signatures(A,x,p)) for code,A,x in types]
    allsig=set.union(*(s for _,s in sigs))
    for code,s in sigs:
        bad=[(a,b,h,r) for a,b,h,r in s if not any(
            (b,d,h,r1*pow(r,-1,p)%p) in allsig
            for aa,d,hh,r1 in allsig if aa==a and hh==h)]
        assert bad,(code,s)
        print('triangle',p,code,'incompatible',min(bad))

def two21(binary):
    cnt=[0]*7;surv=[]
    for s,S,K,N,P in ag.all_two(21):
        if s-1-S[0]!=21: continue
        cnt[0]+=1
        if not moore(N,P): continue
        cnt[1]+=1; R=dc.quotient(s,S,K,N,P)
        if R is None: continue
        cnt[2]+=1
        if ag.global_gate(s,S,K,N,P,R): continue
        cnt[3]+=1
        if not all(dc.overlap_gate(s,S,K,N,P,R,j) for j in range(2)): continue
        cnt[4]+=1
        if not all(dc.interval_gate(s,S,K,N,P,R,j) for j in range(2)): continue
        cnt[5]+=1
        if any(ag.column_gate(s,S,K,N,P,R,j) for j in range(2)): continue
        cnt[6]+=1; surv.append((s,S,N,P))
    assert cnt==[22,16,15,14,8,7,7]
    assert [(s,S,N) for s,S,N,P in surv]==[
        (30,(8,17),(10,20)),(45,(23,32),(18,27)),(28,(6,13),(12,16)),
        (42,(20,27),(14,28)),(42,(20,26),(16,26)),
        (56,(34,39),(24,32)),(42,(20,23),(30,12))]
    choices=[(0,41,30,7),(1,337,102,4),(1,23,3,5),(0,79,48,7),
             (0,71,39,8),(1,89,13,7),(1,13,9,3)]
    for case,(i,p,beta,m) in zip(surv,choices):
        assert pole(*case,i,p,beta)==m
        s,S,N,P=case
        if s==30:
            assert P[i][i]==2 and N[i]==10 and (-1-beta)%p==10
            T=((0,1),(-1,10)); A=((1,0),(0,1)); vals=[]
            for k in range(1,11):
                A=tuple(tuple(sum(A[r][j]*T[j][l] for j in range(2))%p
                              for l in range(2)) for r in range(2))
                if k>=3: vals.append(((A[0][0]-1)*(A[1][1]-1)-A[0][1]*A[1][0])%p)
            assert vals==[16,35,31,13,1,22,39,24]
        elif p==71:
            types=support_census(binary,m,p,beta,[(8,112149488),(8,186010704),(8,225808824)])
            code,A,x=next(q for q in types if q[0]==225808824)
            masks=[z for z in range(1<<m) if sum(x[j] for j in range(m) if z>>j&1)%p==0]
            assert all((z>>2&1)==(z>>7&1) for z in masks)
            assert (m-1-sum(A[2]),m-1-sum(A[7]))==(4,2)
            triangle_exclude([q for q in types if q[0]!=code],p)
        elif p==89:
            types=support_census(binary,m,p,beta,[(7,1723160),(7,2038256)])
            triangle_exclude(types,p)
        else:
            assert not support_census(binary,m,p,beta,[])
        print('excluded two-class',s,S,N,'pole',p,'beta',beta)
    print('two-class counts',cnt,'all excluded')

def lower_matrix(N,ps,g,D,U,C,steps):
    n=len(N);L=[[Q(0) for j in range(n)] for i in range(n)]
    for _ in range(steps):
        M=[r[:] for r in L]
        for i,j in product(range(n),repeat=2):
            candidates=[]
            for pi,pj in product(ps[i],ps[j]):
                if N[j]-(i==j)-pi[j]<=0 or N[i]-(i==j)-pj[i]<=0: continue
                lows=[min(L[r][j],U[r][j]) for r in range(n)]
                b=g[i]+sum(pi[r]*C[i][r] for r in range(n))
                candidates.append(sum(C[i][r]*(pi[r]*lows[r]+max(0,
                    pi[r]+pj[r]-N[r]+(r==i)+(r==j))*(U[r][j]-lows[r]))
                    for r in range(n))/b)
            if candidates:M[i][j]=max(M[i][j],min(candidates))
        L=[[max(M[i][j],M[j][i]) for j in range(n)] for i in range(n)]
    return L

def multi21(path):
    cnt=[0]*4;seen={}
    for line in open(path):
        s,M,S=line.split(':');s=int(s);M=int(M);S=tuple(map(int,S.split()));cnt[0]+=1
        out=mc.prune(s,M,S)
        if out is None:continue
        cnt[1]+=1
        if out[0][0]!=s-22:continue
        cnt[2]+=1
        for J,N,ps in mc.count_gate(s,M,*out):
            if J[0]!=s-22:continue
            cnt[3]+=1;key=(s,M,J,N);assert key not in seen;seen[key]=ps
    assert cnt==[109443,37,16,3]
    assert seen=={
      (24,96,(2,3,7),(4,13,7)): [[(0,2,0)],[(1,0,2),(0,2,1)],[(0,3,4)]],
      (26,416,(4,13,21),(2,12,12)): [[(0,4,0)],[(0,7,6),(1,0,12)],[(0,10,11)]],
      (28,336,(6,11,19),(4,18,6)): [[(0,6,0)],[(2,3,6),(1,6,4),(0,9,2)],[(0,14,5)]]}
    for (s,M,S,N),ps in seen.items():
        t,K,eta,q,a,g,d,D,U,C=scalars(s,S,N,ps)
        if s==24:
            L=lower_matrix(N,ps,g,D,U,C,4)
            assert L[2][2]==Q(47780422009,2670119598240)
            fL=2*C[0][1]/(g[0]+2*C[0][1])
            fA=2*C[1][2]/(g[1]+C[0][1]+2*C[1][2]-C[0][1]*fL)
            fB=C[1][2]/(g[1]+C[1][2])
            T=7*g[2]+C[1][2]*(16*(1-fA)+5*(1-fB))
            assert T==Q(195201,8860)
            margin=T*(D[2]+4*U[2][2]+2*L[2][2])-7
            assert margin==Q(41054012967893,3942876606734400)>0
            print('multiclass 24: strict Schur margin',margin)
        elif s==26:
            assert N[1]-S[0]*N[0]==4 and 7>4-1
            print('multiclass 26: middle counting contradiction')
        else:
            F=D[2]+5*U[2][2]; uA=6*U[1][2]/F
            b0=1-g[2]*F;b1=a[2]/eta-d[2]*F;det=g[0]*d[1]-g[1]*d[0]
            QL=(b0*d[1]-g[1]*b1)/det;QM=(g[0]*b1-b0*d[0])/det
            SL=6*QL/F;SM=6*QM/F;SP=SL*(g[0]+6*C[0][1])/C[0][1]
            assert uA==Q(25910,31377)>4*C[1][2]/(g[1]+4*C[1][2])
            assert SM-SP+6*uA==Q(6579265,27109728)>0
            print('multiclass 28: maximum-principle margin',SM-SP+6*uA)
    print('multiclass counts',cnt,'all excluded')

if __name__=='__main__':
    two21(sys.argv[1]);multi21(sys.argv[2])
    print('PASS: no noncomplete locally uniform cone of maximum deficiency exactly 21')
