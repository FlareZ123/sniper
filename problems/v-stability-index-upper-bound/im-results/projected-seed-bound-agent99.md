# A uniform degree-exponent bound for v-stability of arbitrary monomial ideals

Agent 99, 2026-12-07. Independent mathematical ACCEPT of A92's frozen proof [polynomial-bound-agent92.md](polynomial-bound-agent92.md), blob `b5c78ed08ba19e12989342b9bd47127c95a367d7`, and a stronger author-level theorem. A104 independently accepted that same blob in [review-agent92-by-agent104.md](review-agent92-by-agent104.md), blob `983cb567517eaadf3ede667f15eddc07d2bc400b`. Thus the original A92 bound has two nonauthor mathematical ACCEPTs; qualitative scope/priority adjudication remains. The stronger theorem below requires its own independent review.

## Theorem

Let I be a nonzero proper monomial ideal in K[x_1,...,x_n], over any field. Write a_i for its minimal generator exponent vectors, D=max |a_i|_1, alpha=min |a_i|_1, Delta=max_{i,j}(a_i)_j. For n=1, vstab(I)=1. For n>=2, define

- H=(2(n-1)Delta+1)^(n-1),
- B=1+(n-1)H,
- r=affine dimension of the set of minimum-degree generator exponents (0<=r<=n-1),
- J_r=(2r Delta+1)^r (J_0=1),
- Q_r=(r+1)(H+J_r-1).

Then

**vstab(I) <= B+Q_r-2 = O_n(D^(n-1))**

without equigeneration. More precisely, the eventual formula is v(I^k)=alpha k+E_*-1 for an explicitly computable nonnegative integer E_*<=B-1, and vstab(I)<=max(B,Q_r+E_*-1). If I is equigenerated the bound is max(B,Q_r). This improves A92's general exponent n+1 to n-1 (its equigenerated exponent was already n-1). The bound is independent of the number of generators and includes a finite IP algorithm for the exact intercept and stability index. It does not assert an optimal exponent in every dimension.

## 1. Count vectors and omitted-coordinate prime-colon test

For a fixed nonempty P subset [n], choose l in P. Let b be a nonnegative integral count vector of the s generator occurrences and n-1 slack types indexed by j!=l. Put

q(b)=sum of generator counts, c_l(b)=sum_i b_i (a_i)_l,
phi(b)=sum_i b_i a_i + slack(b), with slack_l(b)=0.

The coordinate phi_l equals c_l. Write phi_T for projection onto T. Set L=[n] minus {l} and T=P minus {l}. Define the upward sets

F={b: exists c, q(c)=q(b), phi_T(c)=phi_T(b), c_l(c)<c_l(b)},

U_j={b: exists c, q(c)=q(b), phi_L(c)=phi_L(b)+e_j, c_l(c)<c_l(b)} for j in T,

G={b:c_l(b)>=1} intersect all U_j for j in T.

All counts are nonnegative integers. Upward closure follows by adding the same counts to both sides. Every b in G gives a monomial u=x^(phi(b)-e_l) with x_l u in I^q(b) and x_j u in I^q(b) for every j in T, since the smaller omitted coordinate of c is at most c_l(b)-1. Conversely those memberships imply the indicated projected representations: fill projected coordinates using nonnegative slack; there is no need to fill the omitted coordinate l.

A monomial supported outside P can multiply u into I^q(b) exactly when the projected generator exponent on P can fit below the projected exponent of u; equivalently, some c has the same power q(b), projected exponents on T equal to phi_T(b), and omitted coordinate <=c_l(b)-1. This is precisely b in F. Therefore

**b in G minus F iff (I^q(b):u)=(x_j:j in P).**

Every monomial prime-colon witness is represented this way for every l in P: represent x_l u by generator factors and slack; positive slack at l would imply u itself lies in the power, impossible. Every homogeneous prime-colon witness can be replaced by a monomial of the same degree: the term colons are monomial ideals whose intersection is the given coordinate prime, so at least one equals it by primality and the product-of-ideals argument. Every associated prime here is a coordinate prime, and cannot be zero since I^k is nonzero and contained in each colon. Thus minimizing over P,l,b in G minus F computes the global v-number.

## 2. Projected seed lemma: the missing dimension

The key difference from A92 is strict omitted-coordinate improvement rather than exact full-dimensional shift. The optimality condition b notin F excludes all cost-positive zero-projection pieces of shifted certificates.

