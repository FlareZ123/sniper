"""Exact tetrahedron realization and obstruction for the three eight-facet pairs.
Run in the same directory as convex_hodge125.py (independent spectral code).
All coordinate and polytope intersection tests use rational arithmetic.
"""
from collections import Counter, defaultdict, deque
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from convex_hodge125 import spectra, canon, shell

STRINGS=[('0167 1467 2345 2347 2367 3457 3567 4567','0167 1267 2357 2457 2467 3456 3567 4567'),('0157 1357 2467 2468 3568 3578 4678 5678','0147 1467 2358 2378 3578 4568 4678 5678'),('0239 1469 1489 2379 3579 4689 5789 6789','0169 1369 2459 2489 3679 4589 5789 6789')]
PAIRS=[tuple(tuple(tuple(map(int,t)) for t in s.split()) for s in pair) for pair in STRINGS]
SHELL=[((0,1,7,5,2,3,6,4),(0,1,4,3,2,7,6,5)),((0,1,5,4,7,6,2,3),(0,1,6,5,7,4,2,3)),((0,3,4,6,7,5,1,2),(0,1,4,7,6,5,2,3))]
PERMS=[(p,(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))) for p in permutations(range(4))]

def boundary(F):
    return [t for t,k in Counter(t for w in F for t in combinations(w,3)).items() if k==1]

def signs(F):
    I=defaultdict(list)
    for i,t in enumerate(F):
        for k in range(4):I[t[:k]+t[k+1:]].append((i,(-1)**k))
    s={0:1};q=deque([0])
    while q:
        i=q.popleft()
        for k in range(4):
            t=F[i];e=t[:k]+t[k+1:]
            if len(I[e])!=2:continue
            j,v=next((j,v) for j,v in I[e] if j!=i);x=-s[i]*(-1)**k*v
            if j in s:assert s[j]==x
            else:s[j]=x;q.append(j)
    return [s[i] for i in range(len(F))]

def supports(F):
    n=max(max(t) for t in F)+1; B=boundary(F)
    assert {v for t in B for v in t}==set(range(n))
    domain=[m for m in range(1,15) if 2<=m.bit_count()<=3]
    for co in combinations(range(n),4):
        rest=sorted(set(range(n))-set(co)); S=[0]*n
        for i,v in enumerate(co): S[v]=1<<i
        # All permutations of corner names are absorbed by coordinate relabeling.
        for row in product(domain,repeat=len(rest)):
            for i,v in enumerate(rest):S[v]=row[i]
            if not all((S[a]|S[b]|S[c]).bit_count()==3 for a,b,c in B):continue
            if not all(S[a]|S[b]|S[c]|S[d]==15 for a,b,c,d in F):continue
            yield tuple(S)

def obstruction(F,expected):
    assert list(supports(F))==[expected]
    witness={}
    for i,(t,s) in enumerate(zip(F,signs(F))):
        ts=[s*q for p,q in PERMS if all(expected[v]>>k&1 for v,k in zip(t,p))]
        if ts and len(set(ts))==1:witness.setdefault(ts[0],t)
    assert set(witness)=={-1,1}
    print('impossible:',expected,'oppositely signed oriented determinants',witness,flush=True)

def inverse(M):
    a=[[Q(x) for x in r]+[Q(i==j) for j in range(4)] for i,r in enumerate(M)]
    for j in range(4):
        p=next((i for i in range(j,4) if a[i][j]),None)
        if p is None:return None
        a[j],a[p]=a[p],a[j];q=a[j][j];a[j]=[x/q for x in a[j]]
        for i in range(4):
            if i==j:continue
            q=a[i][j];a[i]=[x-q*y for x,y in zip(a[i],a[j])]
    return [r[4:] for r in a]

def det(M):
    return sum(s*M[0][p[0]]*M[1][p[1]]*M[2][p[2]]*M[3][p[3]] for p,s in PERMS)

def dot(x,y):return sum(a*b for a,b in zip(x,y))

def certify(F,X):
    X=[tuple(Q(v,sum(r)) for v in r) for r in X]
    assert len(set(X))==len(X) and all(min(r)>=0 for r in X)
    assert set(tuple(Q(i==j) for j in range(4)) for i in range(4))<=set(X)
    assert {v for t in F for v in t}==set(range(len(X)))
    D=[det([X[i] for i in t]) for t in F]
    assert all(D) and sum(map(abs,D))==1
    assert len({d*s>0 for d,s in zip(D,signs(F))})==1
    N=[list(zip(*inverse([X[i] for i in t]))) for t in F]
    feasible=0
    for a,b in combinations(range(len(F)),2):
        # A point x belongs to both tets iff sum(x)=1 and all eight local
        # barycentric coordinates (dot products with rows of C) are nonnegative.
        C=N[a]+N[b]; common=set(F[a])&set(F[b]);vertices=set()
        for inds in combinations(range(8),3):
            P=inverse([(1,1,1,1),*(C[i] for i in inds)])
            if P is None:continue
            x=tuple(r[0] for r in P)
            if min(dot(c,x) for c in C)>=0:vertices.add(x)
        # Every extreme point of this bounded polytope has three independent
        # active inequalities relative to sum(x)=1, even in lower dimension.
        # Its vertex set must be exactly the common simplicial face.
        assert vertices=={X[i] for i in common},(F[a],F[b],vertices,common)
        feasible+=len(vertices)
    print('realized:',len(X),'vertices; volume ratios',','.join(str(d) for d in D),'; common-face extreme points',feasible,flush=True)

def plane_coords(P):
    return [(36-x-y,x,y,0) for x,y in P]+[(0,0,0,1)]

COORDS=[[(1,0,0,0),(2,0,2,0),(0,1,0,0),(0,0,1,0),(1,2,1,0),(1,0,0,2),(0,0,0,1),(2,2,0,0),(0,1,2,0)],[(1,0,0,0),(2,0,0,1),(0,1,0,0),(1,2,0,1),(0,0,1,0),(0,0,0,1),(2,0,0,2),(2,2,0,0),(0,2,2,0)],plane_coords([(0,0),(0,36),(36,0),(0,9),(4,29),(0,18),(12,24),(24,12),(0,27)]),plane_coords([(0,0),(36,0),(0,36),(27,9),(3,29),(9,27),(0,12),(18,18),(0,24)])]

def main():
    for pair,orders in zip(PAIRS,SHELL):
        for f,order in zip(pair,orders):shell(f,order)
        assert spectra(pair[0])==spectra(pair[1])
        n=max(max(t) for t in pair[0])+1
        assert canon(pair[0],n)!=canon(pair[1],n)
        print('degreewise spectra and nonisomorphism verified:',n,'vertices',flush=True)
    obstruction(PAIRS[0][0],(1,5,2,14,5,4,8,3))
    obstruction(PAIRS[0][1],(1,3,2,4,8,14,9,5))
    for F,X in zip(PAIRS[1]+PAIRS[2],COORDS):certify(F,X)
    print('PASS: precisely pairs II and III realized in a tetrahedron',flush=True)

if __name__=='__main__':main()
