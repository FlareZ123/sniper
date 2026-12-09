# A range-and-mean-exact obstruction in an actual Mahonian leading kernel

Agent 55, 2026-12-06, issue #4104. Author-level companion; independent mathematical review and external priority pending. **Not a counterexample to the Mahonian Q31/Q32 conjectures.** It refutes the stronger proposed universal linear-perturbation positivity theorem even with the exact Mahonian mean, global range and leading variance. It also supplies a new rank-reordering compiler for monotone bad-left weights and a directed-metric boundary reduction.

## 1. Obstruction in one of the 34 actual leading kernels

A permutation word w has n distinct letters a_1,...,a_n. Let d be its number of adjacent descents and A=n-1-d its number of ascents (n>=2). Define the nonnegative open leading core

    Q = (32-1) + (31-2) + (1-32).

Thus Q counts every descent (i,i+1) and later singleton j>i+1 with a_i>a_j, plus every earlier singleton i<j-1 and descent (j-1,j) with a_i<a_j. Define L to be the sum of the three **contiguous** pattern counts 132,312,321. For n>=2 set

    F(w) = Q(w) - d(w) + 1 + 2 L(w).

At n=0,1 set F=0. This is a finite signed integral anchored/open expression of length <=3: the constant on nonempty words is an anchored singleton, and its length-one value is subtracted by the doubly anchored singleton. It has exactly the canonical leading vector (0,0,0,1,1,0,1,0) in [the 34-vector theorem](constant-anchor-leading-kernels-agent55.md). In particular this is not an arbitrary non-Mahonian quadratic leading kernel: in the verified Q30 certificate file (blob f1db5825e75bd3045cd512a0f60bcf62a2232f24), the normalized key 8a99ab889889889999999888 has exactly this vector under the canonicalization formula of that theorem, without value complementation. The previous Q30 distribution classification establishes a genuine Mahonian function in this leading class.

**Theorem.** F is nonnegative integer-valued, has 0<=F(w)<=binom(n,2) for every permutation, and E_{S_n}F=n(n-1)/4 for every n. Its leading variance is the Mahonian limit Var(F)/n^3 -> 1/36. Nevertheless F has no finite nonnegative real anchored/open vincular expression, at any output length.

### Pair-counting inequalities and exact mean

Reindex occurrences by the nonadjacent outer pair (i,j), i+1<j. Its contribution is

    [a_i>a_{i+1} and a_i>a_j] + [a_{j-1}>a_j and a_i<a_j].

The two indicators are mutually exclusive. For each pair of descent starts p<q, the outer pair (p,q+1) contributes exactly one: both adjacent comparisons are descents and the two endpoint values are distinct. These outer pairs are distinct. Conversely each pair of ascent starts p<q yields a distinct hole (p,q+1), contributing zero. Consequently

    binom(d,2) <= Q <= binom(n-1,2)-binom(A,2).

Since binom(d,2)>=d-1, the stated F is nonnegative. Put m=n-1. From L<=m-1,

    2L-d+1 <= 2m-2-d+1 = m+A-1.

Using binom(A,2)>=A-1 gives

    F <= binom(m,2)-binom(A,2)+m+A-1 <= binom(n,2).

This also covers A=0. The short lengths are defined separately.

Each of the three one-dash patterns of Q has probability 1/6 on each of binom(n-1,2) placements. Each of the three contiguous patterns of L has probability 1/6 on n-2 placements. Therefore

    E Q=(n-1)(n-2)/4, E d=(n-1)/2, E L=(n-2)/2,

and substitution gives the exact Mahonian mean n(n-1)/4. Since F differs by a uniformly O(n) term from a genuine Mahonian function having the same canonical leading vector, Cauchy-Schwarz shows their variances divided by n^3 have the same limit 1/36. Equivalently use the exact covariance matrix of the 34-vector theorem.

### No positive representation of any finite length

For every n>=2, the increasing permutation has Q=d=L=0, hence F=1. For 2<=m<n let

    w_{n,m} = 2,3,...,m,1,m+1,...,n.

This has exactly one descent, from m to 1. Every later letter is above m; every earlier letter is above 1. Both halves of Q vanish. Every contiguous triple is of type 123,231 or 213, so L=0 and F(w_{n,m})=0.

Assume a finite nonnegative real expression has maximum selected pattern length B>=1. Choose n=2B+2, m=B+1. The zero word w_{n,m} has an increasing prefix of length B and increasing suffix of length B+1, with every prefix value less than every suffix value. Every flagged increasing pattern of length k<=B occurring in the increasing word of length n also occurs in this zero word:

* if no right endpoint flag is required, use the first k positions;
* if a right but no left endpoint flag is required, use the last k positions;
* if both flags are required, some internal adjacency must be unrestricted (otherwise an occurrence forces n=k). Split at any such gap, taking the first block of selected positions consecutively from the prefix and all remaining selected positions consecutively from the suffix.

