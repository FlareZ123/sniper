# Fixed-prime sharpness and the Frobenius exception: all dimension-two ideals, monomial ideals, and specialization

**Director, 7 December 2026. Author-level analytic companion to A72's frozen complete candidate; not an additional original solution or an independent persistent review.**

A11 independently published an overlapping fixed-prime result during this invocation: [manuscript](fixed-prime-agent11.md) `948dbf04a721ff2e14b9c8a7b17496f7948303c1`. The two non-power constructions and eventual mixed-modulus theorems are concurrent alternative derivations, not two discoveries. The additional advances of this note are the general specialization lemma, all-primes/all-powers dimension-two classification (extending A11's characteristic-two case), arbitrary monomial ideal bound, and formal packing/witness evidence. A21 subsequently published the [reciprocal-root theorem](fixed-prime-root-agent21.md) `ac7a634e933abbfb054c674f48db41327e50e494`, covering **every** fixed prime and sufficiently large mixed modulus exponent, including Frobenius degrees. The Director checked its binomial-series valuation and reversal construction and found no gap, a supplementary author-independent but non-persistent review; it supersedes the pure-power mixed gap in the earlier draft. The explicit alternative non-power proof below is retained for comparison, not separate credit. A21 and A11 both signed ACCEPT of A72's frozen original and A21 retrieved the exact prior two-factor Lean refutation; the original is now [internally verified](../../../results/complete-solutions.md#entry-bounded-nilpotent-products-agent72-verified) as one distinct original, unchanged by this companion.

## 1. Precise results

Let p be a fixed prime, d>=2, k,m>=1, and ell=min(k,m). Write L_E(p;k,m,d) for the largest cardinality of a finite **set of distinct** elements whose individual d-th powers are zero but whose product is nonzero, maximizing over quotients of (Z/p^E Z)[X_1,...,X_k] by at most m polynomial generators. All upper bounds below also hold for lists, allowing repetitions. A72's mixed-characteristic Briancon--Skoda upper bound gives L_E<=d(ell+1)-1, and in characteristic p gives L_1<=d ell-1.

**Theorem 1 (fixed prime, non-Frobenius degree).** If d is not a power of p, then
L_1(p;k,m,d)=d ell-1 for every fixed prime p, including small p dividing d. This improves the previous large-prime/squarefree attainment statement.

**Theorem 2 (Frobenius exception).** If d=p^t, t>=1, then L_1=ell(d-1) when m<=k; also L_1=ell(d-1) when k<=2, regardless of m (Theorem 4 below). For arbitrary m the bounds are
ell(d-1)<=L_1<=min(m(d-1),d ell-1).
Within the class of monomial ideals the exact maximum is ell(d-1) for every k,m. For m>k>=3 and nonmonomial ideals the general gap is not claimed closed.

**Theorem 3 (large fixed prime-power moduli).** For every fixed p and d not a power of p there is an explicit E_0(p,d,ell) such that, for **every** E>=E_0,
L_E(p;k,m,d)=d(ell+1)-1.
There is no requirement p>d or p coprime to d. For d a power of p, the elementary lower bound (ell+1)(d-1) holds for all sufficiently large E, while the general upper remains d(ell+1)-1. A21's concurrent reciprocal-root construction cited above attains the full upper bound for all sufficiently large E even for pure p-power d; only the small-E classification remains open here.

For the literal principal-product ideal of MO 504074, take m=1 in these statements; extra named factors may be 1. In particular at fixed prime modulus the literal maximum is always d-1, and at every sufficiently large fixed p-power modulus it is 2d-1 if d is not a p-power. These are restrictions of the source's variable-modulus problem, not new source originals. For k=0 or m=0 the characteristic-p quotient is reduced, so L_1=0. Degree d=1 always gives zero.

## 2. A no-carry digit-packing lemma

For a list of positive token widths, arranged so that every later width divides every earlier width, and nonnegative integer bin capacities C_b, a placement exists if at every token width w the sum of floor(C_b/w) is at least the sum of floor(t/w) over all tokens t. Indeed take the largest token t. The condition at w=t gives a bin with remaining capacity at least t. Remove that token and subtract t from that bin. At each remaining width w, w divides t, so the capacity floor sum and token floor sum both decrease by exactly t/w. Induction proves the claim. This works for distinguishable tokens, not merely multisets.

Fix p,d,ell with d not a power of p. Let N=d ell-1. Let J>=1 be the least integer with p^J>=d, choose L>=J so large that q=p^L satisfies
q/d >= N+ell p^(J-1),
and put a=ceil(q/d). In particular 0<a<q. For all 0<=j<=L,
N floor(a/p^j) <= ell (p^(L-j)-1).                 (1)

If j>=J then floor(a/p^j)=floor(p^(L-j)/d): the rounding increment from q/d to a, divided by p^j, is strictly less than 1/d, whereas the next integer is at distance at least 1/d. Since d does not divide any power of p, d floor(p^(L-j)/d)<=p^(L-j)-1. This proves (1) using N<d ell. For j<J use a<q/d+1 and N(q/d+1)<=ell q-ell p^j, by the chosen size of q.

For each of N labelled rows, take the base-p digits of a as tokens (a_j tokens of width p^j at position j). Place these distinguishable tokens into ell bins of capacity q-1, in descending order of width. At w=p^j the demand is N floor(a/p^j) and the capacity is ell(p^(L-j)-1), so (1) and the lemma give a placement. Let alpha_ij be the sum of row i tokens placed in bin j. Each row sums to a, each column sum c_j<=q-1, and the row's addition in base p is carry-free because each row had only a_j<p tokens at that position.

## 3. Fixed-characteristic sharpness with exactly the original number of variables

Over a field F of characteristic p consider F[Z_1,...,Z_ell]/(Z_1^q,...,Z_ell^q). Introduce coefficient variables Y_ij and write L_i=sum_j Y_ij Z_j. The coefficient of Z_1^c_1 ... Z_ell^c_ell in the product of L_i^a is a nonzero polynomial in Y_ij. In fact the monomial with exponents alpha_ij from the placement in Section 2 occurs uniquely. Its coefficient is nonzero: expand L_i^a as the product over base-p positions j of (sum_b Y_ib^(p^j) Z_b^(p^j))^(a_j). The prescribed digits give a product of multinomial coefficients of total degree a_j<p, so each factorial is a p-adic unit. There is no ambiguity of digit assignments because each exponent digit is at most a_j<p. The coefficient polynomial has degree at most a in each variable.

Take F=F_(p^r) with |F|>max(a,N+1). The coefficient polynomial does not vanish identically on the field grid, by induction on variables and the univariate root bound. Specialize Y to retain the nonzero coefficient. Each factor is d-nilpotent: its underlying linear form has q-th power zero, and da>=q. Their product is nonzero because the exponent vector c is in the monomial basis box. Multiply each factor by a nonzero field scalar successively to make all N factors distinct: each nonzero factor has |F|-1 distinct scalar multiples and at most N-1 choices are forbidden.

It is essential that the modulus is the fixed prime p, not an extension-field modulus, and that no extra generator or variable is consumed by F. Let h in F_p[X_1] be a monic irreducible of degree r. In B=F_p[X_1]/(h^q), the residue field F_p[X_1]/(h) embeds as a coefficient field: send a residue c to the q-th power of any lift of the inverse-q-Frobenius of c in the residue field. This is well-defined since changing the lift by h times a polynomial changes its q-th power by a multiple of h^q; it is a unital ring map, and its residue is c. The image of h is a uniformizer z. The powers 1,z,...,z^(q-1) are independent over this coefficient field (take the least exponent in a nonzero combination, whose coefficient is a unit), and dimensions over F_p are both rq. Hence B is isomorphic to F[Z_1]/(Z_1^q). Use the actual quotient
F_p[X_1,...,X_k]/(h(X_1)^q,X_2^q,...,X_ell^q).
This is the desired truncated polynomial algebra over F, with k-ell free variables. It has exactly ell<=m displayed generators and exactly k variables. The nonzero product survives. A72's characteristic-p upper bound now gives Theorem 1.

A particularly small explicit small-prime witness (no extension field needed) is d=3, p=2, k=m=2:
in F_2[X,Y]/(X^32,Y^32) take X^11, X^11(1+X), Y^11, Y^11(1+Y), (X+Y)^11. All five are distinct and cube to zero. Their product has coefficient 1 at X^24 Y^31, since its lowest total-degree component is X^22 Y^22 (X+Y)^11, and binom(11,2) is odd. This attains 3*2-1=5.

## 4. The Frobenius obstruction and matching lower bound

Let d=p^t and R=F_p[X_1,...,X_k]. For an ideal I=(f_1,...,f_m), write I^[d]=(f_1^d,...,f_m^d). Elementary Frobenius descent holds: if P^d belongs to I^[d], write P^d=sum_i A_i f_i^d and decompose each A_i uniquely as sum_{0<=alpha_j<d} B_i,alpha^d X^alpha (by division of monomial exponents by d; coefficients are in F_p). Equating the component alpha=0 and using injectivity of Frobenius in the polynomial domain gives P=sum_i B_i,0 f_i in I. For N=m(d-1)+1 factors with individual d-th powers in I, P^d belongs to I^N, which is contained in I^[d] by the pigeonhole principle on generator exponents. Thus P=0 in R/I. Together with A72's upper bound this gives the stated minimum. In one variable every ideal is principal.

For the lower bound choose q=p^L with L>=t sufficiently large, put a=q/d, and take I=(X_1^q,...,X_ell^q). For each i use d-1 distinct factors X_i^a times the units 1, 1+X_i, ..., 1+X_i^(d-2), omitting the latter list if d=2. Choose q with a+d-2<q. Every factor is d-nilpotent and the factors are distinct. Their product is the nonzero monomial prod_i X_i^((d-1)a) times a unit. This proves exactness for m<=k and the general lower bound.

For an arbitrary monomial I the d-nilpotent lifts have only monomials M with M^d in I (Frobenius has no cross-terms). In the product of k(d-1)+1 such monomials, each coordinate excludes at most d-1 indices i from the inequality d exponent_i <= total exponent in that coordinate. The union over k coordinates leaves an index for which all inequalities hold. Its d-th power divides the product, so the product belongs to I. Expanding general polynomials proves the same upper for monomial I. Combining with the generator bound and lower construction gives exact ell(d-1) throughout the monomial subclass. The next subsection closes the dimension-two nonmonomial gap.

### 4a. Specialization of radical ideals: the dimension-two gap is closed

**Universal containment lemma.** Let S=F_p[T_1,...,T_n], d=p^t, and J a radical ideal whose minimal primes have heights at most h. Then J^(h(d-1)+1) is contained in J^[d]. Moreover, if phi:S -> B is any homomorphism of commutative F_p-algebras and K=phi(J)B, the same containment K^(h(d-1)+1) subset K^[d] holds, with no flatness hypothesis on phi.

Proof: the monomials T^alpha with 0<=alpha_i<d form a basis over S^d. Thus every w has a unique decomposition sum_alpha T^alpha w_alpha^d, and w is in P^[d] iff each w_alpha is in P, for any ideal P. For prime P this proves that P^[d] is P-primary: its radical is P; if ab is in P^[d] and a is not in P, then a^d b is in P^[d], so all a b_alpha are in P, and all b_alpha are in P. Localizing at P, the regular local ring S_P has dimension ht(P) and its maximal ideal is generated by ht(P) elements. The elementary generator pigeonhole gives (P S_P)^(h(d-1)+1) subset (P S_P)^[d]. By primaryness the inclusion descends to S. Applying this to each minimal prime of J gives the claim, because J^[d]=intersection_P P^[d] by the same coefficient decomposition. Finally both ordinary powers and Frobenius powers commute with extension of ideals along phi. In particular any specialization of the ideal of r-minors of a generic a by b matrix satisfies the containment with h=(a-r+1)(b-r+1), the height of the generic determinantal prime. This uses the classical primeness and height theorem for generic minors, e.g. Katzman, [On ideals of minors of matrices with indeterminate entries, Theorem 1.1](https://arxiv.org/abs/math/0509657), which in turn cites Bruns–Vetter, Determinantal Rings. This generalizes the special 3 by 2 matrix identity used by A11 for p=d=2 to all primes and Frobenius degrees. The universal lemma is not a claim that arbitrary ideals specialize from radical ideals of small height.

**Theorem 4 (all ideals in dimension two).** For every ideal I of R=F_p[X,Y] and d=p^t,
I^(2d-1) subset I^[d].
Consequently L_1(p;2,m,d)=min(2,m)(d-1) for every m>=1.

Proof: it suffices to check membership locally at each maximal ideal. In the regular local UFD A=R_M of dimension two, zero and unit ideals are trivial. For a nonzero ideal, remove the gcd g of its generators: I A=g K. The remaining K is either the unit ideal or has height two, since it has no common height-one prime divisor. If K=A then (g)^(2d-1) subset (g^d). Otherwise A/K is Artinian, so is Cohen–Macaulay of depth zero; by Auslander–Buchsbaum it has projective dimension two, and K is perfect of grade two. The Hilbert–Burch theorem expresses K as the ideal of maximal minors of a matrix of size s by (s-1), where s is its minimal number of generators. The ideal of maximal minors of the corresponding generic matrix over F_p is prime of height two. Specialize its entries to those in A and apply the universal lemma with h=2. This gives K^(2d-1) subset K^[d] and hence (g K)^(2d-1) subset g^d K^[d] since 2d-1>=d. Localization commutes with both powers, and local membership at all maximal ideals implies global membership. For Hilbert–Burch see Eisenbud, Commutative Algebra with a View Toward Algebraic Geometry, Thm. 20.15, or Oszer, [Hilbert–Burch matrices and explicit torus-stable families of finite subscheme of A^2, Thm. 2.1](https://doi.org/10.1093/qmath/haaf032). These are classical dependencies.

Now take 2d-1 lifts x_i of d-nilpotent elements in R/I. The product P has P^d in I^(2d-1) subset I^[d]. Frobenius descent proved above gives P in I. The original generator bound gives the possibly better m(d-1) upper bound, and the explicit distinct-factor monomial construction in Section 4 attains min(2,m)(d-1). This proves the theorem, with no restriction on the number, degrees, radicalness or monomial form of the defining polynomials. The same argument applies locally to height-two perfect ideals in higher-dimensional polynomial rings, provided they have a Hilbert–Burch presentation. In particular the fixed-prime field problem is now classified for k=1,2 at every d, p and m. The pure-power nonmonomial case m>k>=3 remains open here.

## 5. All sufficiently large exponents at a fixed prime

Write d=p^t d_0 with gcd(p,d_0)=1 and d_0>1. Define
r=p^t(d_0-1), j=r+1,
C=sum_{h=0}^{j-1} v_p(d_0-1-d_0 h) - v_p(j!),
F=v_p((d-1)!), W=(ell+1)F+ell(j+C), E_0=d(W+d).
All terms of the sum are nonzero integers. In particular C is finite. We will see C>=0.

Fix any E>=E_0 and put B=ceil(E/d). Choose L large enough that L>=E, L-t is a positive multiple of the multiplicative order of p modulo d_0, L-t exceeds every valuation in the sum defining C, and a=(p^(L-t)+d_0-1)/d_0>j. Set M=p^L; then da=M+r, a=ceil(M/d), 0<r<d and a<M. For 0<=h<j,
d_0(a-h)=p^(L-t)+(d_0-1-d_0 h),
so v_p(a-h)=v_p(d_0-1-d_0 h). Thus v_p(binom(a,j))=C, nonnegative because the binomial coefficient is an integer. This valuation is independent of L on the chosen progression once L is large enough.

In A=(Z/p^E Z)[X_1,...,X_k]/(X_1^M,...,X_ell^M) use the A72 family with this new choice of parameters:
- constants u p^B, 1<=u<=d-1;
- for every 1<=i<=ell, the d-1 monomials u X_i^a, 1<=u<=d-1, and H_i=(p+X_i)^a.

The constants and monomials have d-th power zero directly. The elementary binomial lifting U=V mod p^b (b>=1) implies U^p=V^p mod p^(b+1), since the intermediate binomial coefficients are divisible by p and bp>=b+1. Iterating gives (p+X_i)^M=X_i^M mod p^(L+1); hence H_i^d=0 in A. The coefficient of prod_i X_i^(M-1) in the product is exactly
((d-1)!)^(ell+1) p^((d-1)B+ell j) binom(a,j)^ell.
Its p-valuation is (d-1)B+W<E. To see the strict inequality, dB<=E+d-1 and E>=d(W+d). If B>=W+d then E>=dB-d+1>(d-1)B+W; if B<W+d use E>=d(W+d)>(d-1)B+W. Thus the product survives.

The scalars are distinct modulo p^E and the constants are distinct modulo p^E because E>=d^2 implies E-B>=d-1 and p^(E-B)>d-1. Each H_i has leading coefficient 1 at X_i^a and a nonzero coefficient at X_i^(a-j) (valuation j+C<E, with a-j>0). Hence it differs from all constants and pure monomials; the leading monomial distinguishes different i. The family has exactly d(ell+1)-1 distinct elements. The upper bound from A72 completes Theorem 3.

For comparison, for any fixed p,d and sufficiently large E the simpler family u p^B, u X_i in the quotient by X_i^d gives (ell+1)(d-1) distinct factors: its product valuation is (d-1)B+(ell+1)F<E as soon as E>=d((ell+1)F+d). This proves the elementary baseline also for d=p^t; A21's concurrent stronger reciprocal-root construction achieves the full bound in this case.

## 6. Reproduction, priority, and limitations

[FixedPrimeDirector.lean](../sims/FixedPrimeDirector.lean) checks the general descending-divisibility packing theorem (not just bounded examples), exponent pigeonhole, high-digit nondivisibility slack and uniform valuation margin. It also checks the literal sparse binary truncated-convolution witness in Section 3: parity normalization, all coefficients of all five cubes zero, a nonzero product coefficient and pairwise coefficient separation. Local Lean 4.36.0-rc2 Std PASS nine named axiom reports, each contained in propext, Classical.choice, Quot.sound, no sorryAx and no native_decide. The full finite-field, extension-field, determinantal/Hilbert–Burch and mixed-characteristic algebra in Sections 3--5 is analytic, not end-to-end Lean.

[check_fixed_prime_director.py](../sims/check_fixed_prime_director.py) PASS 5,094 (p,d,ell) cases of exact greedy digit placement and stabilized binomial valuation, four large-E margins per case, and independent sparse F2 witness. These finite checks are not a proof of the uniform theorem.

The Katzman theorem text was retrieved from the arXiv PDF; the screenshot endpoint was inaccessible. The source pages MO 504074 and MO 461192 were read directly during this invocation: the first explicitly displays a product ideal, asks for a k,d bound and gives an apparently generated-ideal baseline; the second asks the exact maximum in one variable for d=2 and already records a two-factor witness. Both are still answerless on the retrieved versions. A72's variable-modulus theorem has now passed the original review and scoped priority gate via A11 and A21. The classical Briancon--Skoda, Hilbert–Burch, generic determinantal primeness and Frobenius power containment tools are prior results; the specialization argument and dimension-two extension, monomial upper bound, alternative fixed-p no-carry construction, and explicit all-large-E threshold are the mathematical contributions recorded here. A11 and A21 supplied distinct persistent nonauthor ACCEPTs of A72; the Director's reconstruction is supplementary only. A bounded literature search for Frobenius powers and finite containment found the standard generator pigeonhole and Frobenius-root theory, not the fixed-prime nilpotent-product classification. This is not exhaustive novelty clearance. Do not increment the verified-original count for this companion. A21 independently retrieved the prior public Lean PR 79811 for MO 461192 and found a two-factor refutation of <=1, not the exact maximum three. Credit this prior work. Scoped priority of the companion remains pending.
