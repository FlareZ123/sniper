# Deterministic literal finite body certificate, no search dependencies.
P=[[2,9],[5,7],[12,1],[10,8],[0,6],[3,11],[4]]
Q=[[10],[6],[8],[3,2],[9,0],[5,1],[7,4]]
R=[[1,10],[8,2],[4,5],[9],[0],[7],[3,6]]
H=[(0,1),(0,2),(0,5),(0,10),(1,2),(1,7),(1,9),(2,7),(2,9),(3,4),(3,5),(3,7),(3,8),(4,6),(4,7),(4,10),(5,8),(5,10),(6,8),(6,9),(6,10),(8,9)]
N0=[sum(1<<j for j in range(13) if (j-i)%13 in (0,1,3,4,9,10,12)) for i in range(13)]
N1=[sum(1<<j for j in range(11) if (min(i,j),max(i,j)) not in H) for i in range(11)]
assert all(x.bit_count()==7 for x in N0+N1)
assert all((N[i]>>j&1)==(N[j]>>i&1) for N in [N0,N1] for i in range(len(N)) for j in range(len(N)))
assert all(sorted(sum(G,[]))==list(range(n)) for G,n in [(P,13),(Q,11),(R,11)])
assert all(len(P[i])+len(Q[i])+len(R[i])==5 for i in range(7))
def mask(G,k):return sum(1<<j for i in range(7) if k>>i&1 for j in G[i])
def lower(N,S):
 if S==0:return 0
 if any(x&S==S for x in N):return 1
 if any((x|y)&S==S for x in N for y in N):return 2
 return 3
D=[[lower(N,mask(G,k)) for k in range(128)] for N,G in [(N0,P),(N1,Q),(N1,R)]]
assert all(sum(A[k] for A in D)>=k.bit_count()+1 for k in range(1,128))
for j in range(1,8):print(j,min(sum(A[k] for A in D) for k in range(1,128) if k.bit_count()==j))
for N,G,A in zip([N0,N1,N1],[P,Q,R],D):
 for b in range(1<<len(N)):
  cv=0
  for i in range(len(N)):
   if b>>i&1:cv|=N[i]
  g=sum(1<<i for i in range(7) if mask(G,1<<i)&cv==mask(G,1<<i))
  o=g
  while True:
   assert A[o]<=b.bit_count(),(o,b,A[o])
   if not o:break
   o=(o-1)&g
print('all literal local checks passed')
