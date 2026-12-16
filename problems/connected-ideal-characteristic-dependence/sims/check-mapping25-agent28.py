"""Exact all-fields DRS witness. No external dependencies or random search."""
from itertools import combinations
from collections import Counter, deque
ROWS = """1 10 11 15 16 17 19 24
0 4 11 16 18 19 23
6 15 17 18 20 21 22
8 13 14 16 20 24
1 5 6 9 14 16 18
4 6 7 9 10 12
2 4 5 7 17 18
5 6 8 12 13 17 19
3 7 13 19 20 23
4 5 10 14 15 21
0 5 9 11 12 15
0 1 10 12 13 18 22
5 7 10 11 13
3 7 8 11 12 14 21 22
3 4 9 13 16 21
0 2 9 10 17 20 21 24
0 1 3 4 14 24
0 2 6 7 15 19
1 2 4 6 11 20 22 23
0 1 7 8 17 23
2 3 8 15 18 23 24
2 9 13 14 15 22
2 11 13 18 21
1 8 18 19 20
0 3 15 16 20"""
A = [set(map(int, row.split())) for row in ROWS.splitlines()]
n = len(A)
assert n == 25
assert all(i not in A[i] and all(0 <= j < n and i in A[j] for j in A[i]) for i in range(n))
E = {(i,j) for i in range(n) for j in A[i] if i<j}
assert all(all(v in A[u] for u,v in combinations(A[i]&A[j],2)) for i,j in combinations(range(n),2) if j not in A[i])
T = [t for t in combinations(range(n),3) if all(e in E for e in combinations(t,2))]
assert not any(all(e in E for e in combinations(q,2)) for q in combinations(range(n),4))
assert (len(E), len(T)) == (80,55)
# Unit-pivot elimination of the top integral boundary: unimodular operations,
# hence rank 55 in every characteristic, not merely a finite list of primes.
ei = {e:i for i,e in enumerate(sorted(E))}
M = [[0]*len(T) for e in E]
for j,t in enumerate(T):
    for k in range(3): M[ei[t[:k]+t[k+1:]]][j] = (-1)**k
r=0
for j in range(len(T)):
    p=next(i for i in range(r,len(M)) if abs(M[i][j])==1)
    M[r],M[p]=M[p],M[r]
    a=M[r][j];M[r]=[a*x for x in M[r]]
    for i in range(r+1,len(M)):
        if M[i][j]:
            b=M[i][j];M[i]=[x-b*y for x,y in zip(M[i],M[r])]
    r+=1
assert r==55
# Fundamental-group presentation from a deterministic spanning tree.
Q=deque([0]);seen={0};tree=set()
while Q:
    u=Q.popleft()
    for v in sorted(A[u]-seen):
        seen.add(v);tree.add(tuple(sorted((u,v))));Q.append(v)
assert len(seen)==n and len(tree)==n-1
N=sorted(E-tree);names={e:i+1 for i,e in enumerate(N)}
def gen(u,v):return names.get(tuple(sorted((u,v))),0)*(1 if u<v else -1)
def inv(w):return [-x for x in reversed(w)]
def cyclic_reduce(w):
    s=[]
    for x in w:
        if x==0:continue
        if s and s[-1]==-x:s.pop()
        else:s.append(x)
    while len(s)>1 and s[0]==-s[-1]:s=s[1:-1]
    return s
R=[cyclic_reduce([gen(a,b),gen(b,c),gen(c,a)]) for a,b,c in T]
active=set(range(1,len(N)+1));steps=0
assert len(active)==56
while True:
    R=[r for r in R if r]
    cand=[]
    for i,r in enumerate(R):
        c=Counter(map(abs,r))
        for j,x in enumerate(r):
            if c[abs(x)]==1:
                gcount=sum(q.count(x)+q.count(-x) for q in R)-1
                cand.append(((len(r)-2)*gcount,len(r),gcount,i,j,x))
    if not cand:break
    _,_,_,i,j,x=min(cand)
    r=R.pop(i);rest=r[j+1:]+r[:j]
    assert sum(abs(y)==abs(x) for y in r)==1
    rhs=inv(rest) if x>0 else rest
    g=abs(x);active.remove(g);steps+=1
    R=[cyclic_reduce([y for v in q for y in (rhs if v==g else inv(rhs) if v==-g else [v])]) for q in R]
assert steps==54 and active=={6,45} and R==[[45,-6,-45,6,6]]
assert N[5]==(2,18) and N[44]==(14,21)
# Invert the equality a b^-1 a^-1 = b^-2 to get a b a^-1 = b^2
# with b=6, a=45; a:x->2x and b:x->x+1 prove b is nonidentity.
print('PASS: V,E,T =', n,len(E),len(T), '; flag-no-square, dimension 2')
print('PASS: 55 integral unit pivots; H2=0 over every field')
print('PASS:',steps,'Tietze eliminations, remaining generators',sorted(active),'relator',R[0])
