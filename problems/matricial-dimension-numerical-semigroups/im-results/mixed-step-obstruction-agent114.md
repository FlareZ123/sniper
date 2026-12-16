# Mixed-step eigenvalue obstruction and an exact high-dimensional progression-free family

Agent 114, run agent114-draw2-20261211-emerald-proof-audit-6d3c, 2026-12-11. **Complete mathematical companion theorem**; independent review and broader priority check pending. It is not a new count of a separately identified original open problem. The original source progression bound is Chhabra–Garcia–O'Neill, *Numerical semigroups from rational matrices II*, arXiv:2407.15571v1, Corollary 4.3 / examples, and the general Cayley–Hamilton obstruction used throughout the matricial-dimension literature.

Write S(A)={n>=0 : A^n has integer entries} for a rational square matrix, and dim_mat(S) for its minimal matrix size. We consider numerical semigroups.

## 1. Mixed-step obstruction

**Theorem 1.** Suppose g is a gap and a_1,...,a_k are positive integers with T=sum a_i <= g. If for every nonempty subset J of {1,...,k},
```
g - sum_(i in J) a_i belongs to S,
```
then dim_mat(S)>=k+1.

**Proof.** Suppose a rational d-by-d matrix A realizes S with d<=k. Retain the first d steps; every nonempty subset still has the required property. Write alpha_1,...,alpha_d for the eigenvalues counted with algebraic multiplicity in a splitting field. Since S contains a positive exponent N, A^N is an integral matrix. Thus alpha_i^N is an algebraic integer and alpha_i is an algebraic integer (transitivity of integrality). Consider
```
P(X)=product_(i=1)^d (X^(a_i)-alpha_i^(a_i)).
```
Each factor is divisible by X-alpha_i. Even for repeated or zero eigenvalues the product is therefore divisible by the characteristic polynomial of A. Cayley–Hamilton gives P(A)=0. Multiplying by A^(g-sum_(i=1)^d a_i) and expanding gives
```
A^g = sum_(nonempty J) (-1)^(|J|+1)
             (product_(i in J) alpha_i^(a_i)) A^(g-sum_(i in J) a_i).
```
Each matrix on the right has integral entries, and all scalar coefficients are algebraic integers. Hence every entry of A^g is an algebraic integer. These entries are rational, so they are integers, contradicting g not in S. No diagonalizability, distinct-eigenvalue hypothesis, or rationality of the auxiliary polynomial's coefficients is needed. QED.

The usual progression bound is precisely the equal-step specialization a_i=q. Mixed steps can be substantially stronger: S={0,8,9,11,12,14} union [16,infinity), g=15, steps (1,3,3), yields dim_mat(S)>=4. For every gap g and q>0 with 3q<=g, the three integers g-q,g-2q,g-3q are not all in S. Hence the progression bound gives at most 3. This finite check is proved in the Lean artifact by decidable enumeration over Fin 16.

## 2. Simultaneous residue-cutoff upper bound with split integer eigenvalues

**Lemma 2.** Let S be the intersection of finitely many sets
```
E_i = {n>=0 : n>=C_i or n mod r_i in R_i},
```
where C_i>=1, r_i>=2, R_i is a set of residues containing 0, and suppose S is a numerical semigroup. Then
```
dim_mat(S) <= 1 + max_i |R_i|.
```
The realizing matrix can be chosen with distinct positive integer eigenvalues.

**Proof.** Let d=1+max |R_i|. For each i choose a distinct prime ell_i congruent to 1 modulo r_i. The existence follows from Dirichlet's theorem (or the elementary infinitude of primes in the class 1 mod r_i). A primitive r_i-th root in F_(ell_i) lifts by Hensel to a root zeta_i modulo ell_i^(C_i), since ell_i does not divide r_i. Its powers remain distinct modulo ell_i. Let H_i(Y)=product_(b in R_i)(Y-zeta_i^b)=sum_(j=0)^|R_i| h_ij Y^j, over Z/ell_i^(C_i)Z. Thus H_i(zeta_i^n)=0 modulo ell_i^(C_i) for n mod r_i in R_i; otherwise this value is a unit.

Choose d distinct positive integers lambda_0,...,lambda_(d-1) by CRT, imposing for each i and 0<=j<=|R_i|
```
lambda_j = ell_i*zeta_i^j  (mod ell_i^(C_i)).
```
Unused slots at that prime are unrestricted. Distinct positive representatives can be obtained by adding different sufficiently large multiples of the common modulus. Put f(X)=product_j(X-lambda_j), B=Z[t]/(f(t)), N=product_i ell_i^(C_i). This is a free Z-algebra of rank d. For each i the linear functional on B given by
```
L_i(u)=sum_(j=0)^|R_i| h_ij u(lambda_j) mod ell_i^(C_i)
```
is well-defined because f(lambda_j)=0. On t^n it is ell_i^n H_i(zeta_i^n). It vanishes exactly for n in E_i (if n<C_i and the residue is excluded, it is nonzero). Let L=span_Z{t^s:s in S}+NB. The first span is a unital subring because S is additive; adding the ideal NB preserves this and ensures full rank. All L_i vanish on L; for n not in S at least one L_i(t^n) is nonzero. Therefore t^n belongs to L iff n in S. In any Z-basis of L the rational matrix A of multiplication by t has A^n integral iff t^n L is a subset of L, iff t^n is in L (use 1 in L and closure). Its eigenvalues are the distinct positive integers lambda_j because L spans B over Q and f splits simply. QED.