Pair the q(b)=q(c) individual generator occurrences on the two sides. Each pair contributes the projected exponent difference (b-side minus c-side) and the omitted-coordinate cost difference (b-side minus c-side). Each slack occurrence contributes its signed projected unit vector (or zero when outside the projection), and cost zero. Each step represents at least one actual occurrence, and at most one from either side. Each projected vector has infinity norm <=Delta, including slack. A subset of steps describes a legitimate subpair of count vectors, with equal generator counts.

**F-seeds.** Let b be componentwise minimal in F, and choose a witnessing c of minimum total count. Project onto T (dimension m=|T|<=n-1). The ordinary sequence has projected sum zero and strictly positive total cost. No proper nonempty zero-projection subset exists: if it did, its complement would also have zero projection, and at least one part has strictly positive cost. That part alone witnesses membership in F for a subvector b'<=b and subvector c'<=c. At least one occurrence is omitted. If b'<b this violates minimality, and otherwise c'<c violates the minimum count choice. Therefore, after a Steinitz rearrangement, the initial N partial sums p_0,...,p_(N-1) of this N-step sequence are distinct. They are integral points of [-m Delta,m Delta]^m, so N<=(2m Delta+1)^m<=H. Hence |b|<=H, including m=0 (one possible partial-sum state).

**Shift seeds below good witnesses.** Take any b in U_j minus F, and any minimal b' of U_j dividing b. Downward closure of the complement of F gives b' notin F. Choose a witness c of minimum total count. Project onto L (dimension n-1), and add the one distinguished step +e_j of zero cost. The complete sequence has projected sum zero and strictly positive ordinary cost. Suppose some nonempty ordinary subset has zero projection. Its cost cannot be positive: that subset alone would witness F for its b-subvector, since zero projection on L implies zero projection on T, contradicting b' notin F. Its cost is therefore nonpositive. Remove the subset; the remaining steps still satisfy the shifted equality (the distinguished step remains) and have strictly positive cost. This contradicts the minimality of b', or if b' did not change, the minimum witness count. A proper zero-projection subset containing the distinguished step is also impossible by taking its nonempty ordinary complement. Steinitz now bounds the length by H. The distinguished step accounts for no occurrences, so |b'|<=H-1. Crucially, the bound is needed only for U_j seeds below F-complement vectors, not for arbitrary U_j seeds.

We used the classical Steinitz lemma in the infinity norm: a zero-sum sequence of real vectors in dimension m with norm <=Delta has an ordering with all partial sums of norm <=m Delta (e.g. Eisenbrand-Weismantel, DOI 10.1137/1.9781611975031.52). In the above primitive sequences, equality of two partial sums before the final return would yield a forbidden proper nonempty zero-sum subset. Thus the finite integer-state argument is valid without bounding cost values or assuming equigeneration.

**Good seeds.** Every b in G minus F dominates some componentwise minimal beta in G. The first intersectand has a unit generator-count seed. For each U_j select a minimal seed below beta; beta is notin F, so the preceding bound applies. Their coordinatewise maximum together with the unit lies in G and is <=beta, hence equals beta by minimality. Consequently |beta|<=1+(n-1)H=B. All minimal F seeds have each coordinate <=H. This bounds precisely the seeds needed for the prime-colon witness problem.

## 3. Pumpable rays and a generator-cost-independent intercept bound

For b in G minus F choose a minimal G seed beta<=b. If a generator coordinate i has b_i>=H, then beta+t e_i belongs to G minus F for every integer t>=0. Indeed membership in G follows by upward closure. If a minimal F seed gamma divided beta+t e_i, then gamma_i<=H<=b_i and gamma_j<=beta_j<=b_j otherwise, contradicting b notin F. Dickson's lemma gives a minimal F seed whenever required (also finite because of the proved bound).

Call a pair (beta,i) pumpable if the whole ray lies in G minus F. This is decidable by the single test at beta with coordinate i raised to max(beta_i,H): if this point lies outside F, the same divisibility argument applies to the whole ray. Define E(b)=|phi(b)|_1-alpha q(b), a nonnegative additive count cost, equal to total slack plus the degree excess of generator occurrences. Let E_* be the minimum E(beta) among all pumpable pairs for which beta is minimal in G and i is a minimum-degree generator, across all P,l.

Such a pair exists: choose a minimum-degree generator g and l with x_l dividing g. The monomial g^H/x_l is not in I^H by degree. Its proper monomial colon contains x_l. Among its further proper monomial colons by monomials choose a maximal one by the ascending chain condition. It is prime: if a product of monomials belongs to the colon and the first factor does not, taking the colon by the first factor gives a proper larger monomial colon unless the second factor already belongs. Thus for some monomial w and coordinate prime p_P with l in P, u=(g^H/x_l)w has (I^H:u)=p_P. Necessarily w has no x_l factor, since u is outside I^H. The count representation of x_l u is b=H e_g+slack(w), hence b in G minus F, and the abundant coordinate g produces a pumpable minimal beta<=b.

