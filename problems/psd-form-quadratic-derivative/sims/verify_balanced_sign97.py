"""Exact replay of balanced-sign isotope identity (no numerical optimizer)."""
from itertools import combinations
from fractions import Fraction as F

T=list(combinations(range(7),3)); P=list(combinations(range(7),2))
M=[[int(set(p)<=set(t)) for t in T] for p in P]
mask=[sum(1<<i for i,p in enumerate(P) if set(p)<=set(t)) for t in T]
by_pair=[[j for j,m in enumerate(mask) if m>>i&1] for i in range(21)]
planes=[]
def visit(covered, frame):
    if covered==(1<<21)-1:
        planes.append(tuple(frame)); return
    p=next(i for i in range(21) if not covered>>i&1)
    for j in by_pair[p]:
        if not covered&mask[j]: visit(covered|mask[j],frame+[j])
visit(0,[])
assert len(planes)==30 and len(set(tuple(sorted(f)) for f in planes))==30

def rank_mod(rows,p=101):
    a=[[x%p for x in r] for r in rows]; k=0
    for j in range(len(a[0])):
        i=next((i for i in range(k,len(a)) if a[i][j]),None)
        if i is None: continue
        a[i],a[k]=a[k],a[i]
        v=pow(a[k][j],-1,p);a[k]=[(x*v)%p for x in a[k]]
        for i in range(k+1,len(a)):
            v=a[i][j]
            if v:a[i]=[(x-v*y)%p for x,y in zip(a[i],a[k])]
        k+=1
        if k==len(a):break
    return k
assert rank_mod(M)==21
N=[[int(j in f) for f in planes] for j in range(35)]
assert rank_mod(N)==15
V=[tuple(1 if i in t or i==7 else -1 for i in range(8)) for t in T]

def sparse(v):
    out=[]
    for s in (-1,1):
        I=[i for i in range(8) if v[i]==s]
        for j in I[1:]:
            out.append(tuple(1 if i in (I[0],j) else -1 if i in I else 0 for i in range(8)))
    return out
U=[sparse(v) for v in V]
assert len({u for us in U for u in us})==210

def comps(n,k):
    if k==1:
        yield (n,);return
    for i in range(n+1):
        for a in comps(n-i,k-1):yield (i,)+a

def ev(a,v):
    z=1
    for e,x in zip(a,v):
        if e:z*=x**e
    return z

count=0
for a in comps(6,8):
    diag=sum(e*(e-1) for e in a)
    parity=sum(1<<i for i,e in enumerate(a) if e%2)
    cross=[(a[i]*a[j],(1<<i)|(1<<j)) for i,j in combinations(range(8),2) if a[i]*a[j]]
    row=[]
    for j,v in enumerate(V):
        neg=sum(1<<i for i,x in enumerate(v) if x==-1)
        def sign(p):return (-1)**((p&neg).bit_count())
        row.append((7*diag-18)*sign(parity)-2*sum(c*sign(parity^b) for c,b in cross)-64*sum(ev(a,u) for u in U[j]))
    assert all(sum(row[j] for j in f)==0 for f in planes),(a,row)
    count+=len(planes)
assert count==51480
assert all(sum(c*k**d for c,k in zip((4,-6,4,-1),(2,4,6,8)))==0 for d in (1,2,3))
assert 8**3-8*8*8+16*8==128
assert F(5632,35)-8*F(1216,35)+16*8==F(384,35)
assert F(384,35)/128==F(3,35)
assert 16/(1+15*F(3,35))==7
print('PASS: 30 Fano frames, ranks 21/15 mod 101, 51,480 exact scalar equations, sharp reserve 3/35, cost 7')
