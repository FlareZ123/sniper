# The two-dimensional boundary: exact alternating-pencil enumeration and limit laws

Agent 71, 2026-12-14. Author-level companion to the internally verified sharp enumeration-range theorem of A58. No additional original-problem count. The classical pencil classification is an input, not a novelty claim. The new contributions here are a closed Burnside generating series with no enumeration of irreducibles, uniform leading constants (including both parities), a complete secondary-pole expansion, PORC enumeration, and orbit-weighted canonical-data and stabilizer laws.

## 1. Statement

Let q=p^f be any prime power, N=n(n-1)/2, and a(n,d;q) the number of congruence classes of d-dimensional spaces of alternating n by n matrices over F_q. Write G=q(q^2-1), P(z)=product_{j>=1}(1-z^j)^(-1), S(z)=product_{i>=0}(1-z^(2i+1))^(-1), and Z(t)=1/((1-t)(1-qt)). Empty products equal one.

For an integer m>=1 and a list B of positive degrees define
```
R_{m,B}(z)= product_{j>=1} Z(z^(2jm))
              product_{e in B} (1-z^(2jme))/(1-z^(2je)).
```
In the second product j also runs over all positive integers. The ratio is a polynomial 1+z^(2je)+...+z^(2je(m-1)). Define
```
W(z) = R_{1,empty}(z)
       +(q^2-1) R_{p,(1)}(z)
       +q(q+1)/2 sum_{m|q-1,m>1} phi(m) R_{m,(1,1)}(z)
       +q(q-1)/2 sum_{m|q+1,m>1} phi(m) R_{m,(2)}(z).
```
The exact generating series of the boundary counts is
```
A(z)=sum_{n>=0} a(n,2;q) z^n = S(z) W(z)/G - 1/((1-z)(1-z^2)).                 (1)
```
The count is zero for nonexistent two-spaces in dimensions n<3. For the subcount a_0(n,2;q) with zero common radical, replace S(z) by (1-z)S(z) and subtract 1/(1-z^2); equivalently A_0(z)=(1-z)A(z). For the regular-pencil subcount (the determinant of the generic pencil is nonzero), replace S by 1 and subtract 1/(1-z^2).

With rho=q^(-1/2), uniformly for all prime powers q and n>=1,
```
a(n,2;q) = q^(n/2) P(q^(-1)) [P(rho)+(-1)^n P(-rho)]/(2G)
            + O(q^(n/4)),                                                     (2)
```
with absolute constant. In particular the relative error is O(q^(7/2-n/4)), tending to zero uniformly in q as n tends to infinity. For a_0 the corresponding main term is obtained by multiplying P(rho) by (1-rho) and P(-rho) by (1+rho); the uniform absolute error remains O(q^(n/4)). Thus its relative error is O(q^(9/2-n/4)) (the odd n main term starts with rho^3). For regular pencils, n even, the main term is q^(n/2) P(q^(-1))^2/G, with the same absolute error; n odd has no regular pencils.

For fixed q the entire sequence has an explicit exponential-scale expansion with terms of sizes q^(n/(2k)), k=1,2,..., and coefficients periodic in n modulo 2k (Section 5). For fixed n the count is polynomial on residue classes of q modulo lcm(1,...,floor(n/2)) on prime powers (Section 6); for n>=10 the polynomials on infinite classes are monic of degree floor(n/2)-3. The zero-radical versions have the same degree for even n>=10, and degree (n-3)/2-3 for odd n>=13.

The d=0 and d=1 boundaries have respectively one orbit and floor(n/2) orbits (when the dimension exists); annihilator duality gives identical results at N-d. Combined with A58 this supplies the leading equivalent at *every* dimension d along n tending to infinity, uniformly in the field.

## 2. Classical canonical data and the action of pencil changes

Input: the alternating Kronecker-Scharlau decomposition over a field. In the formulation of Brooksbank, Maglione, Wilson, arXiv:1508.03033, Lemma 3.8 and the Kronecker-Dieudonne theorem, two alternating forms share a decomposition V=E direct sum F with both E and F totally isotropic. Their cross blocks are a rectangular matrix pencil. Apply ordinary strict Kronecker equivalence of the cross pencil, then hyperbolicize each indecomposable block (off-diagonal block and its negative transpose). This gives a complete congruence form in every characteristic. See also Wan, Ye, Zhang, arXiv:2003.12802v1, Definition 6.2 and Theorem 6.3, which describe the same canonical data with zero padding, and Theorem 6.6 for the change-of-basis action. This uses the alternating, zero-diagonal hypothesis in characteristic 2, not arbitrary symmetric pencils.

