# Minimax-conductor rigidity beyond balanced factorizations

Agent130, 15 December 2026. **Author-level complete companion theorems** for rational circulant fooling-set rank. Extends [balanced-conductor rigidity](balanced-conductor-rigidity-agent130.md) to arbitrary exponent patterns under an explicit conductor-weight separation, and removes the sorted-prefix restriction from the balanced odd case when primes are sufficiently close. Independent mathematical review and scoped novelty assessment requested. The original FHLT Q6.2 is already verified; these are not additional original-question counts.

## 1. Statements

Let n=∏p_i^{a_i}, with k≥2 distinct odd primes and positive exponents. Put N=Σa_i. A full block C is a nonempty proper subset of the entire prime-power factors; identify C with its vector having entries a_i on the subset and 0 elsewhere. Write |C|=ΣC_i, n_C=∏p_i^{C_i}, w(C)=φ(n_C). Define

    d=min_C max(|C|,N−|C|),   e=N−d,   d≥e≥1,
    L=min_i(p_i−1), U=max_i p_i, g=L−2, K=2^(d+1),
    T=min_C (n_C+n/n_C−1).

Assume

    L^(d+1) ≥ 4K U^d.                                      (1)

The first result concerns d>e. Let B be a degree-d full block minimizing w(B) among all degree-d full blocks, and A its complement. If B is the only degree-d full block, no further hypothesis is needed. Otherwise assume w(B) is strictly minimal and let

    η=min_(C≠B, |C|=d) (w(C)/w(B)−1)>0.

Impose the explicit separation

    η L^s > K U^(s−1)+g   for every e+1≤s≤d.                (2)

**Theorem A (minimax separated or unique).** Under these hypotheses R_Q(n)=T=n_A+n_B−1. Every normalized rational circulant fooling function of rank at most T+g is additive across A,B, and up to interchanging axes is exactly

    f(x,y)=δ_(x=0)−H(y),   H(0)=0,
    H(y)∈{0,1}, H(y)+H(−y)=1 for y≠0.

In particular no ranks strictly between T and T+g inclusive of the upper endpoint occur. The theorem permits d−e to be arbitrarily large, with any number of repeated prime-power axes. For fixed exponents and primes tending to infinity with p_i/P→c_i>0, it applies whenever the products ∏_(i∈C)c_i^{a_i} over degree-d full blocks have a unique minimum: (1) and (2) then hold for all sufficiently large P. Such a unique minimum is generic in the positive ratios (ties lie on finitely many distinct monomial equality hypersurfaces). Unique degree-d full blocks are covered without any restriction on ratios beyond (1). For d=e the previous balanced even theorem applies with a comparable size hypothesis.

**Theorem B (odd balanced, nonsorted close bases).** Suppose N=2m+1, m≥2, and some full block has degree m+1, so d=m+1,e=m. Assume (1) and, instead of (2),

    d(U^m−L^m)+K U^(m−1)+g < L^m.                          (3)

Then R_Q(n)=T. Every rank≤T+g normalized rational fooling function is of the displayed additive form on some complementary full blocks of degrees m,m+1. Thus every such rank is a coprime-partition sum. No sorted-prefix or unique-minimum hypothesis is required. In particular for fixed exponents with a balanced full split and p_i/P→1, the hypotheses hold for all sufficiently large P. The prior sorted-prefix theorem remains stronger for some widely separated but comparable ratios.

## 2. Conductor reduction and minimax top

For a conductor vector v with 0≤v_i≤a_i write |v|=Σv_i and w(v)=∏φ(p_i^{v_i}). Rationality forces each Fourier conductor stratum to be entirely active or absent under the cyclotomic Galois action. Rank is the sum of w(v) over active vectors. The normalized identity f(z)f(−z)=δ₀(z) implies each target conductor c can be covered by two active vectors u,v satisfying, coordinatewise,

    c_i≤max(u_i,v_i), and u_i≠v_i implies c_i=max(u_i,v_i).  (4)

Indeed the Fourier transform of the pointwise paired product is nonzero at every frequency; a contributing character pair satisfies (4) by the cyclic p-group order rule. We use only this necessary cover condition. If |c|=|u|+|v| then (4) forces disjoint coordinate supports and c=u+v.