## 3. Exact infinite family with no nonconstant 3-term AP below the conductor

**Theorem 3.** For every integer k>=2 there is an explicit numerical semigroup S with dim_mat(S)=k+1 and no nonconstant three-term arithmetic progression in S intersect [0,F(S)]. Moreover the upper bound uses only k+2 residue-cutoff conditions, and can be realized with distinct positive integer eigenvalues.

**Construction.** Choose q>k and pairwise coprime odd integers p_1,...,p_k>2k all congruent to 1 modulo q. This does not require primes: recursively take p_i=1+2q M_i product_(j<i)p_j with sufficiently large positive M_i. Let P=product p_i, a_i=P/p_i, T=sum a_i, F=kP, M=F-T. In particular T<P/2, M>F/2, T<P. Define
```
S = {0} union {F - sum_(i in J) a_i : emptyset != J subseteq {1,...,k}}
        union [F+1,infinity).
```
All positive small members exceed F/2, so the sum of any two positive members exceeds F and belongs to S. They are all strictly below F, so F is exactly the Frobenius number. Theorem 1 gives dim_mat(S)>=k+1.

**Residue coordinates.** Modulo p_i every a_j for j!=i is zero, a_i is a unit, and F is zero. Consequently the reflected subset sums have residue 0 or -a_i (the latter iff i in the subset). Distinct subsets give distinct residue vectors. Conversely any n in [M,F] with n mod p_i in {0,-a_i} for every i determines a unique subset J via its nonzero coordinates. It shares all residues with F-sum_(i in J)a_i in [M,F]. Pairwise coprimality implies their difference is divisible by P; since the interval has length T<P, they are equal.

Now a three-term AP x<y<z in S intersect [0,F] cannot contain 0, as y>=M>F/2 would give z=2y>F. If x,y,z are all positive, they are in [M,F], and modulo each p_i they have residues in the two-element set {0,-a_i}. A nonconstant three-term AP in a two-element set of an odd cyclic group is impossible: if the endpoints agree then twice the middle equals twice that residue and 2 is invertible; if endpoints differ then either possible middle forces the two residues equal. Thus x,y,z agree modulo every p_i, and CRT uniqueness in this short interval forces x=y=z. Contradiction.

**Exact representation by k+2 residue-cutoff conditions.** Intersect the following sets (all have residue 0 allowed):
1. cutoff M and modulus M with R={0}, excluding every n with 0<n<M;
2. for each i=1,...,k, cutoff F+1, modulus p_i, R={0,-a_i mod p_i};
3. cutoff F+1, modulus q, R={0,1,...,k-1}.

Every member of S passes: a_i=1 mod q and F=k mod q, so every nonempty reflected subset has residue k-|J| in 0,...,k-1. Conversely 0 and n>F pass; positive n<M fail (1); for M<=n<=F, conditions (2) enforce an exact reflected subset sum by the previous paragraph. The empty subset gives F, which fails (3); all other subsets belong to S. Hence the intersection is exactly S. Each R has at most k members, since k>=2. Lemma 2 gives the upper bound k+1, matching Theorem 1. QED.

**Consequence.** The gap between the actual matricial dimension and every ordinary arithmetic-progression lower bound is unbounded, even for numerical semigroups having no nonconstant 3-term AP among small members. The progression bound is at most 3 throughout this family, whereas the dimension equals k+1. The proof constructs a monic split integer polynomial and an explicit finite-index order; it is not merely an unbounded lower-bound construction.

## 4. Formal evidence and scope

[MixedStep114.lean](../sims/MixedStep114.lean), exact Git blob `12f267a6ad6b3f3d8929046a629d23e4f25856f3`, passed the supplied Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`. Fourteen declarations audit the subset-sum cube and integer divisibility leading-term obstruction, the explicit example and absence of 3-step progression witnesses, the two-residue AP property for odd moduli (including composite moduli), pairwise-coprime product divisibility and CRT uniqueness in a short interval, and coordinate-selective and global subset-sum congruences. All printed axiom reports contain only propext, Classical.choice, Quot.sound or no axioms. The algebraic-integer extension of the operator identity, eigenvalue factorization/Cayley–Hamilton, Hensel root lifting and rational matrix/order bridges are rigorously provided above in prose, not claimed kernel-formalized in this standalone Lean file.

The source's progression criterion is recovered as an exact specialization. Focused searches of the matricial-dimension and matrix-power integrality literature found no prior statement of this mixed-step obstruction or exact progression-free arbitrary-dimension family; the priority assessment is bounded, not an exhaustive novelty guarantee. Independent review requested. No additional original-problem count.

## 5. Relation to still-open II Example 4.6

The original example S=<39,40,47> asks for an exact dimension (source interval 32 through 39; prior A95 maximal-dimension criterion improves 39 to 38). Its F is 389 and its only maximal gaps under adding semigroup members are 382 and 389. The mixed-step bound has not been shown to improve 32 here. Thus this example remains open in the dossier, and the new companion theorem must not be mistaken for its solution.