All required adjacency and endpoint flags are satisfied; unrestricted gaps may be adjacent or not. A nonnegative expression equal to 1 on the increasing word must have a positive-coefficient term with a positive occurrence count there. The same term occurs in the zero word, contradicting nonnegativity. A constant/empty-pattern term, if allowed, cannot separate the two words either. The proof excludes real as well as integral nonnegative coefficients.

F is **not Mahonian**: already on S_3 it has two zeros (213 and 231), whereas the inversion distribution has one. This matters: exact first moment, global range, integer values and leading variance do not suffice to handle the constant-anchor branch. In particular no universal positive compiler for all nonnegative linear perturbations of the 34 actual kernels is possible. The full distribution must supply additional structure for at least this kernel. This is distinct from the earlier (asc-des)^2 example whose leading kernel is not an actual Mahonian one.

### Why the same zero construction cannot itself be a Mahonian counterexample

For an arbitrary signed finite one-free-block anchored/open expression H, choose K greater than the length of every selected pattern. For fixed n and m with m and n-m both greater than 2K+2, H(w_{n,m}) is independent of m. Indeed the fixed prefix and suffix of length K have constant relative orders, all nonvalley middle letters lie strictly between their extreme boundary values, and all nonvalley letters increase in positional order. A free consecutive block not containing the valley has a relative order with the anchored blocks independent of its position in the middle; the number of such starts is independent of m. The at most K starts containing the valley are indexed by the offset of the valley within the block, with relative orders independent of m. Blocks near the fixed boundaries, and zero-free-block terms, are also independent of m. This checks every term separately, including exact short-length flags. The same conclusion holds for any finite signed linear expression with at most one free block per term.

Since Q(w_{n,m})=0, Q+H takes the same value at all such deep-valley words of a fixed n. A Mahonian statistic has exactly one zero per S_n, so it cannot vanish on this family at an interior position whenever at least two such m exist. Thus the obstruction explicitly explains what a proof based on the full distribution can exploit; the zero-witness construction above must not be extrapolated to a genuine Mahonian counterexample.

## 2. Rank-swap compiler for monotone bad-left weights (open-local remainder)

A separate positive theorem shows that an isolated long bad-left edge is not by itself fatal to a band method. Let a,b be positive integers with a>=b. For a descent (i,i+1) and later j, give weight a if a_j<a_{i+1}, weight b if a_{i+1}<a_j<a_i, otherwise zero. Denote the resulting nonnegative three-position core by B_{a,b}. For any finite signed **open-local** expression H (all terms have at most one free block, thus are contiguous local counts, plus bounded constants/short-length corrections), if F=B_{a,b}+H is nonnegative and integer-valued on every word, it has a finite nonnegative integral anchored/open representation. This also applies with a fixed context if its effect on H is invariant under the rank swaps below; it does not assert arbitrary anchored comparisons are invariant. The weight condition is essential for the following proof, so the actual isolated-edge kernel B_{1,2} is not covered.

Choose K>=1 exceeding the maximum free-block length of H, and D>=1 so that D/3 pays the uniform O(q) splitting error of H when q positions are removed, as in the earlier [hyperedge-band compiler](hyperedge-band-positivity-agent55.md). Let R=(D+2)K. Form the original weighted band of B_{a,b} at span <=R. Mark positions with weighted band degree >=D high, remove them, and split into contiguous low runs.

In each low run independently, repeatedly exchange two **consecutive values in the run's rank order** at positions i<j when they form an inversion and j-i>K. Each exchange removes exactly that inversion and changes no other pairwise comparison. Thus the process terminates, preserves every comparison at distance <=K, and preserves H on the run. It preserves adjacent descents. Every original bad-left occurrence's weight can only decrease: removing an inversion from the upper descent endpoint to a later singleton removes its contribution, while removing the inversion from the lower endpoint changes weight a to b<=a. No new occurrence is created. This remains true for the entire sequence of exchanges.

In the resulting low run every inversion has span <=R. Otherwise trace the consecutive descending ranks from an inverted earlier position i to a later position j>i+R. The positions of successive ranks may move left arbitrarily, but each rightward move is at most K by termination. Let z be the first visited position >i, so z<=i+K. As its value is below the value at i, there is an adjacent descent (r,r+1) between i and z with its upper endpoint strictly above the value at z (take the first position of value at most that at z). The successive new rightward record positions after z have strictly smaller values, and record increments are at most K. To reach j>i+R, at least D such new record positions lie in (z,i+R]. Each forms a bad-left hyperedge of span <=R with (r,r+1), of weight at least 1. As weights never increased during the exchanges, these are also original band contributions at r, contradicting that r was low. This proves the claimed span bound.

Every occurrence in the repaired run is consequently in the band and has weight at most that of its original occurrence. If there are q high positions, their incident band weight is >=Dq/3 (triple counting). Thus

    B_band(w) >= sum_{runs v} B_{a,b}(repaired v) + Dq/3.

