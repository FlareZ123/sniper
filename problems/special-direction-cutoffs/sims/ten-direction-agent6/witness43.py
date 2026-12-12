"""Direct ten-direction witness and profile-moment certificate."""
p,n=43,21
T=[0,1,2,8,21,30,31,36,39,41]
A=[7,38,10,42,37,17,37,37,26,7]
C=[21,21,42,21,21,0,21,21,0,21]
R=[[(a*pow(u,7,p)+c)%p for u in range(p)] for a,c in zip(A,C)]
assert all(sum(row)==p*n for row in R)
V=[sum((v-n)**2 for v in row)//p for row in R]
assert V==[28,84,70,28,28,70,28,28,70,28] and sum(V)==n*(p-n)
assert all(sum(a*pow(t,j,p) for a,t in zip(A,T))%p==0 for j in range(8))
assert sum(C)%p==9*n%p
W={(x,y):sum(row[(x+t*y)%p] for t,row in zip(T,R)) for x in range(p) for y in range(p)}
assert set(W.values())=={9*n,9*n+p}
S=[z for z,w in W.items() if w==9*n+p];assert len(S)==p*n
for t in range(p+1):
 h=[0]*p
 for x,y in S:h[y if t==p else (x+t*y)%p]+=1
 assert h==(R[T.index(t)] if t in T else [n]*p),t
print('PASS: 903 points, exactly 10 special directions, all 44 full profiles checked')
