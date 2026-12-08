from itertools import product,combinations_with_replacement
E=[(1,2),(1,5),(1,9),(1,12),(2,3),(2,6),(2,10),(3,4),(3,7),(3,11),(4,8),(4,9),(4,12),(5,6),(5,8),(5,9),(6,7),(6,10),(7,8),(7,11),(8,12),(9,10),(10,11),(11,12)]
D=[(a-1,b-1) for a,b in E if (a,b)!=(1,5)]
# At power k, each monomial socle exponent < k (squarefree generators).
# Each positive demand d_i=k-u_i must satisfy clique sums <= k since a clique is proper.
# Full triangles: (2,6,10), (3,7,11), (4,8,12); broken triangle (1,5,9) has two edges.
ind=[m for m in range(1<<12) if all(not ((m>>a)&1 and (m>>b)&1) for a,b in D)]
B=5
codes=[sum(B**i for i in range(12) if m>>i&1) for m in ind]
pairs=set(a+b for a,b in combinations_with_replacement(codes,2))
print('independent sets',len(ind),'pair codes',len(pairs))
weights=[B**i for i in range(12)]
def digits(x):return tuple(x//w%B for w in weights)
pairdig=[(p,digits(p)) for p in pairs]
code_set=set(codes)
def feasible(d,k):
    n=sum(a*b for a,b in zip(d,weights))
    if k==1:return n in code_set
    if k==2:return n in pairs
    if k==3:return any(all(a<=b for a,b in zip(digits(c),d)) and n-c in pairs for c in codes)
    if k==4:return any(all(a<=b for a,b in zip(pd,d)) and n-p in pairs for p,pd in pairdig)
for k in range(1,5):
    triples=[t for t in product(range(1,k+1),repeat=3) if sum(t)<=k]
    broken=[t for t in product(range(1,k+1),repeat=3) if t[0]+t[2]<=k and t[1]+t[2]<=k]
    tested=missing=critical=0
    for rows in product(broken,triples,triples,triples):
        d=tuple(rows[i%4][i//4] for i in range(12))
        tested+=1
        if feasible(d,k):continue
        missing+=1
        if all(feasible(d[:i]+(d[i]-1,)+d[i+1:],k) for i in range(12)):
            print('SOCLE',k,d);critical+=1
    print(k,tested,missing,critical)
