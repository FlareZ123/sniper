"""Integer certificate for uniform odd-characteristic quartic arrangement lemmas.
No external libraries. Every minor evaluated below is an integral polynomial
in the 40 row entries. A nonzero power-of-two gcd proves that at least one
such polynomial is nonzero modulo every odd prime. No genericity claim rests
on the randomness of the fixed test matrices.
"""
from itertools import combinations, permutations
from math import gcd
from random import Random

def det(a):
    a = [list(r) for r in a]; n = len(a); d = 1; sign = 1
    for k in range(n-1):
        if a[k][k] == 0:
            j = next((j for j in range(k+1,n) if a[j][k]), None)
            if j is None: return 0
            a[k], a[j] = a[j], a[k]; sign = -sign
        p = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = a[i][j]*p-a[i][k]*a[k][j]
                assert x % d == 0
                a[i][j] = x//d
        for i in range(k+1,n): a[i][k] = 0
        d = p
    return sign*a[-1][-1]

def base(M,s):
    R = [M[2*i+((s>>i)&1)] for i in range(4)]
    return [(-1)**j*det([[r[k] for k in range(5) if k!=j] for r in R]) for j in range(5)]

def good(n): return n > 0 and n & (n-1) == 0

def dot(x,y): return sum(a*b for a,b in zip(x,y))

def balanced(s): return all(sum((x>>i)&1 for x in s)==len(s)//2 for i in range(4))

sets = [s for k in (4,6,8) for s in combinations(range(16),k) if balanced(s)]
assert [sum(len(s)==k for s in sets) for k in (4,6,8)] == [52,152,222]
maps = [[sum(((s>>p[i])&1)<<i for i in range(4))^f for s in range(16)]
        for p in permutations(range(4)) for f in range(16)]
S = {s for s in sets if len(s)==8}; reps=[]
while S:
    a=min(S); orbit={tuple(sorted(m[s] for s in a)) for m in maps}
    reps.append((a,len(orbit))); S-=orbit
assert [n for _,n in reps]==[12,32,24,96,48,8,2]
faces=[{x for x in range(16) if x&a==b} for a in range(16) if a.bit_count()==2
       for b in range(16) if b&a==b]
nonface=[s for s,_ in reps if not any(f<=set(s) for f in faces)]
assert len(nonface)==6

def gale(P,s):
    A=[P[j] for j in s[:5]];D=det(A)
    if not D: return None
    B=[[0]*3 for _ in range(8)]
    for k,j in enumerate(s[5:]):
        for i in range(5):
            X=A.copy();X[i]=P[j];B[i][k]=-det(X)
        B[5+k][k]=D
    assert all(sum(P[s[j]][h]*B[j][k] for j in range(8))==0
               for h in range(5) for k in range(3))
    return [[x*x,y*y,z*z,x*y,x*z,y*z] for x,y,z in B]

pairs=list(combinations(range(8),2))
R={s:0 for s in sets};D={p:0 for p in pairs};G={s:0 for s in nonface}
rng=Random(195431)
for i in range(100):
    M=[[rng.randrange(-5,6) for _ in range(5)] for _ in range(8)]
    P=[base(M,s) for s in range(16)]
    for s in sets:
        if good(R[s]):continue
        r=min(len(s),5)
        for ix in combinations(s,r):
            for cols in combinations(range(5),r):
                R[s]=gcd(R[s],det([[P[j][k] for k in cols] for j in ix]))
                if good(R[s]):break
            if good(R[s]):break
    C=[[dot(M[2*j+1-((s>>j)&1)],P[s])*dot(M[2*j+((s>>j)&1)],P[15-s])
        for j in range(4)] for s in range(8)]
    for a,b in pairs:
        for j,k in combinations(range(4),2):
            D[a,b]=gcd(D[a,b],C[a][j]*C[b][k]-C[a][k]*C[b][j])
    for s in nonface:
        if good(G[s]):continue
        for pv in combinations(s,5):
            t=pv+tuple(j for j in s if j not in pv)
            Z=gale(P,t)
            if Z is None:continue
            for rr in combinations(range(8),6):
                G[s]=gcd(G[s],det([Z[j] for j in rr]))
            if good(G[s]):break
    if all(good(x) for x in (*R.values(),*D.values(),*G.values())):break
else: raise AssertionError('certificate failed')
print('matrices:',i+1)
print('balanced rank sets:',len(R),'gcd values:',sorted(set(R.values())))
print('line-direction pairs:',len(D),'gcd values:',sorted(set(D.values())))
print('eight-point orbits:',reps)
print('nonface Gale gcds:',G)
assert 56*5+52*16+(152+222)*20+28*20+(222-12)*240 == 59552
print('total degree bound: 59552; all assertions passed')
