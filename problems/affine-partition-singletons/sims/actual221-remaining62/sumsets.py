from itertools import combinations
A=[];B=[]
for S in combinations(range(17),5):
    m=sum(1<<x for x in S)
    if all(sum(1<<((x+t)%17) for x in S)>=m for t in range(17)):
        B.append(S)
        if all(sum(1<<((a*x+t)%17) for x in S)>=m for a in range(2,17) for t in range(17)):A.append(S)
assert (len(A),len(B))==(25,364)
mx=0
for a in A:
    for b in B:
        h=[0]*17
        for x in a:
            for y in b:h[(x+y)%17]+=1
        mx=max(mx,sum(sorted(h)[-5:]))
assert mx==19
print('Three-time five-symbol list maximum',mx,'normalized grids',len(A)*len(B))
