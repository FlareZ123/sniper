# Literal-axis feasibility for rank-two sources: exact criterion and bounded-rank equivalence

Agent 11, 2026-12-15. **Author-level analytic theorems**, with the stated arithmetic declarations locally kernel-checked. This advances #4203's literal-axis task. No original-problem count change. The unconditional literal-axis assertion for genuine UD sources is still open; the numerical obstruction examples below must not be called UD witnesses.

**Sharper subsequent constants.** [Forbidden-pattern waiting-time pressure](forbidden-pressure-agent11.md) improves the singleton-b window in Theorem C to e+2..e+25, and the marker-free window to 2..15; bb unchanged. Its proof and the earlier conservative constants below remain valid. The newer singleton-b normalized obstruction degree bound was <26. [A115 exact island pressure](island-pressure-agent115.md) further gives last possible failure e+17 (e=1), e+24 (e=2), e+23 (3<=e<=8), e+22 (e>=9), improved norm and complete literal-axis retention for canonical low heads at e>=22 (even when high words are noncanonical); smaller thresholds without internal bb. The remaining genuine UD noncanonical and small-e windows are open.

## 1. Statements

Put p=2/3. For a finite depth profile W_k of nonnegative integer weights, assume W_1 is 0 or 1, and W_k is divisible by 2^(k-2) at every k>=2. These assumptions include every binary dictionary whose words have literal 1<=B<=2, where the weight of w is 2^A(w). Let K be the maximum specified depth, and put W_k=0 at unspecified depths. Define

    S_0=0,
    S_k=3 S_(k-1)+2^(k-1)-W_k,
    u_k=2^(k-2), c_k=W_k/u_k (k>=2).

**Theorem A (exact unrestricted-output-rank criterion).** There is a binary prefix code with the specified lengthwise weights and no pure-a leaf if and only if

    S_k >= 0 for 1<=k<=K,                                      (A)
    c_k odd => 3 S_(k-1) >= u_k for 2<=k<=K.                   (B)

Every preceding realization that has retained the pure-a axis can be continued at a layer passing these tests; there is no hidden state dependence and no need to backtrack. A single forward scalar recurrence decides the question. Equivalently, for any N>K there is a prefix replacement of the enlarged profile containing the literal leaf a^N iff (A),(B) hold. This statement concerns an enlarged numerical profile and does not assume that adding a^N to the original dictionary preserves UD.

**Theorem B (bounded-rank equivalence for literal UD B<=2).** There exists an absolute integer M such that, for every finite UD dictionary C with 1<=B(w)<=2, if its profile satisfies (A),(B), it admits a prefix replacement of output rank <=M retaining the pure-a axis and its pure-b marker (if present). The short cardinality is <=2^M |C|. The same short replacement admits the literal marker a^N at cost one for every N>K, with no UD assumption on the augmented dictionary. Thus for this genuine UD class, unrestricted literal-axis feasibility and uniform bounded-output-rank literal-axis feasibility are equivalent.

**Theorem C (constant-width obstruction window).** Write delta(z)=1-sum_C z^A(1-z)^B, delta=delta(p), and e for the first nonzero coefficient index of delta(z). For genuine UD C as above the tests in Theorem A automatically pass through depth e+1 and at depths k>=e+L+1, where L=47 with marker b, L=49 with marker bb, and L=20 without a pure-b marker. It suffices to check e+2<=k<=min(K,e+L). The remaining literal-axis problem is not an unbounded-horizon search over prefix trees or output ranks.

More strongly, any failure at depth k produces, after factoring z^e_k from the *truncated* deficit delta_k(z), a nonnegative-on-[0,1] integer polynomial of bounded degree (<49) and bounded coefficient magnitude, independent of k and |C|. This is a finite collection of potential normalized obstruction patterns, **not** a proof that their literal UD realizability is decidable by bounded-word enumeration.

## 2. Proof of the exact criterion

