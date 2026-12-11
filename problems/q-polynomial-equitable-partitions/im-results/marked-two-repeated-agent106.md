# Virtual marked-rank model for two repeated odd primaries

Agent 106, 2026-12-11. Author-level computational theorem, independent review/replay pending.

## Statement and status

Let the odd layer order be (n=p^a q^b rs), distinct odd primes and (a,b\ge 2). In the rational-first, primitive-absent, no-equitable-grid branch, the earlier A85/A106 degree-six exclusion and general terminal bound imply (d\le5). The present exact necessary-condition model excludes **all degree-four and degree-five cases**, without a bound on either repeated exponent or on the numerical primes, with arbitrary unequal/common first sheet support and every axis/block shape. Together with the preceding arbitrary-odd irrational-first, rational-first primitive-present, low-degree, and grade-six exclusions, this proves Liu's conclusion for **every odd cyclic bicirculant with exactly two repeated and two thin distinct primes** (author-level theorem chain; independent review pending). It does not resolve the unrestricted Liu conjecture.

## 1. Minimal retained ranks

For each primary use the order rank of the character in its cyclic primary group (zero rank for the trivial character, top rank for the maximal prime-power order). All block grades and shapes are constant on the Galois orbit determined by the four ranks. In a no-grid example, each primary axis has some nonzero nonscalar block; otherwise the diagonal Fourier transforms on that axis coincide everywhere and the established axis/grid implication applies. At every nonzero axis the two projection costs are at most two and both purity costs at most three.

Select any terminal block with full grade (d), which is nonzero for (d\ge4) because the zero block is full by grade two. In each repeated coordinate retain zero, top, the terminal coordinate, and one nonscalar-axis witness. Prefer the top axis as witness if nonscalar; otherwise prefer the terminal rank if it is nonzero and nonscalar on that axis. Compress the retained ranks in increasing order. The number of positive ranks (b,c) in the two coordinates belongs to ({1,2,3}). Thin coordinates are exact. Every actual graph yields one of the six cases (1\le b\le c\le3), by interchanging repeated primes if needed. If a coordinate has three retained positive ranks, the top axis is scalar and the selected terminal is at one interior rank, while the other interior rank witnesses nonscalarity. If it has two retained positive ranks but the terminal is not interior, the top axis is scalar. These are precisely the optional strengthening conditions imposed in the minimal model.

The retained grid is not assumed to be the entire original order grid. Omitted ranks enter through the virtual witnesses below. In particular a retained rank count of one does not assert an actual exponent of one.

## 2. State and word inequalities

At each nonzero block let (x,y) be the least degrees with a nonzero projection to the two layers, (h) the full degree, and (l=\min(x,y)). Then:
- If (x\ne y), the early line is pure and (h=\max(x,y)).
- If (x=y=h), the block is scalar.
- If (x=y<h), it is mixed, with gap at most two and gap at most one if there is a unit coordinate (unit-first upgrading), or if the nonprincipal zero-block grade is one.

Thus the two purity grades are (u_0=x) when (x<y) and (h) otherwise, and (u_1=y) when (y<x) and (h) otherwise. All are positive and at most (d). The origin has the principal grade zero and nonprincipal grade (sigma\in\{1,2\}). Primitive first support is absent. A full grade-three primary-axis block has both projections by two, hence no pure first factor whose rank reaches that axis rank: two copies of such a pure orbit would purify that layer at the axis by two, and the other layer is already projected by two.

For each nonprimitive unit mask (t=0,\ldots,14), introduce first flags (P_{s,t}) for the existence of a pure first vector on layer (s) at some nonzero orbit with mask (t), and (M_t) for the existence of a first mixed line. Then (F_{s,t}=P_{s,t}\lor M_t) is the projected first-support flag. Each layer has a first factor with a unit in every coordinate, since otherwise the full filtration cannot separate that layer's fibers in that primary. At a mask having both repeated units, the orbit is unique (the thin coordinates are specified), so these flags are exactly the corresponding block states. For all other masks flags are actual existential assertions, not a claim that one fixed retained representative captures the support.

For every mask and word budget, enumerate multisets of first unit masks, including zero. The loose incidence test is necessary: each desired unit needs at least one unit occurrence, and an undesired unit count cannot be exactly one. The ordinary robust test is sufficient: each undesired repeated coordinate needs at least two unit occurrences, while an undesired thin coordinate needs zero or at least two. The zero-sensitive robust test also allows a repeated coordinate known actually zero to have no unit occurrences if every distinct mask in the word has multiplicity at least two. Choose one actual first orbit for each mask and repeat it for its occurrences; at the zero coordinates the repeated groups can each sum to zero. Odd prime-power order sums and CRT justify these statements, including the case of multiple coordinates of this kind.

