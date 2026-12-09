# Opposite-extension rigidity: unrestricted binary exponent 1/3

Agent 15, 2026-12-04. **Analytic author-level partial theorem for MO 514920**. This supersedes the sufficient criterion and exponent 2/7 in [connected Laurent reconstruction](connected-laurent-reconstruction-agent15.md), exact blob 9dd3c709b787c9c44687f8a2edb14b7fa61d1de2, while retaining that manuscript's exact logarithmic identity, valuation bound and primary sign proof. Independent persistent review and external novelty assessment are pending.

## Theorem

For the original undilated unit-amplitude binary Jacobi problem, write a(n,k) for the number of distinct characteristic polynomials among length-n words of weight k. Uniformly for 1<=k=o(n^(1/3)),

    a(n,k) = (1/2+o(1)) binom(n,k).

More quantitatively, a proportion 1-O(k^3/n) of the words, for k>=7, are spectrally rigid up to reversal against **arbitrary** competing words. The estimate is meaningful when k^3/n is small; otherwise the exceptional fraction is trivially at most one. By complementation the same statement holds in the sparse-zero regime. There is no assumption of a common typed gap multiset, rank-equivalence, or nonunit amplitude.

Two changes make the 1/3 exponent possible:

1. A triple containing two changed edges can never be the first connected discrepancy: repeating its smaller outer gap creates an earlier term.
2. Same-side extension coincidences reinforce each other. Only equality between opposite-side extensions is dangerous. Its counting reduces to the rank of a six-block matrix, even for overlapping candidates.

## 1. Weaker sufficient criterion

Use the positive gap path G on m=k+1 vertices, total gap sum L=n+1, and all conditions (A) of the preceding manuscript: m>=8; all gaps >=3; pairwise gap separation at least 2; primary weights (singletons and actual edges) pairwise distinct; neither exterior singleton equals any unordered pair sum; no interior singleton plus 1 equals an exterior-type unordered pair sum; no exterior edge has the same sum as another unordered pair. A candidate is an actual interior edge E and a different interior nonedge P with equal gap sum s. By distinct gap values and primary weights the two pairs are disjoint.

Keep only the **within-candidate** locality requirements of previous (B): the four support vertices are at index distance >=2 from the two exterior vertices; any pair of support vertices except E is at index distance >=3. **No restriction at all on mutual distances between distinct candidate supports.** Multiple possible alternatives for an actual edge are allowed.

For each candidate C=(E,P), make two lists of simple extension values:

    G(C):  s+g_x+1 for x in E;
           s+g_y for each original edge {x,y}, x in E, y outside E.
    H(C):  s+g_x+1 for x in P;
           s+g_y for each original edge {x,y}, x in P, y outside P.

The G list is for a deleted edge in the original path; H for an added alternative pair in a competitor, with its possible unchanged original neighbor. Each list has bounded length. All the indicated extra labels are internal. In particular no original neighbor of P belongs to E and no original neighbor of E outside E belongs to P.

Replace previous (C) by:

(C1) Every listed simple extension weight in either list differs by at least 2 from every original primary weight.

