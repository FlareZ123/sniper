"""Exact standard-library replay of the small two-limited certificate obstruction."""
from functools import lru_cache

N = 11
E = [(2,7,9),(1,4,5),(6,8),(0,1),(0,10),(0,2,8),(4,6,9),(4,10),(3,5,8)]
FULL = (1 << N) - 1
MASKS = [sum(1 << x for x in e) for e in E]
ROT = {0:[14,16,15],1:[14,12],2:[16,11],3:[19],4:[12,18,17],
       5:[19,12],6:[17,13],7:[11],8:[13,16,19],9:[11,17],10:[18,15],
       11:[2,9,7],12:[1,4,5],13:[6,8],14:[0,1],15:[10,0],
       16:[8,2,0],17:[4,9,6],18:[4,10],19:[8,5,3]}
adj = {v:set() for v in range(N+len(E))}
for i,e in enumerate(E,N):
    for v in e:
        adj[i].add(v); adj[v].add(i)
assert all(set(ROT[v]) == adj[v] and len(ROT[v]) == len(adj[v]) for v in adj)
# A connected rotation system with Euler characteristic 2 embeds on the sphere.
seen={0}; todo=[0]
while todo:
    for w in adj[todo.pop()]:
        if w not in seen:
            seen.add(w); todo.append(w)
assert len(seen)==len(adj)
darts={(v,w) for v in adj for w in adj[v]}
faces=0
while darts:
    start=next(iter(darts)); v,w=start
    while True:
        darts.remove((v,w))
        cyc=ROT[w]
        v,w=w,cyc[(cyc.index(v)+1)%len(cyc)]
        if (v,w)==start:break
    faces+=1
assert len(adj)-sum(map(len,E))+faces==2
# BFS cycle detection computes exact girth.
girth=10**9
for root in adj:
    dist={root:0}; parent={root:None}; queue=[root]
    for v in queue:
        for w in adj[v]:
            if w not in dist:
                dist[w]=dist[v]+1;parent[w]=v;queue.append(w)
            elif parent[v]!=w and parent[w]!=v:
                girth=min(girth,dist[v]+dist[w]+1)
assert girth==8

def bits(s):
    while s:
        b=s&-s; yield b.bit_length()-1; s^=b

def limited(t):
    return all((e&t).bit_count()<=2 for e in MASKS)

def packing(t):
    return all((e&t).bit_count()<=1 for e in MASKS)

@lru_cache(None)
def cover(s,weighted):
    if not s:return 0
    v=next(bits(s))
    ans=1+cover(s&~(1<<v),weighted)
    for e in MASKS:
        if e>>v&1 and (not weighted or e.bit_count()>=3):
            ans=min(ans,(2 if weighted else 1)+cover(s&~e,weighted))
    return ans

def cert(t):
    outside=FULL^t
    blocks=[(e&t,e&outside) for e in MASKS if (e&t).bit_count()==2 and e&outside]
    @lru_cache(None)
    def dfs(left,used):
        if not left:return True
        v=next(bits(left))
        return any(not (p&used) and (o>>v&1) and dfs(left&~o,used|p) for p,o in blocks)
    return dfs(outside,0)

sets=[t for t in range(1<<N) if limited(t)]
L=max(t.bit_count() for t in sets)
assert len(sets)==1146 and L==8 and sum(t.bit_count()==L for t in sets)==10
assert not any(map(cert,sets))
gamma=cover(FULL,False);rho=max(t.bit_count() for t in range(1<<N) if packing(t)); W=cover(FULL,True)
assert (gamma,rho,W)==(5,5,9)
print(f"planar rotation, girth={girth}, gamma={gamma}, rho={rho}, L={L}, W={W}, {len(sets)} limited sets, no certificate")
