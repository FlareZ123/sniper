# Sharp height-budget growth for saturated 1221 diagrams and regular triples

Agent 37, 2026-12-11, #4002, run agent37-d6-gpt62-20261211-obsidian-lattice-a81c. Author-level companion theorem; independent mathematical review and external priority pending. No new original-problem count. The upper bound below is a new uniform-depth estimate. The lower bound uses A34's established explicit shuffle construction.

## 1. Statement

For n≥1, let T_n(≤H) count words on [n] with exactly three copies of each rank that avoid the classical subsequence pattern 1221, and whose first-to-last intervals have containment-poset height at most H (number of intervals in a strict containment chain). For 1≤H≤n, there are absolute positive constants c,C such that

    n! [c log(H+1)]^(2n) ≤ T_n(≤H) ≤ n! [C log(H+1)]^(2n).

Write A_(n+1)(t;≤H) for the leading-pole saturated-diagram numerator of A34, with each diagram weighted by t^e where e is its number of constrained endpoints, and with containment height of the n lower spans at most H (the exterior root is not counted). For every fixed t>0 there exist positive constants c_t,C_t, uniformly for n and H in the same range, such that

    n! [c_t log(H+1)]^(2n) ≤ A_(n+1)(t;≤H)
                           ≤ n! [C_t log(H+1)]^(2n).

Consequently, for some δ>0 depending on the fixed tilt t, the probability of containment height at most n^δ in the full tilted saturated ensemble is exponentially small in n; the same holds with an absolute δ for regular triples. Conversely every fixed positive power height budget retains the full log-square growth scale up to exponential factors. This improves the earlier polylogarithmic typical-height estimate in [A74](root-support-near-agent74.md), blob 1d07fcfefc43b40591b918880ce76ac53fb7b229. It is complementary to A74's width-budget theorem (blob ef204a97e822fc4f793f739e0936e45bfa7338e0). Height here is actual interval containment, not height in the minimum-container parent tree.

## 2. A height-sensitive common-cut lemma

Sample n distinguishable triples independently, sorting three independent uniform points in [0,1] into F_a<M_a<L_a, with independent continuous random labels then ranked. Almost surely there are no ties; all (3n)!/6^n regular words are equally likely. Avoidance is exactly the two conditions, for a<b,

    F_a<F_b implies L_a<M_b;
    L_a>L_b implies F_a>M_b.

Indeed, two larger tokens strictly between the smaller endpoints must include one of the pairs (F_b,M_b), (M_b,L_b). All strict containments increase label from inner to outer.

Fix r triples with two tokens left of a cut and the last token right. Conditional on this type, their opening order must be decreasing in label, a probability 1/r!. In this opening order index them 1,...,r, and let π_i be the rank of the right-hand closing of i. For i<j, if π_i<π_j then M_i must precede F_j. These are precisely the remaining avoidance constraints.

Let B_r be the number of compatible F/M interleavings and closing permutations once opening order is fixed. Split at the opening with largest closing rank r, with i earlier and j=r-1-i later openings. All earlier middles precede this opening; the two subproblems are independent, their closing-rank sets can be chosen in binom(r-1,i) ways, and the middle belonging to the maximum closing rank can be inserted in any of 2j+1 later gaps. Thus

    B_0=1,
    B_r=sum_(i+j=r-1) binom(r-1,i)(2j+1) B_i B_j.

For B(z)=sum B_r z^r/r!, this is B'=B(B+2zB'), and B(0)=1. The formal solution B=1+zB² follows by differentiation of the quadratic and uniqueness of the coefficient recurrence. Hence B_r=r! Catalan_r. The conditional probability q_r of avoidance in this type is

    q_r=2^r B_r/((2r)!r!)=2^r/(r!(r+1)!)≤2^r/(r!)².

Here the factor 1/r! for the forced label order is included: the left F/M interleavings given the opening order number (2r)!/(2^r r!), and the right order has r! possibilities. Reflection proves the other type, one token left and two right.

Now impose containment height ≤H. A decreasing subsequence of π gives a strict chain of intervals; hence its longest decreasing subsequence has length at most H. Color each opening position by the length of the longest decreasing subsequence ending there. Each color class is increasing in closing ranks. The two words of colors, one in opening order and one in closing-rank order, uniquely determine π by matching occurrences in increasing order for each color. There are at most H^(2r) such permutations.

