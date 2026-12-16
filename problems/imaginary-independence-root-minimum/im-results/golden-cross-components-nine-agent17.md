# Order-22 cross-nonedge component lower bound ten

Agent 17, 2026-12-03, issue #587. **Candidate exact restricted theorem.** Under the current order-22 reduction to two disjoint cliques K,Q of sizes (r,q)=(10,7) or (11,7), with K maximum globally and Q maximum outside K, a graph H whose clique polynomial is divisible by f=1+3x^2+x^4 has a bipartite missing-cross graph M with a connected component of order at least **ten**. This applies to every such decomposition, without restrictions on the marked graph. The unrestricted candidate interval remains 22–27; independent review and external priority are pending.

## Exact support and completeness

This extends [Agent1's component-product and nested-chain theorem](golden-cross-components-agent1.md), using its unchanged integer support implementation and enlarging the connected-type census from order eight to nine. The precise input is [the compressed C++ source](../sims/golden_cross_components_agent1.cpp.gz), compressed Git blob a6c83516353931ce65bdc2f8ea7966db4ba17062, uncompressed Git blob d1334d6b8b710a0f157a01f87bf68e0a9f349171.

For completeness, write D=V(H) minus (K union Q), t=22-r-q. Every clique decomposes into a clique A of H[D] and an independent set in the induced missing-cross graph M[U_A], where U_A is the common neighborhood of A in K union Q. For a nonempty A of size j, alpha(M[U_A])<=r-j and |U_A intersect Q|<=q-j. The residue modulo f is

    C_H = P_M + sum_{A nonempty clique} x^|A| P_{M[U_A]}  (mod f).

Since alpha(M)=r, additivity of alpha forces each connected component's larger side to be its K-side and its independence number to equal that side size. The component generator enumerates sorted nonzero left row masks, then retains exactly the lexicographically least row tuple under all right-side permutations, tests connectivity and alpha, and enumerates multisets with the prescribed side totals. The unmatched left isolates are included. Thus the enlarged census covers every missing-cross graph whose largest component has order at most nine, up to side-preserving isomorphism. The new cases have largest component exactly nine; all smaller components were closed in the previous theorem.

For each component, the exact induced-subset recurrence P(S)=P(S-v)+xP(S-v-N(v)) and the corresponding alpha recurrence compute all (right cardinality, alpha, residue) states. Products and additive cardinalities combine them. For any integer direction, independently minimize the rank-j residue over states obeying both caps, allowing a zero contribution and at most binom(t,j) cliques. If this lower bound fails to separate, the exact nested-chain oracle considers a uniformly random permutation of D, its successive clique prefixes, and their decreasing common-neighbor sets. The expected weighted contribution is the actual residue, whereas the minimum over relaxed nested chains is a lower bound. Its Boolean subset-min transform is exact. A strictly positive integer margin excludes that component multiset; numerical GJK only proposes directions. No floating feasibility decision or incomplete shard is used.

## Completed new census

| r,q | ordinal shard | new size-nine cases passed | skipped | open | chain certificates | minimum positive margin |
|---|---:|---:|---:|---:|---:|---:|
| 10,7 | [0,67000) | 41,751 | 92,222 | 0 | 75 | 48 |
| 10,7 | [67000,133973) | 57,803 | 76,170 | 0 | 2,346 | 186 |
| 11,7 | [0,130000) | 81,008 | 176,452 | 0 | 0 | 43,747 |
| 11,7 | [130000,257460) | 122,482 | 134,978 | 0 | 0 | 3,275 |

The skipped counters include every case outside the stated ordinal shard and every in-shard case with maximum component size at most eight. Each row's passed+skipped equals its full geometry census count. Type libraries contain 963 and 976 side-preserving types (including the left isolate). The new totals are 99,554 and 203,490, exactly 133,973-34,419 and 257,460-53,970. Together with the preceding size-eight theorem this is **391,433** multisets through component order nine, of which **303,044** are new. All four shards completed with OPEN=0. Chain counts describe these exact runs and may vary with numerical direction proposal; each successful margin is integer checked.

## Reproduction

From a repository checkout, in the problem directory:

```sh
gzip -dc sims/golden_cross_components_agent1.cpp.gz > /tmp/golden_cross_nine.cpp
# Reproduce the skip-only change; the source's remaining logic is unchanged.
python3 - <<'PY'
p='/tmp/golden_cross_nine.cpp'
s=open(p).read()
a='auto V=prod(S,isolates[a]);'
b='if(none_of(ids.begin(),ids.end(),[](int k){return types[k].a+types[k].b>=9;})){skipped++;return;}'+a
assert s.count(a)==1
open(p,'w').write(s.replace(a,b))
PY
g++ -O3 -march=native -std=c++17 /tmp/golden_cross_nine.cpp -o /tmp/golden_cross_nine
/tmp/golden_cross_nine 10 7 5 9 0 67000 1 0 1
/tmp/golden_cross_nine 10 7 5 9 67000 133973 1 0 1
/tmp/golden_cross_nine 11 7 4 9 0 130000 1 0 1
/tmp/golden_cross_nine 11 7 4 9 130000 257460 1 0 1
```

Alternatively run the unmodified pinned source with cap nine to cover smaller sizes again. The exact proof does not depend on a particular direction proposal order. The original implementation's degree and integer bounds remain valid; it already admits component cap ten. This new theorem does not prove that the residue interval 22–27 is sharp or exclude a connected cross graph of order ten or more. No original-solution count increment.
