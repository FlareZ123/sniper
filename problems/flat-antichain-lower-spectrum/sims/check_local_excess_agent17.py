from itertools import combinations
rows=[]
for a in range(40):
    b=39-a; E=6*a+b-126; F=a+4*b-84
    p=max(3*a-36,(9*a-108-3*F+1)//2)
    if E>=0 and F>=0 and p<=2*E:
        rows.append((a,b,E,F,2*E-p))
assert rows==[(20,19,13,12,2),(21,18,18,9,9),(22,17,23,6,10),(23,16,28,3,11),(24,15,33,0,12)]
profiles=[(s,x,y) for s in range(5) for x in range(3) for y in range(3) if 3*s+x+2*y==13 and x+y<=2]
assert profiles==[(3,0,2),(4,1,0)]
U=[{0,1,3,4},{0,2,5,6},{1,2,7,8}]
internal={frozenset(p) for u in U for p in combinations(u,2)}
extra=[set(t) for t in combinations(range(9),3) if not any(frozenset(p) in internal for p in combinations(t,2))]
assert len(extra)==8
assert all(len(t&{0,1,2})==0 for t in extra)
assert sum(sum(t<=set(q) for t in extra)==2 for q in combinations(range(9),4))==12
print("PASS: numerical profiles and private-triangle structure")
