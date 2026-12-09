from itertools import combinations, product
w = (3,7,2,5,6,3,7)
E = {(0,1),(0,3),(0,6),(1,2),(1,3),(1,4),(1,5),(1,6),(2,3),(2,6),(3,4),(4,5),(5,6)}
seq = [(1,2,3)]*2 + [(0,1,3)]*3 + [(1,4,5)]*2 + [(4,5)] + [(4,)]*3 + [(6,)]*7
cliques = [C for k in range(1,8) for C in combinations(range(7),k) if all(e in E for e in combinations(C,2))]
r = max(map(len,cliques)); assert r == 3
n = sum(w); eG = n*(n-1)//2-sum(w[i]*w[j] for i,j in E)
completion = min(sum(w[i]*w[j] for i,j in E if c[i]==c[j]) for c in product(range(r),repeat=7))
rem = list(w); e0 = 0
for C in seq:
    assert C in cliques and all(rem[i]>0 for i in C)
    assert len(C)==max(len(D) for D in cliques if all(rem[i]>0 for i in D))
    for i in C: rem[i]-=1
    e0 += sum(rem)
assert sum(rem)==0
assert (n,eG,completion,e0)==(33,217,18,202)
indep = [C for k in range(1,8) for C in combinations(range(7),k) if all(e not in E for e in combinations(C,2))]
maximal_indep = [C for C in indep if not any(set(C)<set(D) for D in indep)]
max_clique_G = max(sum(w[i] for i in C) for C in maximal_indep)
max_free=[0]*(max_clique_G+1)
for sizes in product(*(range(a+1) for a in w)):
    a=max(sum(sizes[i] for i in C) for C in maximal_indep)
    if a<max_clique_G: max_free[a+1]=max(max_free[a+1],sum(sizes))
for t in range(2,len(max_free)):max_free[t]=max(max_free[t],max_free[t-1])
parts=[(a,b,n-a-b) for a in range(1,n) for b in range(a,n-a) if n-a-b>=b]
results=[]
for t in range(1,max_clique_G+1):
    k=max_free[t]+1
    m=min(sum(a*(a-1)//2 for a in p) for p in parts if sum(min(a,t-1) for a in p)<k)
    results.append((t,k,m,eG-m))
assert min(q for _,_,_,q in results)==49
print('n,eG,c,E0,layer excess:',n,eG,completion,e0,eG-e0)
print('t,k,m,q:',results)
