#!/usr/bin/env python3
"""Exact finite and rational certificates for the last D=23 two-class profile.

No isomorphism library, floating-point optimization, or heuristic screening.
The graph-to-scalar and p-adic reductions are in the accompanying proof.
"""
from fractions import Fraction as Q
from itertools import product, combinations
from functools import lru_cache
from collections import Counter
from cone_deficiency21_check117 import scalars, pole
from cone_defect_certificate8 import quotient

def regular_graphs(n,d):
    # Fixed processed labels; permute only unprocessed vertices with the
    # same neighbors among processed labels. Keep one choice of each count.
    A=[0]*n
    def go(i):
        if i==n:
            yield tuple(A);return
        need=d-A[i].bit_count()
        groups={}
        for j in range(i+1,n):
            if A[j].bit_count()<d:groups.setdefault(A[j],[]).append(j)
        cells=list(groups.values())
        if need<0 or need>sum(map(len,cells)):return
        for counts in product(*(range(min(len(c),need)+1)for c in cells)):
            if sum(counts)!=need:continue
            js=[j for c,k in zip(cells,counts)for j in c[:k]]
            for j in js:A[i]|=1<<j;A[j]|=1<<i
            rem=sorted((d-A[j].bit_count()for j in range(i+1,n)),reverse=True)
            if all(sum(rem[:k])<=k*(k-1)+sum(min(k,r)for r in rem[k:])for k in range(1,len(rem)+1)):
                yield from go(i+1)
            for j in js:A[i]^=1<<j;A[j]^=1<<i
    yield from go(0)

def rank(M,p,n):
    piv={}
    for row in M:
        a=[x%p for x in row]
        for j in range(n):
            if not a[j]:continue
            if j in piv:
                z=a[j];b=piv[j];a[j:]=[(x-z*y)%p for x,y in zip(a[j:],b[j:])]
            else:
                z=pow(a[j],-1,p);a[j:]=[x*z%p for x in a[j:]];piv[j]=a;break
        if len(piv)==n:return n
    return len(piv)

def complement(A):
    return tuple(((1<<len(A))-1)^(1<<i)^a for i,a in enumerate(A))

def col_possible(A,p,gamma):
    F=complement(A);n=len(A)
    for j in range(n):
        T=[i for i in range(n)if F[j]>>i&1]
        M=[[(A[i]>>k&1)-gamma*(i==k)for k in T]for i in range(n)]+[[1]*len(T)]
        if rank(M,p,len(T))<len(T):return True
    return False

def sym_system(A,gamma):
    n=len(A);F=complement(A);es=[(i,j)for i,j in combinations(range(n),2)if F[i]>>j&1]
    M=[]
    for i,j in product(range(n),repeat=2):
        M.append([((A[i]>>a&1)-gamma*(i==a))*(j==b)+((A[i]>>b&1)-gamma*(i==b))*(j==a)for a,b in es])
    for i in range(n):M.append([int(i in e)for e in es])
    return M,len(es)

def sym_possible(A,p,gamma):
    M,n=sym_system(A,gamma)
    return rank(M,p,n)<n

def low_census():
    cnt=[0,0,0];types=Counter();rep=(14,49,73,133,290,530,1156,1096,2576,2336,2240,1792)
    for A in regular_graphs(12,3):
        cnt[0]+=1
        if not col_possible(A,17,-2):continue
        cnt[1]+=1
        if not sym_possible(A,17,-2):continue
        cnt[2]+=1
        T=[t for t in combinations(range(12),3)if all(A[i]>>j&1 for i,j in combinations(t,2))]
        assert len(T)==4 and len(set(sum((list(t)for t in T),[])))==12
        sig=tuple(sorted(sum(A[i]>>j&1 for i in a for j in b)for a,b in combinations(T,2)))
        assert sig in ((0,0,1,1,2,2),(0,0,0,0,3,3))
        types[sig]+=1
    assert cnt==[3057,208,10] and types=={(0,0,1,1,2,2):6,(0,0,0,0,3,3):4}
    x=[0]*12;y=[0]*12
    for i,a in zip((2,3,6,7),(1,-1,-1,1)):x[i]=a
    for i,a in zip((4,5,8,9),(1,-1,-1,1)):y[i]=a
    for z in (x,y):
        assert sum(z)==0 and all(sum((rep[i]>>j&1)*z[j]for j in range(12))+2*z[i]==0 for i in range(12))
    assert all(x[i]*y[j]+y[i]*x[j]==0 for i,j in product(range(12),repeat=2)if i==j or rep[i]>>j&1)
    M,n=sym_system(rep,-2)
    assert rank(M,17,n)==n-1
    print('cubic representatives / columns / symmetric residues',cnt,'triangle contractions',dict(types),flush=True)

