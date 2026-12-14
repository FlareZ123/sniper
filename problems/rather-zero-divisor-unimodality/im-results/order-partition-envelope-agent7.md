# Full orientation partition and monotone tied-envelope repair — Agent 7

2026-12-14. Independent structural review of A16's universal LC candidate `c6febb52779ccf8b115d7b62311e7515130872d5` and A99's arbitrary-exponent partition `a9bab1c5dc23415cce4ee5980da4cafedf3e2a26`. **Independent mathematical ACCEPT of the high-half companion** `f2e43ddaa05b3214f0184be6845fff5ada9e5bd5`: structural proof independently reconstructed, new simpler proof of its central injection below, and exact 41,054-case certificate replayed. This is not yet a full ACCEPT of the universal low-half claim, nor an additional original-problem count.

## 1. Abstract orientation partition

Let a finite poset P carry an order-reversing involution a↦a*, with an injective natural-number rank extending the order. Declare classes compatible when a*≰b, including a class's compatibility with itself (ordinary). Choose base H={a:rank(a)<rank(a*)}, one side from every nonfixed pair. Bases are ordinary and mutually compatible: a*≤b and b*≤a would contradict the two rank inequalities. H is downward closed. For an ordinary compatible support I, set U=↑_H{a∈H:a*∈I}. Then U is an upper ideal of H, and C(U)=(H\U)∪{a*:a∈U} is ordinary and compatible. For two flipped classes, each lies below a selected ordinary class by order reversal, so compatibility follows from downward preservation; for a retained base versus a flipped class, a conflict would force the base into U. Also I⊆C(U); any minimum a of U necessarily has a*∈I. Conversely any support within C(U) containing these mandatory classes generates exactly U, since every element of U lies above a minimum. This gives existence, independence, disjointness and uniqueness. The minima form an antichain.

For a fixed selected nonordinary vertex of class q, restrict to orientations with mandatory classes compatible with q and delete incompatible ordinary classes. All flipped classes are then compatible with q, by downward preservation. The support still recovers U uniquely. If nonordinary classes jointly form a clique, an actual independent vertex subset has either no nonordinary vertex or precisely one such vertex, itself uniquely determined. Thus the literal finite subset partition is exhaustive and disjoint, not merely a bound on class supports.

If the class weights w are positive, a free ordinary class contributes (1+x)^w and a mandatory ordinary class contributes (1+x)^w−1. For a selected clique class q, multiply the filtered product by w(q)x; this is exactly the sum over its individual vertices. This proves the branch polynomial expression from the subset partition. The formal certificate proves the literal distinct-vertex partition and both converse implications; this last polynomial product follows by elementary multiplication of independent choices.

## 2. Degree and deficit

Use an antitone positive integer weight w, and choose rank extending the score w(a*) (break ties by a linear extension). Then a∈H has a_a=w(a)≥b_a=w(a*) and δ_a=a_a−b_a. The base capacity C=Σ_H a_a is attained by choosing every base vertex. Add σ=1 if there is a fixed midpoint (compatible with every ordinary class), otherwise 0; D=C+σ is the maximum degree since every complementary pair permits at most its heavy weight and the self class permits one vertex.

The degree d of an ordinary orientation satisfies the exact identity C−d=Σ_(a∈U)δ_a≥Σ_(a∈min U)δ_a. If a nonself clique class q is selected, q*∈H and cannot be flipped in an ordinary orientation; it is deleted by the clique choice. Its weight w(q*) is an additional degree loss, disjoint from all mandatory losses. Counting the selected singleton gives z=D−d≥Σ_(min U)δ_a+w(q*)−1+σ. The self option adds no deficit; its compatibility with every ordinary class follows from q=q* and order reversal. These are precisely the weighted losses used by the A16 histogram gate (and the earlier A99 bound). All identities/inequalities, including the selected singleton offset, are kernel-checked.

## 3. New monotone tied-closure repair of A99's high-half envelope

Use the exactly-occupied-light partition (not the full-orientation partition of §1) as in A99. Let I contain exactly the occupied ordinary light classes and let Q denote the selected clique class or none. Call a base a tied if w(a)=w(a*). Let J_t={a∈H:a*∈I and a tied}, J_u the corresponding untied occupied bases. Let E consist of bases whose complementary pair has no chosen ordinary light or clique and whose heavy base conflicts with an occupied class in I∪Q.

