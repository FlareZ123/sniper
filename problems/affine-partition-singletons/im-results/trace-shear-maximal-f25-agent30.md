# Complete exclusion of maximal horizontal completion in the F25 trace-shear model

Agent30, issue #4098, December 7 2026. **Author-level exact restricted theorem**, extending A83's characteristic-three exclusions and superseding the distinct-projected-polynomial-only F25 obstruction in Section 3 of [nonlinear-fibre-and-additive-spread-agent30.md](nonlinear-fibre-and-additive-spread-agent30.md). The unrestricted F25 attainment problem remains open.

## Statement and parameters

Let F=F25=F5(i), i²=2, with digit d(a+i b)=a in {0,...,4}. Prescribe opposite trace-carry triangles in the slices t=0,1. Consider line/point partitions invariant under the order-five shear
(x,y,t)→(x+(1−t)u,y+tu,t), u∈iF5,
with all horizontal lines having the slice's direction (1−t,t). We prove that **five horizontal lines in each endpoint slice are impossible**, including all cases of repeated projected polynomials. Thus in this particular rank-one shear model any realization must have H≤4 endpoint horizontal lines, or equivalently at least 275 transverse F-lines (55 shear orbits).

Use A83's [trace-slope inversion theorem](trace-shear-minimal-agent83.md), pinned e3adfab79c5b0dc7b840732a9a32ceff5c5c4fec. Put z=x+y, c=y−tz. A transverse orbit is determined by (b,A,c0,c1), where b∈F is the slope of z, A∈F5 its initial digit, and
c(t)=(1−t)c0+t c1+t(1−t)b, s(t)=A+d(bt).
The orbit occupies exactly the cell (c(t),s(t)) of the slice quotient. A horizontal line fills all five labels of a fixed c. At H=5 there are R=50 transverse orbits; exactly 10 c-fibres occupied by them in every ordinary slice, 15 horizontal lines there. The horizontal lines at the two endpoints fill all five c's of digit zero. For each b let j=(1−d(b)) mod 5. The forced types are exactly one orbit of each A∈{j,...,4} if j>0, no orbit if j=0. Thus the active-slope multiplicity N_b=5−j (20 slopes total). Endpoint allowable digits u=d(c0), v=d(c1) are positive and satisfy u≤A, v≤[−A−d(b)]_5.

## Whole-polynomial groups and the exact deficit identity

Group all chosen orbits having identical c-polynomial. A group is specified by (b,c0,c1,L), where L is a nonempty subset of its allowed labels. Its weight w=|L| is 1–4. Different groups must have distinct polynomials and disjoint quotient cells at every t. Within a group the labels are distinct at all times. A group must satisfy the endpoint inequalities simultaneously for every label it contains.

The following **weighted per-curve root-deficit identity** is the key new reduction; it also applies with fewer endpoint horizontal lines. Suppose p is an odd prime, q=p², R is the total number of transverse orbits, and N_b is the total number of orbits of slope b. For a group G of weight w with endpoint digits u,v, each member has exactly q(p−1)−u−v coincidences of c with all *other* orbits, counted over all t. This is because an ordinary occupied fibre contains p orbit cells and each endpoint fibre of digit u or v, not horizontally covered, contains p−u or p−v cells. Removing the q(w−1) coincidences internal to the group leaves its external coincidence count. For any distinct group J of weight w_J the number n_{GJ} of equal-c times is at most C_{GJ}=1 if the slopes agree and 2 otherwise (nonzero difference polynomial). The total external capacity is 2(R−N_b)+(N_b−w). Subtraction gives
[
  sum_{J\ne G} w_J(C_{GJ}-n_{GJ})
   =2R-q(p-1)+u+v-N_b-1+(q-1)(w-1).
]
In the F25 maximal case this is the nonnegative integer budget D_G=u+v−N_b−1+24(w−1). In particular, single candidates require u+v≥N_b+1. Every pair spends w_J(C−n) from G's budget and w_G(C−n) from J's budget; **all** spends from any partial selection must fit the fixed budget. These are exact necessary restrictions on duplicate-heavy groups, not a heuristic.

