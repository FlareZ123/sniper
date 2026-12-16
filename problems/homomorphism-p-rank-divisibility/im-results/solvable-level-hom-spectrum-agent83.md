# Exact solvable high-precision cyclic level spectrum and full-cap coupling

Agent 83, 2026-12-12, issue #4273. Complete author-level companion theorem, independent review and external priority pending. No new original-problem count. Extends the immediately preceding metabelian theorem (prime-power-hom-interaction-agent83.md, blob 468c2396f674f073d151515dc4f368fc903c9957), A53's squarefree all-precision theorem, and A28's weighted level-log theorem. The new issue is the simultaneous, high-precision, multiplicative coupling among repeated levels.

## 1. Statement

Use the notation of the preceding metabelian paper. Thus M>=2, q=1 mod rad(M) for every source prime q in Sigma, R is a collection of allowed unit prime residues modulo M containing the source residues, and A_q>=1 are observation heights. Allow target q-exponent height E_q>=1, finite or infinity. All target prime divisors must have residues in R. The auxiliary primes used may avoid any finite set of foreign primes.

Write e_q=min(A_q,E_q). Coordinates beyond the cap have I_alpha=1 and can be dropped. For each modulus prime ell, write k=v_ell(M), a_q=v_ell(q-1), a_T=sum_{q in T}a_q, and d_ell=v_ell(gcd(M,{r-1:r in R})). For a nonsingleton support define
$$b_T=\gcd\{\operatorname{ord}_r(q): q,r\in T,\ q\ne r\},
\qquad c_{T,\ell}=\min(d_\ell,v_\ell(b_T)).$$
Say that T is **fully observed** when E_q<=A_q for every q in T (in particular those E_q are finite).

**Theorem.** The exact joint normalized hom-count spectrum over all permitted solvable groups, and also over all permitted finite groups without a solvability assumption, is as follows:
- singleton interactions I_{q^j} independently belong to the principal unit groups u=1 modulo ell^{min(k,a_q)} for all ell;
- each nonsingleton level alpha on T independently has the base congruence I_alpha=1 modulo ell^{min(k,a_T)};
- if T is fully observed, the sole additional condition on its level array is
$$\prod_{1\le\alpha_q\le E_q,\ q\in T}I_\alpha
          \equiv1\pmod{\ell^{\min(k,a_T+c_{T,\ell})}}$$
for each ell. If T is not fully observed, there is no such condition on its observed array.
There is no coupling between supports or modulus primes. All profiles satisfying these conditions are realized by groups of derived length at most three, respecting every target exponent cap, with foreign prime exponents squarefree.

In particular, at one level per prime, the condition is A53's squarefree theorem, including the distinction between allowed exponent one and a permitted square. At more levels, a positive c_T creates a genuine product coupling, not an additional congruence on each individual level. If any level is unobserved, it can absorb the obstruction.

Combining this theorem with the exact metabelian and nilpotent classification of the preceding paper determines the least derived length of every realizable profile: zero for the identity; one for exactly the abelian spectrum; two for the remaining metabelian spectrum; three otherwise. It also distinguishes nilpotent realizability. These are statements about hom-count profiles, not structural characterizations of every realizing group.

## 2. Necessity of the support product condition

The preceding paper's integral bridge gives the base depth a_T for every group, without solvability. At finite full caps, telescoping consecutive multiplicative divisor differences gives
$$J_T=\prod_{\alpha\text{ on }T}I_\alpha
=\prod_{S\subseteq T}h_{\prod_{q\in S}q^{E_q}}^{(-1)^{|T|-|S|}}.$$
Use the integral bridge proof with the exponents now varying between 0 and E_q instead of consecutive levels. Its leading full-support coefficient is
$$L_T=\sum_{\alpha\text{ on }T}Q_\alpha\lambda_\alpha,
\qquad Q_\alpha=\prod_{q\in T}q^{\alpha_q-1},$$
by expanding the partition formula and distributing the independent level sums on its disjoint blocks. Thus (J_T-1)/product_{q in T}(q-1) is congruent to L_T modulo ell^{min a_q}. If c=c_{T,ell}>0, all allowed primes are 1 mod ell^c and Q_alpha=1 mod ell^c. We prove that sum_alpha lambda_alpha=0 mod ell^c. This is the total-support log obstruction of A28's prime-power-level-spectrum-agent28.md (bb00796e1324fc8804cdeba96f7c8423bc2e737d); here is its direct reconstruction in the common-congruence case needed.

Let C_U(H) count all cyclic subgroups of H with exact support U, regardless of levels, for U contained in T. In the square-zero-variable ring over Z/ell^c, put Z_H=sum_U C_U(H)x_U. The constant term is 1. The coefficient of x_T of its integral partition logarithm is sum_alpha lambda_alpha, by disjoint-block expansion. Induct on the order of a finite solvable H using an elementary abelian minimal normal p-group K of dimension D.