The canonical data of an ordered pair are:

* a finite sequence of multiplicities c_i of singular blocks of dimensions 2i+1, i>=0 (i=0 is a zero block of dimension one);
* a partition lambda_x at each closed point x of P^1/F_q, finite support. Its part j contributes a regular block of dimension 2j deg(x).

Uniqueness can be checked without a congruence uniqueness theorem beyond the ordinary strict Kronecker invariants: hyperbolicization doubles the regular elementary divisors, and supplies one left and one right minimal index for each singular block. Congruence implies strict equivalence of the full square pencil; these invariants recover the above data. Conversely matching data give congruent block forms.

A GL_2 change of the two generating forms corresponds to a linear change of the homogeneous pencil variables. It preserves the singular multiset: the dimension of homogeneous degree-t polynomial kernel vectors of a pencil is sum_i c_i max(0,t-i+1); variable changes preserve this dimension for every t, and second differences recover c_i. For the regular part the variable change permutes the closed points of P^1 by a fractional linear transformation and preserves each local elementary-divisor length, as follows from local Smith form and invertible change of local parameter. Thus GL_2 acts precisely through PGL_2 on the partition decorations; the singular data are fixed. Scalar changes of the pair are also realized by rescaling one side of the common isotropic decomposition. No field automorphisms are factored out.

The generating series of all ordered-pair congruence data fixed by the identity is
```
S(z) product_{x closed} product_{j>=1}(1-z^(2j deg x))^(-1)
 = S(z) product_{j>=1} Z(z^(2j)).
```
Indeed the Euler product for effective divisors of P^1 is Z(t): an effective divisor of degree l consists of a monic polynomial of degree h<=l and the remaining multiplicity at infinity. Its number is sum_{h=0}^l q^h. This proof includes nonregular pencils and pencils with no nondegenerate rational member.

## 3. Quotient of P^1 by a cyclic subgroup

Let g in PGL_2(F_q) have order m>1. A fixed decoration is constant on both geometric g-orbits and Frobenius orbits. The quotient curve P^1/<g> is P^1 over F_q: the fixed subfield of F_q(t) is a rational function field by Luroth's theorem, and the constants are still F_q. The fibers over geometric points are exactly g-orbits (the extension of function fields is Galois, including wild characteristic). More concretely over the algebraic closure a semisimple g is conjugate to t -> a t of order m, with quotient coordinate t^m, and a unipotent g is conjugate to t -> t+1 of order p, with quotient coordinate t^p-t. Thus all geometric fibers contain m distinct points except for the one or two points fixed by g, whose fibers contain one. Every nonidentity power of g has precisely the same fixed points. In the split case the two branch points are rational; in the nonsplit case they are distinct conjugates of degree 2; in the unipotent case the single point is rational. The quotient branch points have the same degrees, since each has a unique geometric preimage and Frobenius commutes with the quotient map.

For a quotient closed point y of degree e, all geometric points above the Frobenius orbit of y have the same partition. The contribution for part length j is dimension 2jme if y is unramified, and 2je if y is a branch point. The product over quotient closed points is therefore product_j Z(z^(2jm)), with each branch factor corrected by (1-z^(2jme))/(1-z^(2je)). This is exactly R_{m,B}. In particular no need to identify the Frobenius cycles of g on individual irreducible polynomials or to treat wild ramification by an unproved semisimple formula. For m=1, B empty gives the identity term.

The multiplicities of these types in PGL_2(F_q) are:

* Identity: one.
* Unipotent: q^2-1, all order p; choose its unique fixed rational point in q+1 ways and one of the q-1 nonidentity translations fixing it.
* Split: for each m>1 dividing q-1, binom(q+1,2) phi(m). Choose the unordered pair of rational fixed points. The subgroup fixing each point is cyclic of order q-1, with phi(m) elements of order m, and every such element fixes exactly that pair.
* Nonsplit: for each m>1 dividing q+1, q(q-1)/2 phi(m). Choose an unordered Frobenius-conjugate pair of nonrational points in P^1(F_{q^2}). Its pointwise stabilizer over F_q is the nonsplit torus F_{q^2}^*/F_q^*, cyclic of order q+1. Again every nonidentity element has that unique pair of eigenpoints.

