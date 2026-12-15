from fractions import Fraction as Q
from pathlib import Path
from math import isqrt
import csv
D=Path(__file__).resolve().parent
def read(name): return [list(map(int,l.strip())) for l in (D/name).read_text().splitlines() if l.strip()]
def rank(A,p=None):
    A=[list(map(Q,r)) if p is None else [x%p for x in r] for r in A]; n=len(A); m=len(A[0]); k=0
    for j in range(m):
        i=next((i for i in range(k,n) if A[i][j]),None)
        if i is None: continue
        A[i],A[k]=A[k],A[i]
        a=A[k][j]; A[k]=[x/a for x in A[k]] if p is None else [x*pow(a,-1,p)%p for x in A[k]]
        for i in range(k+1,n):
            a=A[i][j]
            if a: A[i]=[x-a*y for x,y in zip(A[i],A[k])] if p is None else [(x-a*y)%p for x,y in zip(A[i],A[k])]
        k+=1
        if k==n: break
    return k
def det(A):
    A=[list(map(Q,r)) for r in A]; z=Q(1)
    for j in range(len(A)):
        i=next((i for i in range(j,len(A)) if A[i][j]),None)
        if i is None: return 0
        if i!=j: A[i],A[j]=A[j],A[i]; z=-z
        a=A[j][j]; z*=a
        for i in range(j+1,len(A)):
            c=A[i][j]/a
            A[i]=[x-c*y for x,y in zip(A[i],A[j])]
    return z
def minor(A,I,J): return [[A[i][j] for j in J] for i in I]
M=read("rank8_witness20.txt"); N=read("rank9_fiber8373.txt")
assert (len(M),len(M[0]),len(N),len(N[0]))==(26,22,31,30)
R=[10,14,18,41,43]; C=[1,10,16,18,25,36,38,42]
rr=[(i,0) for i in range(26)]+[(i//2,1-2*(i%2)) for i in R]
cc=[(j,0) for j in range(22)]+[(j//2,1-2*(j%2)) for j in C]
assert N==[[M[i][j]+a*b for j,b in cc] for i,a in rr]
assert all(x in (0,1) for row in N for x in row)
assert rank(M)==8 and rank(N)==rank(N,2)==9
I=[0,1,2,3,4,5,7,13]; J=[0,1,2,3,4,5,7,10]
assert det(minor(M,I,J))==1 and det(minor(N,I+[26],J+[22]))==-1
red=[0,1,2,4,26,27,28,29,30]; blue=[i for i in range(31) if i not in red]
assert rank([N[i] for i in red])==rank([N[i] for i in blue])==8
assert all(N[26][j]-N[27][j]-N[29][j]+N[30][j]==0 for j in range(30))
assert det(minor(N,[26,27,28,29,0,1,2,4],J))==-1
assert det(minor(N,[3,5,6,7,8,9,10,13],J))==-1
P=[0,1,3,5,10,11,12,15,17,18,19,20,26,27,28,29,30]
assert rank([N[i] for i in P],2)==9
T=list(map(list,zip(*N))); B=[11,14,2,5,10,9,22,23,26]
assert rank([T[i] for i in B],2)==9
assert all(65521%p for p in range(2,isqrt(65521)+1))
ledger=list(csv.DictReader((D.parent/"im-results/rank-nine-obstruction-agent20-receipts.csv").open()))
for side,shards,cases,nodes,leaves,rejects in [("column",64,10795,1489124732,135470,135470),("row",16,232,330753440,0,2534036408)]:
    A=[r for r in ledger if r["orientation"]==side]
    assert sorted(int(r["shard"]) for r in A)==list(range(shards))
    assert all(int(r["cases"])==cases//shards+(int(r["shard"])<cases%shards) for r in A)
    for field,want in [("cases",cases),("nodes",nodes),("projected_leaves",leaves),("completion_or_lift_rejections",rejects)]:
        assert sum(int(r[field]) for r in A)==want
print("PASS literal rank-nine construction, exact balanced rank-eight partition, projection ranks, prime, and complete ledger arithmetic")