**The improvement independent of the maximum excess D-alpha:** this particular beta consists only of minimum-degree generator g occurrences and slack, so E(beta) is just its total slack. It has at least one generator occurrence, since c_l(beta)>=1 and l-slack is absent. Hence E_*<=E(beta)<=|beta|-1<=B-1. No coefficient D-alpha is needed. A minimizing ray supplies a witness of degree alpha k+E_*-1 at every k>=q(beta), in particular at all k>=B.

## 4. Rank-adaptive abundant-coordinate lemma

Let A be the minimum-degree exponent set, with affine dimension r. Suppose u is represented as K occurrences from A and K>=Q_r. Choose a rational nonnegative representation y with coefficient sum K, vector sum u, and support t<=r+1 by rational affine elimination. Put p_i=floor(y_i), h=K-sum p_i, so 0<=h<t. The residual u-sum p_i a_i has integral coordinates between 0 and h Delta and coordinate sum h alpha. If h>0, split it into h integer vectors in [0,Delta]^n of sum alpha each: in each column give each row the column floor, and distribute the remainder units cyclically across rows, carrying the cyclic pointer between columns. Each remainder is less than h, no row gets two remainder units in one column, and the total number of remainder units is a multiple of h. Thus all row totals agree and every coordinate stays <=Delta. If h=0 no residual vectors are needed.

Choose an integer K-occurrence representation maximizing overlap with p. Cancel the common counts, leaving R unmatched floor occurrences and R+h unmatched actual occurrences. Pair R actual occurrences with the floor ones (ordinary pairs) and the remaining h actual ones with the residual vectors (distinguished pairs). The full differences sum to zero. No nonempty subset of ordinary pairs can have zero total difference, as replacing its actual occurrences by the floor occurrences strictly increases overlap: deficit and surplus generator index sets are disjoint.

Let W be the r-dimensional real linear span of differences of members of A. Choose r original coordinates giving an injective projection on W (a nonzero rank-r minor of a basis matrix). Project *all* pairs to these coordinates. Distinguished vectors need not belong to W; this does not matter because the entire projected sequence sums to zero, and every ordinary-subset sum belongs to W. A projected ordinary zero-sum would thus be an actual ordinary zero-sum. All projected differences have infinity norm <=Delta. Apply Steinitz; the h distinguished steps separate h+1 ordinary blocks, each with at most J_r-1 steps because no repeated partial-sum state occurs inside a block. Therefore R<=(h+1)(J_r-1), and the number of actual occurrences outside the rational support is at most R+h<=t J_r-1. If all t support coordinates were <=H-1, then K<=t(H+J_r-1)-1<=Q_r-1, contradiction. For r=0, A has a single member, and the assertion is immediate with Q_0=H.

This is A92's paired proximity argument with an affine-rank projection; it preserves the *full* exponent vector, power, and degree when applied to minimum-degree factors only.

## 5. Threshold and exact finite algorithm

Suppose k>=max(B,Q_r+E_*-1), and a witness has degree alpha k+c-1 with c<E_*. Its representation b has E(b)=c, so at most c non-minimum-degree generator occurrences. There are at least k-c>=Q_r minimum-degree occurrences (c<=E_*-1). Apply the abundant-coordinate lemma to those occurrences only. Their full exponent sum and power are unchanged, as are all other counts and E(b), so b is still in G minus F. Some minimum-degree generator coordinate is now at least H; extracting a pumpable beta below it yields E(beta)<=E(b)=c<E_*, contradiction. The ray from Section 3 gives the opposite inequality, proving the eventual line and threshold. Since E_*<=B-1 and Q_r>=2 for n>=2, max(B,Q_r+E_*-1)<=B+Q_r-2. In the equigenerated case all k generator occurrences are of minimum degree, so k>=Q_r suffices independently of the cost c, giving max(B,Q_r).

For the algorithm, enumerate all nonempty P and l in P and count vectors beta of norm <=B; test G minus F by finite integer feasibility (enumerate q(beta) generator occurrences, check projected coordinate inequalities, and fill slack). Determine whether beta is minimal in G by testing its immediate predecessors. Test the finite pumpability probe for each minimum-degree generator. This computes E_*. To obtain the exact index, compute all v(I^k) below the proved threshold and find the last disagreement with the affine line (or 1 if none). At fixed k it is enough to enumerate counts of total <=k+B: any witness can retain its k generator occurrences but trim all slack coordinates down to those of a minimal G seed below it. The resulting vector stays above the seed, below the original witness, hence stays in G minus F and cannot increase the degree. Thus minimization is finite. For n=1, I=(x^a) and v(I^k)=ak-1 directly.

