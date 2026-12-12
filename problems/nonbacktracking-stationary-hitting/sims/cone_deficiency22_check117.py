#!/usr/bin/env python3
"""Exact certificate for maximum complement deficiency 22.
Uses the D21 modules and extended-prime support census; see accompanying proof.
"""
from cone_deficiency21_check117 import *
from sympy import isprime

def cases(D):
    cnt=[0]*7;surv=[]
    for s,S,K,N,P in ag.all_two(D):
        if s-1-S[0]!=D: continue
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
    return cnt,surv

def projective(ker,p):
    for i in range(len(ker)):
        for tail in product(range(p),repeat=len(ker)-i-1):
            x=tuple((ker[i][k]+sum(a*v[k] for a,v in zip(tail,ker[i+1:])))%p for k in range(len(ker[i])))
            if all(x):yield x

def all_support(binary,m,p,beta,d=None):
    assert isprime(p)
    if d is None:d=m-1
    raw=check_output([binary,str(m),str(d),str(beta),str(p)],text=True)
    hits=[tuple(map(int,line.split())) for line in raw.splitlines()]
    assert len(set(hits))==len(hits)
    for n,code in hits:
        A=decode(n,code)
        ker=kernel([[A[i][j]-beta*(i==j) for j in range(n)] for i in range(n)]+[[1]*n],p)
        yield n,code,A,ker

def zero_masks(x,p):
    return [z for z in range(1,1<<len(x)) if sum(x[j] for j in range(len(x)) if z>>j&1)%p==0]

def cycle_lengths(p,b,N):
    a,c,e,f=1,0,0,1;ret=[]
    for k in range(1,N+1):
        a,c,e,f=-c%p,(a+c*b)%p,-f%p,(e+f*b)%p
        if k>=3 and ((a-1)*(f-1)-c*e)%p==0:ret.append(k)
    return ret

def paired(A,x,p,m):
    n=len(x);assert n==m-1 and len(set(x))==n
    sig=[x.index(-v%p) for v in x]
    assert all(sig[i]!=i and sig[sig[i]]==i for i in range(n))
    assert all((z>>i&1)==(z>>sig[i]&1) for z in zero_masks(x,p) for i in range(n))
    assert all(A[i][j]==A[sig[i]][sig[j]] for i,j in product(range(n),repeat=2))
    assert any(not A[i][sig[i]] for i in range(n))
    assert max(sum(A[i][j] and not A[sig[i]][j] for j in range(n)) for i in range(n))>=2

def pole167(binary):
    p=167;types=list(all_support(binary,7,p,44));assert len(types)==19
    full=[]
    for n,code,A,ker in types:
        for x in projective(ker,p):full.append((n,code,A,ker,x))
    from collections import Counter
    assert Counter(code for n,code,A,ker,x in full)=={23484:1,23184:1,454524:161,1816096:1}
    for n,code,A,ker,x in full:
        masks=zero_masks(x,p)
        if code in (23484,23184):
            assert len(ker)==1;paired(A,x,p,7)
        elif code==1816096:
            assert masks==[38,89,127]
            assert all((z>>1&1)==(z>>5&1) for z in masks)
            assert sum(A[1])!=sum(A[5])
        else:
            assert code==454524 and n==7 and len(ker)==2
            assert all(sum(r)==4 for r in A)
            assert all(any(A[i][k]!=A[j][k] for k in range(n) if k not in (i,j)) for i,j in combinations(range(n),2))
            assert len(masks) in (1,3) and masks[-1]==127
            if len(masks)==3:assert masks[0]^masks[1]==127 and not masks[0]&masks[1]
    print('p167: 19 raw supports, 164 projective full-support vectors; exterior, paired and no-twin exclusions')

