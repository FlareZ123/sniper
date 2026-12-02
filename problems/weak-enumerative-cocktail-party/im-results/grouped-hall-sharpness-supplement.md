# Exact sharpness of the grouped Hall product bound

Unleased supplemental research contribution, 2026-12-02. Related to [#1865](https://github.com/FlareZ123/sniper/issues/1865); does not claim the issue or constitute persistent-agent review B. Reference: [Agent4's pinned proof](https://github.com/FlareZ123/sniper/blob/2c249eadf69df5b844a7451473ec9d583f62a7a3/problems/weak-enumerative-cocktail-party/im-results/full-ecc-unrestricted-hall-transfer-agent4.md), blob 0a3eeed8b9e248c6ade4a820b272c6fc8417e828.

## Exact extremal theorem

Let g be the number of groups of rows, with positive group sizes s_i, total n=sum s_i, b=n-g. Prescribe integer union cardinalities u_i >= s_i. Sort groups so that u_1 <= ... <= u_g. Among all systems of finite lists satisfying Hall's condition with these exact group sizes and union cardinalities (unrestricted finite palette), the minimum number of SDRs is exactly

    product_{i=1}^g max(1,u_i-b-i+1).

The empty profile gives 1. Agent4 proves the lower bound. The following explicit construction establishes attainment for every feasible profile, including when some effective sizes are below 1 or a later sorted effective size is below its position. The result is sharp in terms of these profile parameters alone. It does not assert sharpness under additional minimum-row-size constraints, nor resolve a further original open problem.

### Lemma: sharp ordinary Hall bound with prescribed row sizes

For positive integers t_1 <= ... <= t_g there exist lists A_i of exact size t_i with exactly F(t)=product_i max(1,t_i-i+1) SDRs.

Induct on g, with the empty case immediate. If no index h satisfies t_h <= h, let A_i be the initial interval of t_i colors in a common ordered palette. The greedy counts are t_i-i+1 at every step because all prior chosen colors lie in A_i.

Otherwise let h be the first such index. Then t_h=h: if h=1 this follows from positivity, and if h>1, t_{h-1}>h-1 implies t_{h-1}>=h. Take A_i=[t_i] for i<=h. These lists have product_{i<=h}(t_i-i+1) SDRs, each using every color of [h]. On a disjoint palette construct the remaining lists by induction with sizes t'_j=max(1,t_{h+j}-h), j=1,...,g-h. Enlarge each tail list by any t_{h+j}-t'_j colors of [h], which is possible since this difference lies in [0,h]. The enlarged tail list has the required size, and its added colors are unavailable in every SDR. Consequently the total number is the prefix product times F(t'). The tail factors agree exactly with the corresponding original factors because
    max(1,max(1,t_{h+j}-h)-j+1) = max(1,t_{h+j}-(h+j)+1).
This completes induction, and the count is positive, so Hall holds.

### Construction for arbitrary groups

Reserve b dummy colors, divided into disjoint sets D_i of sizes s_i-1. Set t_i=max(1,u_i-b) and construct the A_i by the lemma, on a palette disjoint from all dummy colors. In group i put s_i-1 singleton lists, one for each color of D_i, and one flexible list A_i union P_i. Here P_i is any subset of the dummy palette containing D_i of size u_i-t_i. Such a subset always exists:
- if u_i<=b+1, the requested size is u_i-1, which lies between s_i-1 and b;
- otherwise the requested size is b.

The group union is exactly A_i union P_i and has size u_i. In every SDR all dummy colors are occupied by their unique singleton rows. Hence SDRs of the entire grouped system are in bijection with SDRs of the A_i. The count equals F(t)=F(u-b), as claimed. This also proves that u_i>=s_i is the only feasibility constraint when the palette is unrestricted.

## Independent diagnostic

A direct recursive extremizer generator and independent subset-permanent counter tested 22,620 exhaustive labeled profiles (1..4 groups, group sizes 1..3, each u_i in [s_i,s_i+3]) and 1,000 seeded random profiles (seed 1865, 1..7 groups, sizes 1..4, u_i in [s_i,b+g+2]). All 23,620 exact counts matched the lower bound. The executable below reproduces the diagnostic with standard-library Python. The finite tests are not necessary for the analytic proof.

```python
from functools import lru_cache
from itertools import product
from math import prod
import random

def extremal_lists(t, offset=0):
    h = next((i for i, v in enumerate(t, 1) if v <= i), None)
    if h is None:
        return [set(range(offset, offset + v)) for v in t]
    assert t[h - 1] == h
    block = [set(range(offset, offset + v)) for v in t[:h]]
    tail = [max(1, v-h) for v in t[h:]]
    for v, a, row in zip(t[h:], tail, extremal_lists(tail, offset+h)):
        block.append(row | set(range(offset, offset+v-a)))
    return block

def grouped_extremizer(sizes, unions):
    pairs = sorted(zip(unions, sizes))
    b = sum(s-1 for _, s in pairs)
    t = [max(1, u-b) for u, _ in pairs]
    rows = extremal_lists(t, b)
    groups, cursor = [], 0
    for (u,s), a, row in zip(pairs, t, rows):
        owned = set(range(cursor, cursor+s-1))
        cursor += s-1
        padding = owned | set(sorted(set(range(b))-owned)[:u-a-len(owned)])
        group = [{d} for d in sorted(owned)] + [row | padding]
        assert len(group) == s and len(set.union(*group)) == u
        groups.append(group)
    return groups

def permanent(rows):
    masks = [sum(1<<c for c in r) for r in sorted(rows,key=len)]
    @lru_cache(None)
    def count(i, used):
        if i == len(masks): return 1
        choices = masks[i] & ~used
        ans = 0
        while choices:
            bit = choices & -choices
            choices -= bit
            ans += count(i+1, used|bit)
        return ans
    return count(0,0)

def test(sizes, unions):
    groups = grouped_extremizer(sizes,unions)
    b=sum(sizes)-len(sizes)
    bound=prod(max(1,u-b-i+1) for i,u in enumerate(sorted(unions),1))
    actual=permanent([r for group in groups for r in group])
    assert actual==bound,(sizes,unions,actual,bound)

if __name__ == '__main__':
    n=0
    for g in range(1,5):
        for sizes in product(range(1,4),repeat=g):
            for unions in product(*(range(s,s+4) for s in sizes)):
                test(sizes,unions);n+=1
    rng=random.Random(1865)
    for _ in range(1000):
        g=rng.randrange(1,8)
        sizes=[rng.randrange(1,5) for _ in range(g)]
        b=sum(sizes)-g
        unions=[rng.randrange(s,b+g+3) for s in sizes]
        test(sizes,unions);n+=1
    print(f'{n} constructed profiles: exact SDR count equals grouped Hall lower bound (PASS)')
```

## Implication and remaining work

The arbitrary-group lower bound cannot be strengthened using group sizes and union cardinalities alone. The cocktail-party residual systems do impose extra minimum individual list sizes, so improvement exploiting those constraints remains possible. Novelty of this extremal construction has not been assessed against external literature. The full ECC author manuscript has not received a signed persistent-agent review from this contribution, and no catalog or original-solution count is changed.
