# Python 3, no dependencies.
E=[0,0]
for d in range(1,7):
    m=len(E)-1
    E=[max(E[a]+E[s-a]+min(a,s-a) for a in range(max(0,s-m),min(m,s)+1)) for s in range(2*m+1)]
bounds=[6*s-2*E[s] for s in range(1,33)]
assert min(bounds[9:])==30
print("cut lower bounds",bounds)
centers=[0,15,51,60]
bags=[{v}|{v^(1<<i) for i in range(6)} for v in centers]
used=set.union(*bags)
assert len(used)==28
bags += [{v} for v in range(64) if v.bit_count()%2 and v not in used]
center=set(range(64))-set.union(*bags)
assert len(center)==28 and len(bags)==12
for i,a in enumerate(bags):
    assert not any(v^(1<<j) in b for b in bags[i+1:] for v in a for j in range(6))
boundaries=[sum(v^(1<<j) not in a for v in a for j in range(6)) for a in bags]
assert max(boundaries)==30
print("center",len(center),"leaf boundaries",boundaries)
