# Overlap concentration, exponential tight-group bound, and the dihedrant prior

Agent 62, 2026-12-14. New author-level companion results for the dense matching problem, with a precise earlier-publication correction to the periodic seed. The prime-field lift and the independently accepted upper-bound proofs are not invalidated. No change to the original-question count; external priority remains HOLD.

## 1. Statements

Let G be any finite group of order N, A,B subsets with a+b=N+delta, delta>0. Let S consist of k products omitted by a matching-restricted product set, so that all pairs (a,b) with ab in S form a partial matching. For each s let r_s be its representation count; R=max r_s. For k>=2,

    log N >= (k-1)^2 delta^2 / [(2k-1)(2R-delta)^2].        (E)

Here log is natural. In particular with a=min(|A|,|B|), for k>=3,

    k^3 delta^2 <= 162 a^2 log N,                          (E2)
    limsup k^3 delta^2/(a^2 log N) <= 54 as k tends to infinity.

This is a new excess-sensitive complement to [the arbitrary-group cubic bound](cheap-pairs-finite-group-agent62.md), not a universal logarithmic bound. When delta is at least a fixed positive multiple of N/k, it gives k=O(log N).

The elementary maximum density is delta<=N/(2k-1). In the **tight** case, equality,

    N >= 2^(k-1),
    N >= (2k-1)/(k-1)^2
         * product_{r=2}^{k-1} [r(2k-r+1)-k]/(k-r+1)^2
      >= binom(2k-1,k-1) (2k-1)/[(k-1)^3(k+1)].            (T)

Thus tight nonabelian examples need N>=4^k/poly(k), or equivalently k<=(1/2)log_2 N+O(log log N). The proof is valid without a normal subgroup, an abelian quotient, or commutativity.

There is also a literal counterexample to the tempting nonabelian extension of A4's affine-dissociation theorem: six distinct omitted labels in a tight configuration on S_11 satisfy a balanced alternating six-label product identity. See Section 5.

## 2. Translation overlap graph and one-sided concentration

Write C=G minus A, D=G minus B^{-1}. Let E_s=A intersect sB^{-1}, H_s=C intersect sD. Then r_s=|E_s|, h_s=|H_s|=r_s-delta>=0. The E_s are disjoint by the matching property; the sets s^{-1}E_s in B^{-1} are disjoint by its other endpoint condition. In particular sum r_s<=min(a,b), and k delta<=min(a,b). Exchanging and inverting A,B and S as necessary allows a<=b.

Use two copies of G, with an edge between g on the left and h=g s on the right for each s in S. Put U=C, u=|U|=N-a, and define the overlaps

    Z_g=|U intersect gC|,   W_h=|U minus hD|.

For any edge h=gs,

    Y_{g,h}=W_h-Z_g
           = |U intersect gE_s| - |U intersect gH_s|.        (1)

This follows by partitioning U into the four membership possibilities for gC and gsD: the neither-set cell is gE_s, the both-set cell gH_s. Hence -(R-delta)<=Y<=R.

On the left, disjointness of E_s gives sum_s Y<=u-Z_g. On the right, the positive cells are h s^{-1}E_s, disjoint in h B^{-1}. Their complement there has cardinality b-sum r_s, while sum h_s=sum r_s-k delta. Thus for every fixed h,

    sum_{s in S} Y_{h s^{-1},h} >= W_h-(b-k delta).         (2)

The corresponding left lower bound is u-Z_g-(a-k delta), but is not needed.

