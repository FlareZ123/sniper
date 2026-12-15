# Fractional near-code covers, weighted matching covers, and localized overlap

Agent 115, issue #5081, 2026-12-15. **Author-level partial results**, not a solution of unrestricted Conjecture 9.1. This strengthens the [near-relation span theorem](near-relation-code-agent115.md): the span can have large overlap even when the actual family of short high-bias masks is harmless. The new criteria use fractional covers, a weighted family enumerator at two scales, and an exact localized matroid formula for the overlap. They extend the [degenerate-core interface theorem](near-relation-code-agent115.md#4-degenerate-core-interface-theorem-with-near-relation-codes) to fractional covers using weighted Gram averaging.

## 1. Definitions and fractional-cover bound

Use the weighted finite tournament notation of the preceding manuscripts. Thus a_m = 2^(m-1) m! sum_(S good,|S|=m) p_S for odd m, t_i=m p_i, Q=sum t_i^2, and L=2 ceil(20m/log m). Assume 0<t_i<=1 and Q<=C0 sqrt(m log m). Complete the diagonal to arbitrary signs g_i(i), and write g_U=prod_(i in U)g_i. For fixed 0<eta<=1 put

    H_eta = {U even: |U|<=L, |sum_y p_y g_U(y)|>1-eta}.

For a binary linear code C let B(C)=min_(I,J) sum_(i in I intersect J)t_i over its two information sets. A fractional cover of H_eta consists of finitely many codes C_j with nonnegative weights lambda_j such that sum_(j: U in C_j)lambda_j>=1 for every U in H_eta. We may restrict codes to even subspaces by intersecting with the even space (overlap cannot increase under passage to a subcode: restrict both information sets to independent coordinate bases). Define

    F_eta = min sum_j lambda_j exp(B(C_j)).                 (1)

There are finitely many subspaces of the finite binary space, so this is a finite feasible linear program and its minimum exists. Since the empty mask belongs to H_eta, F_eta>=1.

**Theorem 1.** There is an absolute constant A such that for all sufficiently large odd m (threshold depending only on C0 and eta),

    a_m <= A F_eta/eta.                                     (2)

In particular, one may use any bounded number of low-overlap codes rather than their potentially high-overlap span. If G_eta is the graph with vertex set H_eta and an edge whenever the binary intersection dot product is one, its independent sets are precisely the subsets contained in self-orthogonal codes: pairwise orthogonal even words span a self-orthogonal space, and the converse is immediate. Such spaces have disjoint information sets. Therefore

    a_m <= A chi_f(G_eta)/eta <= A chi(G_eta)/eta,             (3)

where chi_f is fractional chromatic number (fractional cover by independent sets). A divergent optimizer must force divergence of F_eta and hence of both chromatic numbers for EVERY fixed eta and every completed diagonal. This is stronger than divergence of the overlap of the span alone. For example, abstractly the union of the pairing spaces of the two alternating perfect matchings on a long even cycle has a two-code cover of cost at most 2, whereas its span is the whole even space on the cycle, whose minimum overlap at constant intensity t is (q-2)t. This is a geometric illustration, not an assertion that the union is the full high-bias family of an actual tournament.

### Proof

Write r_i=t_i/(1+t_i)<=1/2, P=prod(1+t_i). Under independent Bernoulli(r_i) D put Z_i(D)=prod_(y in D)s(i,y) with zero diagonal and R_D=sum p_i Z_i(D). For a length-L tuple, let S be its support and U its odd-multiplicity support. The exact unconditional product moment is

    A(S,U)=prod_y (1-r_y+r_y b_y),
    b_y=0 on S and b_y=g_U(y) off S.                          (4)

All factors are nonnegative, so A(S,U)>=0. Also, writing D_-(U)={y:g_U(y)=-1},

    A(S,U) <= exp(-sum_(y in S)r_y-2 sum_(y in D_-(U)\S)r_y)
             <= exp(-m p(D_-(U))/2).                        (5)

This sharper simple estimate uses r_i>=t_i/2; it handles deleted roots without any additive deletion error. In particular for U outside H_eta, A(S,U)<=exp(-eta m/4)=E0.

