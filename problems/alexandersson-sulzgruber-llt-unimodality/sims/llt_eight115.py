"""Independent selected-edge enumeration for the 8-vertex graph, alpha=(3,5)."""
from itertools import combinations
PARENTS = [0,1,1,1,11,23,37,13]
E = [(u,v) for v,p in enumerate(PARENTS) for u in range(v) if p>>u&1]
assert len(E) == len(set(E)) == 16 and all(u<v<8 for u,v in E)
counts = [0]*17
valid=[]
visits=0
for B in combinations(range(8),5):
    b = set(B)
    a = set(range(8))-b
    # selected cross edges from B to A are forbidden
    allowed = [(u,v) for u,v in E if not (u in b and v in a)]
    local = [((u in b)==(v in b),v) for u,v in allowed]
    subtotal = [0]*17
    for s in range(1<<len(allowed)):
        visits += 1
        has_internal=0
        for i,(inside,v) in enumerate(local):
            if inside and (s>>i)&1:
                has_internal |= 1<<v
        # Each nonempty block has >=1 zero internal indegree in this DAG.
        if has_internal.bit_count() == 6:
            subtotal[s.bit_count()] += 1
    if sum(subtotal):
        valid.append(sum(1<<v for v in b))
    for i,c in enumerate(subtotal):
        counts[i] += c
assert sorted(valid)==[59,91,103,143,155,157,199,205,248]
assert counts==[0]*6+[59,175,235,231,243,256,210,120,45,10,1]
assert counts[8]>counts[9]<counts[10]
print('PASS; selected-subset/block pairs:',visits, 'valid masks:',sorted(valid),'coefficients:',counts)
