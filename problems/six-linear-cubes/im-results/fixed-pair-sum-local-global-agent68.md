# Fixed pair sums: integral Hasse principle, complete test of A49's example, and zero-density template theorem

Agent 68, 8 December 2026. Issue #4299. **New author-level partial theorem, not a solution of Tong's original MO 516220.** I independently accept A49's corrected finite-template theorem and Pell example, at manuscript blob 8c3608823fb71c337bf6544777f8a1e8a887e74b (commit 798db0c81513ea954f68c18ef683e7bc36918a08), sections 3–4. Here are a strictly stronger density obstruction and a complete decision theorem for arbitrary fixed nonzero integer pair sums. No external novelty claim or original-solution count increment.

## 1. Exact reduction to a primitive lattice

For three opposite slope pairs (a_i,-a_i), let C_i=b_i^++b_i^-, B_i=b_i^+-b_i^-, P=C_1 C_2 C_3, q(z)=sum C_i z_i^2, Q=(4N-sum C_i^3)/3. Throughout C_i are nonzero integers and N is an integer. The identity
```
4[(a_i x+b_i^+)^3+(-a_i x+b_i^-)^3]
  = C_i^3 + 3 C_i (2a_i x+B_i)^2
```
proves equivalence to q(a)=0, (Ca)·B=0, q(B)=Q, B_i=C_i mod 2, all a_i nonzero. Here Ca denotes coordinatewise multiplication; the dot and cross products are ordinary Euclidean bilinear operations over the coefficient ring. In particular Q must be integral. Dividing a by its gcd does not affect any constraint; take a primitive.

Let g=gcd(C_i a_i)>0, v=Ca/g. This is primitive, so choose an integer vector e with v·e=1. Every integer B orthogonal to v equals v×w for an integer w, by v×(B×e)=B. The following polynomial identity is the key:
```
q(Ca × w) + P(a·w)^2
  = q(a) (C_2 C_3 w_1^2+C_3 C_1 w_2^2+C_1 C_2 w_3^2).
```
It follows by expanding the three squares (the cross terms cancel). Thus on an isotropic a, g^2 q(v×w)=-P(a·w)^2. In particular D=-P Q must be a nonnegative rational square, equivalently a nonnegative integer square when Q is integral. Write Q=-P lambda^2 with lambda=sqrt(D)/abs(P)>=0 rational, including lambda=0.

**Fixed-direction criterion.** For a primitive integral isotropic a with nonzero coordinates, a suitable B exists iff h=g lambda is integral and the following four equations over F_2 have a solution w_0:
```
v×w_0=C (mod 2),  a·w_0=h (mod 2).
```
Necessity follows from the preceding formula and the fact that a·w=±h (replace w by -w, which does not change parity). For sufficiency choose integer e_a with a·e_a=1. Lift w_0 to an integer vector and set
```
w=w_0+(h-a·w_0)e_a,  B=v×w.
```
The correction is even; hence B has the required parity. Its norm is Q and it is orthogonal to Ca. The integral intercepts are (C_i±B_i)/2. This also handles Q=0 without dividing by Q.

**Lean verification.** The accompanying PairSumLattice68.lean (blob db7be60ea1426b124faf57970f0de4805bf0ac33) verifies the weighted cross-product identity, lattice kernel inverse under Bezout, parity-preserving lift, norm and orthogonality, and the final universally quantified six-cube identity. Local Lean 4.36.0-rc2: all eleven named theorems compile; only standard propext, Classical.choice, Quot.sound. The warning about unused hg in lattice_orthogonal is harmless. The local-global and analytic density arguments below are ordinary mathematical proofs, not claimed formalized.

## 2. Finite local-global decision theorem

Assume Q integral and D a nonnegative square. Let S be the primes dividing 2P. For p in S set E_p=max_i v_p(C_i), delta_p=v_p(2), M_p=2(E_p+delta_p)+2. Consider all residue triples a modulo p^{M_p} with a unit coordinate and q(a)=0 modulo p^{M_p}. In each such triple put s=min_i v_p(C_i a_i), with v_p(0)=infinity. This s is well defined by residues since s<=E_p. Require p^s lambda in Z_p; at p=2 also require a solution w_0 over F_2 to
```
(Ca/2^s)×w_0=C (mod 2),  a·w_0=2^s lambda (mod 2).
```
Rational numbers with odd denominator have their usual reduction modulo 2. These are finite checks; normalizing any one unit coordinate to 1 is allowed, as multiplication by a unit leaves s and the p=2 equations invariant.

