"""Exact independent regression of the ZIr twin-state theorem (Python 3 + NetworkX)."""
import networkx as nx
import random


def closure_table(g):
    n = len(g)
    adj = [sum(1 << v for v in g[u]) for u in range(n)]
    allv = (1 << n) - 1
    cl = [0] * (1 << n)
    for s in range(allv, -1, -1):
        a = s
        while a:
            bit = a & -a
            a -= bit
            w = adj[bit.bit_length()-1] & (allv ^ s)
            if w and not w & (w-1):
                cl[s] = cl[s | w]
                break
        else:
            cl[s] = s
    z = [True] * (1 << n)
    for s in range(1, 1 << n):
        a = s
        while a:
            bit = a & -a
            a -= bit
            if cl[s ^ bit] & bit:
                z[s] = False
                break
    return adj, z


def dominates(s, adj):
    return all((s >> u) & 1 or a & s for u, a in enumerate(adj))


def maximal(s, z, n):
    return z[s] and all((s >> v) & 1 or not z[s | (1 << v)] for v in range(n))


def twin_classes(g):
    n = len(g)
    adj = [set(g[v]) for v in range(n)]
    unseen = set(range(n))
    classes = []
    while unseen:
        u = min(unseen)
        c = sorted(v for v in unseen if adj[u]-{v} == adj[v]-{u})
        assert all(adj[u]-{v} == adj[v]-{u} for u in c for v in c)
        unseen.difference_update(c)
        classes.append(c)
    return classes


def compress(g, classes):
    keep = sorted(v for c in classes for v in c[:3])
    mp = {v: i for i,v in enumerate(keep)}
    h = nx.relabel_nodes(g.subgraph(keep), mp, copy=True)
    reps = [[mp[v] for v in c[:3]] for c in classes]
    return h, reps


def state(s, c):
    k = sum((s >> v) & 1 for v in c)
    r = len(c)
    if r <= 3 or k == 0:
        return k
    return 3 if k == r else 2 if k == r-1 else 1


def forward(s, classes, reps):
    return sum(1 << v for c,b in zip(classes,reps) for v in b[:state(s,c)])


def reverse(t, classes, reps):
    s = 0
    for c,b in zip(classes,reps):
        k = sum((t >> v) & 1 for v in b)
        if len(c) > 3 and k:
            k += len(c)-3
        s |= sum(1 << v for v in c[:k])
    return s


def check(g):
    g = nx.convert_node_labels_to_integers(g)
    classes = twin_classes(g)
    h, reps = compress(g,classes)
    a,z=closure_table(g)
    b,zh=closure_table(h)
    mappings=0
    maxima=0
    for s in range(1<<len(g)):
        t=forward(s,classes,reps)
        assert z[s] == zh[t], ('feasibility',list(g.edges),s,t)
        assert dominates(s,a) == dominates(t,b), ('domination',s,t)
        r=reverse(t,classes,reps)
        assert z[r] == z[s] and r.bit_count() >= s.bit_count()
        if maximal(s,z,len(g)):
            assert maximal(t,zh,len(h)) and r.bit_count()==s.bit_count()
            maxima+=1
        mappings+=1
    for t in range(1<<len(h)):
        s=reverse(t,classes,reps)
        assert z[s] == zh[t]
        assert dominates(s,a) == dominates(t,b)
        assert maximal(s,z,len(g)) == maximal(t,zh,len(h))
        mappings+=1
    return mappings,maxima


def main():
    total=[0,0]
    atlas=nx.graph_atlas_g()
    for g in atlas:
        for i,k in enumerate(check(g)):
            total[i]+=k
    print('atlas graphs=%d; subset-state maps=%d; maximal sets=%d' % (len(atlas),*total),flush=True)
    rng=random.Random(61017)
    total=[0,0]
    for _ in range(160):
        k=rng.randrange(1,7)
        q=nx.gnp_random_graph(k,rng.choice([.2,.4,.7]),seed=rng)
        g=nx.Graph(); classes=[]
        for v in range(k):
            size=rng.randrange(1,min(7,13-len(g)-(k-v-1))+1)
            c=list(range(len(g),len(g)+size));classes.append(c);g.add_nodes_from(c)
            if rng.randrange(2):
                g.add_edges_from((u,w) for u in c for w in c if u<w)
        for i,j in q.edges:
            g.add_edges_from((u,v) for u in classes[i] for v in classes[j])
        for i,x in enumerate(check(g)):
            total[i]+=x
    print('160 expanded twin quotients; subset-state maps=%d; maximal sets=%d: PASS' % tuple(total))


if __name__=='__main__':
    main()