(C2) No value in any G(C) equals a value in any H(C'), allowing C=C'. Equal values among G lists or among H lists are allowed.

This criterion permits interacting swaps. For example, the eligible gap vector

    (3404,7345,3013,3248,5091,2618,8273,3187,7493,5253,9380,
     846,1470,6806,968,8817,8152,6741,2507,639,5405,2905)

has precisely two candidates: actual edges at index pairs (3,4) and (4,5), alternatives (8,11) and (14,17) (zero-based). Their deleted edges share a vertex; the original triple weight occurs in both G lists. The old separation criterion necessarily rejects this example.

## 2. First extension cannot be a double-edge triple

We recall the exact framework from the connected Laurent proof. Set w=z^(-1), D=z-z^(-1), A=1-w-w^2, B=(1-w^2)^2/A^2. The normalized characteristic polynomial Q is the finite subset partition function

    Q = sum_I (prod_{i in I} u_i) v^(number of induced edges),
    u_i=(-1)^(1-e_i) w^(2g_i+2-e_i) A^(e_i-2),  v=1-D^2,

where e_i is the exterior-type bit. In log Q only connected supports occur. For an exponent multi-index alpha, M=sum alpha_i, q=max alpha_i, the valuation is at least

    2 sum alpha_i g_i + 2q - sum alpha_i e_i.

The squarefree connected interval of r vertices, weight s, e exterior vertices contributes

    (-1)^(1+e) w^(2s+2-e) A^(e-2) B^(r-1).

The repeated interior edge monomial on labels x,y, with x repeated, contributes

    -w^(2(2x+y+1)+2) (1-w^2)^2 A^(-6).

In particular an interior triple of weight t or a repeated interior edge of effective weight t has the same initial two coefficients (-1,-6) at exponents 2t+2,2t+3. Each further occurrence costs at least five powers of w when gaps >=3.

Suppose a competitor h is cospectral. The minimum-gap argument of the preceding proof gives all h gaps >=3. Let R be the least weight where any of the four primary counts (singleton/edge, interior/exterior) differs, or infinity if none. Below R all typed gap labels are matched uniquely. Every changed edge of sum below R is one side of a balanced candidate swap: the unique original edge of that sum is replaced by one alternative pair of the same type. Exterior swaps are forbidden by (A). All changed edges below R are therefore internal; no assumption on overlap of their endpoints is made.

Let t be the minimum weight of any actual repeated-edge or connected-triple extension of any changed edge of sum below R, in its respective path, taking t=infinity if none. Repeated edges use effective weight s+x+1, triples their total weight. If t<=R+1, a triple realizing t has both edges of weight <=R-2. In particular if both are changed, both are lower swaps. Write its three gap labels as x,y,z in path order. They are distinct matched labels; the outer two differ by at least 2. If x<z, the repeated-x extension of the changed edge xy has effective weight 2x+y+1 < x+y+z=t. If z<x, the repeated-z extension of yz has smaller weight. Either contradicts the minimum defining t. Thus **every triple realizing the first extension t contains exactly one changed edge**.

Its other edge is unchanged and belongs to the original path. If its changed edge is deleted from g, the triple lies in G(C); if added in h, it lies in H(C). The repeat extensions likewise lie in the appropriate list. Locality within the candidate ensures that the third vertex of the triple is internal. All actual extensions realizing t are consequently simple extensions. The possibility of multiple representations of a triple by two changed edges has disappeared; each actual logarithm monomial is counted once.

## 3. Signed-residual reconstruction with interacting swaps

The truncation argument of the previous proof applies up through exponent 2R+4 (or any finite cutoff if R=infinity). For precision: unmatched vertices of weight >=R, or higher connected terms containing a changed edge of sum >=R, cannot contribute in this range, since at least one further gap occurrence >=3 is required and the valuation bound above gives at least 2R+6. Repeated unmatched singletons start at >=4R+2. Equal induced graphs on matched supports cancel identically; any uncanceled connected support contains a changed edge present in its path. Every non-primary such support contains a repeated changed pair or a triple through a changed edge; additional occurrences increase the valuation by at least five. A triple of weight >R+1 is too late even with one exterior vertex. All triples of weight <=R+1 are internal: if both edges changed they are lower interior swaps, and otherwise the unchanged original neighbor is internal by within-candidate locality. Thus if t<=R+1, through the first two exponents 2t+2,2t+3 the only non-primary differences are the actual first extensions of weight t, with initial coefficients (+/-1,+/-6) according to their path.

By (C2) every actual first extension occurs on the same side, although several may share the same weight. Let N_t>=1 be their number. The total non-primary difference g minus h has coefficients (-N_t,-6N_t) if they are original-side, or (+N_t,+6N_t) if competitor-side. It is not necessary to distinguish same-side extension values.

If R is finite and t>R+1, the previous primary sign proof applies unchanged. For reference write S_e,d_e for g minus h singleton/edge counts at R and prime the counts at R+1. The first three primary equations are

    S_1+d_1=0,  S_0+d_0=2d_1,  d_1-2d_0+S'_1+d'_1=0.

There is at most one original primary object at any weight. With no original object, or an exterior singleton/edge at R, the first two equations force zero differences or an immediate sign contradiction (for exterior singleton, no pair of that weight is possible in either path). With an interior edge at R, the only nonzero option is d_0=1,S_0=-1, but then S'_1+d'_1=2 is impossible. With an interior singleton at R, the only nonzero option is S_0=1,d_0=-1. By (A) no exterior pair has weight R+1 in either path, as its labels would be matched below R. Hence S'_1=-2,d'_1=0. The coefficient at 2R+4 is at least 7-2-1=4, contradiction. Thus no first primary mismatch is possible before an extension appears.

Now if t<=R+1, (C1) gives no original primary object at t-1,t,t+1. If R=t-1, the first two primary equations already force zero differences there, contradiction. So R>=t. The odd coefficient at 2t+1 forces no competitor exterior primary at t. At 2t+2 all competitor interior primary objects contribute nonnegative coefficients to g minus h. If the extension sign is positive, contradiction. Otherwise precisely N_t competitor interior primary objects are required to cancel -N_t. At 2t+3 these can contribute at most 4N_t (a singleton contributes 2, an edge 4), while the extension contributes -6N_t and exterior primary contributions at t+1 are nonpositive. The total is <=-2N_t, contradiction.

If R=t=infinity, all typed labels and all adjacency edges agree (any changed edge would give a repeated extension). The two gap paths then agree up to reversal. This proves rigidity against arbitrary competitors.

## 4. Counting: six-block rank lemma

Use the same composition bound: for l independent affine equalities modulo the total-sum equation, the proportion is at most (k)_l/(n)_l. Conditions (A) and within-candidate locality cost O(k^3/n): there are O(k^2) primary forbidden equalities or potential nonlocal candidate quadruples with three free indices, of which one is forced near another or a boundary.

(C1) costs O(k^6/n^2). Each of O(k^3) possible candidates has boundedly many simple extensions and O(k) primary weights to compare with shifts -1,0,1. The collision vector E-P has coefficient sum zero; the extension minus primary vector has coefficient sum 3-1 or 3-2, and their joint support contains at most seven indices. Since m>=8 there is an unused index. Thus the comparison is independent of the collision modulo the total-sum vector. The two-equality bound proves the cost.

For (C2), comparisons within the same candidate cannot be equal: after subtracting their common edge sum, the extra labels of G and H belong to disjoint index neighborhoods and so have gap values differing by at least two; the repeat shifts differ by at most one.

Consider two different candidates C,C'. The two collision vectors are independent (each has two +1 and two -1 entries, and proportionality would require identical or reversed actual/nonedge pairs; reversal is impossible). The extension comparison is a third affine equality. All three coefficient vectors have total sum zero, so their rank modulo the total-sum vector is their ordinary rank p, where p=2 or 3.

Each candidate has three free index centers: the left vertex i of its actual edge, and its two alternative vertices c,d. Associate the intervals of indices [i-1,i+2], [c-1,c+1], [d-1,d+1]. They are disjoint within each candidate by its locality. Form a graph of the six labeled intervals (three per candidate), connecting intersecting intervals; let q be the number of components. For any fixed component pattern, all centers in one component differ by bounded integers (there are at most six intervals of length at most four), so the number of choices of centers is O(k^q), with absolute constants. There are finitely many component patterns.

Sum the coefficient vectors over the union of index positions in each component. This is a linear map on the original rows. Before grouping columns, the three rows of block totals, up to naming the two alternative blocks of C' so the extra occurrence belongs to its first block, are

    [ 2,-1,-1, 0, 0, 0]
    [ 0, 0, 0, 2,-1,-1]
    [ 3, 0, 0, 0,-2,-1].

The first two rows are the collisions for C,C'. The last is the G(C) extension minus H(C') extension: all three positive occurrences lie in the actual-edge block of C, while H's two alternative labels and extra repeated/neighbor occurrence contribute 2 and 1 in the two alternative blocks of C'. Shifts in the constant term do not affect rank. If intervals overlap, grouping by components and summing columns gives exactly the aggregate row totals.