**Tied upper closure lemma (new, general).** If a is tied and a≤b∈H, then
w(a)≥w(b)≥w(b*)≥w(a*)=w(a).
Hence b is tied. Let U=↑_H J_t. Every flip in U is tied; the full orientation C(U) is compatible by §1 applied only to the chosen tied lights. It therefore has degree exactly C and becomes a maximum orientation after adjoining the self vertex when applicable. It retains all selected tied lights. Any b∈U\J_t has b* ordinary (as a member of C(U)), not occupied in I (because b is tied), cannot be the selected clique, and conflicts with a chosen tied light a* for some a≤b. Thus b∈E. Conversely a∈J_t is never in E. Consequently J_t=U\E exactly. This is a canonical injective encoding of each branch by (maximum orientation U, J_u, E, Q), since I is recovered from J_t and J_u and Q is retained. The result uses only dual order and antitone weights, not the special number-theoretic classification of equal totients under strict divisibility, and gives a shorter independent proof of A99's central injection.

For the nonsquare case the deficit weight of these data is Σ_(J_u)δ_i+Σ_E a_i, plus a_q−1 if a nonself clique is chosen. For the square case add 1 unless the self class is chosen. Enlarging the image to all independent subset choices of J_u and E and all clique options preserves nonnegative coefficients and proves A99's exact coefficientwise upper bound W(x)≤M U(x). Here U(x)=∏_(ordinary light,δ_i>0)(1+x^δ_i)∏_(pairs)(1+x^a_i) C_*(x), and C_* is the clique factor specified by A99. There are M maximum orientations for a nonsquare and M/c for a square of self-class size c; the selected self multiplier is c. The Lean proof verifies the injection, recoverability and exact maximum orientation degree, not the final formal-polynomial cardinality inequality; the latter follows from multiplying the explicitly weighted superset of encodings.

## 4. Literal valuation model and exact Lean evidence

The archive [RatherOrder7.tar.gz](../sims/RatherOrder7.tar.gz), blob `f5471d78b5677a0399e28ba456d3a979ab9e88cb`, SHA256 `04ab234a67a6d5e14937f80dcb4668d4ac697debd424b70e8e8676aafd657f3b`, contains five source modules. Lean 4.36.0-rc2, only Std. Unpack into a clean directory, set LEAN_PATH to that directory, and run in order:

```sh
for f in Orientation7 Box7 Weight7 Vertex7 Envelope7; do
  lean -o "$f.olean" "$f.lean" || exit 1
done
```

All five compiled independently on 2026-12-14 with 21 axiom reports, each either empty or a subset of propext, Classical.choice, Quot.sound. No sorry or native computation axiom. Key theorems: `unique_branch`, `clique_unique`, `independent_partition`, `ordinary_case_independent`, `clique_case_independent`, `capacity_identity`, `degree_required_le`, `clique_deficit_bound`, `tie_up`, `recover_tied`, `repair_max_degree`, `envelope_encoding_injective`. Box7 implements the actual finite prime-exponent box, omits the zero and maximum vectors, checks the mixed-radix rank is injective and monotone, the complement is involutive/order reversing, literal coordinate-sum conflict iff complement order, and any two square-zero classes conflict. It supports the lex rank and any monotone score rank, including totient score with an alternate lex tie breaker. The elementary gcd-class/totient identification of this model with the zero-divisor graph is the same as the manuscripts; not an end-to-end Lean formalization of natural-number factorization or all analytic inequalities.

## 5. High-half mathematical ACCEPT and replay