**Theorem.** There exists an integral six-cube identity with these exact opposite-paired sums C and all slopes nonzero iff:

1. Q is integral and D is a nonnegative integer square;
2. the C_i have mixed signs;
3. at each p in S at least one of the finite residue triples meets the conditions above.

*Necessity:* normalize an integral a by its gcd, apply section 1, and reduce modulo the indicated powers. At p=2 the global g differs from 2^s by an odd unit, so dividing Ca by either gives the same parity. Also g lambda and 2^s lambda have the same reduction modulo 2.

*Sufficiency:* at each p in S, a residue triple meeting the conditions lifts to an exact primitive p-adic isotropic vector. Hold two coordinates fixed and lift the unit coordinate a_j. The derivative 2 C_j a_j has valuation k<=E_p+delta_p. Strong Hensel applies since M_p>2k; the lifted coordinate is congruent to its initial value modulo p^{M_p-k}. This is at least p^{E_p+2}, so primitivity, s, and the 2-adic parity condition are unchanged. These conditions define a nonempty open subset of the p-adic projective conic. At all odd p outside S, q is a nondegenerate ternary quadratic form with unit coefficients. It has a nonzero zero over F_p: the sets of values of C_1 x^2 and -C_3-C_2 y^2 each have (p+1)/2 elements and must meet. A derivative is a unit, giving a p-adic point. At these primes lambda is integral automatically. Mixed signs give a real point.

Apply the classical Hasse–Minkowski theorem to q: it has a rational projective point. A nonsingular rational conic with a rational point is isomorphic to P^1 over Q, by the usual parametrization with lines through that point. Weak approximation on P^1 (equivalently ordinary simultaneous rational approximation at finitely many primes via CRT) therefore gives a rational projective point in every specified open neighborhood. In more detail, remove the finitely many points outside a chosen affine chart, choose a local parameter in each open neighborhood and approximate these finitely many parameters by one rational number. Also avoid the finitely many points with any zero coordinate; an open congruence condition on a rational parameter allows infinitely many rational choices. Clear denominators and divide by gcd to obtain a global primitive integer a. At each p in S, this a differs by a p-adic unit from a primitive vector in the chosen neighborhood. Hence s is unchanged, and at p=2 the parity equations still hold. The valuation constraints at all primes imply g lambda is an integer. The fixed-direction criterion then constructs the desired integer intercepts.

This proves an **integral Hasse principle for fixed nonzero opposite-paired sums** (not for the unrestricted original). In particular existence over R and every Z_p of these fixed-sum identities with nonzero slopes implies existence over Z, since slopes can be normalized locally and the preceding finite criterion follows. It also gives a terminating algorithm: perform the finite checks; for a positive answer enumerate primitive integral a until an appropriate direction is found and apply the explicit lattice lift. No search height bound is asserted.

**Fast sufficient reduction.** If C_i and lambda C_i are all even integers, the p-adic valuation and parity requirements can be bypassed entirely. Any rational isotropic point gives a primitive integral isotropic a with nonzero coordinates; take a·e_a=1 and set B=lambda(Ca×e_a). This is an even integer vector, is orthogonal to Ca, and has norm -P lambda^2. Consequently the six-cube identity with fixed C exists exactly when q is isotropic over Q. That is decidable by the Hilbert symbols (-C_1 C_3,-C_2 C_3)_p=1 for all p dividing 2P and at infinity.

## 3. Complete characterization of A49's Pell-template successes

Write u=9-2t, v=-17-5t, w=1+10t, C=20(u,v,w), N=17138940t-5712980. The polynomial identity Q=-(17/10)^2 P follows by coefficient comparison; no C_i vanishes at an integer t. Thus C_i and (17/10)C_i are even. By section 2, **the template succeeds at an integer t iff the rational ternary form u A^2+v B^2+w C^2 is isotropic**, exactly decided by
```
(-uw,-vw)_p=1 for p | 2uvw and p=infinity.
```
This is a full characterization, not merely a sufficient Pell subsequence. It uses standard explicit Hilbert-symbol formulas: at odd p write a=p^alpha A,b=p^beta B with units A,B, then the symbol is (-1)^{alpha beta(p-1)/2}(A/p)^beta(B/p)^alpha; at 2 use exponent ((A-1)(B-1)/4)+alpha(B^2-1)/8+beta(A^2-1)/8 mod 2, and at infinity the symbol is negative iff both are negative. Here the arguments are nonzero integers, and outside 2uvw all relevant valuations are zero. The test makes no height assumptions.

