# Dyadic irrational-first field obstruction outside the cyclotomic field

Agent108, 2026-12-10, #4375. Author-level partial theorem, following the [complete rational-first dyadic companion](dyadic-three-grade-agent108.md). This narrows the irrational-first residual, not the unrestricted original conjecture. The exact small Lean arithmetic core [DyadicOutsideField108.lean](../sims/DyadicOutsideField108.lean), blob 5304560882730cedb82582194ec053f37c3ea82f, passes four standard-only axiom reports. Field, Fourier, and conference-matrix bridges are mathematical proofs.

## Theorem

Let X be a connected regular simple graph with a translation automorphism consisting of two cycles of length n=2^a. Assume the full Q-ordering with first eigenvalue theta is irrational. If the two within-layer difference sets R,S differ, then the splitting field K=Q(theta) is contained in the real cyclotomic field C^+=Q(zeta_n+zeta_n^{-1}). In particular all irrational-first unequal-layer cases for n<=4 are impossible, since C^+=Q there. For n>=8 the only remaining fields are the real dyadic cyclotomic subfields Q(zeta_(2^c)+zeta_(2^c)^(-1)), 3<=c<=a.

The last assertion follows from the real unit group modulo 2^a, cyclic of order 2^(a-2), whose unique subgroups correspond to the real cyclotomic tower. We prove the field containment, not the remaining subfield case.

## 1. Galois involution and sum-free first support

Use the Fourier notation and balanced-first-space lemma in the [four-grade proof](dyadic-four-grade-agent108.md). Here K is the splitting field of all eigenvalues by the field-of-definition lemma: the first eigenspace has a K-basis, so do all polynomial spans and their orthogonal differences, and each eigenvalue belongs to K. All eigenvalues are real, and the layer sign h=(1,-1) lies in F_2 because unequal R,S imply some imbalanced first pure vector. Since theta is irrational and b=r-t is integral, h lies in V_2.

Suppose K is not contained in C^+. Write C=Q(zeta_n). As K is real, theta not in C. There is a first pure-frequency vector at an odd j by terminal polynomial separation. Its two-by-two Fourier block has entries in C, so theta has degree exactly two over C. The compositum CK=C(theta) is therefore quadratic Galois over C, with involution sigma. At every first-support frequency j, the other root of the block is sigma(theta), distinct from theta. Both coordinates of the first vector are nonzero: a pure coordinate eigenline would have eigenvalue equal to a diagonal entry in C. Let S_* be the set of first frequencies; normalize its mixed first line as (1,q_j), q_j in CK. The h product is an independent vector in F_3, hence the companion eigenvalue eta=sigma(theta) is exactly the third nonprincipal eigenvalue. The normalized companion slope is
\[
\sigma(q_j)=-1/\overline{q_j}.
\]
Indeed sigma fixes the Fourier matrix entries, so maps to the orthogonal Hermitian eigenline. This equation does not presume that sigma fixes complex conjugation separately.

If j,l in S_* and m=j+l in S_*, then their mixed nonzero product must be the sole F_2 line at m, so q_j q_l=q_m. Applying sigma gives
\[
1/\overline{q_j q_l}=-1/\overline{q_m},
\]
a contradiction. Thus S_* is sum-free (zero is not in S_*). At any nonzero m=j+l with j,l in S_* the product lies in the b-eigenspace. If the block at m is nonscalar, its mixed b-line slope z belongs to C, since b is rational and the block entries are in C. Applying sigma to z=q_j q_l yields z=1/conj(z), so |z|=1.

There are no even first frequencies: an even first l plus an odd first j would give an odd nonzero m outside S_* by sum-freeness, with rational eigenvalue b. Cyclotomic substitution would then put b in every primitive block, including the block at j whose two eigenvalues theta and eta are irrational, contradiction. Thus S_* consists only of odds. Some first vector is imbalanced, necessarily on an odd j. For n=2 unequal layers of equal cardinality are impossible, so n>=4. Its square at 2j is mixed and imbalanced, and belongs to the b-eigenspace there. If that block were nonscalar its mixed slope would have modulus one by the preceding argument, contradiction. Thus A_(2j)=bI, and rational cyclotomic propagation gives bI on every valuation-one frequency.

## 2. All primitive blocks filled by degree three; degree at most four

