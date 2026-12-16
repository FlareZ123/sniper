from itertools import combinations
F=range(17);Q={x*x%17 for x in F}
M=[[sum(1<<b for b in F if ((b-2*x)**2+4*d)%17 not in Q) for d in F] for x in F]
best2=best3=0
for zz in combinations(F,8):
 z=sum(1<<i for i in zz)
 C=[sorted([(z&m).bit_count() for m in mm],reverse=True) for mm in M]
 b2=max(sum(C[x][:5])+sum(C[y][:3]) for x in F for y in F if x!=y)
 b3=sum(sorted([sum(x[:3]) for x in C],reverse=True)[:3])
 best2=max(best2,b2);best3=max(best3,b3)
assert (best2,best3)==(49,56)
print(best2,best3)