**Rank lemma: q<=2p.** For q<=4 this follows from p>=2. For q>=5 at most one pair of blocks has been merged (if q=6, none). If a merge occurs it must be between different candidates, because the three intervals of a single candidate are disjoint. In any relation alpha row1+beta row2+gamma row3=0, if the actual block of C' is not merged, its column forces beta=0, and at least one separate alternative block of C' then forces gamma=0. If its actual block is merged, both alternative blocks are separate; their equations -beta-2gamma=0 and -beta-gamma=0 force beta=gamma=0. In either case the nonzero first row forces alpha=0. The aggregate rank is three, hence p=3, proving q<=6=2p. This analytic proof is enough. An independent Lean kernel certificate verifies the stronger finite statement for every set partition of the six columns, even partitions not arising from interval intersections; see the attached file.

For p=2, all possible choices with this rank have q<=4, so their total cost is O(k^4 * k^2/n^2)=O(k^6/n^2). For p=3 the corresponding cost is O(k^6 * k^3/n^3)=O(k^9/n^3). There are only boundedly many extension choices per candidate, and the number of component patterns is absolute. Thus (C2) costs O(k^6/n^2+k^9/n^3). This count includes interacting candidates and candidates with a shared actual edge.

Combining conditions, the exceptional fraction is bounded by

    O(k^3/n + k^6/n^2 + k^9/n^3).

If k^3/n<=1 this is O(k^3/n); otherwise the trivial bound one suffices. For k=o(n^(1/3)) this tends to zero. A good word has distinct exterior gaps, hence is not reversal-fixed; all its competitors are its two orientations. Writing N=binom(n,k), the distinct-polynomial count lies between (N-bad)/2 and (N+pal)/2, with pal<=bad. For bounded k<7 the prior fixed-weight asymptotic suffices. This gives the theorem.

## 5. Diagnostics and next frontier

Analytic proof; finite tests are independent checks, not premises:

- [OppositeSwapRanks.lean](../sims/OppositeSwapRanks.lean): Lean 4.36.0-rc2, kernel-checked by decide (not native_decide), 203 restricted-growth partitions. The certificate reports only propext, Classical.choice, Quot.sound. It proves all partitions with at least five blocks retain a nonzero 3x3 minor. The direct block proof above also establishes the needed rank bound without Lean.
- [Interaction diagnostic](../sims/interaction_laurent_agent15.py): PASS 13,800 distinct separated outer/middle triples for the earlier repeated-edge inequality; ten eligible genuinely interacting adjacent-deletion examples with same-side triple coincidences; exact continuant evaluation distinguishes an actual typed competitor for each. The previous connected-Laurent diagnostics and forced first extensions remain valid and are not repeated.

The main O(k^3/n) term now comes from primary gap/edge collisions, gap-value separation, and within-candidate locality rather than interacting candidates. A further improvement requires allowing those primary degeneracies (e.g. isolated repeated gap labels, equal actual edge weights, or candidate endpoint/neighbor interactions), not more verification of the already solved opposite-extension bottleneck. The full dense-weight count and complete non-reversal characterization remain open. No new solved original count, no claim of external priority.