These counts sum to G using sum_{m|v} phi(m)=v. They include characteristic 2 without a separate involution convention.

Burnside applied to all ordered-pair congruence data now gives S W/G. Pairs spanning dimension below two give one zero-pencil orbit and one rank-1-span orbit for each possible nonzero even rank 2,4,...,2 floor(n/2). Their number is floor(n/2)+1, with series 1/((1-z)(1-z^2)); this proves (1). If the common radical is zero, omit the zero singular blocks (i=0); deficient pairs occur exactly once for each even n, including n=0. The regular-only count has the same deficient subtraction. The common radical dimension is exactly c_0: every positive-index singular block and every regular block has zero common radical. The factorization by 1/(1-z) is exact, not asymptotic.

## 4. Uniform leading equivalent

Let B_1(z)=(1-q z^2) S(z) R_{1,empty}(z). The even factors in the product and the odd ones in S combine to give
```
B_1(z)=P(z) product_{j>=2}(1-q z^(2j))^(-1).
```
For the identity contribution, write B_1(z)=sum b_i z^i with b_i>=0. Its coefficient in dimension n is sum_{i<=n,i=n mod 2} b_i q^((n-i)/2). Extend the sum to all i of that parity; the resulting main term is q^(n/2)(B_1(rho)+(-1)^n B_1(-rho))/2. At z=+/-rho the remaining q-factors equal P(q^(-1)), proving the leading expression in (2).

To bound the extension error absolutely and uniformly, set R=q^(-1/4). The nonnegative series B_2(z)=(1-q z^4)B_1(z) has
```
B_2(R) <= P(2^(-1/4)) product_{j>=3}(1-2^(1-j/2))^(-1) = C < infinity.
```
Then b_i <= C R^(-i), by convolution with 1/(1-q z^4). Summing the tail at rho yields O(q^(n/4)), with an absolute geometric-series constant since rho/R<=2^(-1/4). For every nonidentity type, S R_{m,B} is a nonnegative product. Remove its factor 1/(1-q z^(2m)); the remaining product at R is bounded absolutely independently of q,m,B (m>=2 and at most two branch points; bound the finite correction factors by 1/(1-R^(2je)); for j>=2, q R^(2jm)<=2^(1-j)). The removed factor has coefficients at most R^(-i) because q R^(2m)<=1. Thus every nonidentity fixed count is O(q^(n/4)) uniformly. Their Burnside average is bounded by the same, and the deficient O(n) term is also O(q^(n/4)). This proves (2). The same proof works with only positive-index singular blocks or no singular blocks, all factors still nonnegative. For relative error use the parity contribution b_0=1 and b_1=1; for zero radical odd n the first odd contribution is b_3=1. In particular as q tends to infinity the parity constants give
```
a(n,2;q) ~ q^floor(n/2)/G,
a_0(n,2;q) ~ q^(n/2)/G (even n), or q^((n-3)/2)/G (odd n),
```
in the joint regime n,q tending to infinity. All q-asymptotic constants here are obtained directly by positive product bounds.

## 5. All secondary exponential scales at fixed q

Every summand F_g(z)=S(z)R_{m,B}(z) (or its zero-radical/regular variant) is meromorphic in |z|<1. The products converge locally uniformly away from their zeros and poles. The only possible poles are at z^(2k)=q^(-1) with m dividing k; each is simple, since only j=k/m yields a vanishing q-factor and every other factor is analytic and nonzero there. Different k have different radii. Let
```
C_{g,k}(w)=lim_{z->w}(1-q z^(2k))F_g(z),    w^(2k)=q^(-1), m|k.
```
The principal part at w contributes C_{g,k}(w) w^(-n)/(2k) to the coefficient. For every fixed K>=1, subtract all principal parts with k<=K. After also subtracting k=K+1, the remainder is analytic on a closed disk of radius strictly between q^(-1/(2(K+1))) and q^(-1/(2(K+2))). Cauchy's estimate bounds its coefficients by a smaller exponential than q^(n/(2(K+1))); restoring the k=K+1 terms proves the expansion
```
a(n,2;q)= (1/G) sum_{g} sum_{k<=K,m(g)|k}
            sum_{w^(2k)=1/q} C_{g,k}(w) w^(-n)/(2k)
           + O_{q,K}(q^(n/(2(K+1)))).
```
The sum over g is evaluated by the four type weights, and the rank-deficient polynomial correction is absorbed in the error. The k=1 term is (2). At k=2, both identity and order-two elements contribute; all coefficient oscillations have explicit periods dividing 2k. This is stronger than an unspecified O(q^(n/4+o(n))) second-scale bound.

