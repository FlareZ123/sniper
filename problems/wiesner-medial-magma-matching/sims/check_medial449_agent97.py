"""Reproduce the exact order-449 medial-magma matching counterexample."""
from collections import Counter
from itertools import product

q=7
P=[(1,x,y) for x,y in product(range(q),repeat=2)]
P += [(0,1,y) for y in range(q)] + [(0,0,1)]
f=[55,6,24,2,5,32,43,43,24,13,22,32,38,1,25,43,55,32,5,50,1,14,25,32,2,5,14,24,38,6,25,2,55,24,1,32,6,50,25,24,22,1,13,6,22,24,25,43,32,2,25,0,38,22,0,32,14]
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))%q
assert len(P)==len(f)==57
assert all(dot(P[j],P[k])==0 for j,k in enumerate(f))
c=Counter(f)
D=sorted(c)
assert len(D)==15 and sum(c.values())==57
assert [c[k] for k in D]==[2,4,4,3,4,2,3,4,6,6,7,3,4,2,3]
loads=[sum(c[k] for k in D if dot(d,P[k])==0) for d in P]
assert max(loads)==17
B=q*len(D)+1
N=q**3+B
r=B+(q-1)*max(loads)
assert max(B-1,(q-1)*max(c.values())+2)<r<(N-1)//2
# A second, direct check of the actual multiplication table and overlaps.
A=list(product(range(q),repeat=3))
index={d:j for j,d in enumerate(P)}
def normal(d):
    lead=next(x for x in d if x)
    return tuple(x*pow(lead,-1,q)%q for x in d)
def op(i,j):
    if i>=len(A):
        return len(A) if j>=len(A) else i
    if j>=len(A): return j
    if i==j: return len(A)
    a,x=A[i],A[j]
    d=tuple((u-v)%q for u,v in zip(a,x))
    k=f[index[normal(d)]]
    return len(A)+1+q*D.index(k)+dot(P[k],a)
table=[[op(i,j) for j in range(N)] for i in range(N)]
assert all(table[i][j]==table[j][i]>=len(A) for i in range(N) for j in range(N))
assert all(table[i][j]==len(A) for i in range(len(A),N) for j in range(len(A),N))
rows=[Counter(row) for row in table]
direct=max(sum(min(v,rows[j][z]) for z,v in rows[i].items())-1
           for i in range(N) for j in range(i))
assert direct==r==208 and N==449
print("n =",N,"r =",r,"conjectured lower bound =",(N-1)//2)