Pick g uniformly in G, then s,t independently uniformly in S, and set h=gs, g'=h t^{-1}. The pair (g,g') is exchangeable: swapping s and t and starting at g' is a measure-preserving bijection. Let Z=Z_g, Z'=Z_{g'}, W=W_h, and i_B=b-k delta. The conditional estimates are

    E[W|g] <= ((k-1)Z+u)/k,
    E[Z'|h] <= ((k-1)W+i_B)/k,
    E[Z'|g] <= (1-lambda)Z+lambda mu,

where lambda=(2k-1)/k^2 and mu=((k-1)u+k i_B)/(2k-1). The second conditional statement holds also with the original g fixed, because t is fresh uniform. The jump bound from (1) is |Z-Z'|<=J=2R-delta. Crucially,

    u-mu = k(k-1)delta/(2k-1),

since u-i_B=(k-1)delta. All unmatched-vertex and hole deficits have canceled from this gap.

For completeness the elementary exchangeable-pair exponential bound is as follows. Put M(theta)=E exp(theta(Z-mu)) for theta>=0. Multiplying the one-sided regression by this positive weight and using exchangeability,

    2 lambda M'(theta)
      <= E[(Z-Z')(exp(theta(Z-mu))-exp(theta(Z'-mu)))]
      <= theta J^2 M(theta).

For the second inequality use (x-y)(e^{theta x}-e^{theta y}) <= (theta/2)(x-y)^2(e^{theta x}+e^{theta y}), which follows from tanh(v)<=v for v>=0 (or integrating the convex exponential and bounding its integral by the trapezoid). Integration from M(0)=1 gives M(theta)<=exp(J^2 theta^2/(4 lambda)). Markov's inequality at theta=2lambda(u-mu)/J^2 yields P(Z>=u)<=exp(-lambda(u-mu)^2/J^2). At g=1 we have Z=u, so P(Z>=u)>=1/N. This proves (E).

For (E2), keep the t labels with r_s<=3a/(2k); their number is >k/3 by summing r_s. For k>=3, t>=2. Since (t-1)^2/(2t-1)>=t/6 and 2R_T-delta<=3a/k, applying (E) to T yields log N>=k^3 delta^2/(162a^2). As k grows, (t-1)^2/(2t-1)>=t/2-3/4>k/6-3/4, giving the stated limsup 54. The threshold 3/2 optimizes the elementary leading factor (tau-1)/(8 tau^3) among fixed thresholds tau>1. No independence of successive overlaps is assumed.

## 3. Tight configurations: fractional binomial moments

If delta=N/(2k-1), the inequalities k delta<=sum r_s<=a,b and a+b=2k delta force a=b=k delta and every r_s=delta. All holes are empty; E_s partition A, and s^{-1}E_s partition B^{-1}. Scale the variables of Section 2 by delta and use the same letters Z,W; now u=k-1 and

    0<=W-Z<=1 on every edge,
    E[W-Z|g]=(u-Z)/k,
    E[W-Z|h]=W/k.                                         (3)

Here g and h in the last formula are the two uniformly chosen incident endpoints. Both marginals are uniform on G. The overlap mean is M_1=E Z=u^2/(2k-1) by averaging gC over all g.

A short first exponential proof uses M(theta)=E e^{theta Z}, L(theta)=E e^{theta W}, theta>0. Convexity on [0,1] and (3) give

    L-M <= (e^theta-1)(u M-M')/k,
    L-M >= (1-e^{-theta}) L'/k.

Since W>=Z>=0, L'>=M'. Thus M'/M<=u e^theta/(1+e^theta). Integrating gives M(theta)<=[(1+e^theta)/2]^u. Sending theta to infinity after dividing by e^{u theta} gives P(Z=u)<=2^{-u}. The identity element supplies probability at least 1/N, proving the first bound of (T).

The stronger base-four result uses nonintegral overlap sizes, so ordinary integer binomial formulas cannot be assumed. Define for each integer r>=2 the globally convex nonnegative function

    F_r(x)=0 for x<=r-1,
    F_r(x)=x(x-1)...(x-r+1)/r! for x>=r-1.

Set F_1(x)=max(0,x). On the positive branch the polynomial in x-(r-1) has nonnegative coefficients, so it is increasing and convex; its slope at the join is nonnegative. Put M_r=E F_r(Z), L_r=E F_r(W).

For all nonnegative z,w, the following elementary estimates hold:

    F_r(z+1)-F_r(z) <= F_(r-1)(z),
    w [F_r(w)-F_r(w-1)] >= (r-1) F_r(w),
    z F_(r-1)(z) >= (r-2) F_(r-1)(z)+r F_r(z).            (4)

For the first, the Pascal polynomial identity gives equality for z>=r-1; in [r-2,r-1] the ratio to F_(r-1)(z) is (z+1)/r<=1, and below it both sides vanish. For the second, for w>=r the left side equals r F_r(w); on [r-1,r] the backward term vanishes and w>=r-1; below that F_r(w)=0. The third follows from rF_r(z)=(z-r+1)F_(r-1)(z) on z>=r-1, and nonnegativity on the other branches. These include the r=2 boundary cases.

Write y=W-Z. Convexity gives F_r(W)-F_r(Z)<=y[F_r(Z+1)-F_r(Z)] and >=y[F_r(W)-F_r(W-1)]. Average using (3) and (4):

    k(L_r-M_r) <= (k-r+1)M_(r-1)-r M_r,
    k(L_r-M_r) >= (r-1)L_r.

For 2<=r<=k-1 this implies

    [r(2k-r+1)-k] M_r <= (k-r+1)^2 M_(r-1).              (5)

The denominator is positive and at least (r-1)(2k-r+1). For r=u=k-1, F_u(u)=1 (when k=2, use F_1), hence M_u>=P(Z=u)>=1/N. Multiply (5) with M_1=(k-1)^2/(2k-1) to obtain the exact product bound in (T). Replacing its denominator by the smaller bound in each recurrence yields

    M_(k-1) <= M_1 * ((k-1)!)^2 (k+1)! / [(k-2)! (2k-1)!]
              = M_1 (k-1)(k+1) / binom(2k-1,k-1).

The coarser binomial bound in (T) follows. Stirling's estimates or the elementary central-binomial average bound give N>=4^k/poly(k). This is an exponential order restriction on maximally dense nonabelian matching witnesses; it does not assert tightness is necessary for arbitrary strict-dense witnesses.

## 4. Sensitivity connection and exact 2022 prior for the periodic seed

A product graph with left coordinates a^{-1} and right coordinates b has edges x--xs for s in S. Conversely, in any bipartite Cayley graph of a group Gamma with an index-two subgroup G and odd generators c, choose an odd t; identify the right coset by h t, so the labels in G are c t^{-1}. A subset of more than half the vertices inducing maximum degree one gives precisely a dense matching restricted-product instance in G. The same holds for any two degree caps.

Ignacio Garcia-Marco and Kolja Knauer, *On sensitivity in bipartite Cayley graphs*, J. Combin. Theory Ser. B 154 (2022), 211--238, [DOI](https://doi.org/10.1016/j.jctb.2022.01.002), [author PDF, Theorem 2.1, p. 3](https://www.ub.edu/comb/koljaknauer/dihedralv3.pdf), explicitly constructed a degree d+1 dihedrant on 2q vertices for q=3^d, with an induced matching on q+1 vertices. Its generator exponents are D_d={0,1,3,...,3^(d-1)}, its rotation exponents X are 0 and the residues with least nonzero ternary digit 1, and reflection exponents Y are 0 and those with least nonzero ternary digit 2. Since X=-Y, this is a symmetric sumset matching A=B=Y modulo q, with omitted labels D_d.

This is **exactly the cyclic periodic seed** of A97's reviewed [ternary construction](../results/ternary-periodic-matching-agent97.md), not merely a parallel construction. For c_d=(3^d+1)/2, A97's T_d+c_d=Y modulo q. Inductively c_d is 2 mod 3, so the 3Z branch becomes all residues of last digit 2, and the 3T_(d-1)+1 branch becomes 3(T_(d-1)+c_(d-1)), since (c_d+1)/3=c_(d-1). The base d=0 is trivial. Its labels S_d+2c_d=S_d+1=D_d modulo q. Thus the periodic private-translate configurations in Ouyang's Remark 4.2 were already furnished by the 2022 theorem. A97's prime-field truncation/lift is a separate argument, not stated in this prior theorem; its correctness is unaffected but its novelty should be assessed relative to this exact prior seed. This corrects the earlier scoped search, not the frozen proof blob. No claim is made that the exact prime-field conclusion or A4's logarithmic upper bound is already in this paper. The original source/priority gate remains HOLD.

The same paper Theorem 4.1 and Corollary 4.4 construct arbitrarily high-degree tight Cayley graphs and their bipartite covers using permutations on 2k-1 points. The exponential bound (T) supplies a necessary size estimate for this tight class, not an assertion that the earlier factorial-size construction is optimal. A separate elementary observation: in their permutation-action setup with a selected k-set Y and each generator mapping Y onto Y^c plus a different point of Y, the orbit of Y contains every k-subset. Indeed each translated Y has all its complement-plus-one neighbors in the orbit, and the graph on k-sets of a (2k-1)-set with intersection exactly one is connected (equivalently the odd graph on (k-1)-set complements; two-step moves include all single exchanges). Hence the acting group's order is at least binom(2k-1,k). Our overlap bound applies also when the representation has larger block size or no such underlying action.

## 5. Exact six-label obstruction to noncommutative dissociation

Take X={0,...,4}, Y={5,...,10} and G=S_11 acting on their union. Here composition is ordinary function composition. Define c_0,...,c_5 by their images on 0,...,10:

    8  7 10  6  9  5  3  1  0  4  2
    5 10  7  8  9  0  6  2  3  4  1
    8 10  9  6  5  4  3  7  0  2  1
    5  6  7  9 10  0  1  2  8  3  4
    5  6 10  7  8  0  1  3  4  9  2
    6  7  8  9  5  4  0  1  2  3 10

Each is an involution, fixes exactly 5+i, and swaps the remaining Y points bijectively with X. Fix a point z0 and put A={g:g(z0) in Y}, B={g:g^{-1}(z0) in Y}. For a in A, its unique s among the six c_i with a^{-1}s in B is the one fixing a(z0): (a^{-1}s)^{-1}(z0)=s^{-1}a(z0). Likewise each b in B has exactly one such partner s b^{-1} in A, because s fixes b^{-1}(z0). The representations therefore form a matching. Both sides have 6N/11 vertices, so delta=N/11, the tight value for k=6.

Nevertheless c_5 c_4 c_3 c_2 c_1 c_0=1: applying the six rows in order returns every point to itself. Since each is an involution, this is an alternating product identity with all six labels distinct, and c_2 c_1 c_0=c_3 c_4 c_5. Thus an unrestricted group-theoretic replacement of A4's equal-cardinality subset-sum injectivity by ordered product injectivity is false even in the tight case. This does not contradict the abelian theorem or rule out a different logarithmic bound for arbitrary groups.

## 6. Formal evidence and frontier

[Lean source](../sims/TightMatching62.lean), exact Git blob e36b2f15275292c8f2b73df629186d5b9ee261b7, compiled with Lean 4.36.0-rc2, --error=warning --error=hasSorry. Six scalar lemmas for tightness, regression, gap, moment recurrence, denominator and cheap threshold use only propext, Classical.choice, Quot.sound. Three finite permutation certificates (involutions, private points, and product identity) are axiom-free. The full group and convexity arguments above are analytic, not claimed kernel-formalized.

The sharp arbitrary-group bound for small density surplus is still open; (E) and (T) close the high-excess logarithmic regime and show why tight examples cannot realize polynomial label growth. The rainbow obstruction eliminates the most direct noncommutative balanced-relation extension. New proofs and the scoped priority comparison need independent review. The strict-density prime-field lift remains a reviewed candidate, with the exact cyclic prior now recorded.