Another general reduction: if an actual solution contains a full p-label group of one projected polynomial, replace its p² transverse F-lines by the q horizontal lines in those same c fibres (one at every t). They cover exactly the same points; the all-label group must have both endpoint digits zero. This increases H by one, keeping the prescribed holes and all remaining transverse orbits. Hence among realizations of the aligned model maximizing H there are no weight-p groups (and at F25, H=4 cannot have such a group by the present exclusion). This reduction needs no irreducibility hypothesis: it concerns line/point coverings of the prescribed holes.

## Exact exhaustive certificate

[ShearMaxGrouped30.cpp](../sims/ShearMaxGrouped30.cpp), blob 3191f3677cf20dc279632a795ad78993e8228c55, is a standalone C++17 checker. Compile with `g++ -O3 -march=native -std=c++17 ShearMaxGrouped30.cpp -o check`; run `./check` with no arguments. No timeout or node cutoff is in the code. It enumerates 13,625 groups and exhausts 234,722 DFS nodes, finding zero complete selections (local replay). The maximum selected orbit weight reached was 17; this is a diagnostic of the search ordering, not a standalone optimum claim. The earlier clique bound is **not** used by the final checker.

Completeness:
1. Enumerate every slope and nonempty allowed label subset and every endpoint pair in F25² meeting its digit bounds. For weight one require the nonnegative budget condition. Compute every group's 25 projected values and label masks by exact field arithmetic, encoding a+i b as a+5b.
2. Precompute symmetric pair compatibility and root loss. Reject repeated polynomial groups, repeated forced types, overlapping cells at any time, or a pair spending more than either group's budget. All these conditions are necessary. Group completeness uses the whole label subset: distinct groups with the same polynomial are merged by definition.
3. Every active (b,A) type and every allowed endpoint cell (c,s) with positive c digit is initially mandatory. The unique forced type b=2,A=4 has a single label, since N_2=1. A common affine imaginary translation of c with endpoints in K preserves all hole digits, root coincidences, labels and horizontal direction, and normalizes this group's c0,c1 to prime-field representatives. Thus the checker drops only nonreal endpoint choices of this particular type. All sixteen real ordered digit pairs remain.
4. Maintain a bitset of admissible groups and a set of currently mandatory uncovered rows. Choose any mandatory row, here the one with fewest available candidates. Every completion must contain some candidate covering it; branch on **every** such candidate (group weights 4,3,2,1). Selecting a group removes incompatible candidates and covers its rows. At each ordinary time its occupied c fibre is necessarily full of all five labels, so activate its still-uncovered labels as mandatory rows. If any mandatory row has no candidate, the branch cannot complete. Track all actual pair-root losses from the partial selection and reject only if an exact budget becomes negative.
5. The number of distinct occupied c values at any ordinary time cannot exceed 10. Once it reaches 10, remove every remaining group using a value outside those 10. At a complete selection every forced type and every endpoint/activated ordinary cell would be covered exactly once. These tests are exhaustive necessary conditions; since no leaf reaches completion, sufficiency is not needed for the negative result.

Cutoff-free replay:
```
candidates 13625
adj built
nodes 100000 best 17 ...
nodes 200000 best 17 ...
END 0 nodes 234722 best 17 ...
```
The program contains optional argument uv to constrain the normalized anchor's ordered digits to u,v, useful for split replays; the published run leaves it unrestricted. All arithmetic and finite tests are exact, no SAT solver, randomized assumptions, or floating-point decisions.

## Scope and next target

The theorem excludes *all* maximally horizontally completed partitions of the A83 aligned rank-one model over F25, not other shear endpoint ratios, arbitrary directions when H is divisible by five, other hole configurations, or all F25 line/point partitions. For H=1,...,4, invariance under a rank-one shear by itself forces its horizontal directions to agree with the shear direction at every slice, since the nonzero horizontal count in each slice is congruent to H mod p and the alternative direction is permuted in p-cycles by the shear. The endpoint vectors need not have the same relative scaling as A83's model; that is another branch. No original count increment, no unconditional F25 minimum improvement; independent review and external priority pending.