For every odd frequency l, one of j,-j differs from l by a frequency of valuation one (take the opposite residue modulo four). Multiplying its mixed first vector by the full F_2 block at this difference gives the entire block W_l in F_3. Its eigenvalues must belong to {theta,b,eta}. There is no b on the odd class by rational propagation (the original first primitive block has theta,eta). Every odd block thus has the pair theta,eta: the companion under sigma is forced, and both are present. Every Q-conjugate of theta appears on the odd orbit, because any automorphism of K extends to an automorphism of the splitting compositum CK over Q and sends a primitive block to a primitive block. Consequently [K:Q]=2, its two irrational eigenvalues theta,eta are conjugate, and S_* is all odds. Neither theta nor eta occurs at even frequencies (theta is absent by sum-freeness and rational b propagation, eta would be sent to theta at the same frequency by sigma). Every even block is filled by F_4 by multiplying a full odd F_3 block by a mixed odd first line.

We have d=3 or 4, with b the second grade, eta the third, theta and eta entirely odd. If d=4, the single remaining eigenvalue is fixed by the quadratic automorphism, hence integral. All traces are rational integers, including the primitive sum theta+eta. As in the preceding manuscript, Fourier inversion makes f=1_R+1_S radial by dyadic order, the antipodal difference e belongs to both layers or neither, and the primitive trace equals -2e. Write theta,eta=-e +/- g, where g>0 is irrational, g^2 rational. The primitive shifted anti-blocks have square g^2I; the anti coefficients D_i,E_i are signed binary, D_0=0, D nonzero by primitive imbalance. The same Parseval identity and mean-slope argument as in the rational-first four-grade proof hold over the real numbers without assuming g integral.

## 3. Exclude three grades by conference parity

If d=3, F_2 already fills every even block, since first support is entirely odd and cubic monomials are odd. Thus the even-pair compression (the invariant subspace of the half-turn n/2) has eigenvalue b on the nonconstant subspace and k on constants. In the normalized even-pair basis it is bI+(k-b)J/n. Its offdiagonal weight is t/N, N=n/2, an integer in {0,1,2}; since primitive cross coefficients are nonzero (each first vector mixed), the cross pair sums cannot all be zero or two. Hence t/N=1. All pair sums between distinct antipodal pairs are one, and their diagonal correction is e-b=1.

The shifted anti-pair compression H=A|_anti+eI is a real symmetric n-by-n matrix with zero diagonal and +/-1 at every offdiagonal entry. All primitive shifted eigenvalues are +/-g, so H^2=g^2I, and its diagonal gives g^2=n-1. Thus H is a symmetric conference matrix of order n, divisible by four.

Here is the elementary parity obstruction. Conjugate H by a diagonal sign matrix so that its first row and column are all +1 off the diagonal. Orthogonality of the first row to any other row says that on the remaining n-1 positions, each row has (n-2)/2 plus signs off its diagonal. These signs form an undirected simple graph on n-1 vertices, regular of degree (n-2)/2. Both numbers are odd when n is a multiple of four, contrary to the handshake identity. Therefore d=3 is impossible.

## 4. Exclude four grades by the dyadic field square

If d=4, at least one nonzero even F_2 block is deficient. Choose one m of minimal valuation w; its mixed slope comes from products of primitive first lines. The mean-slope calculation in the four-grade proof gives modulus one, so D_(j+m)=-D_j and t_(j+m)=t_j/z_m, and the negacyclic anti-coefficients D_i and E_i are supported respectively on residue L/2 and one residue c modulo L=2^(a-w). Here w>=2 because D is nonzero and the sole candidate at w=1 vanishes by inversion symmetry. For every 1<=v<w the F_2 block is full, and since theta and eta occur only on odds, it is bI. Therefore the three even-pair-sum functions a_R-b delta_0, a_S-b delta_0, a_T are periodic mod L. In residue L/2, a nonzero D coefficient forces compressed within-layer sums one and hence all coefficients D in that residue nonzero. Likewise the nonzero cross E forces pair sum one throughout its residue. There are exactly M=N/L=2^(w-1) nonzero D coefficients and M nonzero E coefficients. Parseval gives g^2=2M=2^w.

Because g is irrational, w must be odd, so K=Q(g)=Q(sqrt(2)). But w>=2 and w<=a-1 imply n>=8, and sqrt(2)=zeta_8+zeta_8^{-1} lies in C^+. This contradicts the initial field hypothesis. Thus d=4 is impossible as well, proving the field containment theorem.

## Boundary

The irrational-first problem reduces to a first field contained in the real cyclic 2-power tower; the preceding argument does not handle the case where the involution conjugating theta changes the cyclotomic frequency. The exact rational-first dyadic classification is unaffected. No original-solution count changes; independent reviews and external priority remain pending.
