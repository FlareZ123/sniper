"""Independent exact checks for Agent 3 frozen cubic maximum proof.
No external graph package required. Enumerate independent subsets literally.
"""
from collections import deque
from math import isqrt
E = [(0,8),(0,3),(0,9),(1,3),(1,9),(1,7),(2,4),(2,13),(2,12),(4,9),(4,5),(5,14),(5,8),(6,10),(6,16),(6,15),(7,12),(7,8),(10,11),(10,17),(11,14),(11,15),(12,13),(13,15),(14,16),(16,17)]
X,Y=3,17
N=18
adj=[set() for _ in range(N)]
for u,v in E:
    assert u!=v and v not in adj[u]
    adj[u].add(v); adj[v].add(u)
assert [v for v in range(N) if len(adj[v])==2]==[X,Y]
assert all(len(a)==3 for i,a in enumerate(adj) if i not in (X,Y))
assert Y not in adj[X]

def distances(s):
    d={s:0}; q=deque([s])
    while q:
        v=q.popleft()
        for w in adj[v]-d.keys():
            d[w]=d[v]+1; q.append(w)
    return d
assert len(distances(X))==N and distances(X)[Y]==6
# Independently locate shortest cycle through every vertex by deleting it.
def mincycle(v):
    q=deque((u,1,u) for u in adj[v]); best=100
    while q:
        u,d,start=q.popleft()
        if u!=start and u in adj[v]: best=min(best,d+1)
        if d<4:
            for w in adj[u]-{v}: q.append((w,d+1,start))
    return best
cycles=[mincycle(v) for v in range(N)]
assert max(cycles)<=5
S=[[0,0],[0,0]]
size=[0]*(N+1)
em=[(1<<u)|(1<<v) for u,v in E]
for m in range(1<<N):
    if all(m&edge!=edge for edge in em):
        S[m>>X&1][m>>Y&1]+=1; size[m.bit_count()]+=1
assert S==[[1273,603],[608,288]]
assert S[0][0]*S[1][1]==S[0][1]*S[1][0]
T=[[sum(S[a][b]*S[c][d] for a in range(2) for b in range(2) for c in range(2) for d in range(2) if a+i<=1 and c+j<=1 and b+d<=1) for j in range(2)] for i in range(2)]
assert T==[[703*a*b for b in (99,67)] for a in (99,67)]
print('H terminal distance:',distances(X)[Y],'; minimum cycle lengths:',cycles)
print('exact state table:',S,'; independent set size distribution:',size)
print('K external table:',T)

def matmul(A,B):return [[sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def tracepower(B,n):
    A=[[1,0],[0,1]]
    for _ in range(n):A=matmul(A,B)
    return A[0][0]+A[1][1]
def brute_cycle(f):
    n=len(f); ans=0
    for mask in range(1<<n):
        if mask & ((mask<<1 | mask>>(n-1)) & ((1<<n)-1)): continue
        w=1
        for j in range(n): w*=f[j][mask>>j&1]
        ans+=w
    return ans
B=[[99,99],[67,0]]
C=[[28,28],[19,0]]
D=matmul(B,C)
assert D==[[4653,2772],[1876,1876]]
for n in range(2,17,2):
    assert tracepower(B,n)==brute_cycle([(99,67)]*n)
    assert tracepower(D,n//2)==brute_cycle([(99,67),(28,19)]*(n//2))
for s in (1,2,11,40):
    q=4*s+12
    assert tracepower(B,q)**(q+2)>tracepower(B,q+2)**q
    assert tracepower(D,q//2)**(q//2+1)>tracepower(D,q//2+1)**(q//2)
print('alternating transfer:',D,'trace=',D[0][0]+D[1][1], 'det=',D[0][0]*D[1][1]-D[0][1]*D[1][0])
print('PASS: independent literal subset and cycle enumerations')
