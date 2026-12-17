"""Separated-group exact certificates and seven-minimum path replay.

New all-height degree-ratio and Morse criteria, no sampled acceptance.
The inherited fan overapproximation is unchanged.  Type 21 has a full
local exact census, including all occupied support sizes at k=6,7.
"""
from bounded_fan60 import *
from branching_fan60 import balanced_conditions, balanced_fast
from private_binomial60 import integral, projected, candidate_vectors, regroup
from path_fan104 import tensor, prime_certificate, PATHS, prime_witness
from fractions import Fraction as F
import json
import sys

def mulpoly(a,b,p):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]=(out[i+j]+x*y)%p
    return trim(out)

def resultant(a,b,p):
    a=trim(a[:]);b=trim(b[:]);c=1
    if not a or not b:return 0
    while len(b)>1:
        m=len(a)-1;n=len(b)-1
        if m<n:
            if (m*n)%2:c=-c
            a,b=b,a
            continue
        r=rem(a,b,p)
        if not r:return 0
        if (m*n)%2:c=-c
        c=c*pow(b[-1],m-(len(r)-1),p)%p
        a,b=b,r
    return c*pow(b[0],len(a)-1,p)%p

def interpolate(values,p):
    out=[0]*len(values)
    for i,y in enumerate(values):
        b=[1];den=1
        for j in range(len(values)):
            if i==j:continue
            b=mulpoly(b,[(-j)%p,1],p);den=den*(i-j)%p
        c=y*pow(den,-1,p)%p
        for k,x in enumerate(b):out[k]=(out[k]+c*x)%p
    return trim(out)

def morse(co,p,n):
    if len(co)!=n+1 or not co[-1] or p<=n:return False
    derivative=[i*co[i]%p for i in range(1,len(co))]
    if len(gcdpoly(derivative,trim([i*derivative[i]%p for i in range(1,len(derivative))]),p))!=1:return False
    vals=[]
    for y in range(n):
        f=co[:];f[0]=(f[0]-y)%p
        vals.append(resultant(derivative,f,p))
    R=interpolate(vals,p)
    if len(R)!=n:return False
    return len(gcdpoly(R,trim([i*R[i]%p for i in range(1,len(R))]),p))==1

def null_basis(rows,d):
    A=[list(map(F,r)) for r in rows];piv=[];rank=0
    for j in range(d):
        q=next((i for i in range(rank,len(A)) if A[i][j]),None)
        if q is None:continue
        A[rank],A[q]=A[q],A[rank];a=A[rank][j];A[rank]=[x/a for x in A[rank]]
        for i in range(len(A)):
            if i!=rank and A[i][j]:
                b=A[i][j];A[i]=[x-b*y for x,y in zip(A[i],A[rank])]
        piv.append(j);rank+=1
        if rank==len(A):break
    basis=[]
    for j in range(d):
        if j in piv:continue
        u=[F(0)]*d;u[j]=F(1)
        for i,k in enumerate(piv):u[k]=-A[i][j]
        basis.append(integral(u))
    return basis

def complement(active,inactive,n,d):
    basis=null_basis([v for v,a,c in active],d)
    for u in basis:
        if sum(c*dot(v,u)**n for v,c in inactive):return u
    for s in (1,-1,2,-2,3,5,7,11):
        u=tuple(sum(v[i]*s**j for j,v in enumerate(basis)) for i in range(d))
        if sum(c*dot(v,u)**n for v,c in inactive):return u
    return None

def maximal_degree(active,n):
    for m in range(n,0,-1):
        for j in range(n-m+1):
            if tensor([(v,c*a**m) for v,a,c in active],j):return m
    return 0

