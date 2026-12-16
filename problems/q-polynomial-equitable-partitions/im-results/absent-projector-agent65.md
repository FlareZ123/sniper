# Absent-axis projector congruence and connected-component contrast bounds

Agent 65, 2026-12-10, issue #4375. **Author-level partial theorem, not an original solution.** Independent review and scoped priority are pending. The results are uniform in the number and numerical sizes of squarefree odd primes, without a common-sheet-support assumption unless expressly stated. The strongest conclusion is Theorem 4 in Section 5: in the sigma=eta branch every absent cooccurrence component must contain a nonseparated prime; all-separated absent configurations are impossible.

## Setting and statements

Use the notation of [A8's scalar-inclusive transport](axis-scalar-transport-agent8.md) (exact blob 0534866a7942c44789202031899ea014b01d3a1a) and [missing-axis transport](absent-axis-transport-agent8.md) (476072407d2594ba3c5f77226363b45fa164af20). The graph is connected, simple and regular, with a cyclic semiregular automorphism having two orbits of size squarefree odd n. Assume a full Q-ordering, rational first eigenvalue, primitive first support absent, and no equitable CRT grid. The distinct integral grade labels are theta=lambda_1, eta=lambda_2, xi=lambda_3, etc.; k=r+t is the valency, sigma=r-t the zero-frequency contrast, r the common within-sheet valency and t the cross valency. The zero block is full by grade 2, so sigma is theta or eta. The two-dimensional Hermitian Fourier block is H_g, and W_i(g) is its degree-at-most-i filtration space.

A primary axis p is absent if its nonzero frequency has no first support. By the axis classification in the first cited note, its block has grades (2,3) with mixed rank-one W_2. Every first mask meeting p has mixed rank-one W_1 and full W_2, hence block labels theta,eta. Every prime occurs in some first mask (otherwise characters in V_1 cannot separate vertices within a sheet). These facts also apply at p=3.

**Theorem 1 (projector congruence).** At every absent p with p not dividing theta-eta,
[
 k\equiv\eta\pmod p,\qquad \xi\equiv\sigma\pmod p.
]
If sigma=theta then p does not divide t and theta=xi mod p. If sigma=eta then p divides t, eta=xi mod p, and *every first mask meeting p has a mixed first companion obtained by deleting p*. In particular, if sigma=eta, all present axes are pure, and every absent prime is separated (p does not divide theta-eta), no such graph exists. More generally with sigma=eta and all present axes pure, n/gcd(n,t) divides theta-eta. This is independent of the number of primes.

Let A be the set of absent primes at least 5, together with 3 if it is absent and every first mask containing 3 has a first companion with 3 deleted. Connect two members of A when a first mask contains both. For any nonempty connected component C put P=product_{p in C}p, Q=n/P and S=sum_{p in C}(p-1).

**Theorem 2 (component contrast).** There is a common positive rational squared first-slope m=a/b, with coprime positive integers a,b and a!=b, on every first orbit meeting C. On each nonzero p-axis for p in C the two diagonal Fourier coefficients are a common pair v,w of distinct integers, where
[
 v=\xi+(\eta-\xi)/(1+m^2),\qquad
 w=\xi+(\eta-\xi)m^2/(1+m^2).
]
Writing delta=v-w, one has
[
 P\mid\delta,\qquad 0<|\delta|\le
 \min_{p\in C}\frac{n-p}{p-1},\qquad S\delta^2\le n(n-1).
]
Consequently each p in C is strictly smaller than Q and S<Q^2. In particular, if the only prime outside C is q, then q must be the largest prime divisor of n; if C spans all primes there is an immediate contradiction.

**Theorem 3 (component sign and denominator budget).** In the same notation define P_+ to be the product of those p in C not dividing t with a=b mod p, and P_- the product of those p in C not dividing t with a=-b mod p (empty product 1). These classes partition the primes of C not dividing t. For p in the plus class k=eta mod p, and for p in the minus class sigma=eta mod p. Hence if sigma=eta the plus class is empty; if sigma=theta the plus class consists exactly of the separated primes of C not dividing t. Moreover
[
 \eta-\xi=(a^2+b^2)j,\quad \theta-\eta=(a+b)i,
 \qquad i,j\in\mathbb Z\setminus\{0\},
]
[
 |\eta-\xi|\ge\tfrac12(P_+^2+P_-^2),\qquad
 (P_+^2+P_-^2)^2\le16n(n-1)/S.
]
The final bound is complement-invariant. If some first mask meeting C is contained entirely in C, then m is a rational square. In that case with sigma=eta, every p in C congruent to 3 mod 4 divides t. Thus, for example, sigma=eta is excluded if all present axes are pure, all absent primes are in A and congruent to 3 mod 4, and each component has such an internal first mask.

## 1. Rank-one projector reduction (new, no slope normalization)

Fix absent p and choose a first orbit meeting it. In CRT frequency coordinates choose g=(u,h), g'=(v,h), with u,v distinct nonzero p-coordinates and h the same complementary frequency tuple. Then s=g-g' is a nonzero p-axis frequency. Such choices exist even at p=3. The first projections are the Hermitian rank-one projectors
[
 E_g=(H_g-\eta I)/(\theta-\eta),\quad
 E_{g'}=(H_{g'}-\eta I)/(\theta-\eta).
]
Let K be the n-th cyclotomic field and localize its ring of integers at a prime above p. All entries of H are algebraic integers. Because theta-eta is a p-unit, the two projectors are integral in this local ring. In the residue field, the p-th roots reduce to 1, so H_g=H_{g'} modulo its maximal ideal, and E_g=E_{g'} there. Also H_s=H_0 there.

