"""Exact standard-library replay for cubic Paley path-cut certificates.

Two-shore exclusion is independent of the discovery embedding engine.
Only three multiplicative pair representatives are needed; every actual
host pair is also checked after affine transport of those three maps.
"""
import itertools
import json
from math import isqrt
from pathlib import Path
import sys
import time

ROOT = Path(__file__).parent
DATA = ROOT.parent / 'im-results' if ROOT.name == 'sims' else ROOT


def check(path):
    start = time.monotonic()
    data = json.loads(path.read_text())
    r = data['parameter_r']
    m = 2*r
    t = 2*m+1
    n = data['host_order']
    assert data['target_order'] == t
    assert data['vertex_order'] == ([f'u{i}' for i in range(1,m+1)] +
                                    [f'w{j}' for j in range(m+1)])
    assert n > 3 and all(n%d for d in range(2,isqrt(n)+1))
    assert n%6 == 1
    cubes = {pow(x,3,n) for x in range(1,n)}
    ds = set(data['distances'])
    assert len(cubes) == (n-1)//3 and n-1 in cubes
    assert cubes == ds | {n-d for d in ds}
    reps = data['multiplicative_pair_representatives']
    assert len(reps) == 3
    cosets = [{a*c%n for c in cubes} for a in reps]
    assert set.union(*cosets) == set(range(1,n))
    assert sum(map(len,cosets)) == n-1
    affine = {a*c%n:(a,c) for a in reps for c in cubes}
    allv = (1 << n)-1
    rows = [sum(1 << j for j in range(m+1)
                if (j < i if i%2 == 0 else j >= i)) for i in range(1,m+1)]
    signatures = [sum(1 << i for i in range(m) if rows[i] >> j & 1)
                  for j in range(m+1)]
    assert len(set(signatures)) == m+1 and 0 not in signatures
    g = [sum(1 << y for y in range(n) if (x-y)%n in cubes) for x in range(n)]
    anti = [allv ^ g[x] ^ (1 << x) for x in range(n)]
    target_pairs = [(i,j,i < m <= j and bool(rows[i] >> (j-m) & 1))
                    for i,j in itertools.combinations(range(t),2)]

    def check_literal(image,a,b):
        assert len(image) == t and len(set(image)) == t
        assert all(0 <= x < n for x in image)
        assert a in image and b in image
        for i,j,want in target_pairs:
            x,y = image[i],image[j]
            flip = (x == a and y == b) or (x == b and y == a)
            assert bool(g[x] >> y & 1) ^ flip == want

    witnesses = {int(d):tuple(f) for d,f in data['toggle_witnesses'].items()}
    for rep in reps:
        check_literal(witnesses[rep],0,rep)
    for a,b in itertools.combinations(range(n),2):
        rep,c = affine[(b-a)%n]
        image = tuple((a+c*x)%n for x in witnesses[rep])
        check_literal(image,a,b)
    print(json.dumps({'phase':'all_literal_toggles_passed','r':r,'host_order':n,
                      'pairs':n*(n-1)//2,'seconds':time.monotonic()-start}),flush=True)

    # Highest-degree U-roles first. Every U-role remains labeled.
    order = sorted(range(m),key=lambda i:(-rows[i].bit_count(),i))
    assert order[0] == 0 and order[1] == m-1
    # Affine automorphisms normalize (u1,u_m) to (0,a), where a is
    # one of the two noncube coset representatives.  Both U-roles
    # are independent, so their difference cannot lie in C.
    noncube_reps = [a for a in reps if a not in cubes]
    assert len(noncube_reps) == 2
    second_choices = sum(1 << a for a in noncube_reps)
    groups_at_depth = []
    mask = 0
    for role in order:
        mask |= 1 << role
        groups = {}
        for j,sig in enumerate(signatures):
            groups.setdefault(sig & mask,[]).append(j)
        groups_at_depth.append([(group[0],len(group)) for group in groups.values()])
    counts = {'U_prefix_nodes':[0]*(m+1), 'full_ordered_U':0,
              'W_transversal_nodes':0,'target_embeddings':0}

    def wrec(domains,left):
        counts['W_transversal_nodes'] += 1
        if not left:
            counts['target_embeddings'] += 1
            raise AssertionError('target embeds in unchanged host')
        role = min(left,key=lambda j:domains[j].bit_count())
        candidates = domains[role]
        rem = [j for j in left if j != role]
        while candidates:
            bit = candidates & -candidates
            candidates -= bit
            w = bit.bit_length()-1
            nxt = list(domains)
            ok = True
            for j in rem:
                nxt[j] &= anti[w]
                if not nxt[j]:
                    ok = False
                    break
            if ok:
                wrec(nxt,rem)

    def urec(depth,candidates,domains):
        counts['U_prefix_nodes'][depth] += 1
        if depth == m:
            counts['full_ordered_U'] += 1
            wrec(domains,list(range(m+1)))
            return
        role = order[depth]
        choices = (1 if depth == 0 else candidates & second_choices
                   if depth == 1 else candidates)
        while choices:
            bit = choices & -choices
            choices -= bit
            u = bit.bit_length()-1
            nxt = [domains[j] & (g[u] if rows[role] >> j & 1 else anti[u])
                   for j in range(m+1)]
            if any(nxt[j].bit_count() < multiplicity
                   for j,multiplicity in groups_at_depth[depth]):
                continue
            urec(depth+1,candidates & anti[u],nxt)

    urec(0,allv,[allv]*(m+1))
    assert counts['target_embeddings'] == 0
    result = {'target':f'H_{r}','target_order':t,'biadjacency_rows':rows,
              'W_signatures':signatures,'U_role_order':order,'normalized_second_U_images':noncube_reps,'host_order':n,
              'distances':sorted(ds),'host_degree':g[0].bit_count(),
              'multiplicative_pair_representatives':reps,
              'actual_host_pairs':n*(n-1)//2,
              'literal_adjacency_comparisons':len(target_pairs)*(3+n*(n-1)//2),
              'exclusion':counts,'seconds':time.monotonic()-start,'status':'PASS'}
    output = path.with_name(path.name.replace('_certificate_','_replay_'))
    output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2),flush=True)


if __name__ == '__main__':
    paths = [Path(p) for p in sys.argv[1:]] or [DATA/'h4_cubic193_certificate_agent7.json']
    for path in paths:
        check(path)
