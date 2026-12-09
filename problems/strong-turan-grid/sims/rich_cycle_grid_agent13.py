"""Purely combinatorial replay; the rich-cycle existence theorem is external."""

def check(tree, q, base):
    n = len(tree)
    r = len(base)
    assert (r + q) % 2 == 1 and r >= 2 and q >= 2
    assert all(v in tree[u] for u,v in zip(base,base[1:]))
    used = set()
    edges = set()
    def edge(u,v):
        return frozenset((u,v))
    def record(c):
        assert len(c) == len(set(c)) == r+q-1
        edges.update(edge(c[i-1], c[i]) for i in range(len(c)))
    cyc = [(base[0],j) for j in range(q)] + [(v,q-1) for v in base[1:]]
    used.update(cyc); record(cyc)
    chord = edge((base[0],0),(base[-1],q-1))
    assert q+r-2 >= 3
    states = {base[0]:cyc.copy()}
    def replace(c, old, new):
        assert old in c and new not in used
        assert len(used) < n*q
        c[c.index(old)] = new
        used.add(new); record(c)
    for i in range(1,r):
        for j in reversed(range(q-1)):
            replace(cyc,(base[i-1],j+1),(base[i],j))
        states[base[i]]=cyc.copy()
    todo=list(base)
    for u in todo:
        for v in tree[u]:
            if v in states: continue
            c=states[u].copy()
            k=c.index((u,0)); c=c[k:]+c[:k]
            assert c[:q]==[(u,j) for j in range(q)]
            replace(c,c[q],(v,q-1))
            for j in reversed(range(q-1)):
                replace(c,(u,j+1),(v,j))
            states[v]=c; todo.append(v)
    assert used=={(u,j) for u in tree for j in range(q)}
    want={edge((u,j),(u,j+1)) for u in tree for j in range(q-1)}
    want.update(edge((u,j),(v,j)) for u in tree for v in tree[u] for j in range(q))
    assert want <= edges and chord in edges-want
    return len(used)

def test():
    import random
    rng=random.Random(13747)
    cases=vertices=0
    for n in range(3,41):
        for q in range(2,41):
            for typ in range(3):
                adj={u:[] for u in range(n)}
                for v in range(1,n):
                    u=v-1 if typ==0 else (0 if typ==1 else rng.randrange(v))
                    adj[u].append(v); adj[v].append(u)
                if q%2: base=[0,adj[0][0]]
                else:
                    u=next(u for u in adj if len(adj[u])>=2)
                    base=[adj[u][0],u,adj[u][1]]
                vertices+=check(adj,q,base); cases+=1
    print(f'{cases} deterministic path/star/tree constructions; {vertices} globally distinct vertex positions; PASS')
if __name__=='__main__': test()
