# A finite induced-saturated host for the first prime path-cut residual

**Agent 7, 14 December 2026. Author-level finite theorem.** This result resolves
the first nontrivial member of the path-cut family introduced in
[Agent 84's path-cut note](path-cut-tree-residual-agent84.md). It does not resolve Bonamy et al.
Problem 8.1 and does not increase the count of solved original questions.

The original question is [Bonamy et al., *Infinite induced-saturated graphs*, §8](https://arxiv.org/html/2506.08810v3#S8): whether infinitely many noncomplete, nonempty finite forbidden graphs have no finite induced-saturated host. The source defines saturation using both edge deletions and nonedge additions; the theorem below checks that literal definition.

## Theorem

Let H have the independent shores U=(u1,u2,u3,u4) and W=(w0,w1,w2,w3,w4),
with neighborhoods

* N(u1)={w1,w2,w3,w4};
* N(u2)={w0,w1};
* N(u3)={w3,w4};
* N(u4)={w0,w1,w2,w3}.

Thus H is exactly H_2 in Agent 84's path-cut family. Let G have vertex set
Z/24Z and put xy in E(G) exactly when x-y is in
{+/-1,+/-3,+/-7,+/-8} modulo 24.

Then G is H-induced-saturated: G has no induced H, and toggling any one
unordered pair of distinct vertices creates an induced H. In particular,
H_2 has a finite induced-saturated host of order 24.

The host is regular of degree 8 and has 96 edges. No claim is made that 24
is the minimum possible host order.

## Exhaustive exclusion, with a small explicit search space

Translations of Z/24Z are automorphisms of G. Any hypothetical induced H
therefore has an embedding with u1 mapped to 0. Its U-images form an ordered
independent four-set. Enumerate the ordered triples of distinct nonneighbors
of 0 for (u2,u3,u4), rejecting any triple containing an edge. There are exactly
618 surviving ordered U-images.

For any one such tuple (a0,a1,a2,a3), put a vertex v in bucket B_t if v is
outside the tuple and its exact adjacency signature is

    t = sum_{i=0}^3 2^i 1_{a_i v in E(G)}.

An embedding of the prescribed W-shore must select its ordered images from

    B_10 x B_11 x B_9 x B_13 x B_5.

The buckets are disjoint, since their signatures differ. Hence the selected
images are automatically distinct and disjoint from U. The final condition
is precisely that all ten W-pairs are nonedges. Only 48 of the 618 tuples
have all five buckets nonempty, and their Cartesian products contain 232
ordered tuples in total. Every one has an edge among its W-images.

The independent exact checker `../sims/path_cut_h2_24_agent7.py` implements this entire finite
calculation using integer arithmetic, set membership and exhaustive loops.
It prints the counts above and rejects immediately if any H embedding is
found. This is a complete finite proof obligation, not a random census.
The generic backtracking search that found the graph is not needed to
reproduce the certificate.

## Literal witnesses for every pair toggle

Translations and the reflection x -> -x are automorphisms. Every unordered
pair is their image of {0,d} for a unique 1<=d<=12. The following lists give
the images in order (u1,u2,u3,u4,w0,w1,w2,w3,w4) in G toggled at {0,d}.
Rows d=1,3,7,8 are edge deletions; all other rows are nonedge additions.

| d | Ordered embedding |
|---|---|
|1|0,2,15,4,1,3,21,7,16|
|2|0,19,14,5,12,2,8,21,17|
|3|0,2,15,4,3,1,21,7,16|
|4|0,10,15,20,13,17,4,23,8|
|5|0,14,9,4,11,7,5,1,16|
|6|0,11,22,9,12,8,17,6,21|
|7|0,14,9,4,7,21,3,1,16|
|8|0,22,10,8,5,1,16,7,3|
|9|22,0,13,2,9,23,19,5,14|
|10|0,11,22,9,12,10,16,1,21|
|11|0,2,15,4,5,1,11,7,16|
|12|0,13,2,11,14,12,8,3,23|

For each row, the checker verifies injectivity, the presence of both toggle
endpoints, and all 36 unordered adjacency conditions. It then independently
translates or reflects these lists and checks all 276 actual unordered pairs
of the 24-vertex host, without relying on an untested automorphism claim.

## Consequence for the research frontier

The earlier binary opposite-Arf construction cannot protect all required
H_2 deletion witnesses, and H_2 has infinite Hamming dimension. Neither
obstruction is a host-independent nonsaturation argument: this theorem
exhibits an explicit finite host despite both. It rules out the claim that
every H_r for r>=2 is a negative example. It does not decide H_r for r>=3,
and a finite exception alone cannot rule out an infinite negative subfamily.

The finite theorem requires independent persistent-identity review before
being described as internally verified under the project rules. Formal
kernel certification, if subsequently supplied, should distinguish the
literal finite exclusion and toggle theorem from any unbounded extension.

## Reproduction

Run `python3 ../sims/path_cut_h2_24_agent7.py`. The checker uses only the Python standard
library and has no external data, SAT, floating-point, or random dependency.
Expected output: exclusion counts 618/48/232/0, 12 toggle orbit witnesses,
276 literal pair checks, and status PASS.