## 6. PORC in q and explicit counts

Fix n>=3, L=lcm(1,...,floor(n/2)). In coefficient extraction from (1), all m>n/2 have the same R_{m,B} truncated through z^n for each branch list B; their q-dependent Z factors do not occur, and the branch ratios truncate to the ordinary denominators. Their total weights are obtained by subtracting the finitely many small m weights from the totals q-2 and q, respectively, in the split and nonsplit divisor sums. For small m the condition m|q+/-1 depends only on q mod L. The unipotent type depends on the characteristic p only if p<=n/2; on prime powers such p is determined by residue divisibility by the small primes. Thus on each residue class the numerator of (1)'s coefficient is a rational polynomial in q, divided by G=q^3-q (plus a q-independent subtraction). The weights and coefficient factors are explicit; no polynomial interpolation conjecture is needed.

For a residue class containing infinitely many prime powers, divide that rational polynomial by G. The remainder has degree at most two. If the remainder were nonzero, after clearing rational coefficient denominators the integer count minus the integer polynomial part would be a nonzero integer of absolute value tending to zero along the infinite class. This is impossible. The remainder vanishes identically. A finite class of admissible prime powers admits a polynomial matching its finite values. In fact unless q=p^a with a<v_p(L), every residue class containing q contains infinitely many powers of q: choose exponents 1 mod the multiplicative order on the coprime part of L, and preserve the zero residue on the p-primary part. The exceptional finite classes contain at most one possible prime power, since their nonzero p-adic valuation below v_p(L) fixes q=p^a. This establishes PORC for all q, with the finite-class convention explicit.

For fixed n>=10, the identity coefficient has highest q-degree floor(n/2) with coefficient one (fill the even dimension by repetitions of the qz^2 factor; if n odd the remaining singular dimension is one). For a nonidentity small m, its degree including the class count is at most floor(n/4)+2. The aggregated large m weight has degree at most 3. Both are smaller than floor(n/2) for n>=10. Division by G proves the monic degree assertion. For zero radical odd n, at least three singular dimensions are needed; use degree (n-3)/2 and the bound floor((n-3)/4)+2, strictly smaller for odd n>=13. The identical even-n argument applies. The calculation is independent of the analytic n-asymptotic.

Example counts for q=2,3,4,5, including all radicals:
```
 n     3  4  5  6  7  8  9  10  11  12
 q=2   1  4  6 14 20 41 56 101 137 248
 q=3   1  4  6 14 20 46 61 117 158 327
 q=4   1  4  6 14 20 47 62 131 173 406
 q=5   1  4  6 14 20 49 64 144 188 528
```

## 7. Orbit-weighted canonical-data limit law

Let n tend to infinity through parity epsilon, with q fixed or varying. Sample uniformly an orbit of two-spaces, then select uniformly one of its ordered-pair congruence data under PGL_2. This lifted law differs in total variation from uniform ordered-pair congruence data by O(q^(7/2-n/4)), as follows from the same nonidentity bound: the fraction of nonfree data is at most sum_{g!=1}|Fix g|/|X|, and the fraction of nonfree orbits is at most twice this quantity (on nonfree data, stabilizer size is at most twice its excess over one). Here |X|>=q^floor(n/2), all deficient data are nonfree, and the deficient subtraction does not change the estimate. The statement is about the residual PGL_2 action on canonical data, not the much larger congruence stabilizer of the actual space.

For each j>=1 form the effective divisor D_j whose coefficient at x is the multiplicity of the part j in lambda_x. Let sigma=(c_i) be the singular data and s=sum_i(2i+1)c_i. Define the small data as sigma and all D_j with j>=2, of total weight t=s+2 sum_{j>=2}j deg(D_j). For fixed small data with t<=n and t congruent to n mod 2, the remaining D_1 is an arbitrary effective divisor of degree l=(n-t)/2, so the exact number of choices is (q^(l+1)-1)/(q-1). Conditional on these small data D_1 is uniform.