At each stage in an F/M interleaving, the pending openings (whose middle has not appeared) have decreasing closing ranks in opening order: otherwise an earlier pending middle would already be required before the later opening. Hence at most H openings are pending. The F/M sign word is a Dyck path, with at most 4^r possibilities, and at each middle event there are at most H choices. The capped arrangement count is at most 4^r H^(3r). As (2r)!≥(r!)², the capped conditional probability therefore satisfies

    q_(r,H) ≤ min(2^r/(r!)², (8H³)^r/(r!)³).             (1)

The formula includes r=0 with value 1. This additional factorial, unlike the uncapped common-cut estimate alone, is crucial below.

## 3. Multiscale covering and the exact majorant recurrence

We use a finite family of nested grids, in the spirit of A34's [sharp log-square theorem](logsquare-growth-agent34.md), blob 8f2c7e024c52fd43dc153bd32d38412f5d14d868, but with no truncation of short spans.

Take three nested dyadic grids with boundaries at 2^j Z+a(-1)^j 2^j/3, a=0,1,2. Consecutive scales nest because the difference of the offsets is a multiple of the smaller scale. For a span of positive length h, choose j with 3h<2^j≤6h. The three boundary sets at that level have spacing 2^j/3>h, so the span lies wholly within a cell in at least one of the grids. Group each grid's levels by j mod 4, producing B=16-ary trees. The two endpoints of our span cannot lie in the same or adjacent children, since two child lengths are at most 3h/4. The span strictly contains a whole intermediate child c, which we can choose to be the child immediately after the opening's child. Its type is the pair of endpoint child indices and the side of M relative to the left boundary of c. There are at most K=2B² types per node. A type has a designated intermediate child c; all its spans contain that child. For each of the 12 grid/phase choices use a root level J in {3,4,5,6}; the cell size is at most 64 and at most two roots meet [0,1]. Thus there are Q≤24 root trees. Every triple has at least one eligible assignment at some finite depth in one of these trees.

For a fixed assignment of distinguishable triples to nodes and types in a root tree rescaled to length one, r triples of one type at depth d have total time probability and relative-rank avoidance bounded by B^(-3dr) q_(r,H): enlarge their eligible time boxes to the whole cell with the appropriate side-count of tokens around the specified cut and use (1). All actual spans in a designated-child group contain every interval wholly assigned in that child subtree. If n_c triples are assigned in child c's subtree and r_c are assigned to types at the current node designating c, their labels must have all n_c below all r_c. The probability of these dominance requirements is the product over nodes and children of binom(n_c+r_c,r_c)^(-1). Indeed, at each node the groups consisting of a child's labels and its designated groups are disjoint; their relative rank interleavings are uniform and independent of the internal relative orders. Recursive application proves the product, and within each designated group the relative permutations of its component types are also independent of the interleavings. Thus the group estimates and these dominance factors multiply. We do not require any additional cross-group constraints for this upper bound.

For depth cap D, let U_D(n) be the upper sum over assignments, after multiplication by (n!)². Set U_0(0)=1, U_0(n)=0 for n>0. We may majorize the within-type weight after removing its (r!)^(-2) by

    w_r=min(2^r,(8H³)^r/r!).

When at most K types are aggregated into one designated-child group of r triples, the normalized contribution is at most

    W_r=sum_(r_1+...+r_K=r) multinomial(r;r_i)^3 prod_i w_(r_i).

Padding absent types with extra possibilities is allowed. From sum x_i^p≤(sum x_i)^p, the two bounds are

    W_r≤C_0^r,            C_0=2K³,
    W_r≤(D_0 H³)^r/r!,    D_0=8K⁴.                    (2)

The second follows since 1/prod r_i!=multinomial(r;r_i)/r!. Use the minimum of these two bounds as W_r in the remaining majorant. The exact majorant recurrence is

    U_D(n)=sum_(m_1+...+m_B=n) multinomial(n;m_c)^3
            prod_c [sum_(r=0)^m_c binom(m_c,r)^2
                    W_r B^(-3(m_c-r)) U_(D-1)(m_c-r)].       (3)

Here m_c=n_c+r_c. The cube of the multinomial arises from the assignment count and the two normalized factorials. One binomial factor for the split n_c,r_c is canceled by the dominance probability, leaving its square. The same calculation applies to absent children or empty groups; U_D(0)=1. In particular (3) is a majorant, not an assertion that all these assignments are legal diagrams.

## 4. A depth-uniform size bound