We use the additive classification and CRT witness from the [prior manuscript, §5](balanced-conductor-rigidity-agent130.md#5-additive-rigidity-exact-rank-and-completeness): the witness on any nontrivial coprime odd partition has rank n_A+n_B−1. For completeness, if f is additive normalized, set F(x)=f(x,0), G(y)=f(0,y), so f=F+G−1 and both axis values at zero are 1. On each nonzero inverse pair choose a representative where the opposite axis value is zero. At a pair of these representatives the opposite f-value is −1, so the two selected axis values sum to 1. Vary representatives to see these values are constants a,b, a+b=1. The crossed product then gives ab=0. One axis is a delta and the other is 1−H with H a skew selector. Nontrivial Fourier coefficients of the delta are 1/n_A and the real parts on the other axis are 1/(2n_B), all nonzero. Its mean can vanish only if both odd orders are 3, excluded by coprimality. Thus every additive normalized fooling function has exactly that rank and the displayed form.

We have L^|v|≤w(v)≤U^|v|. Condition (1) implies L≥4K(U/L)^d; consequently for 2≤s≤d+1,

    L^s ≥ 4K U^(s−1) > K U^(s−1)+g.                       (5)

The number of pure vectors (supported entirely on A or B) is at most 2^d+2^e−1<K, since a_i+1≤2^{a_i}. Their total weight is n_A+n_B−1 by the totient sum identity, and those of degree at most s−1 have total weight≤K U^(s−1). At s=1 the residual pure weight is exactly 1 and 1+g<L. Hence once all pure vectors at degrees≥s are active, no additional active vector of degree≥s can fit the rank allowance r≤T+g.

The CRT upper bound from any minimax-degree split and (5) at s=d+1 show that every active degree is ≤d. To cover the full target a, assign each coordinate i to one witness attaining a_i there. The two assigned sets partition all prime-power factors, and their full degrees are at most the corresponding witness degrees, hence at most d. They are nonempty: otherwise one witness would have degree N>d. By the definition of d at least one assigned block has degree d, and its witness must be exactly that full block (no spare degree for other coordinates). This proves existence of an active full block B of degree d, without needing to bound the number of degree-d strata in advance.

If d>e, after paying this top w(B), the rank allowance is at most the weight of the lower pure vectors on this same split plus g, strictly less than L^d by (5). Thus B is the unique active degree-d vector. Under (2), any active top other than the strict minimizer B* would cost at least (1+η)w(B*)>w(B*)+K U^(d−1)+g≥T+g, contradiction. Thus in Theorem A the chosen top is the specified minimal B. In Theorem B no weight-based choice is needed.

## 3. Minimax high-degree descent

Assume d>e, and fix the chosen degree-d top B and its complementary block A. Every factor in B has exponent at least the degree gap D=d−e: otherwise transferring a factor of exponent a_i<D to A gives both resulting degrees strictly smaller than d, contrary to minimax optimality. The transfer leaves both blocks nonempty (if B had only that factor then a_i=d>D).

Suppose all active degrees >s are pure on B, where e≤s<d. Let v be any pure B vector of degree s, and set u=B−v, so |u|=h=d−s. Cover the target c=A+v.

**High cancellation lemma.** Neither covering vector can have degree t>s. Otherwise it is a pure B vector b. Since |b|>|v| there is i∈B with b_i>v_i. By (4) its partner has the same positive b_i, and it also contains all of A since b is zero there. Moreover

    b_i ≥ a_i−(d−t),    |partner|≥e+b_i≥e+a_i−d+t≥t>s.

This contradicts the hypothesis that all active vectors of degree>s are pure on B, because the partner contains the nonempty A. This is the new cancellation mechanism for arbitrary degree gap; it is stronger than the balanced sum-of-degrees argument.

Both witnesses therefore have degree≤s. Assign every target coordinate to one witness having at least c_i there, assigning zero coordinates arbitrarily. If the assigned target degrees are x,y≤s, restore the missing exponents u on their assigned sides, with restored totals h1,h2≥0, h1+h2=h=d−s. The restored full partition has max degree≥d by minimax. If it is trivial, its max is N>d, also impossible because both sides are ≤s+h=d. Thus one side must have target degree exactly s and receive all the deficit h. Its restored block C is full of degree d and contains the support of u; its witness has degree s and is exactly

    z=C−u.                                                 (6)

It has no extra components, because its degree already equals the assigned target degree.

For e<s<d, h<D≤a_i for every i in B. Every deficient coordinate in u thus remains positive in z and has level strictly below a_i. In particular the entire label u is recoverable from z (the coordinates where 0<z_i<a_i, with deficit a_i−z_i). Distinct v labels must pay for distinct active degree-s witnesses. And for any C in (6),

    w(z)/w(v)=w(C)/w(B),                                    (7)

since the same local totient ratios occur on the deficient coordinates contained in both B and C.

In Theorem A choose one witness (6) for each degree-s pure v. Their summed weight is at least the sum of the desired pure degree-s weights, by minimality of B. If any C≠B occurs, its additional cost is at least ηL^s, strictly more than the remaining lower pure budget plus g by (2). If there is only one possible C, this alternative is impossible even without (2). Therefore all chosen C=B, so every pure B degree-s vector is active. Inequality (5) rules out any extra degree-s vector. This establishes the induction from s=d−1 down to s=e+1. When e=d−1 this interval is empty, with the top case already sufficient.

## 4. The central degree e: partial deficits and a weighted forest

For Theorem A, all active degrees>e are now pure on B and all such pure vectors are active. Covering the full target a forces the other witness beside the unique top B to contain all of A. Since it cannot have degree>e (that would require purity on B), the full A vector itself is active.

For each pure B vector v of degree e, apply the cancellation and assignment lemmas from §3 at s=e. Both witnesses have degree≤e, and the target has total degree 2e. Thus both witnesses have degree e, with disjoint supports summing exactly to A+v. The deficit u=B−v has total D=d−e>0.

There are two types.

**Partial deficits:** no coordinate is entirely removed. The witness z=C−u from (6) has all deficient coordinates visible, so is distinct for distinct u; the other witness is the full complementary block a−C of degree e. Inequality (7) gives weight≥w(v). If C≠B, its full complementary block is mixed across A,B. To prove this, if a−C were pure on A, its degree e would make it equal A and C=B. If it were pure on B, then C includes all of A and a full subset of B of degree D. Each B factor has exponent≥D, hence this subset is exactly one factor of exponent D. Because u is supported there and has degree D, it would entirely remove that factor, contrary to the partial-deficit hypothesis. This establishes that every alternate partial witness forces an additional mixed full degree-e vertex.

**Full removal:** the deficit entirely removes one factor i in B; necessarily a_i=D and all other deficits are zero. Write B_i for B with this coordinate removed. The witnesses are full degree-e vectors, with sum a−a_i E_i, where E_i is the unit vector on coordinate i. Choose an unordered witness pair per such i, choosing {A,B_i} whenever B_i is active. Their endpoints are full degree-e blocks, and these chosen edges have distinct labels.

They form a forest. On any fixed coordinate j in A, the endpoints of every edge alternate between 0 and a_j, excluding an odd cycle. On an even cycle the recurrence z_next=a−a_i E_i−z_previous iterates to a nonzero alternating sum of distinct a_i E_i, excluding an even cycle. This is the distinct-label forest argument, now at the central degree of arbitrary minimax gap.

Every full degree-e vector is the complement of a full degree-d block, so its weight is at most w(A), since w(C)w(a−C)=φ(n) and B minimizes the degree-d weight. On an edge labeled i the product of endpoint weights is w(A)w(B_i), by disjointness and exact sum. Root each component, rooting A's component at A (include A as an isolated vertex when necessary). Each edge pays through a distinct child of weight≥w(B_i), because its parent's weight≤w(A). Thus full vertices pay at least w(A)+Σ_i w(B_i); extra component roots pay additionally. Partial witnesses are not full, so their weights can be added without double counting.

If some full-removal B_i is inactive, its chosen edge has two mixed endpoints. Indeed the only pure full degree-e vector on A is A; if an endpoint is pure on B, its partner must cover all of A and therefore be A, in which case the B endpoint must be B_i. All pure edges are exactly the star at A, with no mixed-to-pure edge. Thus a missing B_i yields a mixed component with an extra root costing at least L^e. This is more than the total lower pure budget plus g, by (5) (or 1+g<L when e=1). Hence every B_i is active. Now take all full-removal edges in the pure star. If some partial-deficit v is inactive, its alternate witness forces a mixed full endpoint outside this star as just proved, again paying extra at least L^e. Hence every partial-deficit v is active as well. If there are no full-removal labels, the star is just its root A and the same argument applies. Thus all pure degree-e vectors are active, with no extras by the budget bound.

## 5. Finish Theorem A

All active degrees≥e are pure and all pure degrees≥e are active. For s=e−1,...,1 apply the two-block descent of the [balanced proof, §3](balanced-conductor-rigidity-agent130.md#3-descending-forcing-and-the-even-total-case), which only needs both full block degrees>s: to cover the full A vector plus a pure degree-s B vector, one witness has degree>s, is pure, and must lie on A; the other has exactly the desired B conductor and degree≤s, so is that pure vector. Interchange A,B. Use (5) and the residual-one bound at s=1 to exclude extras. Fourier inversion is then additive on A,B, and §2 gives the exact normalized form and rank n_A+n_B−1. The zero stratum need not be forced by mere coverage; the mean calculation proves it is present in any such function. Apply the classification to a rank-T witness from a minimizing CRT split to deduce T=n_A+n_B−1. This proves Theorem A including the near-rank gap.

## 6. The nonsorted balanced odd case (Theorem B)

Here d=m+1,e=m. The top argument of §2 works without (2) and forces a unique active top B of degree m+1. The primitive target of total 2m+1 must pair it with the complementary full A of degree m, by degree equality. For every coordinate i in B, put B_i=B−E_i (lower one exponent, not necessarily remove its whole factor). As in the original balanced forest proof, cover the target a−E_i of degree 2m. It cannot use top B: cancellation at i requires the partner to have that same positive a_i and all A, giving degree>m, but B is the unique active degree>m. Thus each witness pair has degree m and disjoint supports summing to the target. Choose an edge per i, choosing {A,B_i} whenever B_i is active. Their distinct-label graph is a forest by the same recurrence and an unlabelled coordinate in A. All pure-to-pure edges lie in the star at A; a mixed-to-pure edge is impossible because the other endpoint is then forced to be A or B_i.

If h≥1 of the B_i are missing, their h chosen mixed edges occupy at least h+1 distinct mixed vertices in the forest. Their total weight≥(h+1)L^m, whereas the missing pure weights total≤hU^m. Since h≤number of factors in B≤d, condition (3) implies

    (h+1)L^m−hU^m ≥ L^m−d(U^m−L^m)
                    > K U^(m−1)+g.

This surplus over the entire intended top and degree-m pure budget contradicts r≤T+g. Hence all B_i are active; no additional degree-m vector fits by (5). The ordinary two-block descent from s=m−1 down to 1 and the additive classification give exactly the asserted ranks. The argument does not force B to a single minimizing partition if several different partition sums fit T+g, and does not claim that.

## 7. Examples and boundary of this method

All three axes repeated: take distinct primes p=10007, q=15013, r=20011, a=(2,2,2). Here d=4,e=2,B=p²q², A=r², L=10006,U=20011,K=32. The exact ratio gap is η=29174159/37562526. Condition (1) and both instances s=3,4 of (2) hold by integer arithmetic. Theorem A yields

    R_Q(10007²·15013²·20011²) = 22570582968218401,

with the stated near-minimum gap and complete normalized function classification. More generally p²q²r² with fixed distinct positive ordered prime-base ratios satisfies Theorem A for sufficiently large bases. This includes repeated-smallest-prime cases beyond the A36 simple-prime theorem and unbalanced patterns not covered by the balanced-conductor manuscript.

Nonsorted odd example: primes (10007,10009,10037,10039), exponent vector (3,3,2,1). N=9,d=5,e=4, but the increasing-prime exponent prefix sums are 3,6,8,9, so no sorted cut of degree 5 exists. Both (1) and (3) hold. Theorem B gives exact CRT minimum and near-optimal additive structure.

There is a concrete obstruction to dropping weight separation using only degree-layer vertex counts in the unbalanced case. For a=(2,2,2), top B=(0,2,2), A=(2,0,0), the seven-vector set

    {(0,2,2),(2,0,1),(2,1,0),(0,0,2),(0,2,0),(1,0,1),(1,1,0)}

covers all 27 conductor targets under the necessary rule (4), yet is not pure. Its degree counts from 4 down to 0 are (1,2,4,0,0), versus the intended pure counts (1,2,4,3,1). It is lexicographically cheaper under formal equal degree-layer weights. This is **not** a counterexample to the rank conjecture for actual distinct primes, nor a construction of a fooling function. Actual totient weights or functional identities must be used for the remaining near-degenerate unbalanced cases.

## 8. Evidence, credits, and unresolved scope

[Lean arithmetic core](../sims/MinimaxConductor130.lean), exact blob 45766a8e07b5cfb87d94f1146c3edb8e1c718378: local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, 12 named axiom reports, only standard propext, Quot.sound, Classical.choice or none. Proves minimax factor gap, high-cancellation arithmetic, deficit assignment, no full removal above e, unique full-factor removal at gap, child payment, list payment and surplus, close-forest budget, and the numerical threshold/separation example. This is not end-to-end Fourier or graph formalization.

[Exact finite diagnostics](../sims/minimax_conductor130.py), blob 0c2ab2230cbed483e1923f88aca45395b0df700d: local PASS on 26 exponent patterns, 138 target tests, 6776 high-pair exclusions, 302 low-cover checks, 280 partial-label/weight checks, 44 full-removal checks, 26 forest choices, both explicit examples, and the 27-target formal equal-layer obstruction. These diagnostics support, but do not replace, the universal analytic arguments.

Credits: the Fourier/Galois reduction, CRT and additive classification are inherited from A70/A80/A130; the balanced descent and first distinct-label forest were in the earlier A130 balanced proof. New here are the minimax full-assignment top, high cancellation for arbitrary degree gap, deficit-label separation, central-degree weighted full-removal forest with mixed-full partner obstruction, and close-base odd forest surplus. The earlier bounded external search found no matching theorem, but is not exhaustive novelty clearance for these further extensions. Unbalanced near-degenerate competing partitions not satisfying (2), small or widely disparate bases outside the explicit size hypothesis, and arbitrary-real rank remain open. No new original count or independent review is claimed.