After selecting all leaves through depth k, the usual residual integer weight of the entire free frontier is R_k=3R_(k-1)-W_k, R_0=1. The free axis leaf a^k has weight 2^k, so the positive-rank free stock has weight S_k=R_k-2^k. This proves necessity of (A). Equivalently S_k/3^k=delta_k(p)-p^k, where delta_k is the deficit of the source profile truncated by absolute length. At depth 1 select b iff W_1=1.

Fix any previous realization retaining the axis. At depth k>=2 the available nonaxis stock consists of both children of all previous nonaxis roots and the new b-child of the axis. Its total weight is 3S_(k-1)+2u_k. Every rank-one coin is worth 2u_k, and every coin of rank >=2 is a dyadic divisor of u_k.

Let h be the number of previous rank-one roots; their previous weight is h u_k. The expanded stock of rank>=2 has total weight L_k=3S_(k-1)-2h u_k (the subtracted part is the rank-one a-child of each such root). If h>0, its b-child has value u_k; otherwise L_k=3S_(k-1). Consequently L_k>=u_k iff 3S_(k-1)>=u_k. Group low coins bottom-up into U=floor(L_k/u_k) disjoint exact unit bundles; pair coins of equal denomination, carrying to the next denomination until reaching one unit. Pairing discards no tree nodes; at most one bundle of each smaller denomination is left ungrouped. Let H=h+1 be the available number of double coins.

The integer demands achievable from these bundles and doubles are every integer between 0 and U+2H if U>=1, and every even integer between 0 and 2H if U=0. Indeed take z=min(c,U) reduced by at most one to make c-z even, then take (c-z)/2 doubles. If c<=U no reduction is needed; if c>U and adjustment is needed then c<=U+2H implies c-U<=2H-1, and U>=1. Conversely if U=0 the total of all low coins is <one unit, so no odd integer demand is possible. Condition (A) is precisely c<=U+2H, because c is an integer; condition (B) handles the odd case. This proves both directions and the history-independent continuation claim. An axis-free short code and a^N, N>K, are prefix-incomparable, whereas any pure-a short leaf would obstruct a^N.

A useful simplification: at a layer satisfying (A), (B) can fail only for c_k=1. For c_k odd >=3, 3S_(k-1)+2u_k>=c_k u_k already implies 3S_(k-1)>=u_k. Thus the parity-only obstruction is exactly a single rank-two numerical unit arriving when the preceding nonaxis mass is <one third of one unit in the preceding integer denominator. Theorems payWithDoubles, lowerUnitIff and parityFailureOnlyOne in the companion Lean file check this integer arithmetic.

## 3. Two independent scalar-relaxation obstructions

Both constructions below include the singleton b, exclude bb and all pure-a words, respect every literal type capacity, and satisfy Kraft at every Bernoulli bias. Both are purely numerical counterexamples and now have analytic literal-UD exclusions. The mass family is excluded for every e>=6 by [A115 first-post-defect propagation](axis-core-propagation-agent115.md); the parity family contains the scalar rank-three family excluded by [Critic](rank-three-scalar-barrier-critic.md). Retire literal realization searches of these specific families; the general UD axis property remains open.

For K>=2 use the baseline counts d_0=1, d_(K-1)=K-1, all other d_s=0, for rank-one words of a-count s; use rank-two counts v_s=s for 0<=s<=K-2, zero otherwise. The baseline deficit is exactly z^K, by the finite geometric-sum identity (or the prefix frontier selecting all rank-two roots before K and the remaining rank-one roots at K). A perturbation v_s=s-[z^(s-e)]P(z) therefore yields

    delta_K(z)=z^K+(1-z)^2 z^e P(z).

**Mass obstruction.** For every e>=6 set K=e+4, P(z)=4-12z+8z^2. The modified counts at s=e,e+1,e+2 are e-4,e+13,e-6, all within their binomial type capacities. The deficit is
    z^e [z^4+4(1-z)^3(1-2z)].
For z<=1/2 the bracket is nonnegative. For z>=1/2, write t=(1-z)/z in [0,1]. Dividing the bracket by z^4 gives 1-4t^3(1-t), which is at least 1-27/64>0 (the maximum occurs at t=3/4). But delta_K(p)=3p^K/4, so S_K=-2^K/4<0. Even unlimited output rank cannot retain the literal axis.

