from itertools import combinations
N=[69699,8771,1564,18460,9244,98720,36931,264608,147872,12806,19476,134280,12865,12818,279816,426080,458785,231680,376960]
G=[[4,10,15],[16,3,5,14],[6,12,7,1],[13,9,0,2],[11,17,18,8]]
assert sorted(sum(G,[]))==list(range(19))
assert all(x.bit_count()==5 and (x>>i)&1 for i,x in enumerate(N))
assert all(((N[i]>>j)&1)==((N[j]>>i)&1) for i in range(19) for j in range(19))
p=[0,0,9,2,13,16,0,5,5,1,2,17,0,1,18,6,0,16,16]
d=[0,1,3,4,3,2,1,3,3,2,4,3,1,2,3,2,1,2,2]
assert all(d[p[i]]<d[i] and ((N[i]>>p[i])&1) for i in range(1,19))
def union(xs):
    a=0
    for x in xs:a|=x
    return a
covers=[set(union(N[x] for x in S) for S in combinations(range(19),k)) for k in range(7)]
table=[]
for O in range(32):
    T=union(1<<v for h,g in enumerate(G) if O>>h&1 for v in g)
    table.append(next(k for k,C in enumerate(covers) if any(c&T==T for c in C)))
assert table==[0 if not o else o.bit_count()+1 for o in range(32)]
print(table)
