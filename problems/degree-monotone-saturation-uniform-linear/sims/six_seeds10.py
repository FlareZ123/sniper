from itertools import combinations

def has6(n, edges):
    a=[set() for _ in range(n)]
    for i,j in edges:a[i].add(j);a[j].add(i)
    d=list(map(len,a));out=[{j for j in a[i] if d[i]<=d[j]} for i in range(n)]
    inc=[{j for j in a[i] if d[j]<=d[i]} for i in range(n)]
    def triples(g,i):return {(1<<i)|(1<<j)|(1<<k) for j in g[i] for k in g[j] if k!=i}
    L=[triples(inc,i) for i in range(n)];R=[triples(out,i) for i in range(n)]
    return any(not l&r for i in range(n) for j in out[i] for l in L[i] for r in R[j])
def union(*gs):
    n=0;e=[]
    for v,m,f in gs:e.extend((i+n,j+n) for i,j in f);n+=v
    return n,len(e),e
def check(g):
    n,m,e=g;e={tuple(sorted(x)) for x in e};assert len(e)==m
    assert not has6(n,e)
    count=0
    for x in combinations(range(n),2):
        if x not in e:assert has6(n,e|{x}),(g,x);count+=1
    return count
BASE=(12,15,[(0,1),(0,2),(0,6),(1,2),(1,8),(2,10),(3,4),(3,5),(3,7),(4,5),(4,9),(5,11),(6,7),(8,9),(10,11)])
B9=(9,12,[(0,1),(0,2),(0,3),(0,4),(1,2),(3,4),(1,5),(2,6),(3,7),(4,8),(5,7),(6,8)])
Q25=(25,34,[(0,3),(0,6),(0,13),(0,14),(1,9),(1,10),(1,11),(1,12),(2,4),(2,5),(2,7),(2,8),(3,4),(3,15),(4,5),(5,16),(6,15),(6,16),(7,8),(7,17),(8,18),(9,10),(9,19),(10,20),(11,12),(11,21),(12,22),(13,14),(13,23),(14,24),(17,24),(18,22),(19,21),(20,23)])
S2=(14,20,[(0,1),(0,7),(0,8),(1,4),(1,6),(2,6),(2,10),(2,11),(3,5),(3,10),(4,13),(5,6),(5,13),(6,8),(7,10),(7,12),(7,13),(8,9),(9,12),(11,12)])
S4=(4,6,list(combinations(range(4),2)))
S8=(8,12,[(0,1),(0,2),(1,3),(1,5),(2,3),(2,4),(2,5),(3,6),(4,5),(4,7),(5,7),(6,7)])
S10=(10,15,[(0,1),(0,2),(0,4),(0,6),(1,7),(1,9),(2,3),(2,6),(2,8),(3,5),(3,7),(4,5),(4,6),(6,8),(8,9)])
S11=(11,16,[(0,3),(0,5),(1,3),(1,4),(1,8),(2,7),(2,9),(2,10),(3,6),(3,10),(4,5),(4,7),(5,7),(6,8),(6,10),(7,9)])
Q13=(13,19,[(0,2),(0,3),(0,5),(0,7),(1,4),(1,6),(1,8),(1,9),(2,3),(2,10),(3,4),(4,11),(5,6),(5,12),(6,7),(7,11),(8,9),(8,12),(9,10)])
Q15=(15,20,[(0,2),(0,3),(0,4),(0,8),(1,5),(1,6),(1,7),(1,8),(2,3),(2,9),(3,10),(4,5),(4,11),(5,12),(6,7),(6,13),(7,14),(9,11),(10,13),(12,14)])
SEEDS=(BASE,Q25,S2,union(B9,B9,B9),S4,union(B9,S8),union(B9,B9),union(B9,S10),S8,B9,S10,S11)
if __name__=='__main__':
    C=(0,11,10,9,4,11,6,13,8,3,10,9);total=0
    for r,g in enumerate(SEEDS):
        n,m,_=g;assert n%12==r and 4*m-5*n==C[r]
        a,b=check(g),check(union(g,BASE));total+=a+b
        print(r,n,m,a,b)
    assert total==5094;print('eventual seed tests',total)
    a,b=check(Q13),check(Q15);assert (a,b)==(59,85);print('small extra seeds',a,b)
