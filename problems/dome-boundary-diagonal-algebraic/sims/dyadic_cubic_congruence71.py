#!/usr/bin/env python3
"""Exact mod-4 base for dyadic direction-label descent, K/Q2 unramified cubic.
Ring R=Z/4[X]/(X^3+X+1), coefficient encoding base 4.
All vector spaces in elimination are over F2, represented by Python integers.
No external dependencies. Python 3.10+.
"""
N, q = 64, 8
V = [tuple((i >> (2*j)) & 3 for j in range(3)) for i in range(N)]

def encode(x):
    return sum((a & 3) << (2*j) for j,a in enumerate(x))

def mul(u,v):
    w = [0]*5
    for i,a in enumerate(u):
        for j,b in enumerate(v): w[i+j] += a*b
    for j in (4,3):
        w[j-3] -= w[j]
        w[j-2] -= w[j]
    return encode(w[:3])

A = [[encode([a+b for a,b in zip(u,v)]) for v in V] for u in V]
M = [[mul(u,v) for v in V] for u in V]
neg = [encode([-a for a in v]) for v in V]
res = [sum((a & 1) << j for j,a in enumerate(v)) for v in V]
units = [i for i in range(N) if res[i]]
inv = {i:M[i].index(1) for i in units}
assert all(sum(x==1 for x in M[i])==1 for i in units)
assert all(1 not in M[i] for i in range(N) if not res[i])

def canon(a,b,c):
    return min((a,b,c),(neg[a],neg[b],neg[c]))

D=set()
for a in range(N):
    for b in units:
        c=M[neg[A[1][M[a][a]]]][inv[b]]
        D.add(canon(a,b,c))
    for c in units:
        b=M[neg[A[1][M[a][a]]]][inv[c]]
        D.add(canon(a,b,c))
D=sorted(D); ix={x:i for i,x in enumerate(D)}
assert len(D)==2016
assert all(A[M[a][a]][M[b][c]]==neg[1] and (res[b] or res[c]) for a,b,c in D)

def span(B):
    R={}
    for r in B:
        while r:
            t=r.bit_length()-1
            if t in R:r^=R[t]
            else:R[t]=r;break
    return R

def reduce(v,R):
    for t in sorted(R,reverse=True):
        if v>>t&1:v^=R[t]
    return v

def kernel(B, R):
    """Independent coefficient basis whose image under columns B is in span R."""
    piv={};ans=[]
    for i,b in enumerate(B):
        r=reduce(b,R);u=1<<i
        while r:
            t=r.bit_length()-1
            if t in piv:rr,uu=piv[t];r^=rr;u^=uu
            else:piv[t]=(r,u);break
        if not r:ans.append(u)
    return ans

def lincomb(B,u):
    r=0
    while u:
        bit=u&-u;r^=B[bit.bit_length()-1];u^=bit
    return r

def compress(v,indices):
    return sum(((v>>i)&1)<<j for j,i in enumerate(indices))

# Complete relation census. A+B=C after choosing tr AB=+1.
rows=[]; par=list(range(len(D)))
def find(i):
    while par[i]!=i:
        par[i]=par[par[i]];i=par[i]
    return i
for i,(a,b,c) in enumerate(D):
    aa=M[2][a]
    for j in range(i+1,len(D)):
        d,e,h=D[j]
        tr=A[A[M[aa][d]][M[b][h]]][M[c][e]]
        if tr not in (1,neg[1]):continue
        if tr==neg[1]:d,e,h=neg[d],neg[e],neg[h]
        k=ix[canon(A[a][d],A[b][e],A[c][h])]
        assert k not in (i,j)
        if k<=j:continue
        rows.append((1<<i)^(1<<j)^(1<<k))
        par[find(j)]=find(i);par[find(k)]=find(i)
assert len(rows)==21504
assert len(set(find(i) for i in range(len(D))))==1
piv=span(rows)
assert len(piv)==1991
basis=[]
for i in range(len(D)):
    if i in piv:continue
    v=1<<i
    for k in sorted(piv):
        if (v&piv[k]).bit_count()%2:v^=1<<k
    basis.append(v)
assert len(basis)==25 and len(span(basis))==25
assert all((v&r).bit_count()%2==0 for r in rows for v in basis)

# Other endpoint: basis (2e2,e1).
# a=1+2d, c/2=-(1+2d+2d^2)/b mod4.
edge=[i for i,(a,b,c) in enumerate(D) if res[a]==1 and res[b] and not res[c]]
edgeT=[]
for i in edge:
    a,b,c=D[i]
    d=encode([(u-(1 if j==0 else 0))//2 for j,u in enumerate(V[a])])
    c2=M[neg[A[1][A[M[2][d]][M[2][M[d][d]]]]]][inv[b]]
    edgeT.append(ix[canon(neg[a],c2,M[2][b])])
assert len(edge)==224 and set(edgeT)==set(edge)
assert all(edgeT[edge.index(j)]==i for i,j in zip(edge,edgeT))

# Transport distinguished edge to each line by conjugation by
# g=[[r,1],[1,0]], including identity for e1.
lines=[edge]
for r in range(N):
    if any(u>=2 for u in V[r]):continue
    line=[]
    for i in edge:
        a,b,c=D[i];ra=M[r][a];rb=M[r][b]
        aa=A[rb][neg[a]];bb=A[A[c][M[2][ra]]][neg[M[r][rb]]]
        line.append(ix[canon(aa,bb,b)])
    lines.append(line)
assert len(lines)==9 and all(len(set(l))==224 for l in lines)
assert len(set(i for l in lines for i in l))==len(D)

# Necessary conditions hold at every vertex in every integral basis.
B=basis; out=[]
for _ in range(2):
    R=span([compress(v,edgeT) for v in B]);out.append((len(B),len(R)))
    C=B
    for line in lines:
        C=[lincomb(C,u) for u in kernel([compress(v,line) for v in C],R)]
    assert len(span(C))==len(C)
    assert all(reduce(compress(v,l),R)==0 for v in C for l in lines)
    B=C
assert out==[(25,16),(9,4)] and len(B)==0
print('PASS: 2016 directions, 21504 relations, connected; kernel 25;')
print('      edge restrictions 16,4; global descent 25 -> 9 -> 0.')