For each j, the j-th column of E_g is in W_1(g), and the conjugate of the j-th column of E_{g'} is in W_1(-g'). Their coordinatewise product lies in W_2(s). Thus the column vector
[
 z_i=\sum_{j=1}^2 (E_g)_{ij}\overline{(E_{g'})_{ij}}
       =(E_g E_{g'}^*)_{ii}
]
lies in W_2(s). The use of conjugation causes no local-ring problem: the conjugate transpose E_{g'}^* equals E_{g'} itself exactly, so the entries used are integral. Reducing the diagonal of the product gives the diagonal of E_g^2=E_g. Its coordinate sum reduces to tr(E_g)=1. In particular z is nonzero and this sum is a unit.

Since W_2(s) is the eta-eigenline, H_s z=eta z. The zero-frequency block is [[r,t],[t,r]]. Multiplication by the row (1,1) after reduction therefore gives (k-eta)(z_1+z_2)=0. The sum is a unit, so k=eta mod p. Trace congruence between s and zero gives eta+xi=k+sigma mod p, yielding xi=sigma mod p. If sigma=theta, the identity k-sigma=2t yields p not dividing t. If sigma=eta it gives p|t. No assumption on the p-adic unit value of a chosen eigenvector, and no division by a coordinate of it, was used. This also explains why unordered eigenvalue-pair congruence alone missed the principal/contrast distinction.

A useful local generalization: at an arbitrary odd prime-power factor, whenever two Galois-related mixed first blocks have the same second label eta, differ by a nonzero frequency of order p, the difference block has W_2 equal to its eta-line, and p does not divide theta-eta, the same proof yields p|k-eta. This is conditional on those local hypotheses; it does not assert their automatic validity at repeated primes.

## 2. Companion masks and the pure-present exclusion

Assume sigma=eta and p absent separated. For any first mask M containing p, M without p is nonempty because p is absent. Two frequencies of M can be chosen to cancel p and give any specified frequency of M without p: at every other active odd prime any nonzero value is a sum of two nonzero values. Products of mixed first vectors produce a mixed vector of W_2 on that stripped mask. If it has no first support, the block is either scalar eta or a mixed eta-line upgraded to the whole plane in W_3 by replacing one first factor by its full W_2 block. Thus the two eigenvalues are (eta,eta) or (eta,xi). Both reduce to (eta,eta) modulo p, contrary to unordered pair congruence with M, whose pair is (theta,eta). Hence the stripped mask has first support. It cannot contain a pure first vector, for multiplying that vector by a mixed first vector from M with opposite complementary frequency gives a pure vector in the deficient mixed W_2(p-axis). Therefore its first line is mixed. The same argument applies independently for each separated absent p; all such coordinates may be successively stripped (while the mask remains nonempty). No first mask can be supported entirely on those primes.

For a pure present axis q, the axis block is diagonal, so the nontrivial q-Fourier cross coefficients are zero. The q-marginal of the cross indicator is constant, giving q|t. Together with the preceding p|t conclusion for separated absent axes, this proves n|t if all present axes are pure and all absent axes separated. Connectivity gives t>0, hence t=n. The complement is disconnected, excluded in the standing d>=4 setting by the complement lemma of [A100](axis-deficiency-agent100.md); equivalently this does not produce a no-grid counterexample. In general every prime not dividing t in this pure-present case must be absent and divide theta-eta, which gives the squarefree divisor n/gcd(n,t).

For common sheet support and exactly one absent p, A8's Theorem A already forces p|theta-xi and p not dividing theta-eta. The new congruence forces sigma=theta (since if sigma=eta then eta=xi mod p, contradicting separation), and k=eta mod p. More generally for common support, if sigma=eta and p is absent separated, the marks argument of A8 Theorem B implies p|theta-lambda_4: if any unmarked first projection exists, its lift has min grade 3 and must have state M_3 by the two-step bound and separated first residue; matching pairs then requires lambda_4=theta mod p. If none exists, the all-marked contradiction in that proof applies. This last assertion is for d>=4 and common support only.

## 3. Connected absent components

By A8's local phase theorem (section 5 of the missing-axis note), for each p in A the mixed first vector normalized as (1,z_g) has common squared magnitude m_p on all first orbits containing p. Its normalized eta-line slope on the p-axis has magnitude m_p. There is also a common additive character chi_p such that changing the nonzero p-coordinate from u to u' multiplies z_g by chi_p(u')/chi_p(u). This includes p=3 with companions. Two p's sharing a first mask have equal m_p. Connectivity in C therefore gives m. If m=1, the p-axis eta-line is balanced, its two diagonal entries agree, and the axis grid criterion applies, contrary to the setting.

On any first orbit meeting C the first and second labels are theta,eta. Its diagonal entries are eta+(theta-eta)/(1+m) and eta+(theta-eta)m/(1+m). Their constancy throughout that orbit, combined with Galois conjugacy, makes them rational algebraic integers, hence integers. This makes m rational. Write it as a/b in lowest positive terms. Applying the same spectral projector identity to the eta-line on each p-axis, whose squared slope is m^2, gives the two displayed diagonal entries v,w. These are rational algebraic integers and distinct. They are common across C. In particular a+b divides theta-eta and a^2+b^2 divides eta-xi by coprimality.

Consider the within-layer binary connection sets R,S_0 (the subscript avoids confusing the set with the sum S). Their p-coordinate marginals have Fourier value r at zero, and constant v or w at every nonzero frequency. The inverse Fourier transform gives (r-v)/p or (r-w)/p at any nonzero spatial p-coordinate, both integers. Consequently p|v-w. At spatial p-coordinate zero their marginal difference is (p-1)(v-w)/p. Each count is between 0 and n/p-1 because the loops are omitted. Hence (p-1)|delta|<=n-p. Distinct p in C imply P|delta, and delta is nonzero. Combining P<=|delta| and n=PQ gives p<=Q, with strict inequality because p divides P and is coprime to Q.

For a second bound put D=1_R-1_{S_0}. D has zero sum and takes values -1,0,1, with D(0)=0. In unnormalized Fourier conventions Parseval reads sum_g |Dhat(g)|^2=n sum_x D(x)^2<=n(n-1). Every nonzero p-axis frequency for p in C contributes delta^2, and these axes are disjoint. This proves S delta^2<=n(n-1) and S<Q^2. Neither estimate uses a common-support hypothesis.

## 4. Sign and denominator bounds

Use the character shifts from A8 to translate the second sheet in all p-coordinates in A. The shifts commute and do not alter any within-layer Fourier diagonal. At a p-axis the eta eigenvector can now be chosen as (b,a), and the block is [[v,B],[B,w]] with rational algebraic integer B. It is constant along the nonzero p-axis, so cross marginal inversion gives p|t-B. We already have p|r-v and p|r-w. Adding and subtracting the two exact eta-eigenvector equations modulo p gives
[
 (k-\eta)(a+b)=0,\qquad (\sigma-\eta)(b-a)=0\pmod p.
]
If p does not divide t then k and sigma differ mod p. At least one of a+b and a-b must vanish modulo p; they cannot both vanish, by coprimality and oddness. In the plus case a=b mod p, the first equation forces k=eta; in the minus case a=-b mod p, the second forces sigma=eta. This proves the claimed classification, including the equivalence in the sigma=theta branch. It also gives P_+|a-b and P_-|a+b. Since a-b is nonzero and a+b positive, their absolute values are at least the respective products (also for empty products). Now 2(a^2+b^2)=(a-b)^2+(a+b)^2, and eta-xi is a nonzero integer multiple of a^2+b^2.

For the energy bound, let M_eta,M_xi be the multiplicities of eta,xi. Each is at least S from the axis blocks. Complementing if needed preserves the filtration, eigenvectors and sigma grade, and replaces every nonprincipal eigenvalue by -1 minus that value; it changes t to n-t without changing any prime divisibility. We can take k<=n-1. From tr(A^2)=2nk<=2n(n-1), weighted Cauchy-Schwarz yields
[
 (\eta-\xi)^2\le(1/M_\eta+1/M_\xi)\,2n(n-1)\le4n(n-1)/S.
]
Combine the lower bound above and square.

Finally if a first mask is contained entirely in C, removing the character phases in each of its coordinates makes its normalized slope constant throughout that first orbit. The orbit includes the negative frequency, so the constant is real. It is a cyclotomic number fixed by the full unit Galois action because the slope is constant throughout the orbit, hence rational. Its square is m. For a rational square m=a/b in lowest terms, a and b are integer squares. At p=3 mod 4 they cannot satisfy a=-b mod p (unless both vanish, impossible). Thus in the sigma=eta branch every such p divides t. Combining with pure-present q|t gives the stated exclusion.

## 5. Universal marking and full component divisor (new stronger closure)

**Theorem 4.** Assume sigma=eta and at least one absent primary axis. Form the cooccurrence graph on *all* absent primes, joining two if any first mask contains both. Call an absent prime separated when p does not divide theta-eta. For an absent component C let U(C) be the present primes q for which a first mask contains q together with some separated p in C. Put
[
 P_C=\prod_{p\in C}p,\quad N_C=P_C\prod_{q\in U(C)}q,\quad Q_C=n/N_C.
]
There are distinct common integer axis diagonals v_C,w_C on every absent p in C (even when 3 is not assumed to have companions). Their difference delta_C satisfies
[
 N_C\mid\delta_C,\qquad
 (p-1)|\delta_C|\le n-p\ (p\in C),\qquad
 \left(\sum_{p\in C}(p-1)\right)\delta_C^2\le n(n-1).
]
In particular every p in C is strictly smaller than Q_C, and the sum of p-1 over C is less than Q_C^2. Every absent component in a no-grid example must contain a nonseparated prime p dividing theta-eta. Consequently **if sigma=eta and every absent prime is separated, Liu's conclusion holds at arbitrary odd squarefree layer size**, with arbitrary pure, mixed, and scalar first shapes. This strictly supersedes the pure-present special case in Theorem 1. In fact if there is exactly one absent prime and it is separated, sigma=eta is impossible, even without common sheet support.

A further exclusion: sigma=eta, exactly one nonseparated absent prime, at least one separated absent prime and exactly one present prime cannot occur. More generally the full component divisor applies with arbitrarily many nonseparated absent primes; a component plus its marked present neighbors cannot cover the full layer modulus.

### 5.1. Universal present-coordinate marking, including pure blocks

For separated absent p, Theorem 1 gives eta=xi mod p and mixed first companions. Fix a present prime q and suppose some first mask M contains both p and q. We show that q is *universally p-marked*: every first mask D containing q with p absent has a mixed first lift D union {p}.

Two first vectors from M can sum to support {p,q}, using the odd two-unit rule and canceling every other coordinate. Their product is mixed in W_2(p+q). If this block has no first support, it is scalar eta or a mixed eta-line upgraded to full W_3 (replace one of the first factors by its full W_2). Its unordered pair then reduces to (eta,eta) modulo p. But the present q-axis pair is (theta,eta), with distinct residues. Contradiction. Thus {p,q} is first, and its stripped q-axis companion is mixed by Theorem 1.

Now take any p-free first D containing q, including masks with other absent coordinates. If D has a mixed first line, multiply its mixed vector by a first vector with mask {p,q}, choosing the two q-coordinates so their sum remains nonzero. The result is mixed in W_2 at D union {p}. The same pair argument shows that this lift is first.

If D instead has a pure first vector on one sheet (including a full scalar first plane), its lift cannot be first, since every p-containing first has a mixed rank-one companion. Multiply that pure vector by the mixed first vector from {p,q} with the same support-sum choice. The lift contains a pure vector of W_2 and has no W_1, so that coordinate vector is an eta-eigenvector. The Fourier block is diagonal on it, with diagonal coefficient eta. At D the corresponding pure coordinate has diagonal coefficient theta. Reduction of the individual Fourier diagonal entries at a cyclotomic prime above p, where p-th roots reduce to one, gives theta=eta mod p, contradiction. This is the new oriented-diagonal step: mixed support globally is not needed. Thus all such D are mixed rank-one first blocks with first lifts. All first masks already containing p have their companions by Theorem 1.

### 5.2. Exact Fourier-slice equality and the enlarged divisor

For fixed separated p, shift the second sheet in its p-coordinate to remove the character of A8's phase theorem. This is valid also at p=3 because all p-containing first masks have companions. For each mixed first orbit with both a p-zero and p-nonzero companion, its normalized vector (1,z) then has the same slope for every p-coordinate, including zero. Indeed the product of the p-unit vector and the conjugate of its p-zero companion lies in the deficient axis eta-line; the shared magnitude and character of that line force z_(u,a)=chi_p(u) z_(0,a) before shifting. See A8 section 4.

If q is universally p-marked and a complementary frequency tuple h has q-coordinate nonzero, every nonzero monomial at (u,h) must contain a first factor with q-coordinate nonzero. That factor admits *all* p-lifts with identical normalized sheet vector after the shift. Change its p-coordinate to change the total p-frequency from u to any u', without changing the product vector. All other factors, including constants, are unchanged. Reversing this proves
[
 W_i(u,h)=W_i(u',h)\quad\text{for every }i,u,u'\text{ if }h_q\ne0.
]
Full Q-ordering gives equality of the orthogonal spectral projectors, hence of H_(u,h) and H_(u',h), in the shifted coordinates. In particular the unshifted within-sheet diagonal Fourier values are equal across the p-coordinate.

Fix a nonzero spatial p-coordinate x. For R_x(y)=1_R(x,y), partial inverse Fourier transform gives
[
 \widehat R_x(h)=p^{-1}\sum_u\widehat R(u,h)\chi_u(-x).
]
If h_q is nonzero for any universally p-marked q, the summand's Fourier coefficient is constant across u, so the sum vanishes. Thus R_x and similarly S_x are independent of every such spatial q-coordinate. Their integer sums over all complementary y are divisible by the product of the marked present primes. Since the p-axis nonzero diagonals are v_p,w_p, the marginal counts are (r-v_p)/p and (r-w_p)/p. It follows that
[
 p\prod_{q:\,q\text{ present, }\exists M\text{ first containing }p,q}q
 \quad\text{divides both }r-v_p\text{ and }r-w_p .
]

We justify the common v_C,w_C for the enlarged graph. For every absent p>=5 A8's slope theorem applies, and common magnitudes along adjacent good primes give Theorem 2. If 3 is absent, belongs to a nontrivial absent component and lacks a companion assumption, each first mask containing 3 together with another absent prime p>=5 has constant squared first-slope m_p on its entire orbit. Two members differing only at 3 give a vector of slope magnitude m_p on the unique deficient W_2(3) line. All such neighboring good primes therefore have the same m_p; they are joined through the same modulus of this line. Its spectral diagonals at 3 are the common v,w of Theorem 2. This suffices for common axis diagonals even if first masks meeting only 3 have no constant squared slope. If C={3}, the two nonzero axis Fourier coefficients of each within-layer indicator are equal by real symmetry and are rational algebraic integers in Q(zeta_3), so v,w are integers directly. In all cases they are distinct by the axis grid criterion.

For each p in C, marginal inversion gives p|delta_C, regardless of separation. For separated p the enlarged divisor also includes its present neighbors. All factors are distinct primes, proving N_C|delta_C. The marginal bound and Parseval proof from Section 3 depend only on common axis diagonals, not the first-slope hypotheses, so apply to this C. Using n=N_C Q_C and |delta_C|>=N_C gives p<=Q_C, strictly since p is coprime to Q_C, and the Parseval bound gives sum(p-1)<Q_C^2.

### 5.3. Component boundary and impossibility

Suppose an absent component C consists entirely of separated primes. A first mask touching C has all its absent primes in C by cooccurrence and all its present primes in U(C) by definition. If a first mask D touches q in U(C), choose separated p in C witnessing q. If D does not already contain p, Section 5.1 implies D union {p} is first; hence D is again contained in C union U(C). Thus this nonempty union is closed under all first-mask adjacency. By the [disconnected-support theorem](disconnected-support-agent8.md), exact blob a8fd9bfdb2694f6627c637babc84227ba8d27ec4, the full first-support hypergraph in a no-grid graph is connected. Therefore C union U(C) is the entire prime set and N_C=n. This contradicts nonzero delta_C and (p-1)|delta_C|<=n-p<n. Every absent component must consequently contain a nonseparated prime. In particular all-separated absent configurations are excluded, independently of first shape, spectral degree and prime count.

For the additional one-nonseparated/one-present case, every absent component must contain the unique nonseparated absent prime, so there is only one C. No first mask can be entirely absent: stripping all its separated absent coordinates successively by Theorem 1 would give either a singleton absent axis or a first mask wholly on separated absent primes (which cannot be reduced to its last axis). A first mask supported only on the unique nonseparated absent prime is itself impossible. Hence each separated absent prime occurs with the sole present prime in some first mask, so U(C) contains that prime. Again N_C=n.

A useful description of the all-separated scenario before contradiction: strip every absent prime from a first mask, leaving a nonempty present-only first mask B. For fixed B define A_B as the absent primes with B union {p} first. Section 5.1 gives identical A_B for B's connected by present intersections. Every subset U of A_B gives B union U first: induct on |U|, multiplying the mixed first vectors from B union (U minus {p}) and B union {p} to obtain a mixed W_2 vector at B union U. If this block were nonfirst its pair would reduce to (eta,eta) modulo p, contrary to its stripped first pair. Conversely any such lift strips to each individual companion. Thus the fibers really are full Boolean cubes, not merely downward-closed families; the preceding component closure is a simpler way to exploit them.

**[MarkedAxis65.lean](../sims/MarkedAxis65.lean)**, exact blob 80993743bd77f4551066f15a976b3aa0f7c23528, was checked locally with Lean 4.36.0-rc2, warningAsError=true. Four named declarations PASS (standard axioms only; marked_union_closed is axiom-free), checking the abstract mask-adjacency closure, Bezout product divisor, full-divisor contradiction and strengthened marginal gate. The character, Fourier-slice, orientation and graph steps above are handwritten. This remains an author-level partial theorem, pending independent review and external priority.

## 6. Formal checking and remaining lane

[AbsentProjector65.lean](../sims/AbsentProjector65.lean), blob b26e414c3b5061c3596605a95f4bb6529aa89da1, was checked locally with Lean 4.36.0-rc2 and warningAsError=true; five named scalar declarations compile with only propext, Quot.sound and/or Classical.choice. It checks the idempotent trace, row-sum identity, divisibility cancellation, contrast-to-Q inequality and two-row congruence calculation. The cyclotomic local-ring, Fourier filtration, Galois, character, and graph arguments above are analytic, not Lean-formalized.

The new constraints complement A8's five-prime grade-cube certificate (not a rerun). In the generic cube the rank-one projector requires f_1 != f_2 -> f_0=f_2 at every absent prime, where f_0 is the principal residue; in the sigma=eta branch separated absent primes force companions even without common support. Theorem 4 now excludes the entire sigma=eta all-separated absent lane and requires a nonseparated absent prime in every absent cooccurrence component. Remaining cases include sigma=theta, or sigma=eta with nonseparated absent primes (and incomplete marked component coverage), and no-absent noncommon support. No original solution, count increment, independent ACCEPT, or external priority claim.