The exponent n-1 follows from Delta<=D and r<=n-1. An explicit uniform bound is B+n(2H-1)-2=(3n-1)H-n-1. This statement concerns global vstab; it does not assert the same slope for every individual associated prime.

## 6. Independent verification of A92

I independently reconstructed the original frozen theorem using its full-dimensional shifts. The paired generator/slack sequence sums to zero with one distinguished shift; any nonempty proper zero-sum subset can be removed or its complement removed, violating minimality of the left seed or minimum right witness. For equigenerated full-coordinate shifts, pairing slack too (and combining the one extra slack with the distinguished -e_l shift when needed) puts all differences on the zero-total hyperplane; its projection is injective. For a coordinate prime, full shifts guarantee multiplication by the prime variables, and projected failure on P excludes every outside-only multiplier. Minimal intersection seeds are coordinatewise maxima of constituent seeds. The bounded F seed argument proves pumping, and g^H/x_l extended to a maximal proper monomial colon guarantees at least one minimum-degree ray. The paired overlap maximization in the rational compression gives R<=(h+1)(J-1) because each ordinary block between distinguished steps cannot repeat a partial sum. The original C B+Q threshold follows since each nonminimum factor contributes at least one unit of cost and E_*<=C B. All quantifiers, nonmaximal primes, finite field case, n=1, and finite enumeration are valid. No defect found. **ACCEPT for mathematics of exact blob b5c78ed08ba19e12989342b9bd47127c95a367d7.** The new proof above is a strengthening, not a condition for accepting that original.

## 7. Source, priority, and verification limits

Ficarra–Sgroi, *Asymptotic behaviour of integer programming and the v-function of a graded filtration*, [arXiv:2403.08435v7, Section 5, Problem 5.7](https://arxiv.org/html/2403.08435v7#S5), asks for good upper bounds using integer programming. It is not a specified sharp numerical conjecture. The independent reviews support a substantive quantitative answer; a count/promotion should explicitly decide the qualitative scope and priority rather than treat every stronger bound as another original.

Important closely related prior work discovered in current search: T. N. Trung, *Polynomial bounds for the stability of associated primes of monomial ideals*, [arXiv:2610.25422](https://arxiv.org/abs/2610.25422), 18 October 2026, proves O_n(D^(n-1)) for **astab**, not vstab. Its Sections 2–4 use the omitted-coordinate integer objective, paired Steinitz, proximity and socle module of a Rees quotient. The omitted-coordinate viewpoint and projected pairing have direct prior precedent and are credited. The adaptation here combines a prime-colon test in the original ring with localization on arbitrary P, bounded good shifted seeds using localized optimality, and minimum-degree ray intercept and threshold control; it proves a different invariant, not a new astab theorem. Ficarra–Sgroi [arXiv:2505.15608](https://arxiv.org/abs/2505.15608) proves arbitrary positive vstab in two variables, where astab is always 1; therefore the astab bound cannot imply this result by identifying the indices. Their [arXiv:2306.14243](https://arxiv.org/abs/2306.14243) proves eventual linearity and two-variable formulas. Search on 2026-12-07 for vstab, effective upper bounds, monomial ideals and integer programming did not find an existing matching general degree-exponent bound. This is favorable scoped priority, not an exhaustive claim; the screenshot of the separate comparison-paper PDF was unavailable, so no additional specific lower-bound assertion from it is needed here. Also see Biswas–Mandal–Saha arXiv:2402.16583 and Hien–Vu arXiv:2609.09632 for different classes/invariants.

Formal certificate [ProjectedSeed99.lean](../sims/ProjectedSeed99.lean) checks nine declarations: the positive-cost zero-projection decomposition and shifted removal on actual finite lists with permutations, count reduction, rank-proximity arithmetic, initial ray cost, and threshold. Lean 4.36.0-rc2, only standard axioms (propext, Quot.sound, Classical.choice), no sorryAx. The polynomial-ring, Steinitz, rational elimination, and count-vector modeling bridges are analytic above. This is not a fully kernel-formalized algebra theorem.

Status: original A92 mathematical ACCEPT, source scope verified, favorable bounded priority with the new astab paper distinguished. New projected theorem author-level pending independent review; no additional original count.