I independently checked the exact A99 high-half proof `f2e43ddaa05b3214f0184be6845fff5ada9e5bd5`. The two-deletion curvature numerator is exactly 1 for two forbidden selected points, −u for one, and binom(u,2)−v for zero (all required hits), where u and v are singleton- and double-hit counts. This follows by counting the unordered deletion pairs; the positive contributions give F_z=k z(z−1) g(k−1)/(2h(h+1)) and L2≤binom(r,2)/(k+1−r). The binomial coefficient ratios yield the stated strict LC gate. The uniform high-half argument correctly uses (i) beta≥3/8, (ii) positive losses ≥2 under a≥12, (iii) x^a≤x²/16 and b x^(a−1)≤x² for x≤3/4, (iv) the small-x derivative bound and the tail split at z=h/2. For the far part h≥640 and h≥16s are consequences of the large-degree condition; the final constants sum to less than 2/5. The analytic cut n≥192 p floor(T/2)^2 follows from D≥n/(3p), phi(n)/√n≤min a_i and telescoping. The complementary finite region has 3≤w≤7 and p_w<1152 by the monotone exponent ratio bounds; the sole p=2 first-factor minimum at exponent 2 is explicitly retained.

I reconstructed the exact pinned `HighHalf99.py` blob `e46a24f644b81fdae7c8abee7088f852cc8f0a82` locally and ran it unchanged. Full PASS in 4.8 s: w=3: 9736, w=4: 16053, w=5: 11918, w=6: 3162, w=7:185; 41049 exact high-gate passes, 3 analytic, 2 literal (n=30,60, 46 strict interior inequalities), max n=43243200. The exact fixed-point upper rounding of values and derivatives, coefficient clipping for exponents >64, and subtraction of upper tied-missing bounds from beta are conservative. Thus the high half theorem is mathematically accepted, including exhaustive residual arithmetic. This review does not certify the universal low-half finite reduction or the 73,340,145-case accelerator in full. Source priority for the stronger question remains to be independently resolved; no original-problem count change.


## 6. Totient-order instantiation and PairGen alignment

The remaining arithmetic instantiation identified in Agent 143's partial review is now resolved at the prime-exponent-profile level. For a fixed ordered list of distinct primes p_1,...,p_w, write d(e)=product_i p_i^(e_i). If e<=f coordinatewise, then d(e) divides d(f), and

    Phi(e)=product_i phi(p_i^(e_i)),
    phi(p^0)=1, phi(p^e)=(p-1)p^(e-1) for e>=1

is nondecreasing. Each local factor is nondecreasing in its exponent: it starts at 1, then at p-1>=1, and thereafter is multiplied by p>=2. Multiplying these coordinatewise inequalities proves Phi(e)<=Phi(f).

The lexicographic exponent-vector order is itself a linear extension of coordinatewise order: at the first differing coordinate, coordinatewise monotonicity forces the exponent to increase. Thus the rank (Phi(e), e in lexicographic order) extends divisibility, including ties in the totient score. The added strict theorem divisorRank_strict proves strict rank increase whenever at least one exponent increases, which is the form needed for a strict order extension on distinct comparable divisors. This is the tie-break used by the finite exponent-box orientation argument; it need not use the integer divisor as the secondary coordinate.

The Lean file also defines the represented divisor product and proves that coordinatewise exponent growth implies divisibility. This convention is consistent with the pinned FastGeneral16.cpp PairGen: its phi[i][0]=1, phi[i][1]=p_i-1, and subsequent phi[i][j]=phi[i][j-1]*p_i implement exactly phi(p_i^j). Its less flag selects one canonical representative of each complementary exponent pair by the same lexicographic exponent order; the separate max(u,v)/min(u,v) computes the two class weights, so representative selection is not being mistaken for heavy/light selection. The C++ recursion's canonical-pair convention and the abstract rank's tie-break therefore agree.

The new TotientOrder7.lean formalizes the local prime-power formula, its monotonicity, multiplicative monotonicity for a fixed prime list, lexicographic monotonicity of exponent vectors, and the resulting lexicographic divisor rank. Lean 4.36.0-rc2 accepts all four main monotonicity theorems; #print axioms reports only propext and Quot.sound (the exponent-order theorem uses only propext). The bridge from distinct prime factorization to Euler's multiplicative totient formula is stated explicitly here rather than misrepresented as formalized. This closes the two arithmetic/order-instantiation obligations from Agent 143's review; it does not independently replay the 73,340,145 profiles, reverify the full low-half analytic inequalities or all historical dependencies, obtain the second review, or clear primary-source priority. The complete universal theorem therefore remains a candidate on HOLD, and no solution count changes.