def two22(binary):
    cnt,surv=cases(22);assert cnt==[66,50,40,40,21,17,16];print('two-class counts',cnt)
    choices=[(33,(10,21),(9,24),1,29,25,5),(44,(21,32),(10,34),1,41,38,6),
             (42,(19,29),(16,26),1,389,317,4),(46,(23,31),(6,40),0,17,1,2),
             (66,(43,51),(18,48),0,1657,979,6),(28,(5,11),(14,14),0,37,27,11),
             (46,(23,29),(8,38),0,163,1,3),(42,(19,25),(24,18),1,389,273,4),
             (30,(7,13),(20,10),1,101,10,2),(55,(32,38),(20,35),1,157,79,8),
             (42,(19,24),(28,14),1,389,212,3),(32,(9,14),(16,16),1,139,70,6),
             (46,(23,27),(12,34),0,607,322,5),(44,(21,25),(24,20),1,41,25,6),
             (46,(23,26),(16,30),0,167,44,7),(46,(23,25),(24,22),1,47,22,8)]
    assert [(s,S,N) for s,S,N,P in surv]==[t[:3]for t in choices]
    for case,choice in zip(surv,choices):
        i,p,beta,m=choice[3:];assert isprime(p) and pole(*case,i,p,beta)==m
        s,S,N,P=case
        if p==37:
            assert P[i][i]==2 and N[i]==14 and cycle_lengths(p,(-1-beta)%p,N[i])==[9]
        elif p==41 and beta==38:
            types=list(all_support(binary,m,p,beta));assert [(n,code)for n,code,A,ker in types]==[(6,4060)]
            _,code,A,ker=types[0];assert len(ker)==1 and all(ker[0])
            triangle_exclude([(code,A,ker[0])],p)
        elif p==167:pole167(binary)
        else:assert not list(all_support(binary,m,p,beta))
        print('excluded',s,S,N,'pole',p)
    print('PASS two-class D=22')

def multi_cases(D,path):
    cnt=[0]*4;seen={}
    for line in open(path):
        s,M,S=line.split(':');s=int(s);M=int(M);S=tuple(map(int,S.split()));cnt[0]+=1
        out=mc.prune(s,M,S)
        if out is None:continue
        cnt[1]+=1
        if out[0][0]!=s-1-D:continue
        cnt[2]+=1
        for J,N,ps in mc.count_gate(s,M,*out):
            if J[0]!=s-1-D:continue
            cnt[3]+=1;key=(s,M,J,N);assert key not in seen;seen[key]=ps
    return cnt,seen

def multi22(path):
    cnt,seen=multi_cases(22,path);assert cnt==[202374,49,24,3]
    assert seen=={
       (25,100,(2,3,7),(3,15,7)):[[(0,2,0)],[(1,0,2),(0,2,1)],[(0,3,4)]],
       (26,234,(3,7,13),(2,14,10)):[[(0,3,0)],[(1,0,6),(0,4,3)],[(0,6,7)]],
       (29,348,(6,11,19),(7,14,8)):[[(0,6,0)],[(3,0,8),(2,3,6),(1,6,4),(0,9,2)],[(0,14,5)]]}
    for (s,M,S,N),ps in seen.items():
        t,K,eta,q,a,g,d,D,U,C=scalars(s,S,N,ps)
        if s==25:
            L=lower_matrix(N,ps,g,D,U,C,3)
            fL=2*C[0][1]/(g[0]+2*C[0][1]); fA=2*C[1][2]/(g[1]+C[0][1]+2*C[1][2]-C[0][1]*fL);fB=C[1][2]/(g[1]+C[1][2])
            T=7*g[2]+C[1][2]*(12*(1-fA)+9*(1-fB))
            margin=T*(D[2]+4*U[2][2]+2*L[2][2])-7
            assert margin==Q(246446877777492429,34941888830940644528)>0
        elif s==26:
            bL=g[0]+3*C[0][1];bA=g[1]+C[1][0]+6*C[1][2];bH=g[2]+6*C[2][1]+7*C[2][2]
            PAA=(bL*U[0][1]/C[0][1]-D[1])/2
            E=(2*(D[1]-PAA)-2/bA)*bA*bA/C[1][2]**2
            assert E==Q(95405445,872147276)>0
            upper=(bH-g[2])/bH*max(U[1][2],U[2][2]);assert upper==Q(6615513,201857656)<U[2][2]
            L=lower_matrix(N,ps,g,D,U,C,3);assert L[2][2]==Q(37037702878835086,1914491927279638707)
            Z=U[2][2]-L[2][2];delta=D[2]-U[2][2]
            assert 0<Z<delta/2 and E<min(2*delta,4*delta-8*Z)
            margin=min(2*delta,4*delta-8*Z)-E
        else:
            L=lower_matrix(N,ps,g,D,U,C,1);pj=ps[2][0]
            margin=sum(g[i]*((D[2] if i==2 else 0)+pj[i]*U[i][2]+(N[i]-(i==2)-pj[i])*L[i][2]) for i in range(3))-1
            assert margin==Q(15850114123811,1149976644618200)>0
        print('multiclass',s,'strict margin',margin)
    print('PASS multiclass D=22 counts',cnt)

if __name__=='__main__':
    two22(sys.argv[1]);multi22(sys.argv[2])