# For two active groups of size 9 and two inactive vertices, each induced
# 9-vertex missing graph is a union of isolated vertices, paths and cycles.
# Color endpoints by their single inactive neighbor; color degree 2 by both.
def types(n):
    return [(1,0,0,0)]+[(s,1,a,b)for s in range(2,n+1)for a in (1,2)for b in range(a,3)]+[(s,2,3,3)for s in range(3,n+1)]
def build(seq):
    n=sum(t[0]for t in seq);A=[0]*n;Z=[0,0];i=0
    for s,kind,a,b in seq:
        if kind:
            for j in range(i,i+s-1):A[j]|=1<<(j+1);A[j+1]|=1<<j
            if kind==2:A[i]|=1<<(i+s-1);A[i+s-1]|=1<<i
            cs=[a]+[3]*(s-2)+[b]
            for j,c in enumerate(cs,i):
                for z in range(2):
                    if c>>z&1:Z[z]|=1<<j
        i+=s
    return tuple(A),tuple(Z)
def groups(n):
    T=types(n);seq=[];out={}
    def go(k,left):
        if left==0:
            A,Z=build(seq);out.setdefault(tuple(z.bit_count()for z in Z),[]).append((tuple(seq),A,Z));return
        for l in range(k,len(T)):
            if T[l][0]>left:continue
            seq.append(T[l]);go(l,left-T[l][0]);seq.pop()
    go(0,n);return out
def assemble(A,B,e):
    _,G,Z=A;_,H,W=B;n=len(G);m=len(H);N=n+m+2
    out=list(complement(G))+[a<<n for a in complement(H)]+[0,0]
    for k in range(2):
        for i in range(n):
            if Z[k]>>i&1:out[i]|=1<<(n+m+k);out[n+m+k]|=1<<i
        for i in range(m):
            if W[k]>>i&1:out[n+i]|=1<<(n+m+k);out[n+m+k]|=1<<(n+i)
    if e:out[-2]|=1<<(N-1);out[-1]|=1<<(N-2)
    assert all(a.bit_count()==8 for a in out)
    return tuple(out)
def high_census():
    G=groups(9);assert sum(map(len,G.values()))==417
    cnt=[0,0,0,0]
    for e in (0,1):
        for k,As in G.items():
            l=tuple(8-e-i for i in k)
            if l not in G or k>l:continue
            for a in As:
                for b in G[l]:
                    if k==l and a[0]>b[0]:continue
                    H=assemble(a,b,e);cnt[0]+=1
                    N=len(H);M=[[(H[i]>>j&1)-3*(i==j)for j in range(N)]for i in range(N)]+[[1]*N]
                    if rank(M,13,N)==N:continue
                    cnt[1]+=1
                    if not col_possible(H,13,3):continue
                    cnt[2]+=1
                    if sym_possible(H,13,3):cnt[3]+=1
    assert cnt==[1570,138,10,0]
    print('9+9+2 high graphs / eigen / columns / symmetric',cnt,flush=True)

def parts(n,m=2):
    if n==0:yield ();return
    for k in range(m,n+1):
        for p in parts(n-k,k):yield (k,)+p
def bipartite_census():
    cnt=0
    for ps in parts(10):
        H=[((1<<10)-1)<<10]*10+[(1<<10)-1]*10;i=0
        for n in ps:
            for j in range(n):
                a=i+j
                for b in (10+i+j,10+i+(j+1)%n):H[a]^=1<<b;H[b]^=1<<a
            i+=n
        assert all(x.bit_count()==8 for x in H);cnt+=1
        assert not col_possible(H,13,3)
    assert cnt==12
    print('bipartite 8-regular high graphs',cnt,'all excluded',flush=True)

# Exact Gram trace bound for the full-support factor when some triples
# also select one/two inactive vertices from the other prism.
xs=[(1,0,-1,-1,0,1),(0,1,-1,0,-1,1),(1,-1,0,-1,1,0)]
def row(f):return tuple(sum(x[i]for i in f)for x in xs)
G3={tuple(a*a for a in row(f))for f in combinations(range(6),3)}-{(0,0,0)}
@lru_cache(None)
def pure_gram(n):
    if n==0:return {(0,0,0)}
    return {tuple(a+b for a,b in zip(g,h))for g in pure_gram(n-1)for h in G3}
