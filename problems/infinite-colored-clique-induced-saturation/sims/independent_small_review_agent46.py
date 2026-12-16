"""Independent checks of finite foundations, using no cut enumeration.

Burnside counts use all vertex/color permutations. Gadget obstructions use a
direct target-to-(old vertex / root / fresh class) CSP, independently of the
author's cut/subembedding routines. Only representative generation and the
explicit variable-gadget witnesses are imported from the reviewed source.
"""
from collections import Counter
from itertools import combinations, permutations
import json
import time
from pathlib import Path
import color3_small as author


def burnside_surjective(n):
    edges = list(combinations(range(n), 2))
    index = {e:i for i,e in enumerate(edges)}
    total = 0
    group_size = 0
    for perm in permutations(range(n)):
        edge_map = [index[tuple(sorted((perm[i],perm[j])))] for i,j in edges]
        used = set()
        lengths = []
        for i in range(len(edges)):
            if i in used:
                continue
            j = i
            length = 0
            while j not in used:
                used.add(j)
                length += 1
                j = edge_map[j]
            lengths.append(length)
        for sigma in permutations(range(3)):
            ways = {0:1}
            for length in lengths:
                choices = []
                for c in range(3):
                    x = c
                    mask = 0
                    for _ in range(length):
                        mask |= 1 << x
                        x = sigma[x]
                    if x == c:
                        choices.append(mask)
                updated = Counter()
                for mask,count in ways.items():
                    for option in choices:
                        updated[mask | option] += count
                ways = updated
            total += ways.get(7, 0)
            group_size += 1
    assert total % group_size == 0
    return total // group_size


def direct_obstruction(word, n, actual, root, repeats, cross, crossing):
    """Whether H embeds in gadget, or in a freely completed old side.

    OLD=-1 may be used arbitrarily often, representing distinct old vertices.
    Old-old and old-root pair colors are free, so every true crossing copy
    yields this CSP; a negative answer is a sound safe-gluing certificate.
    """
    h = [[-1]*n for _ in range(n)]
    for (i,j),c in zip(combinations(range(n),2),word):
        h[i][j] = h[j][i] = c
    fresh = tuple(i for i in range(n) if i not in root)
    domain = fresh + tuple(root) + ((-1,) if crossing else ())
    assignments = []

    def pair_allowed(i,j,x,y):
        if x == -1 or y == -1:
            other = y if x == -1 else x
            return other == -1 or other in root or h[i][j] == cross[other]
        if x == y:
            return x not in root and h[i][j] == repeats[x]
        c = actual if x in root and y in root else h[x][y]
        return h[i][j] == c

    def visit(i, has_old, has_fresh):
        if i == n:
            return not crossing or (has_old and has_fresh)
        for x in domain:
            if x in root and x in assignments:
                continue
            if all(pair_allowed(i,j,x,y) for j,y in enumerate(assignments)):
                assignments.append(x)
                if visit(i+1,has_old or x == -1,has_fresh or x in fresh):
                    return True
                assignments.pop()
        return False
    return visit(0,False,False)


def independent_constant(word,n,a,b):
    edges = list(combinations(range(n),2))
    for root,color in zip(edges,word):
        if color != b:
            continue
        fresh = tuple(i for i in range(n) if i not in root)
        for repeat in range(3):
            repeats = dict.fromkeys(fresh,repeat)
            if direct_obstruction(word,n,a,root,repeats,{},False):
                continue
            for crossing in range(3):
                cross = dict.fromkeys(fresh,crossing)
                if not direct_obstruction(word,n,a,root,repeats,cross,True):
                    return root,repeat,crossing
    return None


def main():
    started = time.monotonic()
    result = {"burnside":{},"transitions":Counter(),"remaining":[]}
    for n in (3,4,5):
        reps = list(author.representatives(n))
        orbit_count = burnside_surjective(n)
        assert orbit_count == len(reps)
        result['burnside'][n] = orbit_count
        for word in reps:
            for a,b in permutations(range(3),2):
                result['transitions']['total'] += 1
                if independent_constant(word,n,a,b) is not None:
                    result['transitions']['direct_constant'] += 1
                    continue
                variable = author.variable_fix(word,n,a,b)
                if variable is None:
                    result['remaining'].append([n,''.join(map(str,word)),a,b])
                    continue
                root,rep,cr = variable
                fresh = tuple(i for i in range(n) if i not in root)
                repeats = dict(zip(fresh,rep))
                cross = dict(zip(fresh,cr))
                assert not direct_obstruction(word,n,a,root,repeats,cross,False)
                assert not direct_obstruction(word,n,a,root,repeats,cross,True)
                result['transitions']['direct_variable_certificate'] += 1
        print('order',n,'Burnside',orbit_count,'cumulative',dict(result['transitions']),flush=True)
    expected = {(3,'012'),(4,'000012'),(4,'001112'),(5,'0000011220'),(5,'0000011221')}
    assert {(n,w) for n,w,a,b in result['remaining']} == expected
    result['seconds'] = round(time.monotonic()-started,3)
    result['transitions'] = dict(result['transitions'])
    # The complete result is printed to stdout; redirect it to retain a replay log.
    print(json.dumps(result,indent=2),flush=True)
    print('PASS: independent Burnside census and direct CSP finite gadget audit',flush=True)


if __name__ == '__main__':
    main()
