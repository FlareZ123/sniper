#!/usr/bin/env python3
"""Deterministic finite certificate for a pure-2 Q10.15 instance."""
from collections import Counter, deque

P=[(x,y) for x in range(4) for y in range(4)]
idx={p:i for i,p in enumerate(P)}
n=16
def add(i,j):
    x,y=P[i]; a,b=P[j]
    return idx[((x+a)%4,(y+b)%4)]
def neg(i):
    x,y=P[i]
    return idx[((-x)%4,(-y)%4)]
def beta(i):
    x,y=P[i]
    return idx[(x,(y+2*x)%4)]

c=v=idx[(0,0)]
R={idx[(1,0)],idx[(2,2)],idx[(3,2)]}
W={idx[p] for p in [(0,0),(0,2),(1,0),(1,2),(2,0),(2,1),(3,1),(3,3)]}
F=set(range(n))-W
assert all(beta(beta(x))==x for x in range(n)) and beta(c)==c
assert add(beta(v),v)==c
D={add(beta(x),neg(x)) for x in range(n)}
L=D|{add(v,d) for d in D}
K={x for x in range(n) if add(beta(x),x)==c}
psi={x:neg(beta(x)) for x in range(n)}
theta={x:add(beta(x),add(v,c)) for x in range(n)}
assert {psi[x] for x in R}==R and not (R&L)
assert {theta[x] for x in W}==W and {add(v,d) for d in D}<=W
assert any(beta(x)!=x for x in range(n))
assert K!=L or n//len(K)>2

H=2*n
def mul(g,h):
    x,e=g%n,g//n; y,f=h%n,h//n
    z=add(x,y if e==0 else neg(y))
    if e and f: z=add(z,c)
    return (e^f)*n+z
def inv(g):
    x,e=g%n,g//n
    return e*n+(neg(x) if e==0 else add(x,c))
def sigma(g):
    x,e=g%n,g//n
    return e*n+add(beta(x),v if e else c)
assert all(sigma(sigma(g))==g for g in range(H))
assert all(sigma(mul(g,h))==mul(sigma(g),sigma(h)) for g in range(H) for h in range(H))
T=R|{n+x for x in F}
M=[[False]*H for _ in range(H)]
for g in range(H):
    gi=inv(g)
    for h in range(H): M[g][h]=mul(h,gi) in T
A=[[M[g][sigma(h)] for h in range(H)] for g in range(H)]
assert all(A[g][h]==A[h][g] for g in range(H) for h in range(H))
assert all(not A[g][g] for g in range(H))
assert all(sum(row)==11 for row in A)
assert len({tuple(row) for row in A})==H
closed=[tuple(A[g][h] or g==h for h in range(H)) for g in range(H)]
assert len(set(closed))==H
assert all(M[mul(g,t)][mul(h,t)]==M[g][h]
           for g in range(H) for h in range(H) for t in range(H))
assert all(M[g][h]==M[sigma(h)][sigma(g)] for g in range(H) for h in range(H))

N=2*H
adj=[[] for _ in range(N)]
for g in range(H):
    for h in range(H):
        if M[g][h]: adj[g].append(H+h); adj[H+h].append(g)
seen={0}; q=deque([0])
while q:
    x=q.popleft()
    for y in adj[x]:
        if y not in seen: seen.add(y); q.append(y)
assert len(seen)==N

colors=[2]+[0]*(H-1)+[1]*H
old=0
while True:
    count=len(set(colors))
    if count==N: break
    assert count>old, "rooted equitable refinement did not become discrete"
    old=count
    sig=[(colors[i],tuple(sorted(Counter(colors[j] for j in adj[i]).items()))) for i in range(N)]
    palette={s:i for i,s in enumerate(sorted(set(sig)))}
    colors=[palette[s] for s in sig]

print("B=C4xC4, H=Dih(B), |H|=32; beta(x,y)=(x,y+2x), c=v=0")
print("D",sorted(P[x] for x in D),"K",sorted(P[x] for x in K),"R",sorted(P[x] for x in R))
print("W",sorted(P[x] for x in W),"F",sorted(P[x] for x in F))
print("P1/P2 absent; |2B|=4, so affine obstruction A absent")
print("X: 32 vertices, 11-regular, 176 edges; connected canonical double cover: 64 vertices, 352 edges")
print("rooted sheet-preserving refinement discrete; right-regular H and sigma sheet swap verified")
print("X symmetric, loopless, twin-free: PASS")