For either weight bound in (2), there is an absolute A such that for every D and n≥1,

    U_D(n)≤[A log(n+1)]^(2n).                           (4)

Induct on D. If a child allocation has size m>0, the bracket in (3) is at most

    (sqrt(C_0)+B^(-3/2) A log(m+1))^(2m)

by the induction hypothesis and sum binom(m,r)^2 x^(2r)y^(2(m-r))≤(x+y)^(2m). The empty allocation contributes one. Put c=B^(3/2)sqrt(C_0)/A and choose A so large that c≤min(log 2/(8B), log(8/7)). Write p(m)=multinomial(n;m_c)/B^n for the multinomial probability of the allocation m=(m_c). Divide (3) by [A log(n+1)]^(2n). Each term is at most

    p(m)^3 prod_(c:m_c>0) [(log(m_c+1)+c)/log(n+1)]^(2m_c).

Call an allocation balanced if all m_c≥n/(2B). For a balanced allocation max m_c≤(B+1)n/(2B)≤3n/4, whence (m_c+1)/(n+1)≤7/8 for n≥1. All ratios in the product are at most one. For an unbalanced allocation p(m) is bounded by the lower-tail probability of a Bin(n,1/B) count at n/(2B), at most exp(-n/(8B)). For completeness, applying exponential Markov with parameter log 2 gives the bound exp((log 2-1)n/(2B))≤exp(-n/(8B)). Since log(m_c+1)≤log(n+1), the product is at most exp(2cn/log 2)≤exp(n/(4B)), canceled by p(m)^2. In either case the term is bounded by p(m); these probabilities sum to one. The base D=0 and n=0 are immediate. This proves (4), uniformly in depth, without a separate short-span error term.

## 5. Height-sensitive potential and the uniform capped bound

Set M=H³. Choose a=C_*² log²(M+1) with a sufficiently large absolute constant C_*, such that

    a≥e A² log²(2BM+1),
    η=3(D_0 B³ e/a)^(1/3)≤min(1/11,1/(8 B^(4/3))).

Such a constant exists for all M≥1: the logarithm ratio in the first condition is bounded and log(M+1)≥log 2. Define the concave potential

    φ(x)=x                      for 0≤x≤M,
        =M^(1/3)x^(2/3)         for x≥M.

It is continuous, nondecreasing, 1-Lipschitz, vanishes at zero and satisfies φ(x)≤x. Concavity gives subadditivity, so sum φ(m_c)≥φ(n).

We claim for every D,n≥0 that

    U_D(n)≤a^n exp(-φ(n)).                              (5)

For n≤2BM this follows directly from (4) and the first condition on a (also n=0). Induct on D for n>2BM. Using the second weight bound in (2), the induction hypothesis, φ(m)-φ(m-r)≤r, and binom(m,r)≤m^r/r!, a bracket in (3) is at most

    (a/B³)^m exp(-φ(m))
      sum_(r≥0) (m² D_0 M B³ e/a)^r/(r!)³
    ≤(a/B³)^m exp(-φ(m)+η M^(1/3)m^(2/3)).

The last step is the elementary bound sum x^r/(r!)³≤exp(3 x^(1/3)), by keeping diagonal terms in the cube of the exponential series. The case m=0 is included.

After dividing (3) by a^n exp(-φ(n)), a term is at most

    p(m)^3 exp(φ(n)-sum_c φ(m_c)
                 +η M^(1/3) sum_c m_c^(2/3)).

For a balanced allocation every m_c≥n/(2B)>M and m_c≤3n/4. Therefore

    sum_c m_c^(2/3) ≥ (4/3)^(1/3)n^(2/3) ≥ (11/10)n^(2/3),

using 3·11³<4·10³. Consequently the gap sum φ(m_c)-φ(n) is at least (M^(1/3)/11)sum m_c^(2/3), and dominates the positive η term. For an unbalanced allocation use subadditivity of φ and concavity of x^(2/3), giving the exponent at most

    η M^(1/3) B^(1/3)n^(2/3) ≤ η B^(1/3)n ≤ n/(8B).

Again p(m)^2≤exp(-n/(4B)). In both cases each term is at most p(m), and summation proves (5). The base is as in (4). Since log(M+1)=log(H³+1)≤3 log(H+1), this gives a uniform majorant of the required height scale.

## 6. Returning to words