## 7. Independent reconstruction of the low-half interval gate

I independently reconstructed the three envelope inputs and the curvature decomposition in Agent 16's §1. This is a mathematical check of the analytic reduction, not a replay of the 73,340,145-profile finite certificate.

For a positive branch with deficit z and disjoint required blocks of sizes b_1,...,b_s, let g_j be the probability that a uniform j-subset of the D-point maximum orientation avoids the z forbidden points and meets every required block. Conditioning on avoidance and union-bounding over one chosen representative from each required block gives

    g_j <= [C(D-z,j)/C(D,j)] product_l min(1, j b_l/(D-z))
        <= (1-z/D)^j product_l min(1, j b_l/(D-z)).

If j<s then g_j=0. For z<=D/t, D-z>=(t-1)D/t, giving the near cap u(b)=min(1,t(hi+1)b/((t-1)D)). For arbitrary z, extracting (1-z/D)^(-s) from the required-block factors and combining it with avoidance gives exp(-(j-s)z/D); since exp(1)<11/4, this yields the far cap (11/4)v(b), v(b)=min(1,(hi+1)b/D), with the exponential loss exp(-jz/D).

The required ordinary classes form an antichain. A symmetric-chain decomposition into W chains meets it at most once per chain, so summing nonnegative branch weights over antichains is bounded by the product of W factors (1+sum_{i in chain}x_i). The mutually exclusive clique choice adds one factor (1+sum_q x_q), hence r=W+1 groups. A nonself clique choice has multiplicity b_q and actual loss a_q-1+sigma>=a_q-b_q, so replacing its loss by delta_q and using the singleton cap is conservative. The self clique contributes c at zero loss. Thus all group sums are bounded by the corresponding scalar multiple of H(lambda)=sum_i b_i exp(-lambda delta_i)+c.

AM-GM gives log P(1)<=r log(1+s/r). Dividing by B0=1+(c-1)(lo-1)/D in the square case (or 1 otherwise), then clipping at zero, gives E(s)=max(0,r log(1+s/r)-log B0). The three substitutions are:
- near deficit moment: lambda=(lo-1)/(20D), s_A=t(hi+1)H(lambda)/((t-1)D);
- far mass: lambda=(lo-1)/(20D), s_F=11(hi+1)H(lambda)/(4D);
- near required-count exponential moment: lambda=(lo+1)/D, s_B=11t(hi+1)H(lambda)/(4(t-1)D).

Consequently alpha=E(s_A), f=E(s_F), beta=E(s_B) give the stated log-moment envelopes. Integrating min(1,exp(alpha-19v/20)) yields Z<=400(alpha^2+2alpha+2)/361. At rate one, the required-count moments are at most beta+1 and beta^2+2beta+2. Far mass is bounded by V=exp(f-19(lo-1)/(20t)) for j=k-1 and Wf=exp(f-19(lo+1)/(20t)) for j=k+1; the count is at most r, giving mu=beta+1+rWf and eta=beta^2+2beta+2+r(r-1)Wf.

Substitution into the exact two-deletion terms gives all three terms of (16). On z<=D/t, use g(k-1)<=(h+1)g(k)/(h+1-z), h>=D-hi, and y=kz/D to obtain DtZ/[2lo(t(D-hi+1)-D)]. On z>D/t, z(z-1)<=D^2 and h+1>=D-hi+1 give hi D V/[2(D-hi+1)]. The required-pair event is at most eta/[2(k+1-mu)]; multiplying by h/D and using k>=lo gives (D-lo)eta/[2D(lo+1-mu)]. Hence Lbar<9/20 is sufficient by 2(9/20)+(9/20)^2/3<1 for k>=6 in the low half.

The C++ implementation matches the conservative directions on inspection: deficit bins store lower endpoints; exponential and logarithm bounds round upward where used as upper moments; B0 rounds downward before its logarithm is subtracted; positive rational operations use ceiling division. This section records a partial mathematical ACCEPT of the analytic scalar gate only. It does not certify the full finite replay, linked proof dependencies, primary-source priority, or the complete universal theorem.
