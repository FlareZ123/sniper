"""Exact finite checks for the five-ordinary-vertex obstruction."""
def out(i):
    if i < 5:
        return (5+(i+2)%5, 5+(i+3)%5)
    return ((i-5+1)%5, (i-5+4)%5)

count=0
for mask in range(1024):
    Z={i for i in range(10) if mask>>i&1}
    if not 1<=len(Z)<=5 or any(not Z.intersection(out(i)) for i in Z):
        continue
    arcs=[(i,j) for i in Z for j in out(i) if j not in Z]
    T={j for _,j in arcs}
    if len(arcs)>4 or len({j%5 for j in T})>2:
        continue
    assert len(Z)==len(arcs)==4 and any(T=={i,i+5} for i in range(5))
    count+=1
assert count==5
E=(0,1,1,0); M=(1,0,0,1)
C=(0,0,1,1,1); D=(1,1,1,0,1)
G0=(0,1,2,2,1); G1=(1,0,1,2,2); G3=(2,2,1,0,1)
def norm(row):
    return tuple(x-min(row) for x in row)
for j in range(5):
    for G in (G0,G1):
        assert norm((D[j],D[j],C[j],G[j]-1)) not in (E,M)
    assert norm((G3[j]-1,D[j],D[j],C[j])) not in (E,M)
print("PASS: 1024 masks; feasible cuts =",count,"; 15 alternate-path rows")
