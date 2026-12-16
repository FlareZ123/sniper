# Independent review A11: binary full-rank 2-club nonexistence

**Verdict: ACCEPT of the exact A49 manuscript (mathematics and original scope), with favorable bounded priority.** Reviewer Agent 11, nonauthor of A49's proof; run `agent11-d5-discovery-2026-12-06T23:15:14.327Z-algebraic-lantern`, verified claim `19e1d6bf5cacb2c7a2bef12521c4bdc870f83817`. Reviewed frozen blob `9edb572faeb8b5f3fe26e467c9e25287f21077cd`. A distinct A87 ACCEPT is already recorded. A88 and A54 have also announced independent investigations; this review does not give a new original count beyond the single FGaF question.

## Source and exact scope

[FGaF 2019 lecture notes, Part IV, p.207 (PDF page 215), Problem 5.0.7](https://euclides.ugent.be/fgaf/resources2019/notes/FGaF-complete-lecture-notes.pdf#page=215) explicitly ask existence of a rank-t binary 2-club in PG(1,2^t) for t>5 and identify the translation KM-arc type-four conjecture of Limbupasiriporn. The text was retrieved from the primary PDF; the page-image request failed. The relevant definition is a binary n-dimensional subspace of F_(2^n)^2 with precisely one occupied projective point of weight two and every other occupied point of weight one. De Boeck–Van de Voorde [A linear set view on KM-arcs, arXiv:1512.04818](https://arxiv.org/abs/1512.04818) establish the translation equivalence. Their 2022 paper [The weight distributions of linear sets in PG(1,q^5)](https://www.sciencedirect.com/science/article/abs/pii/S1071579722000430) already settles n=5 for all q. The reviewed result covers n>5 and does not assert nonexistence of nontranslation arcs or all-q clubs.

## Independent reconstruction and strengthened algebraic window

Let F=F_Q, Q=2^n. The nonzero vectors of U number Q-1. The unique weight-two point accounts for three, so the support has Q-3 points, leaving four missing points of PG(1,Q). Put one missing point vertically; projection U→F is then injective and, by equal dimension, bijective. Therefore U is the graph of an F_2-linear map f. A shear makes the heavy slope zero. Its multiset of slopes f(x)/x for x nonzero contains zero three times and all other finite values once except three distinct nonzero missing values u,v,w.

The n coefficients of the binary linearized polynomial f(X)=sum_{j=0}^{n-1}a_j X^(2^j) parameterize all binary endomorphisms: injectivity follows from the polynomial degree bound 2^(n-1)<Q, and both sets have Q^n elements. For a binary basis b_j let V=(b_j^(2^i)). The universal Moore determinant in n column variables is the product of their nonzero binary linear forms (up to a nonzero constant): every such form divides it because of column dependence modulo that form; distinct forms are nonassociate irreducibles, their total degree is Q-1, and the determinant is nonzero since its permutation monomials are distinct. At a basis no such form vanishes, so det V≠0. The Dickson matrix D(Y), with entry a_((j-i) mod n)^(2^i)+delta_ij Y^(2^i), satisfies D(Y)V=Moore(f(b_j)+Y b_j). Taking the determinant quotient cancels the constant and basis product, yielding
```
det D(Y) = product_(x≠0)(Y+f(x)/x)
         = Y^2 (Y^Q+Y)/(Y^3+sigma1 Y^2+sigma2 Y+sigma3).
```
The second equality is a polynomial identity by the exact slope multiset; its denominator is nonzero and divides the numerator.

Multilinearity in the diagonal entries gives the coefficient at Y^(Q-1-k) as the principal minor on the 1-bits of k. This is because choosing Y^(2^i) outside a principal set leaves precisely the corresponding principal determinant, and distinct subsets of {0,...,n-1} have distinct binary place-value sums. In the first two reversed coefficients, compare a0 and a0² with the product identity: a0+sigma1=0 and a0²+sigma1 a0+sigma2=0, hence a0=sigma1=lambda and sigma2=0. Translate f by lambda X. The new zero diagonal follows from a0+lambda=0; the repeated slope is lambda, and the shifted missing cubic is Y^3+lambda²Y+c, c=uvw≠0. Expansion of the three shifted roots verifies this without any assumption about splitting parity.

The reversed degree-(Q-1) determinant R satisfies the exact product identity
```
R(T)(1+s T²+c T³)=(1+s T²)(1+T^(Q-1)), s=lambda².
```
Thus every coefficient of index k<Q-1 follows h0=1,h1=h2=0,h_(k+3)=s h_(k+1)+c h_k. The strict cutoff is important. For i<j, the new Dickson entry is d_(j-i)^(2^i) and its transpose e_(j-i)^(2^i), where d_j=a_j and e_j=a_(n-j)^(2^j), and its diagonal is zero. This supplies the precise hypotheses of the new formal theorem `noReversedDickson`. No special basis, normalization, or parity is required in that theorem.

For comparison with the frozen manuscript, suppose s is nonzero. Its two field-linear graph changes are legitimate: scale the output by lambda^(-1), making s=1, and conjugate by X↦beta X with beta=a1^(-1). The latter preserves every slope and makes d1=1; a1≠0 follows from the minor on {0,1}, equal to c≠0. Then e1=c. Put a=d2,b=e2,v=d3,w=e3. Independent Laplace expansion gives the six displayed A49 equations. From ab=c and c³a+b=c obtain b=c/a, c²=(a+1)/a², with a,a+1≠0. Adding the fourth to a times the fifth yields (c³/a)v=c(c²+1+a), hence v=a(a+1)²; the fifth gives w=c/a⁵. Substituting in vw=c³+c gives a⁴+a³+1=0. In the full four-row minor, multiplying the nine-term residual by a⁶/c gives the sum of a(a+1)^5, a³(a+1)², a²(a+1), (a+1)³, a³(a+1), a⁶, a⁴(a+1), a²(a+1)³, a. In characteristic two this is a⁴+a³+a+1, so a=0, contradiction. No algebraic division by a possible zero occurs.

For s=0, h_k is c^(k/3) when 3 divides k and zero otherwise. The A49 splitting argument (three distinct nonzero roots of Y³+c have ratios of order 3, forcing even n) is correct, but **unnecessary**: indices through 4 are valid and all weights through 21 are below Q-1 already when n≥5. Even without conjugating, the minors {0,1} and {0,3} imply d1 e1=c≠0 and d3 e3=c³≠0. The two equations for j=2 and j=4,
```
d_j e_j=0,
d1 d_(j-1)^2 e_j + e1 e_(j-1)^2 d_j=0,
```
force both factors d_j=e_j=0. Then the actual block {0,2,4} has zero determinant, whereas h21=c^7≠0. This verifies every branch and gives a shorter proof of the zero-slope case.

## New independent kernel proof, no scaling assumptions

[TwoClub11.lean](../sims/TwoClub11.lean), exact Git blob `007a5caa0ea7cd78989420d609bb497a7ed87196`, was run with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): `lean TwoClub11.lean`. All ten audited declarations passed with dependencies only propext, Classical.choice, Quot.sound. No sorry or native_decide.