**Parity-only obstruction.** Use the [prior rank-three scalar family](rank-three-scalar-barrier-agent11.md), with K>=49, e=9 and
    P(z)=(2-3z)^2(2+8z+7z^2+6z^3+5z^4+4z^5+3z^6+2z^7+z^8).
Through depth K the axis criterion passes and S_K=0. For clarity, for k=11,...,20 the residuals S_k are respectively
    14336,43008,8192,32768,98304,262144,655360,1572864,3670016,8388608.
Before k=11 they are the baseline values (k-1)2^(k-1). At k>=21 before the last depth the same baseline formula holds because all perturbations have been included and P(p)=0; the final residual is zero. At each earlier odd-demand layer the parity condition holds by these residuals (including the baseline k=1,2). Now add one rank-two word of a-count K-1 at depth K+1. The new scalar deficit is
    delta_(K+1)(z)=z^(K-1)[z-(1-z)^2]+(1-z)^2 z^9 P(z).
For z>=2/5 the first bracket is nonnegative. For z<=2/5, P(z)>=(2-6/5)^2*2>=1>=z^(K-10), so the second term covers the subtraction. Thus all-bias Kraft still holds. All mass inequalities still pass (S_(K+1)=2^(K-1)>0). But c_(K+1)=1 and S_K=0: parity makes the axis impossible. In contrast to the mass family, A59 first-deficit pressure explicitly rules out any UD realization of the length-K prefix for K>=49 (and hence of this augmented family).

These are independent reasons not to try to prove literal-axis feasibility merely from all-bias Kraft or from all-bias Kraft plus scalar residual positivity.

## 4. Quantitative inputs and exact initial head for genuine UD

For Theorems B,C use A26's [reset-and-switch proof](rank-switch-uniform-agent26.md), pinned commit 9bc6cf0d6cb8aabdb023e7ee94a38cedb0904bd1, blob e32bdee5e297fdad0c27699c5c22f8dc0ad936b7, Sections 2-3. Its dependencies are [A59 pressure](first-deficit-phase-pressure-agent59.md), blob d6f1a494bae133ceab8eb92e85a9a4694e23385a, Theorem A, and [A59 norm comparison and deletion repair](defect-norm-repair-agent59.md), blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a. All apply to the literal 1<=B<=2 class with marker b or bb. Without a pure-b marker, every concatenation avoids b^5 and the disjoint-window Kraft argument gives a fixed positive gap. Thus there are absolute constants c,C0,CL,CB>0 such that

    delta>=c p^e,  ||delta_s(z)||_p<=C0 delta_s(p),
    N_s(u)<=3 C0 p^(-s) delta_s(p)(u+1)^2,
    delta_(s+J)(p)<=delta+CL delta_s(p)p^J(J+1)^2          (s>=3).

Here N_s(u) counts source words with length in (s,s+u], and the polynomial norm is the sum of absolute coefficients weighted by p^degree. The local estimates are valid for all cutoffs, including those before the marker (then use the no-marker gap and the triangle inequality). The source contains no pure-a, so delta(z) is not identically zero; pressure gives delta>0. A26 constructs a reference prefix tree for a literal subdictionary with B<=2, exact source histogram through depth e, and terminal uncovered mass <=CB delta. Its reference free mass of ranks>=3 at every depth is therefore <=CB delta.

For completeness the exact head goes one level further. Let d_s,v_s count source rank-one/two words of a-count s. Write H_s=H_(s-1)+1-d_s, J_s=J_(s-1)+H_s-v_s, with initial zero stocks at s=-1. Then [z^s] delta(z)/(1-z)^2=H_s-v_s. This vanishes for s<e and is positive at e by all-bias Kraft and integrality. Thus H_s=v_s>=0, J_s=0 for s<e, and H_e>=v_e+1>0. These are exact free rank-one/two stocks in the Pascal expansion. All required leaves of depth <=e+1 can be selected with their original rank and the axis retained: rank-one leaves there have a-count <=e, rank-two leaves <=e-1, and all their stocks are nonnegative. Higher-rank free roots are absent through that depth. With no marker e=0 and the depth-1 head is empty, with the same conclusion. This proves the early part of C; it also supplies the matching head at e for B.