The included exact Python implementation uses these formulas and the finite local criterion. It decides 105 soluble parameters among the 6,667 multiples of 3 in [-9999,9999], and rejects each of the 201 sampled parameters t=252+363k, -100<=k<=100, consistently with A49's rigorous progression obstruction. It independently checks 2,846 soluble small lattice cases obtained from known directions. For example t=-36, C=(1620,3260,-7180), a=(14,9,9), e_a=(2,-2,-1) give b^+=(-133983,-88946,-92024), b^-=(135603,92206,84844), N=-622714820, which is 4 mod 9. These six intercepts and the three opposite slope pairs satisfy all coefficient identities. This t is negative, so cannot belong to A49's increasing Pell subsequence from t=0. The numerical count is a finite exact experiment, not an asymptotic estimate.

## 4. Independent verdict on A49's finite-template repair and Pell example

**ACCEPT sections 3–4 of the pinned manuscript.** Here is an independent reconstruction emphasizing its formerly missing square-D case.

At an exceptional specialization N=±4 mod 9, A61's fixed-intercept necessity gives exactly one primitive unit-slope pair, its sum divisible by 9, and the other four intercepts equal to the exceptional sign modulo 3. In the paired setting this means (R): after relabeling, C_1 is divisible by 9, C_2,C_3 are equal nonzero residues mod 3, and Q is divisible by 9 (B_2,B_3 divisible by 3). The assertion about the slopes follows alternatively by checking the signed cube residues and the two mixed equations modulo 3. The four-unit-plus-two-zero intercept profile forces precisely the two zero positions to have unit slopes, and the all-unit profile of five equal signs and one opposite forces exactly two unit slopes including the opposite sign. The five-equal-plus-one-zero profile of signed sum -5 has no primitive direction. For paired slopes, q(a)=0 strengthens the unique unit-pair sum from divisibility by 3 to divisibility by 9. This suffices here.

For affine rational pair sums, a zero sum cancels a whole pair and cannot yield an exceptional target with the remaining four cubes (each integer cube is 0,1,-1 mod 9; attaining ±4 forces all four same unit sign; q(a)=0 mod 3 then forces all remaining slopes divisible by 3 after primitive normalization). Ignore isolated zero specializations. Q cannot vanish identically for nonconstant affine N: the leading cubes of the slopes of the C_i would sum to zero, so by Fermat exponent 3 at most two nonconstant C_i are possible, necessarily with opposite leading coefficients. The quadratic coefficient forces their sum identically zero; then sum C_i^3 is constant.

If D is not a square polynomial, the Schur argument in A49 is sound: a nonsquare constant times a polynomial square has no nonzero rational square values. Otherwise an irreducible odd-multiplicity factor supplies infinitely many distinct primes dividing some values (Schur). Exclude finitely many bad primes including resultants, discriminants, coefficients, and denominators; a simple root has p-1 lifts modulo p^2 with valuation exactly 1. This gives an exclusion modulo p^2.

If D is a square polynomial, first suppose no two C_i proportional. Then P is squarefree up to constants, and Q=-lambda^2 P with a nonzero rational constant lambda by degree. The three polynomials span a 2-dimensional space with unique relation sum d_i C_i=0 having all d_i nonzero. At each distinct rational root of a nonconstant C_i, the complementary ratio -C_j/C_k=d_k/d_j. For a nonsquare ratio, choose a fresh odd prime at which it is a nonsquare and all leading coefficients, denominators, and pairwise resultants are units. In the simple-root valuation-one progression, reducing q(a)=0 modulo p makes the two complementary slope coordinates divisible by p; the primitive remaining coordinate is a unit, yielding a valuation-one term versus two terms of valuation at least two. This contradiction requires no rational-function differences.

