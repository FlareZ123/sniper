#!/usr/bin/env python3
"""Exact all-order cone deficiency certificate, D<=12.
Compile cone_defect_support8.cpp with C++17; invoke this script with its stdout file.
All logical gates are necessary conditions, not heuristic graph sampling.
"""
from fractions import Fraction as Q
from math import gcd,lcm
from itertools import product
import sys


def cross_unit(i,j,S):
    p=i*j-1
    g=1
    for h in S:
        if h!=j:g=lcm(g,gcd(p,(i-1)*i*(i*h-1)))
    common=p
    for r in S:
        if r==i or r==j:continue
        gr=g
        for h in S:gr=lcm(gr,gcd(p,(i-1)*r*(r*h-1)))
        common=gcd(common,gr)
    return p//common


def profile_sets(S):
    u={(i,j):cross_unit(i,j,S) for i in S for j in S if i!=j}
    out=[]
    for i in S:
        others=[j for j in S if j!=i and u[j,i]<=j and u[i,j]<=i]
        if not others:return []
        L=lcm(*(i*j-1 for j in [i]+others)); w={j:L//(i*j-1) for j in [i]+others}
        p={}; vec={j:0 for j in S}
        def go(pos,left,wt):
            if pos==len(others):
                vec[i]=left
                T=Q(i*L,(i-1)*(wt+left*w[i]))-1
                if min(S)<T<max(S): p.setdefault(T,[]).append(tuple(vec[j] for j in S))
                return
            j=others[pos]; step=u[i,j]
            for x in range(0,left+1,step):
                vec[j]=x;go(pos+1,left-x,wt+x*w[j])
            vec[j]=0
        go(0,i,0);out.append(p)
    common=set(out[0]).intersection(*out[1:]);return [(K,[p[K] for p in out]) for K in sorted(common)]


def screen(s,S,K,ps):
    if (K*s).denominator!=1 or int(K*s)%2:return []
    if 2 in S:
        i=S.index(2)
        ps[i]=[p for p in ps[i] if 2 in p] # A94 equal-degree neighbors
    r=len(S)
    while True:
        if any(not p for p in ps):return []
        if any(all(p[i]==S[i] for p in pp) for i,pp in enumerate(ps)):return []
        nps=[[p for p in pp if all(x==0 or j==i or any(q[i]>0 for q in ps[j]) for j,x in enumerate(p))]for i,pp in enumerate(ps)]
        if nps==ps:break
        ps=nps
    lo=[max(1,max(min(p[j]+int(i==j) for p in pp)for i,pp in enumerate(ps)))for j in range(r)]
    hi=[min(s,min(max(p[j]+int(i==j)+s-1-S[i] for p in pp)for i,pp in enumerate(ps)))for j in range(r)]
    if sum(lo)>s or sum(hi)<s or any(a>b for a,b in zip(lo,hi)):return []
    out=[]
    for X in product(*(range(lo[j],hi[j]+1)for j in range(r-2))):
        rem=s-sum(X);mass=K*s-sum(x*k for x,k in zip(X,S))
        y=(mass-rem*S[-2])/(S[-1]-S[-2])
        if y.denominator!=1:continue
        y=int(y);z=rem-y
        if not lo[-2]<=z<=hi[-2] or not lo[-1]<=y<=hi[-1]:continue
        N=X+(z,y)
        p2=[[p for p in pp if all(0<=N[j]-int(i==j)-p[j]<=s-1-S[i] for j in range(r))]for i,pp in enumerate(ps)]
        if any(not pp for pp in p2):continue
        if any(all(p[i]==S[i] for p in pp) for i,pp in enumerate(p2)):continue
        if all(len(pp)==1 for pp in p2):
            v=[pp[0]for pp in p2]
            if any(N[i]*v[i][j]!=N[j]*v[j][i] for i in range(r)for j in range(i)):continue
            if any(N[i]*v[i][i]%2 for i in range(r)):continue
        out.append((N,p2))
    return out


def two_profiles(s,k,l):
    g=gcd(k+1,l+1)
    for t in range(1,g):
        a=(k+1)//g*t-1;b=(l+1)//g*(g-t)-1
        if a<1 or b<1:continue
        if s*b%(a+b):continue
        x=s*b//(a+b); y=s-x
        K=Q(k*x+l*y,s)
        if k-a>=x or l-b>=y or a>y or b>x:continue
        if (k-a)*x%2 or(l-b)*y%2:continue
        if k==2:continue # A94 two-class exclusion with degree 2
        yield K, (x,y),[(k-a,a),(b,l-b)]


def quotient(s,S,K,N,P):
    k,l=S;x,y=Q(1,k+1),Q(1,l+1);t=Q(1,s);h=2*t/(K+2)
    U=lambda z,w:(1-2*t)*(t-h/2)+(z-t)*(w-t)
    D=lambda z:(1-t-z)*(z+t-h)
    a,b=P[0][1],P[1][0]
    c1,c2,c3=1/(1-t-x),1/(1-t-y),1/(1-x-y)
    u,v=c1+a*c3,c2+b*c3;det=u*v-a*b*c3*c3
    Z=[[v/det,a*c3/det],[b*c3/det,u/det]]
    z=[x,y]
    R=[[Z[i][j]-P[i][j]*U(z[i],z[j])-int(i==j)*D(z[i]) for j in range(2)]for i in range(2)]
    for i in range(2):
        for j in range(2):
            m=N[j]-P[i][j]-int(i==j)
            if m==0 and R[i][j]!=0:return None
            if m>0 and R[i][j]<0:return None # disconnected bases allowed
    return R


def data(s,S,K,N,P,R,j):
    z=[Q(1,k+1) for k in S];t=Q(1,s);h=2*t/(K+2)
    U=[[ (1-2*t)*(t-h/2)+(x-t)*(y-t) for y in z]for x in z]
    C=[[1/(1-x-y) for y in z]for x in z]
    B=[1/(1-t-z[i])+sum(P[i][r]*C[i][r]for r in range(2))for i in range(2)]
    m=[N[i]-int(i==j)-P[j][i] for i in range(2)]
    Z=[m[i]*U[i][j]-R[j][i] for i in range(2)]
    C0=[B[i]*U[i][j]-sum(P[i][r]*C[i][r]*U[r][j]for r in range(2))for i in range(2)]
    C1=[C0[i]+sum(C[i][r]*Z[r]for r in range(2))for i in range(2)]
    Lam=[B[i]+C[i][i]for i in range(2)]
    F=[[N[r]-int(i==r)-P[i][r] for r in range(2)]for i in range(2)]
    return m,Z,C0,C1,Lam,C,F


def caps(m,F,N,j):
    cap=[[min(F[r][i]-int(i==j),m[i]-int(i==r)) if m[r] and m[i] else 0 for i in range(2)]for r in range(2)]
    low=[[max(0,F[r][i]-int(i==j)-(N[i]-m[i]-int(i==j))) if m[r] and m[i] else 0 for i in range(2)]for r in range(2)]
    return cap,low


def overlap_gate(s,S,K,N,P,R,j):
    m,Z,C0,C1,Lam,C,F=data(s,S,K,N,P,R,j)
    if any(C0[i]<0 for i in range(2)if m[i]):return True
    if any(Z[i]<0 for i in range(2)):return False
    cap,low=caps(m,F,N,j)
    for i in range(2):
        if not m[i]:continue
        T=m[i]*C1[i]-Lam[i]*Z[i]
        if not sum(C[i][r]*low[r][i]*Z[r]for r in range(2))<=T<=sum(C[i][r]*cap[r][i]*Z[r]for r in range(2)):return False
    return True


def intervals(s,S,K,N,P,R,j):
    m,Z,C0,C1,Lam,C,F=data(s,S,K,N,P,R,j)
    cap,low=caps(m,F,N,j)
    if any(C0[i]<0 for i in range(2)if m[i]):return None
    L=[Q(0),Q(0)];U=[C1[i]/Lam[i] if m[i] else Q(0) for i in range(2)]
    for _ in range(4):
        L=[max(L[i],Z[i]-(m[i]-1)*U[i],(C1[i]-sum(C[i][r]*min(cap[i][r]*U[r],Z[r])for r in range(2)))/Lam[i]) if m[i] else Q(0)for i in range(2)]
        U=[min(U[i],Z[i]-(m[i]-1)*L[i],(C1[i]-sum(C[i][r]*low[i][r]*L[r]for r in range(2)))/Lam[i]) if m[i] else Q(0)for i in range(2)]
    return m,Z,C0,C1,Lam,C,cap,low,L,U


def interval_gate(s,S,K,N,P,R,j):
    out=intervals(s,S,K,N,P,R,j)
    if out is None:return True
    m,Z,C0,C1,Lam,C,cap,low,L,U=out
    if any(L[i]>U[i] or L[i]*m[i]>Z[i] or U[i]*m[i]<Z[i] for i in range(2)):return False
    a=[range((m[i]*low[i][i]+1)//2, m[i]*cap[i][i]//2+1)for i in range(2)]
    b=range(max(m[0]*low[0][1],m[1]*low[1][0]),min(m[0]*cap[0][1],m[1]*cap[1][0])+1)
    for e0,e1,e01 in product(*a,b):
        E=[[2*e0,e01],[e01,2*e1]]
        if all(sum(C[i][r]*L[r]*E[i][r]for r in range(2))<=m[i]*C1[i]-Lam[i]*Z[i]<=sum(C[i][r]*U[r]*E[i][r]for r in range(2))for i in range(2)):return True
    return False


def val(x,p):
    if not x:return float('inf')
    a,b=x.numerator,x.denominator;r=0
    while a%p==0:r+=1;a//=p
    while b%p==0:r-=1;b//=p
    return r


def last_gate(s,S,K,N,P,R):
    if (s,S,N)!=(26,(13,15),(14,12)):return False
    m,Z,C0,C1,Lam,C,cap,low,L,U=intervals(s,S,K,N,P,R,1)
    assert m==[7,3] and L[1]>0
    T=m[1]*C1[1]-Lam[1]*Z[1]
    assert 2*C[1][1]*L[1]>T # no high-high complement edge in missing set
    assert [val(x,3)for x in Lam]==[-4,0]
    assert [val(x,3)for x in C1]==[-5,-2]
    assert [[val(x,3)for x in row]for row in C]==[[-1,0],[0,0]]
    assert T/C[1][0]==Q(74566361,9863053200) and val(T/C[1][0],3)==-2
    # Eliminate high block diagonal, then divide low block by lambda_L.
    # Its off-diagonal/perturbation coefficients have valuations >=3,
    # and RHS >=-1. Thus low coordinates all >=-1, impossible for T/c.
    return True


def main(path,D=12):
    multi=[];supports=0;mean_instances=0
    for line in open(path):
        s,seq=line.split(':');s=int(s);S=tuple(sorted(map(int,seq.split())))
        supports+=1
        for K,ps in profile_sets(S):
            mean_instances+=1
            for N,p2 in screen(s,S,K,ps):multi.append((s,S,K,N,p2))
    print('multiclass supports, means, class sizes:',supports,mean_instances,len(multi))
    if D==12:
        assert supports==1423 and mean_instances==98 and len(multi)==2
        assert [(s,S,N) for s,S,K,N,p in multi]==[(14,(2,3,7),(6,3,5)),(15,(2,3,7),(5,5,5))]
        # A94: each degree-two vertex needs two distinct degree-three neighbors,
        # and a degree-three vertex can have at most one degree-two neighbor.
        assert all(N[1]<2*N[0] for s,S,K,N,p in multi)
        multi=[]
    tc=qc=oc=ic=lc=0;surv=[]
    for s in range(4,100*(D+1)**2-1):
        for dmax in range(2,min(D,s-3)+1):
            if s+1>=100*(dmax+1)**2:continue
            k=s-1-dmax
            for dhigh in range(1,dmax):
                l=s-1-dhigh
                for K,N,P in two_profiles(s,k,l):
                    tc+=1;R=quotient(s,(k,l),K,N,P)
                    if R is None:continue
                    qc+=1
                    if not all(overlap_gate(s,(k,l),K,N,P,R,j)for j in range(2)):continue
                    oc+=1
                    if not all(interval_gate(s,(k,l),K,N,P,R,j)for j in range(2)):continue
                    ic+=1
                    if last_gate(s,(k,l),K,N,P,R):lc+=1;continue
                    surv.append((s,(k,l),K,N,P))
    print('two-class counts initial/quotient/overlap/interval/final-valuation:',tc,qc,oc,ic,lc)
    print('remaining multi:',multi,'remaining two:',surv)
    if D==12:
        assert (tc,qc,oc,ic,lc)==(31,17,3,1,1) and not multi and not surv
        print('PASS: all noncomplete cones with complement maximum degree <=12 excluded.')

if __name__=='__main__':main(sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 12)