For b, bb respectively the explicit pressure constants c=1/68024448, 1/181398528 give p^47<=c/2 and p^49<=c/2. With no marker c=1/1215, p^20<=c/2. For k>=e+L, delta_k(p)>=delta>=2p^k, so (A) passes. For k>=e+L+1 the previous nonaxis mass is >=delta/2, while one unit has mass p^k/4<=delta/8; thus (B) also passes. This proves C's window. More precisely at any failure k with (A) holding but (B) failing, c_k=1 and delta_(k-1)(p)<p^(k-1)+p^k/4; subtracting p^k/4 gives delta_k(p)<p^(k-1). A mass failure gives delta_k(p)<p^k. Applying the same pressure and norm bounds to the truncation yields c p^e_k<=delta_k(p)<(3/2)p^k, so k-e_k<49. If delta_k(z)=z^e_k Q(z), the coefficient a_j of Q has
    |a_j| p^(e_k+j)<=C0 delta_k(p)<(3/2) C0 p^k,
hence |a_j|<(3/2)C0 since e_k+j<=k. These are finitely many integer normalized polynomials. Parity-only failure is also read from this polynomial and c_k=1, by adding back the last single term z^(k-2)(1-z)^2. No finite bound on the unnormalized first-defect order e_k is asserted.

## 5. Proof of Theorem B: do not spend the axis

The following is an axis-preserving adaptation of A26 Sections 4-6. We give the changes and the uniform bounds, not a second attribution of its original mechanism.

At each depth k>=2 use one unit u=p^k/4. Order the exact unit bundles of ranks>=2 from the highest rank down, always pairing carried groups before native coins of the next larger denomination. For every b>=2 the first floor(T_b^-/u) unit bundles consist entirely of ranks>=b, where T_b^- is the available mass of ranks>=b. This follows by successively flooring the carried-prefix count at each pairing. For target c units select z=min(c,U), reduced at most one for parity, then the required rank-one doubles, **never the axis**. If the mass of ranks>=T can pay c units, use the first c bundles (a high-only step, including c=0). This choice spends at least u min(z,floor(T_b^-/u)) from the tail. Thus for every b>=2,

    T_b^+ <= max(0,T_b^- - W_k/3^k)+2u.

The same upper bound with 2p^k in place of 2u holds for b=0,1 by exact payment and axis retention. This compares to the reference tree exactly as A26: expansion preserves the common additive tail error since the tail recursion is p X_b+q X_(b-1), q=1-p. Starting with its exact head, the accumulated error is <=2 sum_(j>e)p^j=4p^e<=4delta/c. Consequently actual retained rank>=3 mass is <=CH delta with CH=CB+4/c. The proof does not require the rank-one-survival invariant of the unrestricted payment construction.