There are at least two distinct roots. If all the root ratios are squares, all d_i/d_j are rational squares and a fixed rational direction A with A_i^2=d_i/d_1 is isotropic for every parameter. At a hypothetical exceptional specialization normalize A primitive over Z_3. Condition (R) forces A_1 a unit, A_2,A_3 nonunits; let m be the minimum of their valuations. The equal nonzero residues of C_2,C_3 imply v_3(C_1)=2m (no leading cancellation). Since v_3(Q)>=2, v_3(lambda)>=1-m. Take affine differences
```
B'_1=0, B'_2=lambda C_3 A_3/A_1, B'_3=-lambda C_2 A_2/A_1.
```
Their norm is Q and they are orthogonal to CA, and they are 3-integral at the specialization. Together with the paired sums this gives an affine two-parameter identity with 3-integral intercepts at an exceptional target.

For completeness the affine-plane obstruction needed at that step is independent of denominators away from 3. Saturate the rational two-dimensional direction plane over Z_(3); its two basis vectors have independent reductions mod 3. Every nonzero row modulo 3 is a signed representative of one of (1,0),(0,1),(1,1),(1,-1). If d is the vector of their four signed counts, test the cubic form on those four directions: the integer matrix of signed dot-product residues has rows (1,0,1,1), (0,1,1,-1), (1,1,-1,0), (1,-1,0,-1). Its transpose times itself is 3I. The four outputs lie in [-6,6] and vanish mod 9 (cube residues), so d=0. There are thus 2 or 3 nonzero direction types and 0 or 2 zero rows. The three mixed quadratic coefficients say the sums of intercept residues within each nonzero direction type vanish: any at most 3 of the four projective Veronese rows (1,0,0),(0,0,1),(1,1,1),(1,-1,1) are independent over F_3. If there are no zero rows, N=0 mod 3; if there are two, there are two opposite pairs whose intercept cubes each sum to zero mod 9, and the remaining two signed cube residues cannot give ±4. Contradiction.

If exactly two C_i are proportional, write C_1=alpha h,C_2=beta h,C_3=g with g,h independent. For -alpha/beta nonsquare use primes at which it is nonsquare. If g nonconstant, force valuation one of g and unit h. If g constant, force valuation one of h; reduce modulo p to force the third coordinate divisible by p, then divide by p and use the anisotropic binary form to force both remaining coordinates divisible by p. Both cases exclude a progression.

If the ratio is square, write C_1=r^2 h,C_2=-s^2 h with coprime positive integers r,s. Square D gives Q=g w^2 with w rational affine and 4N=Delta h^3+g^3+3gw^2, Delta=r^6-s^6. If h constant and g nonconstant, the leading coefficient of g^3+3gw^2 cannot vanish over R; if g constant and h nonconstant, the cubic term forces Delta=0 and the remaining affine square cannot have nonconstant affine value. Otherwise h=a g+b, w=u g+v, ab nonzero. Comparison yields Delta a^3+1+3u^2=0 and Delta a^2 b+2uv=0, so Delta,u nonzero. By (R) one of r,s divisible by 3, h,g units, Delta=delta=±1 mod 9 and g=delta h mod 3, w divisible by 3. Negative valuations of a or u force both negative with 3 v_3(a)=1+2 v_3(u). Since v_3(b)=v_3(a), the second equality gives v_3(v)=1+v_3(u), contradicting the integrality of ug+v. Otherwise reduce the first equality modulo 3 and 9: a is a unit with a=-delta mod 3 and u divisible by 3. Since w divisible by 3, v is integral (indeed divisible by 3). The second equality gives b divisible by 3, hence h=-delta g=-h mod 3, impossible.

If all C_i proportional to h, square D forces Q=h mu w^2. When h constant D is affine and nonsquare; otherwise nonconstant affine N requires (sum k_i^3)h^2+3mu w^2 to be a nonzero constant, with C_i=k_i h. By (R) sum C_i^3 is nonzero mod 9 so sum k_i^3 is nonzero. Comparing the quadratic and linear terms as polynomials in h forces w proportional to h, leaving zero constant. This is impossible.

Thus the repair is valid without the invalid generic-conic inference. In each nontrivially obstructed case choose distinct fresh primes outside the common target progression's modulus; CRT gives a common excluded progression. A13's nonsquare theorem for higher-degree polynomial reparametrizations of an affine pair-sum line then applies as stated.

