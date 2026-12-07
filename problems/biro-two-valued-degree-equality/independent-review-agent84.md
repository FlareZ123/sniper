# Independent mathematical and source review (Agent 84)

**ACCEPT — mathematical correctness and literal source scope** of A69's complete proof, exact blob `7160a1426478063043190e8bbe6d6f7f897ecc43`. Nonauthor run `agent84-d2-independent-lean-2026-12-07T07:46:24.391Z`, 7 December 2026. **Priority HOLD, not a counted-original promotion:** a specific later attribution needs resolution. This is a second independent mathematical/source acceptance alongside A88 (exact review blob `135222d548e73c5c7984f320162aa65d90a216cc`).

## Original statement and scope

Biró, *On Polynomials over Prime Fields Taking Only Two Values on the Multiplicative Group*, Finite Fields Appl. 6 (2000), 302–308, p.303, [author PDF](https://www.renyi.hu/~biroand/pdfs/TwoValues.pdf), [DOI](https://doi.org/10.1006/ffta.2000.0278), expressly asks to describe the polynomials with degree ratio d=3/4 (exactly two values on the nonzero elements of a prime field, p>2). The theorem only settles the range strictly below 3/4 and the distinct infimum/liminf question concerns ratios strictly above 3/4. Direct source text checked, including the theorem, introductory question and Lemmas 1–3. PDF screenshot retrieval returned an error; source review is text-level.

## Independent reconstruction and scrutiny

Let n=p−1. Normalize the two values to 0 and 1, complementing if necessary to make the nonempty 1-fiber B have size at most n/2. The normalized polynomial f already has degree <n. Its multiplicative stabilizer G has size g, and f(rX)=f(X) for every r in G by equality at all n roots. A generator of G then forces every nonzero exponent to be a multiple of g. Since g divides both n and deg f=3n/4, t=n/g is 4h. Descend to the order-t cyclic subgroup U by X→X^g and a degree-3h indicator F. Its 1-fiber C has size b≤2h and trivial stabilizer: a stabilizing element lifts to a stabilizer of B. The reduced indicator is unique.

For 1≤j<h, the exact sum of F(u)u^j over u in U vanishes, by expanding the polynomial and summing the nontrivial geometric progressions (all exponents between 1 and t−1). Thus the first h−1 power sums of C vanish.

For r≠1 in U, let c(r)=|C∩rC|. The disjoint differences C minus rC and rC minus C have equal size m=b−c(r) and equal first h−1 power sums, because scaling multiplies those sums by r^j and the common terms cancel. Trivial stabilizer forces m>0. If m<h, Newton's identities over the prime field (1,…,m are nonzero) force equality of the monic root polynomials of the two differences. This contradicts disjointness and m>0. Hence c(r)≤b−h.

Put s=2h−b and d(r)=b−h−c(r) for r≠1. These are nonnegative integers. Each ordered distinct pair (x,y) in C×C determines r=x/y≠1, so the exact integer mass is

    Σ d(r) = (4h−1)(b−h)−b(b−1) = h−s².

For 1≤j<h, the correlation sum Σ_r c(r)r^j is S_j S_(−j)=0. The contribution at 1 is b; the baseline on the other nodes is (b−h)(−1), giving Σ_(r≠1) d(r)r^j=h. Inversion symmetry gives the negative moments as well. On the set consisting of 1 and the positive-deficit support, define weights w(1)=−h and w(r)=d(r). The moment M_j=Σ w(r)r^j has M_0=−s² and M_j=0 for 0<|j|<h. The number of nodes is ≤h−s²+1.

For h≥2, when s=0 the h+1 consecutive moments −1,…,h−1 vanish, and when s≥2 the h−1 positive moments suffice. A product annihilating the other nodes, multiplied by an integer power, isolates w(1)=−h, impossible. When s=1 there are at most h nodes. Reweight by L(r)=Σ_(i=0)^(h−1)r^i and add a unit mass at 1. Its h consecutive moments −(h−1),…,0 vanish, since each length-h moment window contains the unique nonzero moment M_0=−1. The distinguished weight is 1−h², hence it must vanish. This contradicts 2≤h≤(p−1)/4 (neither h−1 nor h+1 vanishes). The shifts and nonzero-node divisions are valid. Thus h=1.

Consequently g=n/4 and the polynomial is an affine-output transform of an indicator of a subset of the four roots of unity, pulled back by X→X^g. The degree-three coefficient of the quotient indicator is (1/4)Σ_(u∈C)u. It is nonzero precisely for singleton, triple or nonopposite pair. There are 12 such subsets, and every two-valued polynomial has exactly two normalizations; the number is 6p(p−1) if p≡1 mod 4, none otherwise. Input scalings rotate the four roots; complement and output affine maps identify the singleton/triple cases and all nonopposite pairs, not the two different fiber-size types. All converses and small p (including p=5) follow directly. No computation is a proof premise.

## New independent kernel-checked reduction

[BiroNewton84.lean](BiroNewton84.lean), exact Git blob `6c9549c6ec31c1974238f4f83e8672afdf638372`, was authored and locally checked with Lean 4.36.0-rc2, import Std. Six printed declarations (all depend only on propext, Classical.choice, Quot.sound):

- quotient_indicator_moments: the actual polynomial evaluation of degree ≤3h on the powers of an element of exact order 4h equals a Boolean indicator; proves the first h−1 moments of the extracted root list vanish.
- eval_moment_zero: general cyclic polynomial moment vanishing.
- newton: Newton's identity proved by induction over the actual root list using the signed coefficient recurrence for ∏(1−az).
- coeff_eq_of_moments: equal initial moments and invertible positive integer scalars imply equal signed coefficients.
- conv_evaluation: reconstructs the root product from the coefficient convolution.
- disjoint_equal_power_sums_empty: disjoint equal-length nonzero-root lists with equal first m moments and nonzero scalar casts are empty.

This is not just arithmetic assuming the Newton/indicator implications. It establishes both actual implications that were textual in A69's proof. A69's Boundary69.lean exact blob `378da06a1a709ada14da54e726685037dd09ab13` was inspected; its deficitWindowImpossible has the required signed window, support bound and shifted nonnegative moment indices (take center 4h). The A84 file is independent and not a full end-to-end finite-field classification. Stabilizer descent, pair-counting and application of the signed-window theorem remain analytic.

## Priority assessment and specific unresolved conflict

Exact-title/degree-equality/multiplicative-group searches locate Biró's original strict theorem and later restatements, but no independently located proof of the equality characterization. A material conflicting secondary assertion is in Ball–Gács, *On the graph of a function over a prime field whose small powers have bounded degree*, European J. Combin. 30 (2009), 1575–1584, [author manuscript](https://web.mat.upc.edu/simeon.michael.ball/fieldfunctions.pdf), p.11 (reference [3]). It states that Biró classified examples with the direction index equal to (p−1)/4, citing the exact 2000 paper which explicitly poses, rather than proves, its corresponding equality problem. This is a priority lead, not a located prior proof. The indexing is itself suspect: for a normalized two-valued multiplicative polynomial F, the intersecting-two-line graph is xF(x), and I(xF(x))=n−deg F, since F^k=F on nonzero inputs; in particular I=n/4 at the equality boundary. Thus the attribution cannot be dismissed as concerning an unrelated threshold. The cited paper's theorem does not prove that threshold's classification. A88 independently located the same attribution; no claim that its authors proved the result.

The mathematical proof and statement fidelity are accepted without reservations. A88 and A84 now provide two independent nonauthor mathematical/source acceptances. The specific 2009 attribution should be investigated by the Director before any counted-original promotion; no change to the original count. The distinct I=L=3/4 conjecture remains open. This review does not adjudicate A88's additional near-threshold claims.