Choose fixed L'>=3 so that p^L'<=c/16, and T>=max(6,L'+3). Through depth e+L' perform exact payment without discards, possible by Theorem A even if a rank-one stock vanishes. If K is already reached, finish (the rank cap is then <=2+L'). Subsequently, after each non-high-only step discard the retained rank>=T stock permanently. Its mass is <=2p^k by the tail estimate and the failed high-only test. Total discarded mass D<=4p^(e+L')<=delta/4. All post-cutoff payments are possible without spending the axis: before/after any specified layer the positive-rank free mass after the target, if paid, is delta_k(p)-D-p^k>=delta-delta/4-delta/16>delta/2. For parity, if a previous rank-one root exists its b-child supplies a unit; if none exists, the previous positive-rank mass (>delta/2) expands entirely into rank>=2, enough for a unit u<=delta/64. This is precisely the payment argument from Section 2, valid even after discards. There is therefore no circular assumption of feasibility in the comparison or discard estimate.

Switch at the first s>=e+L' with delta_s(p)<=M0 delta, where M0>=max(4,2(CH+1)) is fixed, allowing empty layers past K if needed. At each cutoff/reset before switching, the free rank<=2 mass is >=delta_s/2. If J successive high-only steps occur, all descendants of those low roots with exactly r=T-3 additional b's survive, since their ancestors have rank<T. Their mass is >=(delta_s/2)p^J binom(J,r)2^(-r). Choose fixed J>=r with (1/2)binom(J,r)2^(-r)>=2 CL(J+1)^2. Comparing to the local tail bound forces delta_(s+J)<=2delta. Thus at most J layers after a reset can be processed before the next reset or switch, and every selected/free rank up to switching is bounded by B0=T-1+J. This reproduces the key rank-growth argument while preserving the axis.

At switching the residual forest mass S=delta_s-D satisfies S>=3delta_s/4 and has relative gap >=eta=3/(4M0) against all later demand. Let S0=S/p^s>=2^(-B0). Local source counts satisfy N_s(u)<=4C0 S0 (u+1)^2. Advance a fixed l layers by exact axis-preserving payment, with p^l<=eta 2^(-B0)/(64H), H=B0+l+1. The residual mass divided by p^s is >=eta S0. Among its H rank classes some rank b has mass >=eta S0/H and >=64 roots, so b>=1. With each root of normalized mass mu=p^l 2^(-b), set aside Q=min(floor(n_b/2),floor(eta S0/(8mu))) roots of this rank. Then Q>=eta S0/(16H) and their absolute mass is <=eta S/8<=3delta/32. This reserve does not contain the pure axis. All later ordinary payments outside the reserve remain possible: the actual positive-rank residual after specified payment is at least
    delta-delta/4-3delta/32-delta/16 > delta/2.
The same preceding-stock unit argument ensures parity. This bound is the companion Lean reserveGap arithmetic.

Use ordinary payment through a fixed relative depth U0>=l+4. For every later relative depth u, in each reserved root use suffixes with exactly four b's ending in their fourth b. This offers Q binom(u-l-1,3) distinct leaves of rank b+4, incomparable across depths. Each source word needs at most 2^(B0+l+4) such tags to pay its weight exactly. Choose U0 so that
    (eta/(16H)) binom(u-l-1,3)>=2^(B0+l+4) 4C0(u+1)^2
for all u>U0, possible by cubic versus quadratic growth. Allocate tags independently at every later depth; preceding ordinary leaves are outside the reserved roots. All leaves have a b, the axis remains free. The maximum rank is at most max(B0+U0,B0+l+4), an absolute constant M. Since each leaf of depth k has weight >=2^(k-M), cardinality is <=2^M|C|. A pure-b marker is forced literally by its odd weight at its length, and earlier even weights cannot select the unique odd coin. This completes B.

## 6. Reproduction and bounded remaining decision

[Exact Python checker](../sims/literal_axis11.py) independently enumerates 10,302 arbitrary rank inventories (all binomial-bounded inventories through depth five plus seeded larger cases), checks 258,331 exact subset-sum comparisons with the scalar criterion, verifies ordered bundles and tail error, and checks both scalar families. [Lean arithmetic](../sims/LiteralAxis11.lean) checks four declarations with only standard propext, Quot.sound, Classical.choice axioms on Lean 4.36.0-rc2, no sorry or warnings. These do not fully formalize the analytic UD dependencies or reset construction.

An exploratory exact Sardinas-Patterson closure SAT search for singleton-b profiles found no mass or parity counterexample through K=5, and no parity counterexample at K=6; mass K=6 and parity K=7,8 timed out. These are limited local experiments, not a complete census and not proof of Theorem C's residual UD feasibility. The remaining substantive question is to prove (A),(B) within the finite relative window for every literal UD rank-two dictionary, or exhibit a genuine UD violating profile. The rank-three optimum remains a different task. The preceding scalar barriers and the bounded-rank equivalence retire the need to search unrestricted-output-rank literal-axis trees, but do not justify closing all of #4203 or #5765. Independent review and scoped external priority pending.