def separation_witness(fs,n,w,try_morse=True):
    active=[];inactive=[]
    for v,c in fs.items():
        a=dot(v,w)
        if a:active.append((v,a,c))
        else:inactive.append((v,c))
    if len(active)<3 or not inactive:return None
    u=complement(active,inactive,n,len(w))
    if u is None:return None
    assert all(dot(v,u)==0 for v,a,c in active)
    assert sum(c*dot(v,u)**n for v,c in inactive)
    m=maximal_degree(active,n)
    if m and m<n and 3%(n//gcd(m,n)):
        return ('degree',m,w,u)
    if m!=n or not try_morse:return None
    for p in (7,11,13,17,19,23,29,31):
        if p<=n:continue
        for s in (1,2,3,4,5,6,7,8):
            z=tuple(pow(s,i,p) for i in range(len(w)))
            co=[comb(n,j)*sum(c*a**j*dot(v,z)**(n-j) for v,a,c in active)%p for j in range(n+1)]
            if morse(co,p,n):return ('morse',p,s,w,u)
    return None

def separated_certificate(fs,n,try_morse=True):
    d=len(next(iter(fs)));k=d//2+1
    for i,j in combinations(range(k),2):
        def proj(f):
            a=f[2*i:2*i+2] if i<k-1 else (0,0)
            b=f[2*j:2*j+2] if j<k-1 else (0,0)
            return sub(a,b)
        xs=regroup((proj(f),c) for f,c in fs.items())
        cand=set([(a[1],-a[0]) for a in candidate_vectors(xs)]+[(1,0),(0,1),(1,1),(1,-1)])
        for a in sorted(cand):
            w=[0]*d
            for b in range(2):
                if i<k-1:w[2*i+b]+=a[b]
                if j<k-1:w[2*j+b]-=a[b]
            wit=separation_witness(fs,n,tuple(w),try_morse)
            if wit:return wit
    return None

def sylvester_resultant(a,b,p):
    m=len(a)-1;n=len(b)-1;N=m+n
    M=[[0]*N for _ in range(N)]
    for i in range(n):M[i][i:i+m+1]=a[::-1]
    for i in range(m):M[n+i][i:i+n+1]=b[::-1]
    ans=1
    for j in range(N):
        q=next((i for i in range(j,N) if M[i][j]%p),None)
        if q is None:return 0
        if q!=j:M[j],M[q]=M[q],M[j];ans=-ans
        c=M[j][j]%p;ans=ans*c%p
        inv=pow(c,-1,p)
        for i in range(j+1,N):
            t=M[i][j]*inv%p
            M[i]=[(x-t*y)%p for x,y in zip(M[i],M[j])]
    return ans%p

def self_test():
    for p in (7,11,17):
        for n in (5,6):
            for seed in range(20):
                rng=Random(seed);a=[rng.randrange(p) for i in range(n+1)];a[-1]=1
                b=[rng.randrange(p) for i in range(n)];b[-1]=1
                assert resultant(a,b,p)==sylvester_resultant(a,b,p)
                z=[rng.randrange(p) for i in range(n)]
                assert interpolate([sum(v*y**i for i,v in enumerate(z))%p for y in range(n)],p)==trim(z)
    assert morse([0,10,0,0,0,1],11,5)
    assert not morse([0,0,0,0,0,1],11,5)
    fs={(1,1,0):1,(1,-1,0):1,(1,0,0):-2,(0,0,1):1}
    w=separation_witness(fs,5,(1,0,0));assert w and w[:2]==('degree',3)
    assert separation_witness(fs,6,(1,0,0)) is None
    fs={(1,1,0):1,(1,2,0):1,(1,0,0):-2,(0,0,1):1}
    assert separation_witness(fs,6,(1,0,0))[:2]==('degree',5)
    from itertools import product
    for n in (5,6,7):
        for j in range(2,n):
            fs={(1,)+z:(-1)**(j-sum(z)) for z in product((0,1),repeat=j)}
            w=(1,)+(0,)*j;assert prime_witness(fs,n,w)[0]==j
            fs.pop(next(iter(fs)));assert prime_witness(fs,n,w) is None
    print("120 exact resultant/interpolation controls, degree and mixed-difference controls PASS",flush=True)

def run(fi,ns,m,shards=1,shard=0,ss_only=None):
    assert fi in PATHS and 3<=m<=7 and 0<=shard<shards
    F0=fans(7);assert len(F0)==22
    assert tuple(i for i,P in enumerate(F0) if max(sum(len(set(t)&set(u))==2 for u in geom(P)[2] if t!=u) for t in geom(P)[2])<=2)==PATHS
    P=F0[fi];ge=geom(P);st={n:Counter() for n in ns};ex=[];bad=[];supports=0
    for si,ss in enumerate(combinations(range(14),m)):
        if ss_only is not None and ss!=ss_only:continue
        if si%shards!=shard or 7 not in ss or any(set(ss)<=set((a+j)%14 for j in range(7))for a in range(14)):continue
        cond=None
        for fs,on,wf,pf,tf in model(P,ss,ge):
            if cond is None:cond=balanced_conditions(P,ss,ge,wf,pf,tf);supports+=1
            key=tuple(sorted(fs.items()));bal=balanced_fast(cond,on)
            for n in ns:
                S=st[n];S['patterns']+=1
                if bal:S['star']+=1;continue
                c=constant_jet(fs,n)
                if c:S[c+'_jet']+=1;continue
                c=private_certificate(key,n)
                if c:S['private_'+c]+=1;continue
                w=separated_certificate(fs,n)
                if w:
                    S['group_'+w[0]]+=1
                    if len(ex)<4:ex.append((n,ss,key,w,tuple(sorted(on))))
                    continue
                w=prime_certificate(fs,n)
                if w:
                    S['prime']+=1
                    if len(ex)<4:ex.append((n,ss,key,w,tuple(sorted(on))))
                    continue
                if ff_certificate(fs,n):S['finite_field']+=1;continue
                c=private_search(key,n)
                if c:S['projected_'+c[1]]+=1;continue
                S['unresolved']+=1
                if len(bad)<4:bad.append((n,ss,key))
    for n,S in st.items():assert S['patterns']==sum(v for k,v in S.items() if k!='patterns')
    ans={'fan':fi,'m':m,'shards':shards,'shard':shard,'supports':supports,'counts':st,'examples':ex,'bad':bad}
    print("GROUP_RESULT",json.dumps(ans),flush=True)
    assert not bad,bad
    return ans

def type21():
    totals={5:Counter(),6:Counter()};sup=Counter()
    for m,shards in ((3,1),(4,1),(5,1),(6,8),(7,16)):
        for s in range(shards):
            a=run(21,(5,6) if m<7 else (6,),m,shards,s)
            sup[m]+=a['supports']
            for n,S in a['counts'].items():totals[n].update(S)
    assert tuple(sup[m] for m in range(3,8))==(0,0,16,112,344),sup
    want={5:dict(patterns=172928,star=99626,first_jet=72397,second_jet=43,private_single=506,group_morse=354,group_degree=2),
          6:dict(patterns=637672,star=465905,first_jet=170317,second_jet=111,private_single=978,group_morse=352,group_degree=9)}
    assert totals==want,totals
    print("TYPE21_COMPLETE",json.dumps(totals),flush=True)

if __name__=="__main__":
    self_test()
    if len(sys.argv)>1:
        if sys.argv[1]=="--type21":type21()
        else:
            fi,m,shards,s=map(int,sys.argv[1:5]);ns=tuple(map(int,sys.argv[5:])) or ((5,6) if m<7 else (6,))
            run(fi,ns,m,shards,s)
