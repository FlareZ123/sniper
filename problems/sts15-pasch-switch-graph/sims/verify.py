from collections import deque, Counter
import hashlib,sys
data=open(sys.argv[1] if len(sys.argv)>1 else 'quotient.txt','rb').read()
assert hashlib.sha256(data).hexdigest()=='98b1bf0686a0df14c5ca7b481c85236ff0ce6abf77f38367e59bb18de1da0012'
A={}; C={}
for line in data.decode().splitlines():
    i,s,*a=line.split(); i=int(i)
    assert i not in C and len(s)==105 and all('a'<=c<='o' for c in s)
    C[i]=s; A[i]=set(map(int,a[0].strip(',').split(','))) if a else set()
    q=[[j if j==k else -1 for k in range(15)] for j in range(15)]
    n=0
    for j in range(1,15):
        for k in range(j):
            q[j][k]=q[k][j]=ord(s[n])-ord('a'); n+=1
    for j in range(15):
        for k in range(15):
            assert q[j][q[j][k]]==k
            if j!=k: assert q[j][k] not in (j,k)
assert set(C)==set(range(80)) and len(set(C.values()))==80
assert all(v!=w and v in A[w] for v in A for w in A[v])
assert sum(map(len,A.values()))==516
def bfs(r):
    d={r:0}; q=deque([r])
    while q:
        v=q.popleft()
        for w in A[v]:
            if w not in d: d[w]=d[v]+1; q.append(w)
    return d
D={r:bfs(r) for r in A}
assert set(D[1])=={1} and all(set(D[r])==set(A)-{1} for r in A if r!=1)
assert max(max(d.values()) for d in D.values())==11
assert [(r,w) for r,d in D.items() for w,k in d.items() if r<w and k==11]==[(0,78),(0,79)] or sorted((r,w) for r,d in D.items() for w,k in d.items() if r<w and k==11)==[(0,78),(0,79)]
for z in [78,79]:
    path=[0,2,3,6,15,26,35,44,52,63,75,z]
    assert all(v in A[u] for u,v in zip(path,path[1:]))
    assert D[0][z]==len(path)-1
print('80 classes, 258 edges, components 79 (diameter 11) and 1 (diameter 0)')
print('PG layers', sorted(Counter(D[0].values()).items()))