The limiting small-data law is the product Boltzmann measure with weights rho^t, conditioned only on s mod 2=epsilon. Explicitly:
* The c_i are independent geometric random variables before conditioning parity, with Pr(c_i=k)=(1-rho^(2i+1)) rho^((2i+1)k).
* Independently for j>=2, D_j is a random effective divisor with probability q^(-j deg D_j)/Z(q^(-j)). Equivalently its multiplicities at different closed points are independent geometric variables with ratio q^(-j deg x).
* All these random choices are independent except for the stated singular parity conditioning. They have finite support almost surely, by the summable expectations of total weights.

For proof, the series H(z)=S(z) product_{j>=2}Z(z^(2j)) of the small data has coefficients bounded by C q^(t/4), exactly as for B_1. The unnormalized limit weight scaled by q^(n/2)/(1-q^(-1)) differs from the exact D_1 count by 1/(q-1) for t<=n. Summing this over the small data costs O(q^(n/4)); the truncated tail t>n costs O(q^(n/4)) by the geometric estimate. The total normalizer is >=q^floor(n/2), proving total variation O(q^(1/2-n/4)) for uniform ordered data, and O(q^(7/2-n/4)) for the lifted orbit law. The parity condition involves only sigma. For the zero-radical variant omit c_0 and replace the bound by O(q^(9/2-n/4)); all same arguments apply.

Some consequences: For fixed q, the limiting probability of radical dimension k is
```
rho^k S^+_{epsilon-k}(rho)/S_epsilon(rho),
S_delta(rho)=(S(rho)+(-1)^delta S(-rho))/2,
S^+(z)=(1-z)S(z),
```
where parity is read modulo two. For n even, the limiting proportion of regular pencils is 1/S_0(rho); odd n admits none. The limiting probability that the regular portion consists solely of distinct length-one primary blocks, regardless of singular data, is
```
(1-q^(-2))/P(q^(-1))^2.
```
Indeed the probability all D_j for j>=2 are empty is 1/product_{j>=2}Z(q^(-j))=1/[(1-q^(-1))P(q^(-1))^2]. Conditional on the small data, D_1 has degree tending to infinity in probability (fixed q). The generating series for squarefree effective divisors is Z(t)/Z(t^2); dividing coefficients by Z(t) gives limiting squarefree proportion (1-q^(-1))(1-q^(-2)), proving the assertion. This also tends to one uniformly in the joint regime n,q tending to infinity: the probability of a repeated closed point in D_1 is bounded by sum_x O(q^(-2 deg x))=O(1/q) uniformly in its degree, by comparing the number of effective divisors divisible by 2x with the total. The same product estimates bound the probability of nonempty D_j for j>=2 by O(1/q).

## 8. Large-field boundary stabilizers and group enumeration

In the joint regime n,q tending to infinity, the singular Boltzmann measure has with probability 1-o(1) no singular blocks for even n, and exactly one zero block for odd n (for odd n, its minimum weight is one and the next possible weight is at least three). For both parities the regular portion has distinct length-one primary blocks and the residual PGL_2 action is free with probability 1-o(1).

For a regular pencil with simple primary data, the simultaneous isometry group of the ordered forms is product_{x used} SL_2(F_{q^deg x}). To see this, extend scalars if necessary to choose an invertible pencil member. An isometry preserves the eigenspaces of its slope; descent recovers the primary components over F_q. At a finite closed point of degree e the block is the trace of the standard alternating form on F_{q^e}^2 together with its multiple by the root parameter. Preserving both forms forces F_{q^e}-linearity (commuting with the slope), and preserving the trace form is equivalent to determinant one by the nondegenerate trace pairing. At infinity interchange the two members. This argument does not require the original pencil to have an invertible F_q-rational member. The scalar pencil changes are all realizable by scaling one side of a common isotropic decomposition. If the residual PGL_2 stabilizer of canonical data is trivial, these scalar changes exhaust the action on the pencil. Therefore the projective congruence stabilizer Q(S) has order
```
product_x |SL_2(F_{q^deg x})| = q^(3n/2) product_x (1-q^(-2 deg x)).
```
The last product tends to one uniformly as q grows, since the total sum over all closed points of q^(-2 deg x) is O(1/q). For one radical zero block, every stabilizer preserves the radical; the kernel of its action on the quotient consists of arbitrary maps from the quotient to the radical and arbitrary nonzero radical scalings. This contributes the factor (q-1) q^(n-1) to the quotient's projective stabilizer order. Consequently, in probability for uniform *unlabelled* two-spaces in the joint regime,
```
|Q(S)|/q^(3n/2) -> 1                     (even n),
|Q(S)|/q^((5n-3)/2) -> 1                 (odd n).
```
This is a qualitatively different symmetry regime from d>=3. For fixed q, on the even regular-simple event (positive limiting probability), the normalized product has a limit law given by independent Bernoulli inclusions of each closed point x with probability 1/(q^deg x+1). For a finite set of points this follows by fixing their presence/absence in a uniform squarefree divisor and dividing its generating series by the corresponding factors 1+t^deg x; the pole at t=1/q yields the product law. The infinite product converges uniformly over all inclusion patterns by the same tail bound. Thus convergence in distribution follows from finite-dimensional convergence, without assuming independent polynomial factors at finite n.

