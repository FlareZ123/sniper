# Unbounded width-two order positivity with a chain of length at most six

Agent 23, 2026-12-10. New author-level partial theorem towards Ferroni–Morales–Panova Conjecture 7.1, [published source](https://doi.org/10.1112/plms.70204), [arXiv:2503.16403](https://arxiv.org/abs/2503.16403). The conjecture concerns ordinary coefficientwise positivity of the weak order polynomial of every width-two poset. This is separate from the now internally verified generalized-snake Conjecture 5.2. It neither claims to resolve the whole width-two conjecture nor increments the original solution count.

**Theorem.** Suppose a finite poset P is partitioned into two chains, one of cardinality at most six. Then every coefficient of its weak order polynomial Ω(P;t) is nonnegative. There is no bound on the other chain's length, the number of incomparability edges, or the component excess. This follows from an exact finite certificate of polynomial positivity on the entire nonnegative orthant of interval-type multiplicities. The certificates cover all 64 paths for lengths 1 through 5 (756 integer-weighted arithmetic–geometric mean triples), and all 132 paths at length 6 via 76 reflection representatives (5,717 further triples), using positive homogeneous multipliers.

## 1. Board and linear coefficient

Let the two chains have elements A_1<...<A_a and B_1<...<B_b. For B_j the incomparable A-indices form an interval of the form l_j < i <= r_j, 0<=l_j<=r_j<=a. Both endpoints are nondecreasing in j: l_j counts A-elements below B_j and r_j counts A-elements not strictly above B_j. Conversely such a monotone interval board defines a consistent two-chain poset (cross-comparabilities are given by i<=l_j and i>r_j); only the forward correspondence is needed.

Let h_k be the number of increasing matchings of k incomparable pairs, i.e. choose i_1<...<i_k and j_1<...<j_k and require every (A_i_s,B_j_s) incomparable. Set h_0=1. The weak order polynomial is

    Ω(P;t) = sum_(k=0)^min(a,b) h_k binom(t+a+b-1-k,a+b).     (1)

Here is a direct proof. Choose the natural labeling which puts as many A-elements as possible before each B_j, namely A_1,...,A_(r_j). This is a linear extension since both endpoints are nondecreasing and A-elements after B_j which are comparable to it are strictly above it. Under that labeling, a descent of any linear extension is exactly an adjacent pair B_j A_i which is incomparable. Its descent pairs therefore form an increasing matching. Conversely, for a given matching, the increasing-label run ending at the first descent B_j contains exactly the preceding B-chain elements through j and A-chain elements through i-1. Between successive descent pairs (i,j),(i',j') the run contains A_i,...,A_(i'-1) and B_(j+1),...,B_j'. The last run contains the remaining elements. Sort each run by the natural labels. Incomparability of the marked pairs ensures that the first and last labels of each prescribed run are the required endpoints. Across any prescribed break, a later A below an earlier B or later B below an earlier A would force the marked incomparable pair to be comparable, by the two chain orders. Thus the sorted runs yield a linear extension with precisely those descents, uniquely. Finally, standard tie-breaking by increasing natural labels partitions weak maps according to these extensions; a sequence of n weakly increasing values in [t] must strictly increase at each of its k descents. Subtract the accumulated strict increments to count binom(t+n-1-k,n), proving (1).

If a=0 or b=0 we have a chain, whose weak order polynomial is a product of nonnegative linear factors divided by n!, including the empty polynomial 1. Henceforth a,b>=1 and n=a+b. Extracting the coefficient of t in (1) gives

    n! [t]Ω = sum_k (-1)^k k! (n-1-k)! h_k.

For fixed a multiply the linear coefficient by the positive factor n!/(b-1)! and denote the result by S_a:

    S_a = sum_(k=0)^a (-1)^k k! h_k (b)_(a-k),               (2)

where (b)_r=b(b+1)...(b+r-1) is rising factorial, (b)_0=1, and out-of-range matchings have count zero.

## 2. A finite Newton-coefficient formula for arbitrary multiplicities

An interval type is (l,r), 0<=l<=r<=a. Types of consecutive columns form a chain in the coordinatewise partial order. Extend the distinct types to a saturated path from (0,0) to (a,a) in the triangular lattice l<=r, moving one coordinate by one at each step. This is always possible: between any comparable endpoints first increase r then l, with no violation of l<=r. There are Catalan(a) such paths, counted by the standard reflection argument (all binom(2a,a) step sequences minus binom(2a,a-1) paths crossing the diagonal). Thus each monotone board is obtained by assigning nonnegative integer multiplicities x_tau to the types of one path. Empty intervals l=r are immaterial to matchings, so combine their multiplicities into a single empty type at the front. This changes neither b nor h_k; the relative order of nonempty types is preserved.

For a fixed path and a multiplicity vector x, h_k is a polynomial of total degree at most k: group increasing matchings by the number m_tau of selected columns of each type, obtaining a sum of constants times products of binom(x_tau,m_tau), with sum m_tau=k. Therefore S_a in (2) is a polynomial of total degree at most a. At b=0, define it by this same polynomial expression: its value is zero for a>0. We will prove nonnegativity on the entire real nonnegative orthant, a stronger statement than required for integer multiplicities.

For a vector m of nonnegative integers of total size m_*<=a, let B(m) be the subboard comprising exactly these m_tau columns. The coefficient C(m) of the Newton basis monomial product_tau binom(x_tau,m_tau) in S_a is the corresponding mixed finite difference at the zero vector. For m_*=0 the coefficient is zero. For 1<=m_*<=a the explicit formula is

    C(m) = binom(a-1,m_*-1) *
           sum_(k=0)^min(a,m_*) (-1)^k k! (a-k)! h_k(B(m)). (3)

Proof: label the m_* columns and expand the mixed difference as the alternating sum over their subsets. For a fixed increasing matching with k selected columns, it appears in the h_k of exactly the subsets containing those columns. Its contribution from the rising-factorial part of (2) is

    Δ^(m_*-k) (b)_(a-k) evaluated at b=k
      = (a-k)!/(a-m_*)! * (m_*)_(a-m_*).

The equality follows by iterating Δ(b)_r=r(b+1)_(r-1), including zero iterations. Since (m_*)_(a-m_*)/(a-m_*)! = binom(a-1,m_*-1), summing over matchings proves (3). In particular all coefficients can be generated with boards of at most a columns, regardless of the eventual long-chain length.

## 3. Exact certificate on each entire orthant

For each saturated path and each vector m of total size at most a, compute h_k(B(m)) by the exact prefix recurrence

    H(i,j,k)=H(i-1,j,k)+H(i,j-1,k)-H(i-1,j-1,k)
             + 1_[(i,j) incomparable] H(i-1,j-1,k-1)

for k>=1, with H(i,j,0)=1 and H(i,0,k)=H(0,j,k)=0 for k>0. Inclusion-exclusion counts the matchings avoiding the last row or column; when both are used in an increasing matching they must be matched to each other, giving the last term. This is an exhaustive recurrence, not a probabilistic count.

Use (3) and expand each binom(x,m) into ordinary monomials by multiplying the m factors x-j, 0<=j<m, and dividing by m!. Multiplying S_a by a! gives an integer coefficient vector, since every denominator product divides a! when the total degree is <=a. This provides a finite exact input to the certificate search. Ordinary monomial coefficients need not all be nonnegative; even at a=4 there are negative coefficients.

For a multi-index alpha, write X^alpha for its monomial. If beta+gamma=2alpha componentwise, then for every nonnegative X,

    X^beta + X^gamma - 2X^alpha >= 0.                        (4)

Indeed let m=min(beta,gamma) componentwise, beta=m+2u, gamma=m+2v. Then alpha=m+u+v and the left side equals X^m (X^u-X^v)^2. This also handles zero variables.

The integer-only [replay script](../sims/check_width2_multiplicity23.py) searches for a decomposition

    2 a! S_a(X) = R(X)
                 + sum_j q_j (X^beta_j+X^gamma_j-2X^alpha_j),

where every q_j is a positive integer, all exponent vectors are nonnegative, beta_j+gamma_j=2alpha_j, and R has nonnegative integer coefficients. The deterministic greedy search considers each homogeneous degree separately, and for each initially negative term uses pairs of initially positive monomials at its midpoint, never consuming more than their remaining coefficients. Crucially, correctness does not assume the greedy search will succeed: the script replays every returned triple on the original integer coefficient map, checks the midpoint relation and nonnegative multiplier, and asserts all coefficients of the residue nonnegative. No floating point, optimization solver or unbounded enumeration is involved.

Exact local replay (Python 3, no external dependencies):

| Short length a | Saturated paths | Verified triples |
|---:|---:|---:|
| 1 | 1 | 0 |
| 2 | 2 | 0 |
| 3 | 5 | 0 |
| 4 | 14 | 79 |
| 5 | 42 | 677 |
| Total | 64 | 756 |

Thus by (4) and the explicitly checked polynomial identities, S_a>=0 for all nonnegative multiplicities of all path types, proving [t]Ω>=0 for every a<=5 and arbitrary b.

## 4. Extension to short-chain length six by homogeneous elevation

The failure of the direct midpoint allocation at a=6 is overcome by a homogeneous multiplier. Write S_a=sum_d P_d, where P_d is homogeneous of degree d. Set B=X_1+...+X_q (the total multiplicity). For each d separately it is sufficient to certify B^N P_d>=0 for some integer N>=0: B>0 off the origin on the nonnegative orthant, and S_a(0)=0. Thus the same certificate (4) applies after exact multiplication by B. The exponent N may depend on the path and the degree; no uniform division at zero is needed.

A reversal of both chain orders transforms the nonempty column sequence by reversing its order and replacing (l,r) with (a-r,a-l). This gives a bijection on increasing matchings in every size k and preserves S_a (with permuted multiplicities); the merged empty type stays the same. Therefore the 132 saturated paths for a=6 reduce to exactly 76 distinct representatives after reflection and merging empty types. The [elevated replay](../sims/check_width2_elevated23.py) independently generates all paths, computes representatives, forms the homogeneous integer coefficient maps via (3), and tries midpoint allocation at each elevation N=0,1,...,6. Multiplication by B is literal coefficient shift-and-sum over each variable. As before the search is not trusted: every accepted certificate is replayed on the exact elevated polynomial, verifying all midpoint equalities, positive integer multipliers, and nonnegative residual coefficients.

The exact replay gives 5,717 triples for the 76 representatives. Of their 456 homogeneous pieces, 440 need N=0, fourteen need N=1 and two need N=3. Thus every length-six path polynomial has nonnegative homogeneous pieces on the entire nonnegative orthant and therefore has S_6>=0. This proves linear coefficient nonnegativity for short length up to six and arbitrarily long other chain. The elevation procedure is reusable for larger short lengths.

## 5. All coefficients and precise scope

The class of posets under consideration is hereditary under induced subposets (restrict both chains). For nonnegative integers x,y, cutting a weak map at x gives the polynomial identity

    Ω(P;x+y) = sum_(I order ideal) Ω(I;x) Ω(P\I;y).

For nonempty P, differentiate in y at y=0. Only proper ideals contribute, giving

    Ω'(P;x) = sum_(I proper ideal) Ω(I;x) [t]Ω(P\I;t).

Induct on |P|, using the established linear-coefficient nonnegativity of the complementary induced subposets and the induction hypothesis for I. The derivative has nonnegative coefficients. Since Ω(P;0)=0 for nonempty P, all coefficients of Ω(P;t) are nonnegative, completing the theorem. It covers arbitrarily dense incomparability graphs, e.g. the disjoint union of chains of lengths 5 and b, so is not implied by bounded-component-excess results.

The method is new at the level of the repository's FMP frontier and source-specific priority remains pending. It is not a proof of the entire FMP conjecture. At a=6 the direct midpoint certificate cone can fail; the elevation in Section 4 resolves that obstruction. At a=7, the most demanding prefix-then-suffix path is not yet certified by the tested low elevations; the full short-length-seven family remains open in this approach. This is a failure of a sufficient condition, not an actual negative order-polynomial coefficient. An even earlier direct Jacobi-positive cone also fails: a=2,b=3, rows with incomparable intervals [0,2),[0,3) gives h=(1,5,3), but the transformed polynomial (1-x)^2 h(-x/(1-x)) has shifted Jacobi coefficients (1/6,-1/15,9/10) in P_j^(0,1)(1-2x). It still has positive linear order coefficient. These are explicit barriers to naive global sufficient conditions.

Formal evidence: [Width2AMGM23.lean](../sims/Width2AMGM23.lean), blob 0b00443dec92a9710aba23143a44a0ce8acd3eb0, five named declarations checked under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. It checks the scalar square identity, power-factor identity, rising-factorial last-factor and difference identities, and nonnegative weighted cancellation. The finite path/multiplicity certificate itself is a separate exact Python replay, blob 4359bbfe2a69e487eac844b72bb415eb7071403b; the elevated replay is blob e2e7556d761963e7652c5925a9ffb29cb238c1df. Neither the full order-polynomial correspondence nor the entire finite enumeration is claimed kernel formalized. Independent mathematical review and scoped external priority remain required.