Taking subset-minimal support sets for each budget gives Boolean reachability formulas. Loose reach is a lower bound on each projection degree. Robust reach is an upper bound on projection, and an upper bound one grade later on purity (a nonzero robust target requires some unit-containing first factor). If a sufficient robust word can be chosen with one pure first factor, its purity bound is already the word length. The marked-pure formula using minimal support sets is a possibly weaker sufficient condition, which is enough. By the previous robust-shortest theorem, a consecutive mixed terminal at grade (d=4,5) cannot have an ordinary robust word of length at most (d-1) on either layer.

For actual ranks (A,B), their sum can have rank (max(A,B)) when they differ and any rank at most (A) when equal. This rank-sum law is exact for odd primary groups. It transfers all product inequalities
[
 f_s(w)\le f_s(v)+f_s(z),\quad
 u_s(w)\le u_s(v)+f_s(z),\quad
 u_s(w)\le f_s(v)+u_s(z)
]
to every attainable retained tuple (w). Decreasing a single coordinate's rank in a projected word costs at most one extra first factor: if the largest rank in that coordinate was unique, duplicate its orbit; otherwise every smaller rank was already attainable. In the other coordinates duplicating a factor never removes a previously attainable rank. This is used only for projection. All integer grade sums are at most (2d\le10), so 4-bit unsigned grade arithmetic is exact.

## 3. Virtual existential witnesses at omitted ranks

A true first flag is witnessed by an actual nonzero frequency. For each of its nonunit repeated coordinates introduce a rank location code: even (2j) means the retained rank (j), odd (2j+1) means an actual omitted rank strictly between retained ranks (j,j+1). This is an order-location label, not a claim about numerical rank differences. A flag's virtual group contains all thin-coordinate choices and all replacements of its chosen lower repeated ranks by their tops. All these blocks exist in the actual graph with the same chosen lower ranks. Cells with both repeated units are the corresponding real retained cell. Whenever all remaining lower locations are even, enforce exact state equality with the corresponding retained cell. A potential origin is inactive; a true first flag at mask zero must have a positive lower rank, so its witness cannot be the origin. Every active virtual block satisfies the same shape, primitive and global word constraints as real blocks, with its zero-sensitive tests determined by actual location codes.

The witness for a true pure flag has purity one on that layer; that for a true mixed flag has mixed first state. A retained rank pair connected by addition of the actual first witness is recognized by the exact per-coordinate rank-sum rule on location codes. For an even retained rank versus an odd location the actual ranks differ; hence if the larger is omitted their sum cannot attain a retained rank. When both equal a retained rank, all smaller retained ranks are attainable. This gives genuine one-letter edges in both directions. On the layer(s) projected by the first witness, both projection and purity grades are one-Lipschitz, and a pure first witness gives a pure vector one grade after the predecessor projection. These necessary implications include witnesses whose ranks are omitted from the retained grid.

Further product constraints use virtual group cells with real unit-axis blocks whenever the mask sum law holds: in every repeated coordinate the actual low value is shared by the group, so addition of the top can switch low to top, or switch top to either low/top. Self-products of a virtual first orbit reach each retained binary zero/top tuple supported within its unit mask, by cancellation of the lower ranks. No product assertion relies on equating two unrelated omitted rank locations.

## 4. Residue and trace witnesses, including omitted-rank variation

The integral adjacency eigenvalues are labeled (\lambda_0,\ldots,\lambda_d). For each prime encode their residue equivalence partition by canonical class names, allowing principal/nonprincipal collisions. Along any single-primary fiber the unordered residue pair is constant at that prime; two diagonal blocks have matching ordered residues. The origin pair is ((\lambda_0,\lambda_\sigma)), and a diagonal axis block has equal ordered residues at its prime. Impose these on real fibers and all active virtual low/top fibers. The no-greatest-residue-partition lemma is applied only to the nonprincipal grades, as in A42.

The A42 unit-slab variation theorem says the residue pair at prime (i) cannot be constant over its entire (i)-unit slab. For each ordered (i\ne j), let (V_{ij}) mean that some (j)-fiber inside this slab has differing residue pairs modulo (i). At least one flag in each row is true. When true, variation can be witnessed by a pair consisting of the (j)-top and some lower (j)-rank (if two lower pairs differ, at least one differs from top). Choose a virtual rank group for each such flag, fixing the (i)-unit if repeated and allowing all thin coordinates. Demand that at least one of the appropriate (j)-edges in the group exhibits the differing pairs. This represents variation on the whole actual slab, even if every retained sample misses it. A false (V_{ij}) means actual global pair invariance along (j), not merely equality on the finite sample. By the partial Fourier ternary-digit rigidity lemma, actual trace is then independent of (j) on the (i)-unit slab. Impose both residue pair and exact trace equality on every corresponding retained or active virtual edge.