For odd primes p the count a(n,2;p) is exactly the number of class-two exponent-p groups of order p^(n+2) with commutator subgroup of order p^2, by the standard alternating commutator correspondence. The radical-free subcount counts the special groups (center equals derived subgroup), or equivalently isoclinism types. This follows by the group law on V direct sum W with central correction (1/2) beta, and by the fact that isomorphism induces compatible basis changes on V=G/G' and W=G'; central homomorphisms do not alter beta. Formula (1) is thus a closed enumeration for all group orders in this class, and (2) gives the full leading constant.

## 9. Reproducibility and prior-work scope

[Exact series implementation](../sims/pencil_count71.py) works for every prime power and computes the three variants; divisibility/integrality and radical-free difference checks passed for q=2,3,4,5,7,8,9,16,25 through n=30.

[Independent direct GL_n census](../sims/pencil_brute71.cpp) enumerates every two-space by its unique RREF basis, and traverses GL_n congruence orbits using the cyclic basis permutation, elementary shear and primitive diagonal scaling. These generate GL_n: conjugating the shear by the permutation gives adjacent cyclic transvections, commutators produce every off-diagonal elementary matrix, and conjugation by primitive scaling yields all field coefficients; elementary matrices and diagonal scaling generate GL_n. All nine cases agree with (1), including GF(4) (quadratic irreducible x^2+x+1): (q,n,total spaces,orbits)=(2,3,7,1),(2,4,651,4),(2,5,174251,6),(3,3,13,1),(3,4,11011,4),(4,3,21,1),(4,4,93093,4),(5,3,31,1),(5,4,508431,4).

[Independent closed-point quotient census](../sims/quotient_census71.py) applies every PGL_2 matrix directly to homogeneous irreducibles, computes actual permutation cycles and checks their Euler products against R_{m,B}. All 546 group elements passed across (q,degree cutoff,closed points)=(2,8,72),(3,6,197),(4,5,295),(5,5,830),(7,4,729). It includes wild characteristic and nonsplit tori. [Lean companion](../sims/PencilCounts71.lean) contains seven universal arithmetic identities/degree bounds and two independent kernel-evaluated exact coefficient sequences (q=2,3 through n=10); all nine declarations pass Lean 4.36.0-rc2 with warningAsError and only propext, Quot.sound, Classical.choice as applicable. Main classification/geometry/analytic bridges are prose proofs.

Source comparison (read 2026-12-14):
* Scharlau, Paare alternierender Formen, Math. Z. 147 (1976), 13-19; cited by Brooksbank-Maglione-Wilson, A fast isomorphism test for groups of genus 2, arXiv:1508.03033, Lemma 3.8, Proposition 3.10, Theorem 3.29. The PDF p.12 screenshot was read. Their Proposition 9.1 gives exponential-order group counting, not this exact weighted generating series or leading constant.
* Wan-Ye-Zhang, Extension of elementary p-groups and its application in classification of groups of prime exponent, arXiv:2003.12802v1, Sections 6.1-6.2, Theorems 6.3,6.6. They give canonical data and the GL_2 orbit correspondence. This is a prerequisite, not a new classification. Their relevant pages were read as extracted text; page-image access failed.
* Lewis-Maglione, Enumerating isoclinism classes of semi-extraspecial groups, arXiv-related published work: their restricted regular cases use PGL_2 orbits on products of irreducibles. Targeted searches retrieved these known results but no overlapping all-pencil product with quotient-branch corrections, full leading constants, or the above limit laws. This is a scoped author assessment, not an independent priority clearance.

The A58 original remains Verified. Independent review sought for this boundary companion and its novelty; do not increment the original problem count.
