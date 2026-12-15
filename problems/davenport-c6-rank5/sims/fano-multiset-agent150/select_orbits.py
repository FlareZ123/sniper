"""Select residual nine-support orbits from the complete A49 census."""
from collections import Counter
import sys
P=(1,3,9,27,81); N=243
V=[tuple(x//p%3 for p in P) for x in range(N)]
A=[[sum(p*((a+b)%3) for p,a,b in zip(P,u,v)) for v in V] for u in V]
neg=[A[x][x] for x in range(N)]
expected={5:62,6:152,7:496,8:154,9:324}
selected={m:[] for m in expected}; seen=set()
for line in open(sys.argv[1]):
    if not line[0].isdigit(): continue
    a=tuple(P)+tuple(map(int,line.split()[:4]))
    assert a not in seen; seen.add(a)
    q=[1]+[0]*(N-1)
    for t in a: q=[(q[x]-q[A[x][neg[t]]])%3 for x in range(N)]
    f=[(q[p]-1)%3 for p in P]
    beta=[sum(u*v for u,v in zip(f,row))%3 for row in V]
    assert any(f) and all(q[x]==(1+beta[x])%3 for x in range(N))
    m=sum(bool(beta[x]) for x in a)
    B=[x for x in a if beta[x]==0]
    s={0}
    for x in B: s |= {A[y][x] for y in s}|{A[y][neg[x]] for y in s}
    r={1:0,3:1,9:2,27:3,81:4}[len(s)]
    if ((m,r)==(5,3) and len(set(a))==9 and not any(A[x][y] in B for x in B for y in B if x!=y)) or (m,r) in [(6,3),(7,2),(8,1),(9,0)]:
        selected[m].append((int(line.split()[-1]),a))
assert len(seen)==3044
assert {m:len(s) for m,s in selected.items()}==expected
m=int(sys.argv[2])
for _,a in sorted(selected[m]): print(*a)
