"""Exact deterministic counterexample to MO 513835; no third-party packages."""
from collections import Counter
from itertools import product, combinations

q=5
A=list(product(range(q),repeat=4))
def norm(v):
    p=next(x for x in v if x)
    return tuple(x*pow(p,-1,q)%q for x in v)
P=sorted({norm(v) for v in A if any(v)})
P2=sorted({norm(v) for v in product(range(q),repeat=2) if any(v)})
D=[(*x,*(t*a%q for a in x)) for t in range(q) for x in P2]+[(0,0,*x) for x in P2]
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))%q
assert len(P)==156 and len(D)==36 and len(set(D))==36
slots={}
def augment(i,seen):
    for j,l in enumerate(D):
        if dot(P[i],l): continue
        for k in range(q):
            s=q*j+k
            if s in seen: continue
            seen.add(s)
            if s not in slots or augment(slots[s],seen):
                slots[s]=i
                return True
    return False
for i in range(len(P)):
    assert augment(i,set())
f={P[i]:s//q for s,i in slots.items()}
assert len(f)==len(P)
assert all(dot(v,D[j])==0 for v,j in f.items())
counts=Counter(f.values())
assert max(counts.values())<=q
weights=[(q-1)*counts[j] for j in range(len(D))]
maxweight=max(sum(w for l,w in zip(D,weights) if dot(v,l)==0) for v in P)
assert maxweight==208
m=len(A)
B=q*len(D)+1
n=m+B
star=m
def label(j,t):
    return m+1+q*j+t
def mul(i,j):
    if i>=m and j>=m: return star
    if i>=m: return i
    if j>=m: return j
    if i==j: return star
    a,b=A[i],A[j]
    h=norm(tuple((x-y)%q for x,y in zip(a,b)))
    k=f[h]
    return label(k,dot(D[k],a))
T=[list(mul(i,j) for j in range(n)) for i in range(n)]
assert n==806
assert all(m<=z<n for row in T for z in row)
assert all(T[i][j]==T[j][i] for i in range(n) for j in range(n))
assert all(T[i][j]==star for i in range(m,n) for j in range(m,n))
hist=[]
for row in T:
    c=Counter(row)
    hist.append(tuple(c[z] for z in range(m,n)))
# Direct all-pairs row overlap, independent of the derived geometric bound.
rmax=-1
witness=None
for i,j in combinations(range(n),2):
    r=sum(min(x,y) for x,y in zip(hist[i],hist[j]))-1
    if r>rmax:
        rmax,witness=r,(i,j)
assert rmax==389 and rmax<(n-1)//2
print(f"PASS n={n}, pairs={n*(n-1)//2}, max_r={rmax}, witness={witness}, threshold={(n-1)//2}, max_weight={maxweight}")
