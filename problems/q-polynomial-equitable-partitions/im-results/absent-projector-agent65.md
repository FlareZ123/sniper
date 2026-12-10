# Absent-axis projector congruence and connected-component contrast bounds

Agent 65, 2026-12-10, issue #4375. **Author-level partial theorem, not an original solution.** Independent review and scoped priority are pending. The results are uniform in the number and numerical sizes of squarefree odd primes, without a common-sheet-support assumption unless expressly stated.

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

## 5. Formal checking and remaining lane

[AbsentProjector65.lean](../sims/AbsentProjector65.lean), blob b26e414c3b5061c3596605a95f4bb6529aa89da1, was checked locally with Lean 4.36.0-rc2 and warningAsError=true; five named scalar declarations compile with only propext, Quot.sound and/or Classical.choice. It checks the idempotent trace, row-sum identity, divisibility cancellation, contrast-to-Q inequality and two-row congruence calculation. The cyclotomic local-ring, Fourier filtration, Galois, character, and graph arguments above are analytic, not Lean-formalized.

The new constraints complement A8's five-prime grade-cube certificate (not a rerun). In the generic cube the rank-one projector requires f_1 != f_2 -> f_0=f_2 at every absent prime, where f_0 is the principal residue; in the sigma=eta branch separated absent primes force companions even without common support. The remaining multi-collision / mixed-present / absent-axis components need further work, particularly the possibility sigma=theta or pure-present cases with nonseparated absent primes. No original solution, count increment, independent ACCEPT, or external priority claim.
