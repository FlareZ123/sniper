#!/usr/bin/env python3
"""Exact prime-field diagnostics for the phase-lift incidence and rank-stratum formulas.
No finite computation is a premise of the unbounded proofs.
"""
from itertools import product, combinations
from math import comb
from collections import Counter


def rank(a, p):
    a = [list(row) for row in a]
    h = len(a); w = len(a[0]) if h else 0; t = 0
    for j in range(w):
        i = next((i for i in range(t,h) if a[i][j]%p),None)
        if i is None: continue
        a[t],a[i]=a[i],a[t]
        v=pow(a[t][j]%p,-1,p)
        a[t]=[x*v%p for x in a[t]]
        for i in range(h):
            if i!=t:
                c=a[i][j]%p
                if c:a[i]=[(x-c*y)%p for x,y in zip(a[i],a[t])]
        t+=1
        if t==h:break
    return t


def pp(v,p):
    for x in v:
        if x%p:
            a=pow(x%p,-1,p)
            return tuple(y*a%p for y in v)
    return None


def points(r,p):
    return [tuple([0]*i+[1]+list(z)) for i in range(r) for z in product(range(p),repeat=r-i-1)]


def outer(y,z,p):return tuple(a*b%p for a in y for b in z)
def lin(c,vs,p):return tuple(sum(a*b for a,b in zip(c,t))%p for t in zip(*vs))
def mat(v,r):return [v[i*r:(i+1)*r] for i in range(r)]
def trank(v,r,p):return rank(mat(v,r),p)
def add(a,b,p,t=1):return tuple((x+t*y)%p for x,y in zip(a,b))


def quotient(R,p):
    rs=[]
    for row in R:
        v=list(row)
        for j,u in rs:
            v=[(x-v[j]*y)%p for x,y in zip(v,u)]
        j=next((i for i,x in enumerate(v) if x),None)
        if j is not None:
            v=[x*pow(v[j],-1,p)%p for x in v]
            rs.append((j,v))
    def project(v):
        for j,u in rs:v=add(v,u,p,-v[j])
        return v
    return project


def gaussian(n,j,p):
    if j<0 or j>n:return 0
    a=b=1
    for i in range(j):a*=p**(n-i)-1;b*=p**(j-i)-1
    assert a%b==0
    return a//b


def check_geometry(p,r,R,tag):
    k=len(R); Q=[lin(c,R,p) for c in points(k,p) if sum(a*b for a,b in zip(c,tag))%p==0]
    all_rel=[lin(c,R,p) for c in points(k,p)]
    assert all(trank(t,r,p)>=3 for t in all_rel)
    rank3=[t for t in Q if trank(t,r,p)==3]
    ps=points(r,p); pure=[outer(y,z,p) for y in ps for z in ps]
    proj=quotient(Q,p); cone={pp(proj(a),p):a for a in pure};assert len(cone)==len(pure) and None not in cone
    incid=Counter(); inc_total=0; triple_total=0
    # Each admissible A has exactly choose(q+1,2) triples for a fixed T.
    # Verify by enumerating A and all other pure B in the 3x3 local support, and using rank-one subtraction.
    for T in rank3:
        admiss=[]
        for A in pure:
            lam=[x for x in range(1,p) if trank(add(T,A,p,-x),r,p)==2]
            assert len(lam)<=1
            if lam:
                admiss.append((A,lam[0]));incid[A]+=1
        assert len(admiss)==p*p*(p*p+p+1)
        for A,a in admiss:
            rem=add(T,A,p,-a)
            count=0
            for B,b in admiss:
                if B==A:continue
                C=add(rem,B,p,-b)
                if trank(C,r,p)==1:
                    assert pp(C,p) in pure
                    assert pp(C,p)!=A and pp(C,p)!=B
                    count+=1
            assert count==p*(p+1), (p,r,count)
            triple_total+=count//2
        inc_total+=len(admiss)
    assert inc_total==len(rank3)*p*p*(p*p+p+1)
    tau=((p-1)*(p**(r-2)-1)+p)//(p+1) # ceil numerator/(p+1)
    good=sum(incid[a]<tau for a in pure)
    if len(rank3)*p*p*(p*p+p+1)<tau*len(pure):assert good>0
    # Literal full planes for image rank three. Work projectively in the quotient.
    planes=extra=0
    if r==3:
        keys=list(cone)
        lines=set()
        for a,b in combinations(keys,2):
            L=frozenset([a,b]+[pp(add(a,b,p,t),p) for t in range(1,p)])
            if len(L)==p+1 and L<=cone.keys():lines.add(L)
        allplanes=set()
        for L in lines:
            for c in keys:
                if c in L:continue
                P=frozenset(set(L)|{c}|{pp(add(a,c,p,t),p) for a in L for t in range(1,p)})
                if len(P)==p*p+p+1 and P<=cone.keys():allplanes.add(P)
        rulings=set()
        for y in ps:rulings.add(frozenset(pp(proj(outer(y,z,p)),p) for z in ps))
        for z in ps:rulings.add(frozenset(pp(proj(outer(y,z,p)),p) for y in ps))
        assert rulings<=allplanes
        planes=len(allplanes);extra=len(allplanes-rulings)
        for P in allplanes-rulings:assert all(incid[cone[v]]>=tau for v in P)
    print('geometry',p,r,k,tag,'rank3',len(rank3),'incidences',inc_total,'triples-at-point',triple_total,'good',good,'planes',planes,'extra',extra,flush=True)


