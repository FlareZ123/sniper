from itertools import combinations
N=[16725,180754,37189,30744,571,23600,139845,249984,70917,67154,141088,231464,4524,107592,16555,43142,76672,134338]
G=[[16,10,0,7],[11,14,9,8,13],[17,1,5,4],[3,12,6,15,2]]
assert all((N[i]>>i&1) and N[i].bit_count()==6 for i in range(18))
assert all((N[i]>>j&1)==(N[j]>>i&1) for i in range(18) for j in range(18))
assert sorted(sum(G,[]))==list(range(18)) and list(map(len,G))==[4,5,4,5]
parents=[0,4,0,4,0,4,0,14,0,4,8,15,2,6,0,2,8,6]
depth=[0,2,1,2,1,2,1,2,1,2,2,3,2,2,1,2,2,2]
assert all((N[i]>>parents[i]&1) and depth[parents[i]]<depth[i] for i in range(1,18))
U=[]
for k in range(6):
 covs=set()
 for S in combinations(range(18),k):
  c=0
  for x in S:c|=N[x]
  covs.add(c)
 U.append(covs)
table=[]
for O in range(16):
 m=sum(1<<x for i in range(4) if O>>i&1 for x in G[i])
 k=next(k for k in range(6) if any(c&m==m for c in U[k]))
 assert O==0 or k>O.bit_count()
 table.append(k)
assert table==[0,2,2,3,2,3,3,4,2,3,3,4,3,4,4,5]
print(table)