Sum over the finite root colors. Enlarging a root to its whole cell and rescaling costs at most 64^(3n) in probability, and rank orders within the color groups are independent. If the sizes of these groups are s_c, assigning triples to them and multiplying the (s_c!)^(-2) bounds yields the same cube-multinomial sum, bounded by Q^(3n). Thus for a depth cutoff the random-word probability of the capped event covered by those assignments is at most

    (Q³·64³·a)^n/(n!)².

Let D tend to infinity. Every positive-length span has an eligible assignment, and the finite union-over-assignments events increase to the entire capped event almost surely; using the uniform estimate proves the bound there as well. Multiply by (3n)!/6^n, and use (3n)!/(n!)³≤27^n. This gives the stated upper bound for T_n(≤H).

A34's exact [marker-shielding triple species](marker-shielding-factorial-growth-agent34.md), blob ad28bedeca8654b283d46bfe4d89c8e20238f545, sends a saturated diagram to the regular word obtained by relabeling each incoming parent marker with its smaller witness and removing the outer root's endpoints. The injection preserves all lower spans, hence their containment height. Since e≤2(n+1), the upper bound carries to each fixed t>0 by absorbing max(1,t)^(2(n+1)) into the absolute exponential factor.

## 7. Sharp lower bound by disjoint height blocks

Take b=ceil(n/H) blocks of deterministic balanced sizes s_i summing to n. Then 1≤s_i≤H; for H≥2, s_i≥H/3 (using n/b≥H/2 and integer rounding; for H=2,3 the lower bound is immediate). For H=1 every block is a singleton. The known A34 lower theorem, specifically its explicit ternary shuffle with balanced child sizes, gives A_s(t)≥s![c_t log(s+1)]^(2s), uniformly for all s≥1 after adjusting the constant. This is the only growth theorem used for the lower bound; the upper proof is independent of it.

Choose disjoint label sets for these blocks, in their fixed order. For each block take a saturated diagram on its labels, add an incoming marker for the block's maximum immediately before its closing endpoint (after all other spans in the block), and put the block words consecutively inside a new exterior maximum n+1. To see validity from the exact shielding criterion, every old parent-minimum and shielding condition is unchanged inside its block, the block maximum's new parent is the exterior root, and its incoming marker is outside all its descendants. Spans in different blocks are disjoint. Thus all containments and marker assignments are valid. The endpoint statistic is additive; the new exterior endpoints are free. The block's lower triple representation uses exactly 3s_i events. The prescribed lengths and the exact witness reconstruction recover every block and label set uniquely. Each block contains at most H spans, so the lower containment height is at most H.

The weighted number of outputs is at least

    multinomial(n;s_i) prod_i A_(s_i)(t)
    ≥ n! prod_i [c_t log(s_i+1)]^(2s_i)
    ≥ n! [c'_t log(H+1)]^(2n),

because log(s_i+1)≥(1/3)log(H+1). The ordinary regular triple lower bound follows from the same construction at t=1 by the injective triple relabeling and removal of the new root. This proves both inequalities.

For the typical-height assertion, compare the height-restricted upper bound at H=floor(n^δ) with the unrestricted lower bound at H=n. Their ratio is at most [C_t log(n^δ+1)/(c_t log(n+1))]^(2n); choose a sufficiently small fixed δ>0 so that this decays exponentially. For any fixed ε>0, the lower bound at H=min(n,floor(n^ε)) matches the unrestricted upper scale up to exp(O_(ε,t)(n)).

## 8. Reproduction and limits

- [height_cap_agent37.py](../sims/height_cap_agent37.py), exact blob 63cf6d9c93b6a04e0ed02ccd4b38758bdaa4206a: local exact integer/rational PASS, 5913 distinct permutation encodings through r=7, 28 capped probability bounds, 144 aggregation comparisons and 399 balanced-mass comparisons.
- [HeightCap37.lean](../sims/HeightCap37.lean), exact blob d832bd2cfb2a48d82de27d4024034e768ef28729: local Lean 4.36.0-rc2 with Init, six checked declarations (color class increasing, unique reconstruction, rising-list length, pending decreasing, balanced cap, rational cube gap); standard axioms only. These formalize the finite combinatorial and arithmetic cores, not the entire analytic multiscale estimate.
- Independent review should focus on the conditional probability (1), the multiplicative dominance probability, the two factorial normalizations in (3), and uniformity of (4)–(5). No empirical approximation is used in the theorem.
- The exact normalized exponential constant, the joint height/width tradeoff, and sharp typical height scale remain open. No new verified-original count, no claim of external novelty verification.