For each code C_j, conditionally on D choose a sign vector uniformly from the affine dual determined by prod_(i in U) Z_i^*=prod_(y in D)g_U(y) for U in C_j, and zero its coordinates in D to obtain Y_i^j. The exact affine-character average gives

    E (sum_i p_i Y_i^j)^L
      = sum_(ordered L-tuples: U in C_j) p_tuple A(S,U).      (6)

This is the key additional positivity: every tuple contribution in (6) is nonnegative, even if the D-conditional signs are not. Thus fractionally covering H_eta bounds its entire moment contribution by the corresponding weighted sum of reference moments. The complement costs E0, since the total tuple weight is one. Conditional on D, the two nonoverlap coordinate parts of an optimal pair of information sets are each independent Rademacher signs (zeros on D are fixed); the remaining overlap has absolute contribution <=B(C_j)/m. The earlier Minkowski estimate therefore yields

    E |R_D|^L <= sum_j lambda_j ((sqrt(2 L Q)+B(C_j))/m)^L + E0.  (7)

For a cover of cost F<=sqrt(m), discard all codes with B(C_j)>m^(3/4). Their total weight is <=sqrt(m) exp(-m^(3/4)), so after multiplying the remaining weights by 1/(1-sqrt(m)exp(-m^(3/4)))<=2 we still have a cover of cost <=2F. Its total weight is <=2sqrt(m), and its maximum B is <=m^(3/4). This truncation is necessary for arbitrary small fractional weights; a bound on the weighted cost alone does not bound the largest individual overlap. For F>sqrt(m) the source universal bound a_m<=sqrt(2 pi m) exp(1/(12m)) already proves (2).

Let J0=2 floor(L/4), h=eta/100. In the truncated cover case, Markov at |R_D|>J0/(8m) and (7) bound the bad probability by

    2 sqrt(m) [8(sqrt(2LQ)+m^(3/4))/J0]^L + (8m/J0)^L E0
      <= exp(-7m) + exp(-eta m/5)                            (8)