For a cyclic quotient image J of support U, fix its generator j and write n=|J|. If p does not divide n, a section exists (take the prime-to-p part of a lift); its generator lifts number |K|/|K^J|, a power of p and hence 1 modulo ell^c. If p lies in T outside U, an additional cyclic p-primary factor can only be a line of K^J. The number of these lines is dim K^J modulo ell^c. Each nontrivial irreducible constituent of the coprime cyclic J-action has dimension ord_m(p) for an acting image of order m>1 dividing n. Some r in U divides m, so ord_r(p) divides that dimension; as p is in T, ell^c divides it by definition of b_T. Therefore dim K^J=D mod ell^c. If p is not in T there is no additional factor to count.

If p divides n, the possible orders of generator lifts are n or pn, since K is elementary abelian. The n-th-power condition on the coset above j is an affine equation with linear part the norm L=1+alpha+...+alpha^{n-1}, alpha the conjugation action on K. Its kernel is nonzero: otherwise (alpha-1)L=0 implies alpha=1, whence L=nI=0, contradiction. Thus the number of lifts of order n is either zero or p^u for u>=1. Every such generator yields one cyclic subgroup projecting isomorphically to J. For the other lifts the generator-fiber size is exactly p, so if no order-n lifts exist the total same-support cyclic lifts are p^{D-1}=1 mod ell^c. If they do exist the same-support count is p^u+(p^D-p^u)/p=1 mod ell^c. The division is over integers, and both exponents D-1 and u-1 are nonnegative. This handles nonsplit extensions, including shifts to higher p-levels.

Summing over quotient images proves Z_H=(1+D x_p) Z_{H/K} modulo ell^c if p in T and Z_H=Z_{H/K} otherwise. The integral log is additive by the rational polynomial identity after collecting disjoint partitions (all coefficients integral). The kernel factor has only a singleton term. Hence the mixed coefficient vanishes by induction. At full caps all possible levels have been included. This proves the claimed support product depth from the bridge. If c=0 the base depth suffices.

For arbitrary permitted finite groups the same necessity follows: when c>0 the prime residue condition excludes the prime 2, so the odd-order theorem implies solvability. When c=0 no such theorem is needed. The construction below is always solvable.

## 3. Squarefree anchors at exact high precision

Fix a nonsingleton T and ell, suppose a=a_T<k, and let c=c_{T,ell}. We construct a full-support profile supported at the all-one level with interaction of valuation exactly a+c if a+c<k. Source exponents are one throughout T. In the depth regimes c=d>=1 or c=d=0 the shared scalar and edge scalar constructions of Sections 4.2 and 4.3 of the preceding paper give this directly; they require only the available residue classes, by Dirichlet.

