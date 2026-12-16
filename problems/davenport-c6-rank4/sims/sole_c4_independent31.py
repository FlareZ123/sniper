#!/usr/bin/env python3
"""Independent exact F5 reconstruction of sole rank-four-C terminal candidate.
No imported case tables except the explicit initial candidate from the manuscript;
uses independent RREF, 256 literal binary masks and socle coefficient recurrence.
Requires Python 3 and numpy. Run: python sole_c4_independent31.py.
"""
from itertools import product, combinations
from collections import Counter, defaultdict
from functools import reduce
import numpy as np

WEIGHTS=(1,5,25,125)
def vec(n):return tuple(n//w%5 for w in WEIGHTS)
def enc(v):return sum(int(x%5)*w for x,w in zip(v,WEIGHTS))
def add(a,b):return enc((x+y for x,y in zip(vec(a),vec(b))))
def scale(a,s):return enc((s*x for x in vec(a)))

def gauss(rows,nvar):
    pivots={}
    for row in rows:
        row=list(row)
        for k,r in sorted(pivots.items()):
            c=row[k]
            if c:
                for j in range(k,nvar+1):row[j]=(row[j]-c*r[j])%5
        lead=next((k for k in range(nvar) if row[k]),None)
        if lead is None:
            if row[nvar]:return None
            continue
        fac=pow(row[lead],-1,5)
        row=[(x*fac)%5 for x in row]
        pivots[lead]=row
    free=[j for j in range(nvar) if j not in pivots]
    def sol(j=None):
        x=[0]*nvar
        if j is not None:x[j]=1
        for k,r in sorted(pivots.items(),reverse=True):
            x[k]=((0 if j is not None else r[nvar])-sum(r[h]*x[h] for h in range(k+1,nvar)))%5
        return x
    return sol(),[sol(j) for j in free]

CUB=[(i,j,k) for i in range(4) for j in range(i,4) for k in range(j,4)]
MON=[1 if a==c else 3 if a==b or b==c else 6 for a,b,c in CUB]
MASK=[m for m in range(1<<12) if not reduce(lambda a,j:a^(j+4) if (m>>j)&1 else a,range(12),0)]
assert len(MASK)==256
Y=[1,1,5,5,25,25,46,46,125,26,550,45]

def moment(y,full=False):
    vals=[vec(z) for z in y]
    rows=[]
    for mask in MASK:
        z=[sum((1-2*((mask>>i)&1))*vals[i][j]*3 for i in range(12))%5 for j in range(4)]
        row=[mult*z[i]*z[j]*z[k]%5 for mult,(i,j,k) in zip(MON,CUB)] + z
        rhs=1 if mask==0 else 4 if mask==4095 else 0
        rows.append(row+[rhs])
    result=gauss(rows,24)
    return result if full else result is not None

S=enc((-sum(vec(y)[j] for y in Y) for j in range(4)))
Q=moment(Y,full=True)
assert Q and len(Q[1])==1
const=[1,5,25,46,26,45]

def diagonal(y,sol):
    z=vec(y)
    cv=[mult*z[i]*z[j]*z[k]%5 for mult,(i,j,k) in zip(MON,CUB)]
    return sum(a*b for a,b in zip(cv,sol))%5

p0,free=Q
assert [[diagonal(y,p0)]+[diagonal(y,t) for t in free] for y in const] == [
    [0,0],[0,0],[1,0],[1,0],[4,0],[3,0]]
A=[z for z in range(625) if moment(Y[:8]+[z,Y[9],Y[10],Y[11]])]
B=[z for z in range(625) if moment(Y[:10]+[z,Y[11]])]
print("endpoint sizes",len(A),len(B),A,B,flush=True)
assert A==[26,125,142,146,366,461,556]
assert B==[45,149,373,472,550,567,571]

edges={(a,b) for a in A for b in B if moment(Y[:8]+[a,Y[9],b,Y[11]])}
print("compatible edges",len(edges),flush=True)
assert len(edges)==26
rect=[]
for m in range(1,1<<len(A)):
    U=tuple(a for i,a in enumerate(A) if m>>i&1)
    if 125 not in U:continue
    W=tuple(b for b in B if all((a,b) in edges for a in U))
    if 550 not in W:continue
    U2=tuple(a for a in A if all((a,b) in edges for b in W))
    if U==U2:rect.append((U,W))
print("maximal rectangles",len(rect),rect,flush=True)
assert len(rect)==4

# Independent exact affine-span test for the necessary all-position sum.
def span_basis(vectors):
    b={}
    for v in vectors:
        v=list(v)
        for i,r in sorted(b.items()):
            if v[i]:
                c=v[i]
                v=[(a-c*t)%5 for a,t in zip(v,r)]
        i=next((j for j in range(4) if v[j]),None)
        if i is not None:
            iv=pow(v[i],-1,5)
            b[i]=[(a*iv)%5 for a in v]
    return b
def in_span(b,v):
    v=list(v)
    for i,r in sorted(b.items()):
        if v[i]:
            c=v[i];v=[(a-c*t)%5 for a,t in zip(v,r)]
    return not any(v)

profiles=[];stats=[]
for ri,(U,W) in enumerate(rect):
    basis=span_basis([tuple((vec(z)[j]-vec(y)[j])%5 for j in range(4))
        for D,y in ((U,125),(W,550)) for z in D])
    maxU={2:3,3:5}.get(len(U),13)
    maxW={2:3,3:5}.get(len(W),13)
    tested=accepted=0
    for a,ap,b,bp,r,s in product(range(3),range(3),range(2),range(2),range(2),range(2)):
        for u in range(maxU+1):
            v=13-(a+ap+b+bp+r+s+u)
            if not (0<=v<=maxW):continue
            tested+=1
            n=(a,ap,b,bp,r,s,u,v)
            needed=[(vec(S)[j]-sum(2*n[t]*vec(const[t])[j] for t in range(6))
              -2*u*vec(125)[j]-2*v*vec(550)[j])%5 for j in range(4)]
            if in_span(basis,needed):
                accepted+=1;profiles.append((ri,n))
    stats.append((tested,accepted))
print("independent affine profile bounds",stats,len(profiles),flush=True)
assert stats==[(576,42),(296,18),(296,18),(576,36)]

def endpoints(D,m,orig):
    cap=4 if m>=4 else 2*m+1
    vectors=[vec(x) for x in D]
    j0=D.index(orig)
    out=[]
    def dfs(k,left,c,tot):
        if k==len(D):
            if left==0:out.append((tuple(c),enc(tot)))
            return
        lower=1 if k==j0 else 0
        for t in range(lower,min(cap,left)+1):
            dfs(k+1,left-t,c+[t],[(tot[j]+t*vectors[k][j])%5 for j in range(4)])
    dfs(0,2*m+1,[],[0]*4)
    return out

def pairs_from(D,c,orig):
    counts=list(c)
    counts[D.index(orig)]-=1
    assert min(counts)>=0
    nums=[]
    for x,k in zip(D,counts):nums.extend([x]*k)
    assert len(nums)%2==0
    return [add(nums[i],nums[i+1]) for i in range(0,len(nums),2)]

census=[[0,0] for _ in rect]; pairlists=set(); cache={}
for ri,n in profiles:
    U,W=rect[ri]
    def lookup(D,m,y):
        key=(D,m,y)
        if key not in cache:cache[key]=endpoints(D,m,y)
        return cache[key]
    left=lookup(U,n[6],125);right=lookup(W,n[7],550)
    census[ri][0]+=len(left)*len(right)
    index=defaultdict(list)
    for counts,summ in right:index[summ].append(counts)
    fixed=enc([sum((2*n[i]+(2 if i<4 else 1))*vec(const[i])[j]
        for i in range(6))%5 for j in range(4)])
    for c0,sum0 in left:
        target=enc((-vec(fixed)[j]-vec(sum0)[j] for j in range(4)))
        for c1 in index.get(target,()):
            census[ri][1]+=1
            pairvec=[scale(const[i],2) for i in range(6) for _ in range(n[i])]
            pairvec+=pairs_from(U,c0,125)
            pairvec+=pairs_from(W,c1,550)
            assert len(pairvec)==13
            assert enc([sum(vec(x)[j] for x in pairvec)%5 for j in range(4)])==S
            pairlists.add(tuple(sorted(pairvec)))
print("independent physical endpoint census",census,
      "unique pair products",len(pairlists),flush=True)
assert census==[[1005966,40595],[1599,80],[1599,62],[722421,28632]]
assert len(pairlists)==9162

# Symmetric T coordinates, so the Q cubic monomial coefficient is MON*T.
# The socle coefficient of 13 pair forms at (4,4,4,4)-beta is
# beta! times the corresponding Q monomial coefficient.
p0,basis=Q
fixedtargets=[]
for idx,(i,j,k) in enumerate(CUB):
    if not any(w[idx] for w in basis):
        beta=[(i,j,k).count(t) for t in range(4)]
        fact=1
        for v in beta:
            for z in range(2,v+1):fact*=z
        target=tuple(4-b for b in beta)
        fixedtargets.append((target,int((fact*MON[idx]*p0[idx])%5)))
assert len(fixedtargets)==19

firstwrong=Counter(); zero=0; mismatch_masks=[]
for items in sorted(pairlists):
    f=np.zeros((5,5,5,5),dtype=np.int16);f[0,0,0,0]=1
    for a in items:
        v=vec(a)
        g=np.zeros_like(f)
        for i,c in enumerate(v):
            if c==0:continue
            dst=[slice(None)]*4;src=[slice(None)]*4
            dst[i]=slice(1,None);src[i]=slice(None,-1)
            g[tuple(dst)]+=c*f[tuple(src)]
        f=g%5
    if np.count_nonzero(f)==0:zero+=1
    bad=next(((exp,target,int(f[exp])) for exp,target in fixedtargets
        if int(f[exp])!=target),None)
    mask=sum(1<<j for j,(exp,target) in enumerate(fixedtargets)
        if int(f[exp])!=target)
    mismatch_masks.append(mask)
    if bad is None:
        print("UNEXPECTED POSSIBLE TERMINAL",items,flush=True)
        raise SystemExit(2)
    firstwrong[bad[0]]+=1
print("independent exact top contradictions",len(pairlists),"zero products",
      zero,"survivors",0,"first failure histogram",dict(firstwrong),flush=True)
chosen=None
for k in range(1,7):
    for sub in combinations(range(len(fixedtargets)),k):
        mask=sum(1<<j for j in sub)
        if all(m&mask for m in mismatch_masks):
            chosen=sub;break
    if chosen is not None:break
print("smallest separating subset",len(chosen) if chosen else None,
      [(i,fixedtargets[i]) for i in chosen] if chosen else None,flush=True)
assert chosen==(0,1,2,4,5), "verified optimal five-target certificate"
