"""Count original nine-term orbit coverage using pair_orbits49.cpp stdout."""
from collections import Counter
import sys
P=(1,3,9,27,81); N=243
V=[tuple(x//p%3 for p in P) for x in range(N)]
A=[[sum(p*((a+b)%3) for p,a,b in zip(P,u,v)) for v in V] for u in V]
neg=[A[x][x] for x in range(N)]
counts=Counter(); full=Counter()
for line in open(sys.argv[1]):
    if not line[0].isdigit(): continue
    a=list(P)+list(map(int,line.split()[:4]))
    q=[1]+[0]*(N-1)
    for t in a:
        q=[(q[x]-q[A[x][neg[t]]])%3 for x in range(N)]
    f=[(q[p]-1)%3 for p in P]
    beta=[sum(u*v for u,v in zip(f,row))%3 for row in V]
    assert all(q[x]==(1+beta[x])%3 for x in range(N))
    m=sum(bool(beta[x]) for x in a)
    B=[x for x in a if beta[x]==0]
    s={0}
    for x in B: s |= {A[y][x] for y in s}|{A[y][neg[x]] for y in s}
    r={1:0,3:1,9:2,27:3,81:4}[len(s)]
    full[m,r]+=1
    if m>=5 and len(set(a))<9 and (m,r)!=(5,2): counts[m,r]+=1
assert counts==Counter({(5,3):267,(6,2):48,(7,1):289}),counts
print('new repeated-pair exclusions',sorted(counts.items()),'total',sum(counts.values()))
print('remaining after m<=4, m5 rank2 and repeated pairs:',[(m,r,n-(198 if (m,r)==(5,2) else 0)-counts[m,r]) for (m,r),n in sorted(full.items()) if m>=5 and n-(198 if (m,r)==(5,2) else 0)-counts[m,r]>0])