def check_hist(p,r,R):
    k=len(R); observed={a:[0]*(r+1) for a in product(range(p),repeat=k)}
    for M in product(range(p),repeat=r*r):
        a=tuple(sum(x*y for x,y in zip(M,T))%p for T in R)
        observed[a][r-trank(M,r,p)]+=1
    rel=[(c,trank(lin(c,R,p),r,p)) for c in points(k,p)]
    for a,h in observed.items():
        C=[0]*(r+1);C[0]=1
        for c,s in rel:C[s]+=p-1 if sum(x*y for x,y in zip(c,a))%p==0 else -1
        for j in range(r+1):
            val=sum(C[s]*gaussian(r-s,j-s,p) for s in range(j+1))
            num=p**(r*(r-j))*val; den=p**k
            assert num%den==0 and num//den==sum(gaussian(t,j,p)*h[t] for t in range(j,r+1))
    print('histogram',p,r,k,'matrices',p**(r*r),'tags',len(observed),'distinct',len({tuple(v) for v in observed.values()}),flush=True)


def companion3(p):
    # Matrix of multiplication by x mod an irreducible cubic.
    c=next(c for c in product(range(p),repeat=3) if all((t**3+sum(c[i]*t**i for i in range(3)))%p for t in range(p)))
    M=(0,0,-c[0]%p,1,0,-c[1]%p,0,1,-c[2]%p)
    I=tuple(int(i==j) for i in range(3) for j in range(3))
    return I,M


def sharp_overlap(r,k,p):
    # A77-style gap construction, common ordinary z0 and distinct first coordinates.
    m=r-k; assert 1<=k<=m-1
    start=[0]
    for j in range(m-1):start.append(start[-1]+r+(r-1 if 1<=j<=k else 0))
    z=[{a:1} for a in start]
    for i in range(1,k+1):z.append({i:-1%p,start[i]+r-1:-1%p})
    D=r*r-k
    prod=[tuple(z[j].get(d-h,0) for d in range(D)) for h in range(r) for j in range(r)]
    R=[]
    for i in range(1,k+1):
        T=[0]*(r*r);T[m+i-1]=1;T[i*r]=1;T[(r-1)*r+i]=1;R.append(tuple(T))
    assert rank(prod,p)==D
    assert all(not any(lin(T,prod,p)) for T in R)
    assert all(trank(lin(c,R,p),r,p)==3 for c in points(k,p))
    return R


def prime(n):
    return n>=2 and all(n%d for d in range(2,int(n**0.5)+1))


def wide_overlap(r,k,p):
    # For diagnostic choose irreducible characteristic polynomial of degree r-1 by testing
    # no eigenvalue, and directly check squarefree criterion through irreducibility by division.
    d=r-1
    def irreducible(c):
        for l in range(1,d//2+1):
            for z in product(range(p),repeat=l):
                h=list(c)+[1];b=list(z)+[1]
                for j in range(d,l-1,-1):
                    a=h[j]%p
                    for t in range(l+1):h[j-l+t]=(h[j-l+t]-a*b[t])%p
                if not any(h):return False
        return True
    c=next(c for c in product(range(p),repeat=d) if irreducible(c))
    M=[[0]*d for _ in range(d)]
    for i in range(d-1):M[i+1][i]=1
    for i in range(d):M[i][-1]=-c[i]%p
    P=next(i for i in range(max(3,r),2*r+3) if prime(i))
    a=[2*P*j+(j*j%P) for j in range(r)];L=2*a[-1]+1;m=r-k
    z=[{j*L:1} for j in range(m)]
    for i in range(k):
        zz={a[i+1]:-1%p}
        for j in range(d):
            if M[j][i]:zz[L+a[j+1]]=-M[j][i]%p
        z.append(zz)
    # Sparse polynomial row elimination rather than allocating an exponent-sized matrix.
    exps=sorted({h+e for h in a for u in z for e in u})
    prod=[tuple(u.get(e-h,0) for e in exps) for h in a for u in z]
    R=[]
    for i in range(k):
        T=[0]*(r*r);T[m+i]=1;T[(i+1)*r]=1
        for j in range(d):T[(j+1)*r+1]=M[j][i]
        R.append(tuple(T))
    assert rank(prod,p)==r*r-k
    assert all(not any(lin(T,prod,p)) for T in R)
    assert all(trank(lin(v,R,p),r,p)==3 for v in points(k,p))
    A=[0]*(r*r);A[0]=1
    assert all(all(trank(add(lin(v,R,p),A,p,-s),r,p)!=2 for s in range(1,p)) for v in points(k,p))
    return R


if __name__=='__main__':
    for p in (2,3):
        R=companion3(p)
        for a in ((0,0),(1,0)):
            check_geometry(p,3,R,a)
        check_hist(p,3,R)
    for p,r,k in [(2,5,2),(3,5,2),(2,7,3),(3,7,3),(2,9,4),(5,5,2)]:
        R=sharp_overlap(r,k,p)
        print('sharp-overlap',p,r,k,'kernel verified',flush=True)
        if r==5 and p==2:check_geometry(p,r,R,(0,)*k)
    for p,r,k in [(2,4,2),(2,5,3),(2,6,4),(2,7,5),(3,4,2),(3,5,3),(5,4,2)]:
        R=wide_overlap(r,k,p)
        print('wide-overlap',p,r,k,'kernel and common clean point verified',flush=True)
        if (p,r)==(2,4):check_geometry(p,r,R,(0,)*k);check_hist(p,r,R)
    print('PASS',flush=True)
