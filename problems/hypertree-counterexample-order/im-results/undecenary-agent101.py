from itertools import product, combinations

# F_8 = F_2[t]/(t^3+t+1)
def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&8:a^=11
    return z

def norm(v):
    a=next(x for x in v if x)
    inv=next(i for i in range(1,8) if mul(a,i)==1)
    return tuple(mul(x,inv) for x in v)

P=sorted({norm(v) for v in product(range(8),repeat=3) if any(v)})
L=[{p for p in P if mul(p[0],l[0])^mul(p[1],l[1])^mul(p[2],l[2])==0} for l in P]
H=(1,0,0)
A=[norm((x,0,1)) for x in range(8)]
B=[norm((x,1,1)) for x in range(8)]
U=[(p,i) for p in A+B for i in range(2)]+[(H,i) for i in range(3)]
U += [(p,0) for p in P if p not in set(A+B+[H])]
E=[{i for i,(p,c) in enumerate(U) if p in l} for l in L if l not in (set(A+[H]),set(B+[H]))]
R=[
[16,17,18,20,21,23,24,25,28,29,31],
[16,20,21,22,24,25,29,30,32,33,34],
[1,4,6,7,10,11,12,13,14,15,33],
[2,5,7,9,17,22,23,30,32,33,34],
[18,19,22,26,27,28,30,31,32,33,34],
[16,17,19,20,21,23,24,25,26,27,29],
[0,1,3,4,7,8,10,12,14,15,33],
[1,2,4,5,9,10,12,14,15,32,34],
[0,2,3,5,6,8,9,11,13,32,34],
]
E+=list(map(set,R))
assert len(U)==91 and len(set(U))==91 and len(E)==80 and all(len(e)==11 for e in E)
assert all(len(a&b)<=9 for a,b in combinations(E,2))
assert all(any(i in e and j in e for e in E) for i,j in combinations(range(len(U)),2))
print('PASS: 91 vertices, 80 distinct 11-edges, all 4095 pairs, maximum edge intersection', max(len(a&b) for a,b in combinations(E,2)))