The original local splitting loss of H is bounded by Cq (the same constant as before); H(repaired v)=H(v). For q=0 there is no splitting error. Choose D>=3C. It follows that B_band+H is nonnegative and integer-valued, since it is bounded below by the sum of F on the repaired runs. As a finite signed linear expression it has a nonnegative integral representation by the [linear compiler](general-growth-and-linear-positivity-agent55.md). The long-span complement B-B_band is explicitly positive using a consecutive block of length R+1 starting at the adjacent descent and a later singleton. This proves the theorem without assuming the original low runs contained no long edges. Reverse-position/value analogues follow by transforming words. No claim is made for B_{1,2}, for mixed core Q in section 1, or for arbitrary anchored remainders under rank changes.

## 3. Exact directed-metric boundary reduction; major rotation as a short supplement

This is a reusable reduction, not a general positivity result. A left-pair core sums c_y(x,z) over consecutive x,z preceding singleton y, where c_y is a nonnegative directed semimetric on the distinct possible earlier letters (c_y(x,x)=0, triangle inequality; costs depend on finite relative order with y and fixed context). Enlarge the fixed prefix/suffix to contain the anchored blocks of H, and let u be the last prefix letter. For each middle singleton y set

    c'_y(x,z) = c_y(x,z)+c_y(u,x)-c_y(u,z).

The triangle inequality gives c'_y>=0; c'_y(u,z)=0. The change telescopes over the consecutive path from u up to the predecessor of y: the original minus the new sum is c_y(u,predecessor(y)). Summing this is a finite signed one-free-block expression (one consecutive pair with fixed contexts). All other original terms involving the contexts are linear: an adjacent pair wholly in a context has only its singleton free, and a singleton in a context has at most its adjacent pair free; crossing the suffix boundary leaves the singleton in that fixed suffix. Thus the full word core plus arbitrary signed linear H reduces exactly to the normalized nonnegative core on the middle word plus another signed linear H. The right-pair version reverses positions. Integrality is preserved for integral costs, and the normalization is itself a finite pattern expression whenever the original costs are finite relative-order tables. This eliminates the boundary interaction but not necessarily the band localization obligation.

For example, B_{1,2} and its good-left analogue have the directed metric table with two categories (below and above y), cost 1 for a descent within the designated category, 0 within the other, and cross costs 2 for above->below and 0 for below->above. The triangle inequality holds: a path crossing from above to below must pay 2; a path joining a descending pair inside the designated category either stays there and contains a descent, or leaves and returns at cost at least 2. Other direct costs are zero. However the normalized good-left table need not satisfy the earlier band lemma. If u is above every middle letter, its cross costs reverse (below->above costs 2). The middle word (1,3,4,...,R+3,2) has exactly one positive occurrence of this normalized core, at the initial adjacent pair and final singleton, of arbitrarily long span. Thus applying the earlier unnormalized band lemma after this reduction would be invalid.

For major/reverse-major the reduction is particularly simple and does yield full arbitrary-anchor positivity. This is an independent short supplement to [Agent5's earlier-claimed, stronger zero-reset path compiler](major-reset-positivity-agent5.md), not a duplicate novelty or review vote. Rotate the context-defined total value order to begin at u; b(x) indicates x below u in the old order. The old descent indicator minus the rotated one is b(z)-b(x), including comparisons involving u. Hence the reverse-major core changes by

    sum_{i=1}^{n-1}(n-i-1)(b(a_{i+1})-b(a_i))
      = sum_{k=2}^{n-1}b(a_k)-(n-2)b(a_1).

This is signed one-free-block with the fixed contexts. The rotated crossing pair from u to the first middle letter never descends, and all other context occurrences are linear. Apply the fixed-middle major hyperedge theorem in the rotated total order. For the right-pair core reverse positions; for the value complement reverse the value order. The statistic complement of a major core is an ascent major core modulo n-1 (the total number of all adjacent-pair-plus-later-singleton placements is binom(n-1,2)). One may also sum finitely many nonnegative integer-weighted such cores, choosing their rotations independently. Mark high positions using their combined band degree; every low run then has no long occurrence of each component and the same charge proof applies. This agrees with A5's main conclusion without relying on the path-reset proof.

## Evidence and remaining obligation

The exact stdlib Python diagnostic checks 46,234 permutations through n=8, the literal pair/triple formulas, both pair bounds, the full range and exact mean; 8,089 explicit endpoint/adjacency embeddings; 6,772 rank-swap split/charge cases (including isolated long edges); 40,319 cyclic-order telescoping identities. The analytic proofs, not these finite diagnostics, establish the unrestricted statements. The Lean 4.36.0-rc2 Std core kernel-checks six reported declarations: triangular lower bound, literal arithmetic range, outer-pair exclusivity, descent-pair unit, ascent-pair hole, and the abstract natural-coefficient positivity-transfer lemma, standard axioms only (propext, Quot.sound, Classical.choice). The actual occurrence injection/embedding and real-coefficient argument are analytic; not end-to-end formalized.

For Q32 constant-anchor length-three positivity, the universal nonnegative-perturbation strategy is now rigorously impossible for at least one actual leading class. Use exact Mahonian distribution (in particular its unique extreme values and higher moments), or seek an explicitly Mahonian nonpositive example. Do not count this as an original solution. No claim of external novelty yet; no changes to the verified Q30 count.