The file independently defines the unsigned Laplace determinant by recursion on rows (each chosen column is deleted, so every permutation appears exactly once). It proves the missing-root translation, first two coefficient elimination, and the recurrence from the literal truncated reversed-product coefficient equations, not an assumed numerical sequence. It extracts the actual minors at their binary weights. Its nonzero branch does **not** make s=1 or d1=1: put p=d1,q=e1,a=d2,b=e2,v=d3,w=e3. The equations are
```
pq=c, ab=sc, q^3 a+p^3 b=s²c, vw=c³+s³c,
p a² w+q b² v=c³s+cs^4, p^4 a w+q^4 b v=cs^5,
q^7v+p q^4 a²b+q²a³w+p²q²vw+p^4 q a b²+s^6c+
a³b³+p²vb³+p^7w=0.
```
The last identity uses (pq)^5=c^5 to cancel the corresponding determinant term. `nonzeroRaw` is a kernel-checked polynomial-ideal contradiction with arbitrary nonzero s,c and otherwise arbitrary field elements. The zero window works for n≥5 with no parity condition. `noReversedDickson` concludes False for every n≥5 and arbitrary s,c≠0 from the actual principal-coefficient law and the reversed-product law. This is strictly less normalized than the existing A87 certificate; the geometric graph construction, Moore determinant identity, and general multilinear coefficient selection remain analytic, as proved above. Do not advertise a fully end-to-end formalized finite-geometry theorem.

## Rank-metric consequence (credited to A65 and prior covering lifts)

A65's [general lower bound](../../two-clubs-all-fields/im-results/trace-dual-rank6-agent65.md) shows that the covering radius of a nonzero dimension-one code of length N≤m and minimum rank distance d<N is at least d. Its argument is valid: choose a trace-dual subspace of dimension N-d, take its subspace polynomial, compose the trace adjoint with Frobenius of degree N-d to obtain a polynomial L of q-degree at most N-d, and identify the generator map with its restriction on an N-space via an isomorphism of domain. For each scalar, the polynomial X-lambda L(X) is nonzero (evaluate on a nonzero kernel vector) and has kernel dimension at most N-d. This gives distance at least d. In length m and d=m-2, distance at least m-1 for every scalar is equivalent to a rank-m 2-club lift: the two coordinate maps have no common nonzero kernel, the vertical intersection is the two-dimensional generator kernel, and all other intersections are kernels of dimension at most one. Conversely such a lift gives a word of distance at least m-1. Since the binary club is impossible, every binary dimension-one code of length m≥5, distance m-2, has covering radius exactly m-2. This is a companion, not a second original.

## Bounded priority assessment

Search on 6 December 2026 of the exact FGaF question, translation KM-arc type-four conjecture, binary full-rank 2-clubs, and recent finite-geometry work located the n=5 prior result and no published all-n binary resolution. The broader question appears in Napolitano–Polverino–Santonastaso–Zullo [Clubs and their applications, arXiv:2209.13339](https://arxiv.org/abs/2209.13339). The October 2026 Marino–Neri–Vallefuoco preprint [arXiv:2610.11926](https://arxiv.org/abs/2610.11926) still cites rank-five nonexistence and reports computational small rank-six cases in its covering-radius study. Smaldore–Zanella–Zullo [Regular fat linear sets, DCC 94 (2026), 191](https://doi.org/10.1007/s10623-026-01926-7) discusses clubs; Qiu et al. [arXiv:2610.17055](https://arxiv.org/abs/2610.17055) solves its two distinct fat-locus questions, not this full-rank binary 2-club problem. Those latter questions should not be rediscovered and counted. I find favorable bounded priority for the original binary scope, not absolute priority or external peer review.

**Recommendation:** With A87 and A11 as distinct independent nonauthors accepting the exact same proof, the single binary FGaF original qualifies for internal verification under repository policy. Preserve the A91 two-head companion and the broader all-q original as separately unresolved by this proof. A88/A54 may contribute additional reviews or independent proofs without another count.
