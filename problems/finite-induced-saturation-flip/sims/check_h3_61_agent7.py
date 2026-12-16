"""Independent exact two-shore certificate replay for a 61-vertex H_3 host.

Exclusion enumerates ordered independent U-images, with exact partial
W-signature class capacities, then independent W-transversals.  No generic
induced-embedding search, random search, graph package, or solver is used.
All 1830 unordered host-pair toggles receive a literal 13-label witness.
"""
import itertools
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parent
DATA = ROOT.parent / 'im-results' if ROOT.name == 'sims' else ROOT


def main():
    start = time.monotonic()
    data = json.loads((DATA / 'h3_61_certificate_agent7.json').read_text())
    assert data['parameter_r'] == 3 and data['target_order'] == 13
    assert data['vertex_order'] == ['u1','u2','u3','u4','u5','u6',
                                    'w0','w1','w2','w3','w4','w5','w6']
    n = data['host_order']
    assert n == 61
    distances = set(data['distances'])
    assert distances == {2,7,8,11,12,14,15,17,20}
    allv = (1 << n) - 1
    rows = [sum(1 << j for j in range(7)
                if (j < i if i % 2 == 0 else j >= i)) for i in range(1,7)]
    signatures = [sum(1 << i for i in range(6) if rows[i] >> j & 1)
                  for j in range(7)]
    assert len(set(signatures)) == 7 and 0 not in signatures

    def adj(x,y):
        return x != y and min((x-y)%n,(y-x)%n) in distances

    g = [sum(1 << y for y in range(n) if adj(x,y)) for x in range(n)]
    anti = [allv ^ g[x] ^ (1 << x) for x in range(n)]

    def target(x,y):
        if x > y:
            x,y = y,x
        return x < 6 <= y and bool(rows[x] >> (y-6) & 1)

    def check_literal(image,a,b):
        assert len(image) == 13 and len(set(image)) == 13
        assert all(0 <= x < n for x in image)
        assert a in image and b in image
        for i,j in itertools.combinations(range(13),2):
            x,y = image[i],image[j]
            assert (adj(x,y) ^ ({x,y} == {a,b})) == target(i,j)

    witnesses = {int(d):tuple(f) for d,f in data['toggle_witnesses'].items()}
    assert set(witnesses) == set(range(1,31))
    for d,image in witnesses.items():
        check_literal(image,0,d)
    for a,b in itertools.combinations(range(n),2):
        raw = (b-a)%n
        d = min(raw,n-raw)
        sign = 1 if raw == d else -1
        image = tuple((a+sign*x)%n for x in witnesses[d])
        check_literal(image,a,b)

    # U-roles are labeled.  Every embedding can be translated to u1=0.
    # The role order is fixed for efficiency, with no target quotienting.
    order = [0,5,2,3,1,4]
    partial_groups = []
    mask = 0
    for role in order:
        mask |= 1 << role
        groups = {}
        for j,sig in enumerate(signatures):
            groups.setdefault(sig & mask,[]).append(j)
        partial_groups.append(list(groups.values()))
    counts = {'U_prefix_nodes':[0]*7, 'full_ordered_U':0,
              'W_transversal_nodes':0, 'target_embeddings':0}

    def wrec(ds,left):
        counts['W_transversal_nodes'] += 1
        if not left:
            counts['target_embeddings'] += 1
            raise AssertionError('H_3 embeds in the unchanged host')
        role = min(left,key=lambda j:ds[j].bit_count())
        candidates = ds[role]
        rem = [j for j in left if j != role]
        while candidates:
            bit = candidates & -candidates
            candidates -= bit
            w = bit.bit_length()-1
            nxt = [ds[j] & anti[w] if j in rem else ds[j] for j in range(7)]
            if all(nxt[j] for j in rem):
                wrec(nxt,rem)

    def urec(depth,candidates,ds):
        counts['U_prefix_nodes'][depth] += 1
        if depth == 6:
            counts['full_ordered_U'] += 1
            wrec(ds,list(range(7)))
            return
        role = order[depth]
        choices = 1 if depth == 0 else candidates
        while choices:
            bit = choices & -choices
            choices -= bit
            u = bit.bit_length()-1
            nxt = [(ds[j] & (g[u] if rows[role] >> j & 1 else anti[u]))
                   for j in range(7)]
            # Equal partial signatures give identical classes.  Distinct
            # signatures give disjoint classes.  A class must accommodate
            # every W-role assigned to it, even before W-independence.
            if any(nxt[group[0]].bit_count() < len(group)
                   for group in partial_groups[depth]):
                continue
            urec(depth+1,candidates & anti[u],nxt)

    urec(0,allv,[allv]*7)
    assert counts['target_embeddings'] == 0
    result = {'target':'H_3','target_order':13,'biadjacency_rows':rows,
              'W_signatures':signatures,'host_order':n,
              'distances':sorted(distances),'host_degree':g[0].bit_count(),
              'toggle_orbits':30,'actual_host_pairs':n*(n-1)//2,
              'literal_adjacency_comparisons':78*(30+n*(n-1)//2),
              'exclusion':counts,'seconds':time.monotonic()-start,'status':'PASS'}
    (DATA / 'h3_61_replay_agent7.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__ == '__main__':
    main()
