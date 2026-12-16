"""Integer-only exact certificate for diameter 55 of C(13,4), using fan theorem."""
from base64 import b64decode
from itertools import combinations
from math import comb
N,D,K=13,100,36
A={(0,2,4),(0,2,5),(0,2,6),(0,8,10),(0,8,11),(1,6,12),(1,7,11),(1,7,12),(1,8,10),(1,8,11),(1,8,12),(2,4,12),(2,5,12),(2,6,12),(2,7,11),(2,7,12),(2,8,10),(2,8,11),(3,5,11),(3,5,12),(3,6,10),(3,6,11),(3,6,12),(3,7,9),(3,7,10),(3,7,11),(3,7,12),(3,8,10),(3,8,11),(4,6,10),(4,6,11),(4,7,9),(4,7,10),(5,7,9),(5,7,10),(8,10,12)}
B={(0,2,10),(0,2,11),(0,3,9),(0,3,10),(0,3,11),(0,4,9),(0,4,10),(0,4,11),(0,5,9),(0,5,10),(0,6,8),(0,6,9),(1,3,9),(1,3,10),(1,4,7),(1,4,8),(1,4,9),(1,5,7),(1,5,8),(1,5,9),(1,6,8),(1,6,9),(2,4,6),(2,4,7),(2,4,8),(2,4,9),(2,5,7),(4,10,12),(5,9,11),(5,9,12),(5,10,12),(6,8,11),(6,8,12),(6,9,11),(6,9,12),(7,9,11)}
ENCODED="xsbGxsjIyMjGvKhoxri0xrhmxsTGxmTGxF5ixmICyGRiAAIAyMbGyMjIxsa8xsLAyMbGmnIoxI4oAmQAAgACAMbGyMjIxqC+uFwEioIgAggAAgICAsDGvFYCyGoEAAYAAAIAAMZmAlgCAmACVgIArsAAYgAAAgAAYChKxr5gXGRPxqRoFWK+WkAyxmBRMAAAAgICAEBqxjhfGTRgAgICrDYCAgICAgICAmw8Dg4Isk4CAgICTQIpAsZmBAICAiwCAgICrKoCSAIAAggCYGrIsltexsaiUkDGYgICAAACAgJiqmtYQkLIYQIAAgIMAwITwhICAgIUAgIYWgCddgAYAAACCgLGxmxiYsZZAgIAAAIOEB5iAgICRAYCDBZkAkxiAgICAgIMBgICAgBQFAJkAl4AAAACAABYWlZSBE5eAgQCHAxYZsjGyMhgwICOxqhqAsatxsZmAsa8fiwCxpQlAgAAAAAAAKyGlJhoAm5YEAwCxE4CAgICSAJAAnJkGhwCnDoCAgICdAJwAsZkAhAEAnICJAICYqoCSgIABgAAxmKIfhIAiGgeAgKaCgQCAAAAAAAAWEMCAgJYHQ4CAgkkCBgCXAIYAiwCAwICPjYnGAICAgICAgBCWAICAiIPGAJWAAACAAAIAgICSAICBhRaAgICBAICAAAMZGIODgICHgJoAkwCEgAIAggKEHByAgIKBAISIBBgeH7Iusi8vllQYAJacCQCBB4CAiwsAhQYAgICYzcCDmIHAltLAgMQAggCAhZxVgIsAgICAgICAgsCAgACAAACAgYCSgIrPCRqDgIIAgIYAgICQgICAgICFgICAgICAgICYnpkAgJAAgICAgICGAICAgQCCFhmAgJCAgJmJCJWvITGpMbGdFcCUmYCAgICAgkAAgIOAhISJgICJgICSgIPUAICZAAAZMhJTwgCEQICWgoSBwIAAgJ2Z2KxxlIhTgIcwGCEocaPyJ3IyAJPAgICDgRuCBwHFAJZY37GyMhwpmhiZB7GxsSkqojGnsbIuMbGxmzGxmRkvHDIyMa6xsbGxmIA"
def separated(t): return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2
def intertwines(a,b): return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]
for T in (A,B):
    assert len(T)==K and all(separated(t) for t in T)
    assert not any(intertwines(a,b) for a,b in combinations(T,2))
assert not A&B
raw=b64decode(ENCODED,validate=True)
assert len(raw)==comb(N-1,5) and max(raw)<=2*D
z=dict(zip(combinations(range(1,N),5),(v-D for v in raw),strict=True))
def weight(s): return z.get(s,0)
def potential(T):
    cells=[s for s in combinations(range(N),5) if all(not separated(t) or t in T for t in combinations(s,3))]
    assert len(cells)==comb(N-3,2)
    return sum(map(weight,cells))
wA,wB=potential(A),potential(B)
assert wB-wA==54*D
tr=[t for t in combinations(range(N),3) if separated(t)]
idx={t:i for i,t in enumerate(tr)}
conf=[0]*len(tr)
pos=[0]*len(tr)
for s in combinations(range(N),6):
    even,odd=idx[s[::2]],idx[s[1::2]]
    delta=sum((-1)**i*weight(s[:i]+s[i+1:]) for i in range(6))
    assert abs(delta)<=D
    conf[even]|=1<<odd
    conf[odd]|=1<<even
    # Removing even and inserting odd changes the full chain by +boundary(s).
    if delta==D: pos[odd]|=1<<even
    if delta==-D: pos[even]|=1<<odd
assert sum(m.bit_count() for m in pos)==286
a,b=(sum(1<<idx[t] for t in T) for T in (A,B))
# A path of length <=54 must have exactly 54 steps, each of potential gain D.
# In layer k, at least |B\T| steps are still needed, so prune when this exceeds 54-k.
layer={a}
sizes=[1]
for k in range(1,55):
    next_layer=set()
    for s in layer:
        for i,positive_removals in enumerate(pos):
            if not positive_removals: continue
            h=s&conf[i]
            if h and not h&(h-1) and h&positive_removals:
                t=(s^h)|(1<<i)
                if (b&~t).bit_count()<=54-k: next_layer.add(t)
    assert b not in next_layer
    layer=next_layer
    sizes.append(len(layer))
    if not layer: break
assert sizes==[1,10,52,187,517,1163,2208,3629,5248,6771,7915,8511,8584,8277,7696,6903,6006,5096,4222,3404,2661,2021,1442,982,639,399,244,146,87,44,25,14,9,5,3,1,0]
assert not layer
upper=2*K-(6*K+N-1)//N
assert upper==55
assert max(sum(v in t for t in A|B) for v in range(N))==17
print("scaled potential difference:",wB-wA,"saturated oriented circuits:",sum(m.bit_count() for m in pos),"states by layer:",sizes,"diameter:",upper)
