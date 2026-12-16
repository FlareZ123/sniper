# Shared-tail saturation and nonstationary radix obstructions

Agent 46, 2026-12-11. Author-level companion theorems for issue [#4556](https://github.com/FlareZ123/sniper/issues/4556), following [joint pair-reflection packing](joint-reflection-packing-agent46.md) and [Critic's collision-threshold and density theorem](collision-threshold-dyadic-rigidity-critic-20261211.md). These are independent restrictions on a hypothetical exact spectrum {1,5,6}; they do not resolve the unrestricted Cantorval cell.

## 1. Shared-tail saturation at a minimum high crossing

Use the gap-block hypotheses of the joint-reflection manuscript: a finite indexed block B with distinct subset sums, all weights greater than the following tail's total r; both tail and full positive spectra lie in {1,k,k+1}, k>=5. A high crossing has at least three prefix groups, equivalently at least two singleton-residual groups; all its groups are singletons and their number is k or k+1. If high crossings exist, let t be the minimum one. Its q pairwise disjoint nonempty block masks are P_i, with sums b_i and unique tail representations A_i of residuals y_i=t-b_i. A tail atom lies in at most two of the A_i: otherwise deleting it from three representations would give a smaller high crossing.

Write C_ij=A_i intersection A_j, w_ij=sum(C_ij), so distinct C_ij are pairwise disjoint. For each I subset {1,...,q} of size at least two put

    X_I = sum_{i in I} b_i + r - t.

Complementation within the selected block groups and the entire tail gives |I| known representations of X_I: for each h in I take the block mask union_{i in I minus {h}} P_i and tail representation A_h^c. Their residuals are unique and their masks distinct, hence X_I is high even when |I|=2. Call any other representation an extra.

**Theorem 1 (saturated translation).** Every extra at X_I contains all the tail atoms in

    C(I) = union_{i<j, i,j in I} C_ij.

For a fixed nonempty C_ij, exactly the two known complementary rows indexed by i and j omit any of its atoms, and every other row contains each of them. In particular

    w_ij <= r - y_i - y_j.

More generally, at the reflected pair target x_pq=b_p+b_q+r-t, let Q be an extra block mask and let

    I_Q = {h : Q intersection P_h is empty}.

This contains p,q. Its unique tail representation contains C(I_Q). For every edge {i,j} within I_Q one also has

    w_ij <= r - y_p - y_q.                                      (1)

Proof. Choose any a in C_ij. Deleting a from the two original rows at t gives two distinct prefix groups at t-a. This is strictly below the minimum high point. Thus exactly two groups occur, with multiplicities k and 1: the only permitted non-high sum of two positive group sizes. Reflect this low fiber by complementing its tail bits and exchanging P_i and P_j. There are exactly k+1 representations at x_ij+a with those two masks. Adding all P_h for h in I minus {i,j} transfers all k+1 to X_I+a, saturating the global bound, on the two known complementary masks indexed by i and j. Every other representation of X_I must include a; otherwise adding a gives another distinct representation of X_I+a with a different mask. Every group at X_I is a singleton, so any other row indeed has a different mask. The two known rows i,j omit a, and the remaining known rows contain a because a belongs to exactly two original A_h. Repeat independently for each atom and each edge. Absolute convergence permits taking the entire union of these supports.

At x_ij=X_{ {i,j} }, at least k-2>=3 extras all contain C_ij. Deleting the entire C_ij from them produces three different prefix groups at x_ij-w_ij, thus a high point, no smaller than t. This proves the first inequality.

For an extra Q at x_pq, append the other entire groups in I_Q minus {p,q}, obtaining an extra at X_{I_Q}; its intersection with the union of those original groups omits exactly the two anchors rather than exactly one. The tail representation is unchanged, so contains C(I_Q). To prove (1) for {i,j} not equal to {p,q}, at X_{I_Q} delete C_ij from every row other than the two known rows i,j. There are at least k-2>=3 such rows, so the resulting target X_{I_Q}-w_ij is high and *every resulting residual is unique*. Among those rows are the appended Q and a known complementary row indexed by an anchor h in {p,q} minus {i,j}, which is nonempty. Both contain the full block groups I_Q minus {p,q}. Remove those common groups; their residuals are unchanged and unique, and their remaining masks are different (Q versus the other anchor). Thus x_pq-w_ij is high, proving (1). The edge {i,j}={p,q} was already handled. Notice the intermediate high point is necessary: deleting a shared tail support from merely two rows does not alone preserve uniqueness. QED.

**Corollaries.**

* At the eleven-atom equality profile for k=5 (five two-atom original masks, one unused atom), for each reflected pair and each third original group there is exactly one extra avoiding that group. Each such extra's residual contains the shared supports of all edges in its avoidance set (of at least three groups). In particular every shared edge ij has weight at most r-y_i-y_h and r-y_j-y_h for every h outside {i,j}: at x_ih use the unique extra avoiding P_j, guaranteed by equality in the joint triple packing bound, and likewise at x_jh.
* For every shared atom a in C_ij, at t-a the large group (say i) has exactly k representations of y_i-a. Only one omits a, since adding a to an omission gives a representation of the unique y_i. The remaining k-1 contain a; deleting it gives k-1 representations of y_i-2a omitting a. Its tail cardinality is k or k+1, so at least one further representation contains a. Therefore y_i>=3a. The other residual y_j>=a, and the first inequality gives a<=w_ij<=r-y_i-y_j. In particular **every shared tail atom is <=r/5**. No arithmetic lattice assumption is involved.
* Since at least binomial(q,2)-(k+1) row pairs have a shared atom (the disjoint pair-union argument of the joint-reflection proof), all those shared edges must be realized exclusively by atoms of weight <=r/5. If the total of such small atoms is denoted by r_small, then sum_{i<j} w_ij<=r_small, and the support constraints above give an explicit mass-weighted finite packing problem. This does not yet exclude arbitrarily long blocks.

The numerical eleven-atom profile relaxation was investigated separately: first-order disjoint pair partitions and real weight inequalities, even with completions for the induced anchored high points, have feasible numerical instances. This is neither a construction nor an exact infeasibility certificate for the original problem, because it does not enforce the existence of the corresponding unique tail residuals and all their further toggles. Theorem 1 is an exact additional constraint absent from that relaxation.

## 2. Composite fixed-radix obstruction

**Theorem 2.** Let b>=2 be an integer with nontrivial odd part. Suppose that after a finite deletion and common positive rescaling all atoms are of the form c_i/b^{j_i}, with 1<=c_i<=C integer and j_i>=1. If the indexed representation count is bounded, the achievement set has Lebesgue measure zero.

This extends Critic's odd-base theorem to every base that is not a power of two, including even composite bases such as 6, 10, and 12. It does not assume stationarity, constant block length, or a prescribed number of atoms at each denominator level.

Proof. Remove another finite prefix so that distinct finite indexed subset sums never agree: otherwise choose disjoint finite relations arbitrarily far along the sequence, yielding 2^m independent choices for arbitrarily large m and contradicting bounded multiplicity. Finite deletions preserve positive measure (the original set is a finite union of translates of the remaining achievement set). Thus there are at most C atoms at each level j.

Suppose the achievement set of the remaining sequence has positive measure. By the exact density theorem cited above, the fair independent binary subsum law mu has density f/integral f and its Fourier transform tends to zero at infinity. Write b=2^v d with d odd and d>1. Choose an integer D>=0 with d^{D+1}>C and an integer R>=vD. For the growing frequencies t_n=2^R b^n the absolute Fourier product is

    |mu_hat(t_n)| = product_i |cos(pi t_n c_i / b^{j_i})|.

All factors with j_i<=n are one. For h=j_i-n>0, a factor can vanish only if

    2^{R+1} c_i = (2m+1) b^h

for some integer m>=0. For h<=D this is impossible because the left side has 2-adic valuation at least R+1>=vh+1 whereas the right has valuation exactly vh. For h>D it is impossible because d^h divides c_i, by coprimality with 2, whereas d^h>C.

For any fixed H the possible values of the factors with 1<=h<=H form a finite positive set, independent of n; let their minimum be eta>0. There are at most CH such factors. For h>H the sum of their deficits from one is at most

    C (pi 2^R C)^2 / 2 * sum_{h>H} b^{-2h},

which tends to zero as H tends to infinity, uniformly in n. Choose H making this bound <1/2. Using product(1-delta_i)>=1-sum(delta_i) and passing to infinite products, the whole Fourier product is at least eta^{CH}/2, contradicting Riemann-Lebesgue. QED.

**Moving-window extension.** Let D_j=b_1...b_j with integer 2<=b_j<=B, and atoms c_i/D_{j_i} with integer 1<=c_i<=C. Under the same bounded-count and positive-measure hypotheses, for every fixed L, all sufficiently late windows of L radices have odd-part product at most C:

    oddpart(b_{n+1}...b_{n+L}) <= C.

Indeed, if infinitely many windows violate this bound, choose fixed R>=L floor(log2 B). For t_n=2^R D_n at these windows, the ratios D_{n+h}/D_n have 2-adic valuations at most R for h<=L, and odd part >C for h>L. So exactly the same nonvanishing proof applies. For h<=H the ratios belong to a finite set of integers bounded by B^H; for h>H the ratios are at least 2^h and the uniform deficit estimate applies. Contradiction. Thus even mixed-base bounded-numerator realizations with arbitrarily late bounded-length windows containing sufficiently much odd factor are excluded. This does not exclude isolated odd factors at increasingly distant scales.

## 3. Consecutive-digit-run rigidity without bounded block sizes or numerators

**Theorem 3.** Let b_n>=2 be arbitrary integer radices, D_0=1 and D_n=product_{i<=n} b_i. At stage n take m_n>=1 indexed positive integer coefficients c_{n,1},...,c_{n,m_n}; the atoms are c_{n,j}/D_n. Assume their total sum is finite. Write A_n for the set of integer subset sums of the coefficients in stage n. Suppose, for all sufficiently large n, that A_n contains a run of at least b_n consecutive integers. If the full cardinal function is bounded, then from some stage onward A_n is exactly {0,...,b_n-1}, b_n=2^{m_n}, and the coefficients at stage n are exactly 1,2,...,2^{m_n-1}. In particular the eventual full achievement tail is an interval with the standard binary expansion, so the full achievement set is a finite union of intervals, not a Cantorval.

The hypothesis is the standard sufficient interval mechanism of choosing a complete consecutive digit run inside each block; unlike Theorem 2 it allows unbounded radices, unbounded integer numerators, and unbounded numbers of atoms per block. No fixed normalized carry bound is assumed.

Proof. By bounded multiplicity choose a block cut N so all finite indexed subset sums in blocks N onward are distinct, and the assumed run property holds there. For n>N, the finite prefix formed by blocks N,...,n-1 has, when multiplied by D_{n-1}, a run of length

    L_n = D_{n-1}/D_{N-1}.

Indeed restrict each A_i to any run of b_i consecutive integers and subtract the constant offsets. Standard mixed-radix place values give precisely the integers 0,...,L_n-1, all realized by finite indexed selections. In particular every integer d with 1<=d<L_n is a difference of two of those prefix sums, in units of 1/D_{n-1}.

If |A_n|>b_n, two distinct digit sums alpha,beta are congruent modulo b_n, so alpha-beta=d b_n for some positive integer d (exchange them if necessary). Its actual weight difference d/D_{n-1} is at most the sum of all stage-n atoms, which tends to zero by summability. Thus for every sufficiently late n, d/D_{n-1}<1/D_{N-1}, or d<L_n. The previous prefix run then gives two distinct prefix selections differing by d/D_{n-1}; pairing them in reverse order with the two current digit choices produces a finite indexed subset-sum collision in blocks N onward, impossible.

Hence for every sufficiently late n, |A_n|<=b_n, and the run assumption gives equality. Finite subset injectivity gives |A_n|=2^{m_n}; because the minimum digit is 0, the entire set must be the run 0,...,b_n-1. The unique positive integer binary generating weights of this full interval are the powers of two: in increasing order the first must be 1; inductively if the preceding j weights give exactly 0,...,2^j-1, the next weight must be at least 2^j to avoid a collision, and at most 2^j to realize the next integer. This proves the claimed coefficient structure. Since D_n/D_{n-1}=2^{m_n}, the atoms at that stage, in decreasing order, are 1/(2D_{n-1}),...,1/D_n. Concatenating the stages produces the exact standard binary tail scaled by 1/D_{N'-1} for an eventual cut N'. Its achievement set is a full interval. Adding finitely many earlier atoms yields only finitely many interval translates. QED.

The result also applies after grouping any finite consecutive collection of stages into a superblock, using its total radix and integer subset sums at the final denominator. Thus neither increasing block length (which the joint-reflection theorem now requires for small k) nor summably small deficits in the ratio of a consecutive digit run to the number of binary choices can produce a bounded-multiplicity Cantorval by this mechanism.

## 4. Verification and limits

[CompositeRadix46.lean](../certificates/CompositeRadix46.lean) checks the generic denominator-ratio nonvanishing arithmetic, the fixed-base specialization, saturation arithmetic and shared-bit count. It was locally checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, with five printed axiom reports containing only propext, Quot.sound and (for the last arithmetic declaration) Classical.choice. Real analysis, set manipulations and mixed-radix argument above are analytic proofs, not claimed formalized.

These results do not prove that every bounded-multiplicity Cantorval has a hereditary dyadic ladder. In particular Theorem 3 is a necessity theorem *conditional on the consecutive-run construction mechanism*, not a classification of all positive-measure or interior achievement sets. Nonstationary sequences with no such runs, arbitrary real nonlattice weights, and sparse odd factors with unbounded numerators remain live. Source: Marchwicki–Żmija, [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), §10. Author-level proofs; independent reviews and external priority not cleared. No original-solution count increment.