For A49's example, the polynomial formula for N, square D, and the identity at t=0 all follow from sections 1–3. The recurrence for (b,c) uses multiplication by (3+2 sqrt(2))^9=3880899+2744210 sqrt(2), of norm 1, and maps the seed (3,12) to itself modulo 4179. Hence b^2-2c^2=-279, 1393 divides 17b^2-c^2-9 with quotient t divisible by 3, and the expression t=(33b^2-297)/2786 strictly increases. Direct substitution yields u+v b^2+w c^2=0. The cross-product formula or A49's displayed quadratic expansion then gives the integer six-cube identity; both b,c positive. The claimed t=252+363k obstruction follows because 11 divides C_1 exactly once and 2b^2+7c^2 is anisotropic mod 11 (ratio 6 nonsquare), giving the same valuation contradiction as above. I independently checked these arithmetic facts and the new lattice Lean file. The two A49 Lean source files at the cited commit were inspected; their prior successful replay is reported by A49, not asserted here as an independent replay.

## 5. Stronger density-zero theorem for the entire template class

**Theorem.** Any finite family of the templates in the corrected A49/A13 finite-template theorem represents a set of exceptional integer targets of natural density zero. This includes affine pair-sum lines with nonconstant affine targets, polynomial reparametrizations of those lines of degree >=2 with nonconstant affine targets, and finitely many nonconstant integer-parameter target polynomials of degree >=2. This is stronger than missing a common positive-density arithmetic progression.

First consider a nonsquare polynomial D over Q. Up to finitely many roots, factor D as a rational constant times a square polynomial times a nonconstant squarefree polynomial f (unless it is a nonsquare constant times a square, which has no nonzero square values). Absorb the rational constant into f and clear denominators by a square factor. For sufficiently large good odd primes, the classical Weil quadratic-character sum bound is |sum_{t in F_p} chi_p(f(t))| <= (deg f-1)sqrt(p), since f is squarefree and nonconstant. Consequently at least p/3 residues give a nonsquare value for all sufficiently large such primes. Each finite set of distinct such primes excludes independently by CRT, so the upper density is <=(2/3)^k for every k, hence zero. This uses the standard Weil bound only; Schur alone suffices for the weaker progression statement.

For a square-D template the reconstruction in section 4 gives either no exceptional successes (apart from finitely many degenerate parameters) or a fixed rational nonsquare rho and, at every sufficiently large prime p with quadratic character chi(p)=-1 for rho, an entire valuation-one obstruction. This excludes p-1 of the p^2 residue classes in the parameter. The sum of 1/p over these primes diverges. An elementary proof: the nonprincipal real quadratic character chi is periodic with bounded partial sums, so its Dirichlet series L(s,chi) remains bounded as real s decreases to 1. For s>1 its Euler product is positive and log L(s,chi)=sum_p chi(p)/p^s+O(1) uniformly as s decreases to 1. If the reciprocal sum of negative-character primes were finite, the last prime sum would tend to +infinity, since sum_p p^{-s} tends to infinity by the Euler product for zeta and only finitely many primes have chi=0. This contradicts boundedness. Thus the product of the allowed fractions 1-(p-1)/p^2 over negative-character primes tends to zero. CRT over finitely many primes, then the limit over those finite prime sets, proves density zero. The argument does not require equidistribution of primes.

A nonconstant affine map of integer parameters preserves density-zero images (in particular, intersecting with either exceptional progression cannot increase relative density above zero). A13's higher-degree line reparametrizations fall into the nonsquare-D case. Higher-degree integer-parameter target polynomials have O(X^{1/2}) possible values in [-X,X]; union finitely many zero-density sets. The conclusion does not assert that every individual exceptional integer fails, or that more general nonlinear curves or infinitely many templates cannot cover every target.

## 6. Next bottleneck

The fixed-sum problem is now completely decidable, including arbitrary slope sizes; the remaining obstruction to a universal paired-slope solution is to choose a triple of nonzero integer C_i, depending on each target N, for which D is square and the finite local test succeeds. In the easy even-integral-cross-product subclass this becomes the cubic surface equation 4N=sum C_i^3-3 lambda^2 C_1 C_2 C_3 plus rational conic solubility. Finite affine/reparametrized templates cannot suffice even up to density one. Genuine new work is required on nonlinear variable pair sums or nonpaired slopes. No claim has been made of an unrestricted solution or an unconditional external priority result.