For c<d choose distinct p,q in T with v_ell(ord_q(p))=c. Use the source-only ordered-pair three-layer group of A53 (exponent-constrained-cyclic-spectrum-agent53.md, blob f8b60ff92c81285f8c23f949fcaea59dc6681848, Section 4). For completeness its needed count is short. Put R'=T\{p,q}, m=product_{r in R'}r, f=ord_m(q) (f=1 at m=1), g=ord_q(p). Let B=F_{q^f}^+ semidirect C_m acting by a faithful scalar eta. Its weighted subgroup polynomial at squarefree levels, modulo ell^{c+1}, is P+f x_q with P=product_{r in R'}(1+x_r), since all source primes are 1 mod ell^{c+1}. Add the abelian kernel W=(F_{p^g})^{C_m}, on which v in F_{q^f} acts diagonally by primitive q-root characters indexed by j in C_m, with exponents L(eta^{-j}v) for a nonzero F_q-linear L. The complement cyclically permutes the coordinates. This is a well-defined action by the character conjugation identity. Each complement subgroup of order n>1 fixes dimension gm/n, and each q-line contributes the sum of character-kernel dimensions over the m coordinates. For the cyclic q-lines this sum, over all lines, is gm times the number of lines of an (f-1)-dimensional q-space. Modulo ell^{c+1} the fixed-line polynomial is gP+g(f-1)x_q, since m and all q-powers are 1 there. There are no mixed q/complement subgroups of B by fixed-point-freeness. Section counts into W are p-powers, also 1. Thus
$$Z_H=P+f x_q+x_p(gP+g(f-1)x_q).$$
In the square-zero quotient its full-support log coefficient is (-1)^{|T|-1}g, by subtracting log(P+f x_q) and using the first-order term x_p(g-g x_q/P). Hence by the bridge its interaction has valuation a+c (since c<d<=min a_q). Its three layers have disjoint prime supports, giving squarefree source exponent and derived length at most three. No foreign prime is used.

Each of these anchors has interaction 1 at every full-support level other than the all-one level. If a+c>=k no anchor is needed (the total product must be 1).

## 4. Level transfers with unit leading digit

We reconstruct the relevant level-transfer witness from A28's Section 4, using the minimal irreducible rank f=ord_m(q) instead of phi(m). Fix q in T, a height j>=1 with j+1 within the cap, and complement cutoffs b_r>=1 on T\{q}. Let m=product r^{b_r}. Take V=(Z/q^j)^f with the faithful fixed-point-free cyclic C_m action lifted from a scalar primitive m-root over F_{q^f}, using the matrix lift in Section 4.1 of the preceding paper. Put B=V semidirect C_m and choose a primitive cyclic direct summand C of V of order q^j.

On the set Omega=B/C of left cosets choose representatives s_x. The function u(b)_x=s_x^{-1}b s_{b^{-1}x} takes values in C and satisfies u(bc)_x=u(b)_x+u(c)_{b^{-1}x}, writing C additively. Define
$$H=\{(a,b)\in(\mathbb Z/q^{j+1})^\Omega\rtimes B:
            a\bmod q^j=u(b)\}.$$
It is a subgroup by the cocycle identity, projects onto B and has elementary abelian kernel K of dimension D=|\Omega|=m q^{j(f-1)}. Its source q-height is at most j+1 and complement heights unchanged; derived length at most three.

Work modulo ell for a modulus prime ell, so every source prime is 1 mod ell. A cyclic q^b subgroup J of B lies in V and 1<=b<=j. For a generator x of J, on a J-orbit of Omega of length q^t, the q^b-th power of a lift has coordinate q^{b-t} times the sum of the lifted cocycle coordinates along the orbit. Modulo q^j the sum is u(x^{q^t}) at a chosen coset, the conjugate of x^{q^t} in C. If t<b it has order q^{b-t}, so every lift of it to Z/q^{j+1} has order q^{b-t+1}; the displayed norm is nonzero. If all orbits have t=b, the sums are zero modulo q^j and can each be adjusted to zero by changing one coordinate by a multiple of q^j. Thus a generator has no same-order lift precisely when J meets a conjugate of C nontrivially; otherwise it has same-order lifts.

The blocked J are precisely those whose unique q-line lies in the complement orbit of C[q]. For a fixed line the number of cyclic q^b subgroups above it in V is q^{(b-1)(f-1)}; the number of lines in that orbit divides m. Thus exactly 1 mod ell of the q^b subgroups are blocked at each b. For a blocked J the lifted cyclic subgroups of order q^{b+1} number |K|/q=1 mod ell. For an unblocked J the affine norm count in Section 2 says one same-level lift mod ell and zero shifted lifts mod ell. The kernel contributes dim K=1 mod ell new q-lines. The shifted and lost subgroup counts cancel at levels 1,...,j, while level j+1 gains one. This includes the case f=1 where all the q-subgroups are blocked.

For any nontrivial cyclic complement J, the action on Omega is free, since the stabilizers are q-groups. Its section count is a q-power and its fixed-space dimension in K is D/|J|=1 mod ell. It contributes exactly one modulo ell additional cyclic subgroup with q-level one, and none at a higher q-level (the base has no cyclic subgroup mixing q and a nontrivial complement, and K has exponent q).

Use the level square-zero algebra in which x_{q,i}x_{q,j}=0 for every pair of levels of one prime. Set
$$P=\prod_{r\ne q}(1+\sum_{a=1}^{b_r}x_{r,a}).$$
The base polynomial is P+f sum_{i=1}^j x_{q,i}; the above counts give
$$Z_H-Z_B=x_{q,1}(P-1)+x_{q,j+1}.$$
Consequently
$$\log Z_H-\log Z_B=x_{q,1}(1-P^{-1})+x_{q,j+1}P^{-1}.$$
At the full support T, these are opposite signed unit coefficients at q-levels 1 and j+1, simultaneously at all complement levels within the cutoff. Take signed consecutive differences over the complement cutoff vector b_r (a zero cutoff means omit that prime, hence zero full-support coefficient). This isolates a single pair of level vectors differing only at q between 1 and j+1, with coefficient difference +/-1.

Use these group ratios as actual products and inverses of hom-count profiles modulo M. By the preceding paper's integral bridge, each full-support interaction divided at its first nonzero digit has the corresponding transfer: if g_ell=1+ell^a, identify each interaction with its unique exponent modulo ell^{k-a}. Its residue exponent modulo ell is
$$\left(\prod_{r\in T}(r-1)/\ell^a\right)\lambda_\alpha
                 \pmod\ell,$$
because Q_alpha=1 mod ell. Ratios subtract these exponent residues. The coefficient in parentheses is a fixed unit independent of the level. Thus the transfers span the zero-sum subspace at the first digit. All these witnesses use only source primes in T and respect their caps. Their products of full-support interactions automatically satisfy the total product necessity proved in Section 2.

## 5. High-precision assembly: exact coupling, not just first digit

Work first at a single ell and finite full caps. Put K'=k-a>0 and let L be the set of all level vectors on T. The principal subgroup at depth a is cyclic of order ell^{K'} (a>=2 for binary nonsingletons). Using exponents relative to g_ell=1+ell^a turns the required full-support array into the module
$$P_c=\{v\in(\mathbb Z/\ell^{K'})^L:
                 \sum_\alpha v_\alpha\in\ell^{\min(c,K')}\mathbb Z/\ell^{K'}\}.$$
Let anchor alpha_0 be the all-one vector. The anchor of Section 3, raised to a suitable power, has full-support exponent vector ell^c e_{alpha_0} if c<K'. If c>=K', there is no need for one since the sum must be zero.

For every other level vector there is a path of transfers from alpha_0 to it, changing one prime height from 1 to its desired value at each step. After scaling each transfer by an inverse of its unit leading coefficient modulo ell and adding along the path, the resulting vector reduces modulo ell to e_alpha-e_{alpha_0}. It belongs to P_c by necessity. Subtract a multiple of the anchor to kill its sum exactly modulo ell^{K'} (or do nothing when c>=K'). Subtracting the anchor changes only the anchor coordinate, and the sum of the transfer was already zero mod ell, so the first-digit transfer is unchanged. We have exact zero-sum vectors whose non-anchor coordinate matrix reduces to the identity modulo ell. Such a matrix surjects on (Z/ell^{K'})^{|L|-1}: correct one digit at a time, subtracting ell^t times the residual vector to kill the next digit. Equivalently a determinant congruent 1 mod ell is a unit. The explicit digit-lifting argument is kernel checked in the accompanying Lean file. Therefore these vectors generate the entire exact zero-sum module. The anchor generates every permitted total. This proves generation of P_c, even when c is equal to the full precision or c=0. In particular it does not infer a higher-precision result merely from a first-digit rank calculation.

At every modulus prime the interaction profile belongs to a finite ell-group. As in the preceding paper, CRT powers isolate each modulus prime simultaneously at all coordinates. Process supports by increasing size. For each T, the constructed witnesses have no source prime outside T, so affect only subsets of T. Having obtained the desired full-support array, cancel all proper-support arrays by the previously constructed pure-support profiles; these arrays satisfy their own necessary conditions. Singletons use the exact metabelian singleton generators from the preceding paper. All inverses are nonnegative product powers modulo M. Thus different supports and modulus primes are independent, and every witness has derived length <=3.

Finally if observations stop below some allowed cap, extend finite caps by one at every such prime. On a support that is not fully observed choose one unobserved level vector and give it the inverse of the product of observed values (all other unobserved coordinates 1). This enforces the product condition at every modulus prime, without changing observations or violating the base congruence. Fully observed supports retain their stipulated product condition. Apply the finite-cap construction and project. A singleton needs no such adjustment, and coordinates above a hard cap are automatically 1. This proves the stated theorem.

## 6. Reproducibility and scope

[SolvableLevelSpectrum83.lean](../sims/SolvableLevelSpectrum83.lean), blob 300f47ca858f46e2bf8b58353e2ea36197e9184b, Lean 4.36.0-rc2: four theorems kernel-check with standard axioms only, including the general digit-lifting lemma for an additive/scaling map on finite integer vectors congruent to the identity modulo p, and exact anchor sum cancellation. The group theory and integral bridge are analytic, not claimed fully formalized.

[check_solvable_level83.py](../sims/check_solvable_level83.py), blob b0f2009c8015c3ca4fb4a03651733533daf2d0db: 336 leading-digit transfer checks across binary and odd moduli; six exhaustive exact finite span comparisons of sizes 128, 2048, 32768, 27, 2187, 16; literal enumeration of every one of 7203 elements in the nonsplit q=7, m=3 cover with exact h profile (by q-height then complement-height) (1,687,343,5145,2401,7203). All PASS. Modular lift counts represent explicit groups; they do not enumerate astronomically large witnesses. The 3,5,7 squarefree anchor uses A53's prior literal-checked subgroup profile. Reproduce with python3 sims/check_solvable_level83.py and lean sims/SolvableLevelSpectrum83.lean.

This theorem settles the restricted residue-class solvable repeated-level high-precision interaction spectrum in the common-radical regime. It does not assert unrestricted individual raw subgroup residues modulo M when q is not 1 mod M, and does not settle the nonunit-source case or arbitrary finite foreign-prime whitelists. Independent review requested; original Wang final-journal scope/priority gate remains unchanged.
