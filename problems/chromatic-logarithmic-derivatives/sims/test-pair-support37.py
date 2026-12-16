#!/usr/bin/env python3
"""Exact partitioned quadratic support diagnostic (integers only)."""
import itertools,random
rng=random.Random(373737)
B=7
count=points=strict=0
for trial in range(600):
    lo=[rng.randrange(3) for _ in range(B)]
    hi=[a+rng.randrange(5) for a in lo]
    x0=[rng.randint(a,b) for a,b in zip(lo,hi)];S=sum(x0)
    H=[[0]*B for _ in range(B)]
    for i in range(B):
        for j in range(i,B):H[i][j]=H[j][i]=rng.randint(-30,30)
    linear=[rng.randint(-40,40) for _ in range(B)]
    shift=[rng.randint(-10,10) for _ in range(B)]
    A=[[H[i][j]-shift[i]-shift[j] for j in range(B)] for i in range(B)]
    D=[A[i][i]+sum(abs(A[i][j]) for j in range(B) if i!=j) for i in range(B)]
    U=[[linear[i]*(x-x0[i])+D[i]*(x-x0[i])**2 for x in range(lo[i],hi[i]+1)] for i in range(B)]
    def single(x,i):return U[i][x-lo[i]]
    remaining=set(range(B)); blocks=[]
    while len(remaining)>=2:
        pairs=[(abs(A[i][j])*(hi[i]-lo[i])*(hi[j]-lo[j]),i,j) for i in remaining for j in remaining if i<j]
        w,i,j=max(pairs)
        if not w:break
        blocks.append((i,j));remaining.remove(i);remaining.remove(j)
    blocks.extend((i,) for i in sorted(remaining))
    def penal(x,i,j):
        d=x[i]-x0[i];e=x[j]-x0[j]
        return abs(A[i][j])*(d-(1 if A[i][j]>=0 else -1)*e)**2
    def support(bs):
        dp={0:0}
        for block in bs:
            vals={}
            for xx in itertools.product(*(range(lo[i],hi[i]+1) for i in block)):
                x=dict(zip(block,xx)); v=sum(single(x[i],i) for i in block)-sum(penal(x,i,j) for i,j in itertools.combinations(block,2));s=sum(xx)
                vals[s]=max(v,vals.get(s,-10**30))
            nd={}
            for a,u in dp.items():
                for b,v in vals.items():nd[a+b]=max(u+v,nd.get(a+b,-10**30))
            dp=nd
        return dp[S]
    diag=support([(i,) for i in range(B)]); pair=support(blocks)
    best=-10**30;direct_pair=-10**30
    for x in itertools.product(*(range(a,b+1) for a,b in zip(lo,hi))):
        if sum(x)!=S:continue
        points+=1;d=[x[i]-x0[i] for i in range(B)]
        actual=sum(linear[i]*d[i] for i in range(B))+sum(H[i][j]*d[i]*d[j] for i in range(B) for j in range(B))
        sq=sum(single(x[i],i) for i in range(B))-sum(penal(x,i,j) for i in range(B) for j in range(i+1,B))
        assert sq==actual
        best=max(best,actual)
        direct_pair=max(direct_pair,sum(single(x[i],i) for i in range(B))-sum(penal(x,i,j) for block in blocks for i,j in itertools.combinations(block,2)))
    assert best<=pair<=diag and pair==direct_pair
    strict+=pair<diag;count+=1
print(f'PASS {count} exact fibers, {points} feasible vectors, {strict} strict pair improvements')