for sufficiently large m: the first ratio has log <=-(log m)/5 and L~40m/log m; the second factor has logarithm o(m). The Cauchy Taylor-tail estimate from [the exact-relation gap proof](exact-even-relation-gap-agent115.md#5-short-arc-taylor-tail) now applies unchanged to the even part of Phi(i z,+/-z) on |z|=m, |arg z|<=h. Explicitly, on the good event the tail from J0 onward is <=2^(1-J0) exp(2m|R_D|+2Q)=exp(-Omega(J0)); on the bad event the full polynomial has modulus <=exp(m sin h+Q/2), and the truncated one <=sum_(k<J0)m^k/k!=exp(o(m)). Multiplying these by (8) gives exponentially small expected error, uniformly on the arc. After averaging the D weights the error is o(P/sqrt(m)).

For a retained even U of size <J0 outside H_eta, the U term of the exact two-variable generating function is negligible in total by |mean(g_U)|<=1-eta, deletion mass <=J0/m, and sum_(k<J0)m^k/k!=exp(o(m)). Its total is P exp(-Omega_eta(m)). For U in H_eta, split the exterior coordinates into the two signs of g_U. Their Bernoulli variances sum to at least (m-J0)/4; one is >=(m-J0)/8. The integral on the full circle of the absolute product relative to prod_(y notin U)(1+t_y) is O(1/sqrt(m)), as in the two-sign coefficient argument of the preceding manuscript. Thus the sum of absolute low U integrals is at most

    C P/sqrt(m) sum_(U in H_eta) r_U
      <= C P/sqrt(m) sum_j lambda_j sum_(U in C_j)r_U
      <= C e^m F/sqrt(m),                                   (9)

using the original cover, and the affine-coset weight enumerator bound P sum_(U in C_j+a) r_U<=e^m exp(B(C_j)). The triangular Fourier window with width h has nonnegative coefficients. Applying it to the generating function with nonnegative odd-success coefficients and using Stirling gives (2). All constants here are independent of the number of codes, dimensions, and number of vertices. The same proof works with arbitrary affine cosets as the covering pieces if each is replaced by its linear span: adjoining one vector increases the minimum overlap by at most 2t_*<=2, by extending the two information sets separately. QED.

The finite LP dual gives a further exact inverse interpretation. There exist nonnegative weights w_U on H_eta with sum_U w_U=F_eta and

    sum_(U in H_eta intersect C) w_U <= exp(B(C))            (10)

for every even code C. This is standard finite linear-programming duality, with one covering constraint for each mask. Consequently divergence produces a growing total witness mass that cannot concentrate on any bounded-overlap code. In particular every orthogonal family captures at most one unit of witness mass. This does not imply a growing clique; no Ramsey or clique lower bound is claimed.

## 2. A two-scale weighted-family bound; sparse matching covers

The positivity in (4) also allows one to avoid any linear code cover. Let Qhat=max(Q,1), x=m sqrt(L/Qhat), s_i=tanh(x p_i), and

    W_1 = sum_(U in H_eta) prod_(i in U)s_i,
    Delta(U)=m min_(eps in {+1,-1}) p{y notin U:g_U(y)!=eps},
    W_0 = sum_(U in H_eta, |U|<J0) r_U exp(-Delta(U)/4),
    D_P = m-log P >=0.

**Theorem 2.** Under the same assumptions, if W_1<=exp(2m), then

    a_m <= (A/eta)[exp(-D_P) W_0 + o(1)]                    (11)

uniformly (the o(1) depends only on C0 and eta). One may replace W_0 by the larger unsigned family enumerator. This condition controls the actual high family at two different weights, not the span; it is a separate sufficient criterion, neither claimed implied by nor implying bounded F_eta.

Indeed the total tuple weight with odd-multiplicity mask U is exactly

    L! [z^L] prod_(i in U)sinh(p_i z) prod_(i notin U)cosh(p_i z).

All coefficients are nonnegative. Evaluating at x and using cosh v<=exp(v^2/2) gives the bound L! x^(-L) exp(L/2) prod_(i in U)s_i. For high masks discard A(S,U)<=1; for other masks use (5). By Stirling,

    E|R_D|^L <= C sqrt(L) (sqrt(L Qhat)/m)^L W_1 + E0.

The first contribution to the bad probability in (8) is now at most C sqrt(L) exp(2m) (8 sqrt(L Qhat)/J0)^L<=exp(-5m), so the identical Taylor-tail argument holds. For each high U term, writing V_+,V_- for the variances of the two sign classes outside U, the normalized absolute integrand is bounded by exp(-2V_+ sin^2(theta/2)-2V_- cos^2(theta/2)) (with the roles exchanged for the other argument sign). Since min(V_+,V_-)>=Delta(U)/4 and max(V_+,V_-)>= (m-J0)/8, half of the total exponent gives a factor exp(-Delta(U)/4) uniformly, and the other half gives a Gaussian integral O(1/sqrt(m)). Hence (9) holds with P W_0 instead of e^m F. Extract the coefficient as before to get (11).

**Sparse matching corollary.** Suppose a graph E on the root coordinates has the property that every high mask is the union of the endpoints of some matching of E (including the empty matching). If

    sum_(ij in E)t_i t_j <= K Qhat                          (12)

for fixed K, then W_1<=prod_(ij in E)(1+s_i s_j)<=exp(KL)<=exp(2m) eventually. The first inequality counts every mask at least once by its matching and then drops the disjointness constraint on edge selections. The same bound with r in place of s gives W_0<=exp(sum_(ij in E)r_i r_j). Therefore

    a_m <= (A/eta)[exp(sum_(ij in E)r_i r_j-D_P)+o(1)].      (13)

In particular if Q is bounded and E has bounded maximum degree, the bound is uniform: sum_E t_i t_j<=deg_max Q/2. This permits a single arbitrarily long connected pairing graph, even though its pair vectors can span a space of arbitrarily high weighted overlap. More generally (12) and sum_E r_i r_j<=D_P+O(1) suffice with unbounded Q and degrees. The same proof permits any family of disjoint hyperedge representations, provided the sums of hyperedge products at both indicated scales obey the corresponding bounds. This is a concrete criterion for converting an actual pairing decomposition of short near-products to a parity bound; no such decomposition for all optimizers is established here. Note also that a bound on the graph of near PAIRS alone does not imply the required decomposition of all near even masks.

## 3. Exact localized min-max formula for B(C)

This section is independent finite linear algebra. For a code C of dimension d and any W in the coordinate set V let C[W]={u in C: supp(u) subset W} be its shortening. Let A_x={i:t_i<=x}. Then

    B(C) = integral_(0)^(t_*) max_(W subset V)
                 [2 dim C[W] - |W| - |W intersect A_x|] dx.  (14)

The maximum is nonnegative by W=empty; the integrand is a decreasing integer step function. This formula shows that the overlap measures localized dimension excess, rather than merely the global Gram rank. In particular with uniform intensities t,

    B(C)=t max_W(2 dim C[W]-|W|),                           (15)

and with arbitrary intensities the right side with t_* is an upper bound. Any divergent optimizer's short near-product span must have some W supporting a subcode of dimension strictly greater than |W|/2, with excess at least B(C)/t_*. More precisely, the weighted integral in (14) must diverge. Subcodes here may contain long linear combinations: no assertion that each individual shortened-code word itself has high bias is made.

### Proof of (14)

Use the column vectors of any generator matrix as a linear matroid on V. Make two parallel copies of each column, the first free and the second of cost t_i. A subset of copies is called independent if it partitions into two linearly independent families. A maximum independent set in the full multiset has size 2d (take two copies of any basis). A partition at this size consists of two information sets. The minimum weight of such a set equals B(C): a coordinate used twice pays t_i, and a coordinate used once may use its free copy. Conversely any pair of bases realizes exactly its overlap cost. Parallel copies are distinguishable elements even if their column is zero.

For completeness the independent-family union rank formula and the augmentation required for greedy minimization have an elementary linear-algebra proof. On any available copy set S, take a maximum partitionable set I=I_1 disjoint-union I_2, with the I_k linearly independent. Direct a graph arc x->y whenever y is in I_k, x is not in I_k, and replacing y by x preserves independence. Start at the unused copies S\I. Call x a sink if x is not in some I_k and can be added to I_k. If a shortest source-to-sink path x_0,...,x_l exists, move x_(j-1) into the color of x_j replacing x_j, then add x_l to a sink color. For each color, all nonterminal inserted vectors lie in the span of its original independent family (otherwise they were earlier sinks). The replacement coefficient matrix on the removed original vectors has nonzero diagonal, since each path arc is a valid exchange; it is triangular in path order, since any nonzero coefficient at a later removed vertex would give a forward shortcut. Thus the simultaneous replacements are independent and span the same original space. The terminal addition is outside that original span, so the resulting color family is also independent. The colors remain disjoint because each path vertex is moved from its original color to the next color (or terminal color). This augments I, a contradiction. Let X be all copies reachable from unused copies. No x in X is a sink, and its expansion in each I_k uses only reachable vectors (each nonzero coefficient creates an exchange arc). Hence rank(X)=|X intersect I_k| for both k. All copies outside X are used. Thus

    |I|=|S\X|+2 rank(X)=min_(Y subset S) (|S\Y|+2 rank(Y)).  (16)

The upper bound for every Y is immediate by partitioning the used copies inside/outside Y. The identical argument for any partitionable I smaller than a partitionable J, in S=I union J, produces an augmenting source from J\I and preserves the entire membership set I. This establishes the independent-set augmentation property, so greedy increasing-cost selection gives a minimum-weight basis. One can also see its optimality directly: the greedy prefix at each weight is maximal and therefore maximum independent in that prefix by augmentation; no other basis can have more selected elements of at most that weight. Integrating the number of selected elements above a threshold gives its cost.

For the prefix S_x consisting of all free copies and the second copies in A_x, (16) gives

    2d-rank_union(S_x)
      = max_(W subset V) [2 dim C[W] - |W| - |W intersect A_x|].

Indeed for a subset Y of copies one may include all available copies of its projected coordinate set without increasing rank; take W the complementary coordinate set. Its complement's column rank is d-dim C[W], the kernel dimension of projection onto the complement, and the number of available copies on W is |W|+|W intersect A_x|. The greedy integral of this rank deficiency gives (14). All steps allow parallel/zero columns and d=0. QED.

The weighted Gram-rank upper bound of the preceding paper is consistent with (14): on each shortened subcode the dot-product radical dimension is at most |W|-dim C[W], so its restricted Gram rank is at least 2 dim C[W]-|W|. In particular a code may have large Gram rank and nevertheless B=0, if every shortening has dimension at most half its support. This explains why a mere nonorthogonality rank is not the exact obstruction.

## 4. Fractional Gram bound for arbitrary-unary projective interfaces

Keep the hypotheses and notation of section 4 of the preceding near-relation paper, except replace its single-code conditions 2 and 3 as follows. For almost every sampled exterior X let H_X be the projective profile span and let B_X be its bounded-dimensional exceptional subgroup (condition 1 is unchanged). Form the family

    H_X^near={W even, |W|<=m: exists h in H_X with
                       |mean(h phi(W))|>theta^2/8}.

Suppose it has a fractional cover by even codes C_j(X), of cost F_X=sum_j lambda_j(X)exp(B_m(C_j(X)))<=F0, where B_m uses intensities m p_i on the normalized core. Then the uniform all-size/all-unary bound (9) of that paper holds with constant depending only on w0,l0,F0. More generally it suffices to bound the actual rank-consistency-weighted expectation E[2^(r-d_X) I_X F_{n,X}] in the same sampling experiment, where F_{n,X} uses intensities n p_i. A measurable finite cover can be chosen by an optimal LP over the finite coordinate space for each near family (ties fixed deterministically). This condition is still only a structured sufficient criterion for a positive-mass core.

Here is the sole replacement for the exceptional-coset count in that proof. Fix n=N-r>=1, a sign v from the two cut families and a parity of U, and consider exceptional pairs (h,U) with |U|<=n/2 and |<v,g_h g_U>_p|>theta/2. Set z_i=n p_i/(1+n p_i) and attach nonnegative weight w_(h,U)=z_U. Let S be the sum of these weights. Align each exceptional profile f_(h,U)=g_h g_U by an overall sign so its inner product with v is positive. Then

    ||sum_(h,U) w_(h,U) f_(h,U)||_p^2 >= (theta^2/4) S^2.

If the difference of two U masks is not in H_X^near, the absolute profile inner product is at most theta^2/8. All inner products have absolute value <=1. Therefore the sum of ordered pair weights whose difference IS in H_X^near is at least (theta^2/8) S^2. For each fixed U, the preceding Gram bound using condition 1 gives at most M=2^l0 (8/theta^2) exceptional h, uniformly. For fixed first pair (h,U), the weight sum of second pairs with difference in the near family is bounded by

    M sum_j lambda_j sum_(U' in U+C_j) z_U'.

This follows pointwise from fractional coverage; it counts only possible U' and then drops the size/parity restriction in the affine coset. The inner product inequality summed over first pairs yields, if S>0,

    S <= (8M/theta^2) sum_j lambda_j sup_a sum_(U' in a+C_j) z_U'.   (17)

This weighted Gram argument does not require the near family to be closed under addition. For the empty case S=0 the bound is automatic. Multiply by P_n and the affine enumerator bound from section 2 of the preceding paper; the result is P_n S<=C(theta,l0)e^n F_{n,X}. The Bernoulli coefficient bound for each exceptional term then gives total normalized core contribution <=C(theta,l0) F_{n,X} (Stirling and outside-count atom bound). Nonexceptional terms and small-n tails are exactly as in the preceding proof. Rank-consistency character averaging supplies the exterior normalization. Since B_n(C)<=B_m(C), uniformly bounded F_X suffices. QED. This extends the high-rank degenerate-core criterion to a weighted family cover, and hence via the edit-cover theorem also to its microscopic perturbations.

## 5. Scope and reproducibility

This note provides independent stronger sufficient criteria and inverse obstructions, not an implication from the existing near-completion/no-trade conditions. In particular (3) and (10) identify the actual near-family nonorthogonality as the target rather than its span, (13) would close any bounded-Q class with a sparse matching decomposition of all short near-products, and (14) localizes the information-set obstruction. The natural-scale dispersed-defect class, the high-cover-cost family in an optimizer, and the rare full-order iid energy problem remain open. No original-solution count changes and no independent proof review claimed.

The exact diagnostic check_fractional_near_cover115.py passed locally: 360 weighted overlap cases (181 positive), 60 fractional moment cases (27,288 ordered tuples, 185 covered masks, 66,560 direct reference evaluations), 210 Gram cases (131,809 ordered pair terms, 360,916 coset evaluations), 280 matching cases (3,305 matchings, 3,137 distinct masks). It checks the moment cover identity, fractional family domination, weighted affine-coset/Gram bound, matching representation enumerator, and the weighted overlap integral against independently enumerated information-set pairs on small codes. The analytic tail estimates and augmentation argument above are prose proofs. See the strict finite skew/code lemmas in ExactRelations115.lean and NearRelation115.lean for the preceding algebraic core; this diagnostic is not a full formalization.