@lru_cache(None)
def mixed_gram(k,a,b):
    rows={row(f)for f in combinations(range(6),3-k)}
    return {tuple(x*x for x in r)for r in rows if ((r[0]+b*r[1])%17!=0)==a}
@lru_cache(None)
def trace_max(ks,act,aa):
    best=-1
    for b in range(1,16):
        mixed=[mixed_gram(k,a,b)for k,a in zip(ks,aa)]
        for g in pure_gram(act):
            for ms in product(*mixed):
                A,B,C=(g[i]+sum(h[i]for h in ms)for i in range(3))
                if (A|B|C)&1:continue
                D=(A+B-C)//2+2
                if (A+4+D*b)%17 or (D+(B+4)*b)%17:continue
                best=max(best,A+B+C)
    return best

def energy_checks():
    s=32;S=(8,11);N=(12,20);P=[(3,5),(3,8)]
    t,K,eta,q,a,g,d,D,U,C=scalars(s,S,N,P)
    B=[g[i]+sum(P[i][r]*C[i][r]for r in range(2))for i in range(2)]
    assert pole(s,S,K,N,P,0,17,1)==8 and pole(s,S,K,N,P,1,13,9)==11
    def mod(x,p):
        assert x.denominator%p
        return x.numerator*pow(x.denominator,-1,p)%p
    assert mod((B[0]+2*C[0][0])/17,17)==16 and mod(C[0][1]**2/(17*B[1]),17)==1
    assert mod(U[0][1],17) and mod(U[1][1],17)
    assert (1-g[1]/B[1])*max(U[1])<U[1][1]
    R=quotient(s,S,K,N,P);Qll=R[0][0]+D[0]+3*U[0][0]
    la=B[0]-3*C[0][0];mu=B[0]+2*C[0][0]
    delta=D[1]-U[1][1];zsum=11*U[1][1]-R[1][1]
    def margin(norm,energy,trace):
        upper=(24/mu+C[0][1]**2/mu**2*(delta+zsum)*trace-24*D[0]+48*U[0][0])/24
        lower=(12/la+C[0][1]**2/la**2*norm**2/((g[1]+3*C[0][1])*norm+C[1][1]*energy)+12*Qll-24*(D[0]+3*U[0][0]))/48
        return lower-upper
    # Trace inequality: <=3 times number of selected vertices, equality
    # only at zero selections or two distinct opposite-sign labels.
    for k in range(4):
        for f in combinations(range(6),k):
            tr=sum(x*x for x in row(f))
            assert tr<=3*k
            if tr==3*k:assert k in (0,2)
            if k==3:assert tr<=8
    # full/full and mixed support with all high rows assigned pure triples.
    m1=min(margin(180,36*min(80,8*(20-m)),8*m)for m in range(21))
    m2=min(margin(180,36*min(80,8*(11-m)),8*m+68)for m in range(11))
    assert m1==Q(6147141339004243473709,18172388642839853915459520)>0
    assert m2==Q(34627192233907554811,65134009472544279266880)>0
    # Mixed 11+9: three unfilled positions in the full-support part,
    # grouped as 1+1+1 or 1+2. No floating-point LP is used.
    gaps=[];skipped=0
    for ks in ((1,1,1),(1,2)):
        n0=11-len(ks)
        for act in range(n0+1):
            for aa in product((0,1),repeat=len(ks)):
                tr=trace_max(ks,act,aa)
                if tr<0:skipped+=1;continue
                trace=tr+60+2*ks.count(1)
                cap=8*(n0-act)-sum(aa)*max(0,8-(len(ks)-1)-act)
                if cap<0:continue
                rem=72;energy=0
                for w,c in [(36,cap)]+[((6-2*k)**2,8*(1-a))for k,a in zip(ks,aa)]:
                    e=min(rem,c);energy+=w*e;rem-=e
                va=[3]*n0+[3-2*k for k in ks]
                energy+=sum((a-b)**2 for i,a in enumerate(va)for b in va[i+1:])
                gaps.append(margin(144+4*sum(k*k for k in ks),energy,trace))
    assert skipped==47 and len(gaps)==65
    assert min(gaps)==Q(43674269070597780199033,291871759717693674458562240)>0
    print('all prism energy margins',m1,m2,min(gaps),'gram-infeasible',skipped,flush=True)

def check():
    low_census();high_census();bipartite_census();energy_checks()
if __name__=='__main__':check()