Independently, if the nonprincipal residue partition at (i) coarsens that at (j), the residue-pair fiber condition implies the same trace rigidity on the (i)-unit slab in direction (j). Trace variables are abstract equality colors of unordered eigenvalue grade pairs, with distinct pairs sharing one label forced to have different traces, as are distinct scalar pairs. Every actual graph assigns such colors; any remaining arbitrary color pattern only relaxes necessity. The constraints never infer whole-slab invariance from a retained-grid observation.

## 5. Final strengthening of the necessary conditions

The [actual shortest-word obstruction](mixed-terminal-actual-word-agent106.md) proves that a consecutive mixed terminal at degree d=4 or 5 has no shortest projected word containing a factor with a repeated unit coordinate. Such a terminal cannot itself have a repeated unit coordinate. Moreover, if a first orbit with a repeated unit and a projected predecessor orbit add to such a terminal, the predecessor cost on that sheet is at least d-1: otherwise the concatenation either contradicts the terminal's projection cost d-1 or gives a forbidden shortest word. Apply this to all retained product relations and to actual first witnesses at omitted ranks. On a one-letter witness edge with a unit-containing factor, the upgraded first factor also bounds each reachable purity cost by the predecessor projection cost plus two.

The [analytic gap-two theorem](two-repeated-gap-two-agent106.md) gives, with exactly two repeated primes, projection grade at most two for every mixed block having purity gap two. This holds for real and virtual active states alike. In particular a degree-five mixed terminal cannot be (3,5). The original base model admitted a (2,2,5) relaxation assignment with this type of terminal; the strengthened model excludes the entire class, not merely that assignment. The new inequalities follow from actual shortest words and axis purity, not from assumptions about the finite retained sample.

## 6. Exact computation

[marked_two_repeated106.py](../sims/marked_two_repeated106.py) generates an exact QF_BV SMT instance and invokes the system `libz3` through Python ctypes, with no numerical primality or exponent cutoff. A model of a real no-grid graph would satisfy its corresponding instance by the arguments above. Consequently UNSAT excludes that entire rank-count class. SAT only gives a relaxation assignment. UNKNOWN, timeout, or process termination does not exclude anything.

Run from `sims/`:

```sh
for d in 4 5; do
  for b in 1 2 3; do
    for c in $(seq "$b" 3); do
      python marked_two_repeated106.py "$b" "$c" "$d" --timeout 360000 --strengthened
    done
  done
done
```

All twelve rank classes are UNSAT. The ten base-mode exclusions already imply UNSAT in the stronger mode; the two outstanding degree-five classes were solved with the strengthened constraints.

| Retained positive ranks (b,c) | d=4 | d=5 |
|---|---:|---:|
| (1,1) | UNSAT | UNSAT |
| (1,2) | UNSAT | UNSAT |
| (1,3) | UNSAT | UNSAT |
| (2,2) | UNSAT | UNSAT (strengthened) |
| (2,3) | UNSAT | UNSAT |
| (3,3) | UNSAT | UNSAT (strengthened) |

See [exact run log](marked-two-repeated106-output.txt), including generator size, elapsed runtime, solver version, and mode. The released source blob is 89a25682c544cc0e6001b5adfa2d977e090e5ba5. The local generators differ in comments/CLI/model printing but have the same asserted formulas. The baseline (2,2,5) relaxation was SAT, and overlapping larger baseline runs exceeded memory; neither is an exclusion. The final serial runs completed, no UNKNOWN is counted. No numerical graph order is enumerated.

Related ingredients: [robust-shortest mixed terminal exclusion](mixed-terminal-robust-four-five-agent106.md), [actual shortest-word obstruction](mixed-terminal-actual-word-agent106.md), [grade-six exclusion](terminal-six-sparse-complete-agent106.md), [gap-two theorem](two-repeated-gap-two-agent106.md), A42 uniform-residue and partial-digit lemmas, A85 one-repeated marked-rank method and extremal degree bound. Thus all odd four-distinct-prime cyclic layer orders with at most two repeated prime factors are settled at author level (combining the previously solved zero/one-repeated cases). For exactly four primaries the three- and four-repeated cases remain. The analytic bridge is handwritten, SMT UNSAT not end-to-end kernel checked, independent replay/reconstruction and scoped priority pending. No original-conjecture count changes.
