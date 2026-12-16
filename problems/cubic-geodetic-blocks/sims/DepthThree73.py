"""All-order exclusion of a depth-three junction with a nonadjacent root triangle.
Run in the sims directory, alongside LengthSeven73.py.
"""
from itertools import product, combinations_with_replacement
from LengthSeven73 import S, G, P, B, N, D, ALL, shift, adjacent

def mask(f,g):
    return sum(1<<v for v in N if g[v]+1 == f[v])

def sector(f):
    if f[0] == f[1] == f[2]:
        return 3
    i = min(P,key=lambda j:f[j])
    assert all(f[j] == f[i]+int(i!=j) for j in P)
    return i

def sector_edge(f,g):
    i,j = sector(f),sector(g)
    if i == j:
        return i != 3
    if i == 3:
        return all(g[v]+int(v==j)==f[v] for v in P)
    if j == 3:
        return all(f[v]+int(v==i)==g[v] for v in P)
    return False

# O/T, neighbor profile, relative height, descending mask.
# T-type options require the triangle neighbor's reverse mask empty or full.
opts = {f:set() for f in S}
for f,g,d in product(S,S,(-1,0,1)):
    H = shift(g,d)
    if not (adjacent(f,H) and sector_edge(f,H)):
        continue
    m = mask(f,H)
    opts[f].add(('O',g,d,m))
    if sector(g) != 3 and mask(H,f) in (0,ALL):
        opts[f].add(('T',g,d,m))

configs = {}
for f in S:
    configs[f] = []
    for t in combinations_with_replacement(sorted(opts[f]),3):
        a,b,c = (x[3] for x in t)
        if a&b or a&c or b&c or a|b|c != ALL:
            continue
        configs[f].append(t)

# Permit O-O edges terminating at a core boundary without requiring a local
# exterior configuration there. Convexity forbids x closer than b to a core target.
def boundary(f,x):
    typ,g,d,m=x
    return typ == 'O' and d == -1 and g in G and all(f[v]+1 >= g[v] for v in N)

sizes = [sum(map(len,configs.values()))]
while True:
    allowed = {f:set(x for t in configs[f] for x in t) for f in S}
    def supported(f,x):
        typ,g,d,m = x
        if typ == 'T' or boundary(f,x):
            return True
        return ('O',f,-d,mask(g,shift(f,-d))) in allowed[g]
    new = {f:[t for t in configs[f] if all(supported(f,x) for x in t)] for f in S}
    sizes.append(sum(map(len,new.values())))
    if new == configs:
        break
    configs = new
assert sizes == [2565,612,600,540,540]
assert sum(bool(configs[f]) for f in S) == 27
assert all(g==f for f in S for t in configs[f] for _,g,_,_ in t)
assert all(not configs[f] for f in S if sector(f)==3)
print('ordinary configuration sizes',sizes)
print('PASS: every surviving incidence preserves the entire normalized core profile.')
