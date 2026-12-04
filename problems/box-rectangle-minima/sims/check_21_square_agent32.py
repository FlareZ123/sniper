"""Literal integer certificates for rho(21,21) and rho(21,22)."""
W=[677612,603167,84935,584505,1907500,1556637,1203545,
   298590,1253995,1365539,1861066,922515,855281,1161168,
   1046594,1079478,232874,1737078,307693,485172,1748613]
def slots(masks,i,j):
    return [sum((m>>i&1)==(m>>j&1)==c for m in masks) for c in (0,1)]
def count(masks):
    return sum(x*(x-1)//2 for i in range(21) for j in range(i)
               for x in slots(masks,i,j))
assert len(W)==21 and all(0<=m<1<<21 for m in W)
assert all(m.bit_count() in (10,11) for m in W)
weights=[sum(m>>i&1 for m in W) for i in range(21)]
assert weights==[11]*11+[10]*10
for i in range(21):
    for j in range(i):
        s=slots(W,i,j)
        if weights[i]!=weights[j]:assert s==[5,5]
        else:assert sum(abs(x-5) for x in s)==1
assert count(W)==4250
V=W+[sum((w==10)<<i for i,w in enumerate(weights))]
assert all(m.bit_count() in (10,11) for m in V)
assert all(sum(m>>i&1 for m in V)==11 for i in range(21))
assert all(x in (5,6) for i in range(21) for j in range(i) for x in slots(V,i,j))
assert count(V)==4700
print("PASS: rho(21,21)=4250; rho(21,22)=4700")
