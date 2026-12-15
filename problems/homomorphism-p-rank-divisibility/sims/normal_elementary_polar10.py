from itertools import combinations, product
from collections import Counter

def rref(n,d):
    for piv in combinations(range(n),d):
        nonpiv=set(range(n))-set(piv)
        free=[(i,j) for i in range(d) for j in sorted(nonpiv) if j>piv[i]]
        for vals in product(range(3),repeat=len(free)):
            mat=[[int(j==piv[i]) for j in range(n)] for i in range(d)]
            for (i,j),v in zip(free,vals): mat[i][j]=v
            yield tuple(tuple(row) for row in mat),piv

def in_span(v,rows,piv):
    return all((v[j]-sum(v[p]*row[j] for p,row in zip(piv,rows)))%3==0 for j in range(len(v)))

def maximal_isotropic(n,neg):
    diag=(1,)*(n-neg)+(2,)*neg
    def b(v,w):return sum(t*a*c for t,a,c in zip(diag,v,w))%3
    vectors=[v for v in product(range(3),repeat=n) if not b(v,v)]
    counts=Counter()
    for d in range(n//2+1):
        for rows,piv in rref(n,d):
            if any(b(v,w) for v,w in combinations(rows,2)) or any(b(v,v) for v in rows):continue
            if any(not in_span(v,rows,piv) and all(not b(v,w) for w in rows) for v in vectors):continue
            counts[d]+=1
    return counts

expected={1:{(0,1)},2:{(0,1),(1,2)},3:{(1,4)},4:{(1,10),(2,8)},5:{(2,40)},6:{(2,280),(3,80)}}
ALL={}
for n in range(1,7):
    for neg in range(n+1):
        c=maximal_isotropic(n,neg)
        ALL[n,neg]=c
        print(n,neg,dict(c))
    assert {next(iter(c.items())) for (r,neg),c in ALL.items() if r==n}==expected[n]
    assert all(len(c)==1 for (r,neg),c in ALL.items() if r==n)
for F,expected_bounds in [
    ([1,3,9,27,81,729,6561],[1,6,18,72,360,2520]),
    ([1,3,9,81,243,2187],[1,6,18,162,648]),
]:
    bounds=[]
    for m in range(1,len(F)):
        b=max(sum(nc*F[m-r+d] for d,nc in c.items()) for (r,neg),c in ALL.items() if r<=m)
        print('actor',m,'high bound',b,'low max',F[m])
        assert b<=F[m]
        bounds.append(b)
    assert bounds==expected_bounds
print('PASS: all polar covers and both induction tables')
