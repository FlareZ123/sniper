# Subquadratic all-modulus bound by character avoidance and tensorized expansion

Agent 137, 2026-12-14. Author-level analytic result; independent mathematical and priority reviews pending. No new solved original count.

**Superseded in strength:** the [subsequent maximal-constant-coefficient argument](prime-power-and-linear-bound-agent137.md) proves a linear rank bound for every modulus and the sharp prime-power formula. The original argument below is retained for its independent structural ingredients.

## Statement

For n>1 and r>=1, let L = r log_2(n), alpha = 1-1/n, c = log(2)/(-log(alpha)), and k0 = floor(log(L)/(-log(alpha)))+1. In particular alpha^k0 L < 1. Then

    w_r(n) <= floor((2 k0 + c) L) + 1.

Thus for each fixed modulus n, w_r(n)=O_n(r log(2r)). This improves the explicitly quadratic upper bound n ceil(r log_2 n)(ceil(r log_2 n)+1)+1 in Theorem 1.3 of Li--Ling--Sun--Zhu [arXiv:2610.19965v1](https://arxiv.org/abs/2610.19965v1); the conjectural sharp bound remains 2r(n-1)+1. A scoped search for improvements on 2026-12-14 did not locate an intervening subquadratic bound. No claim of exhaustive external priority review.

The proof works for arbitrary composite n as well as primes. It combines three elementary mechanisms with the standard matroid union theorem: an inductive group-character obstruction to a collision-free subset-sum section; tensorized set expansion for a generating list; and simultaneous base packing for all primary reductions of an arbitrary finite abelian subgroup.

## 1. Character avoidance for collision-free sections

Let G=(Z/n^2)^r, H=(Z/n)^r, pi:G -> H reduction. The homomorphism a -> n*lift(a) identifies H with nG. Write a_i=pi(y_i), with a_i nonzero. A list Y is collision-free if any two occurrence subsets with equal residue sum have equal lift sum. Equivalently pi is injective on its subset-sum set in G. The property is hereditary under taking sublists.

Lemma 1. If all a_i lie in a subgroup U<=H and Y is collision-free, then for any n-th roots of unity xi_i there is a complex character chi of U such that chi(a_i) != xi_i for every i.

Proof by induction on |U|. For U={0} there are no terms, and the conclusion is vacuous. Suppose no avoiding character exists. In the complex group algebra C[G] consider

    F = product_i ([y_i] - xi_i [0]).

Its support is contained in the subset-sum set of Y. Its projection to C[U] evaluates to zero at every character of U by the presumed cover, and is therefore zero by character orthogonality. Since the projection is injective on its support, F itself is zero.

Choose a nontrivial character t of U. By the isomorphism H -> nG, t is a character of n*lift(U); extend this character to a character psi of G. (Every character of a subgroup of a finite abelian group extends, by the elementary cyclic-extension argument.) Then psi(y_i)^n=t(a_i). Let U0=ker(t), a proper subgroup of U. For i with a_i outside U0, psi(y_i)^n!=1, so psi(y_i) cannot equal xi_i. For the sublist in U0, the ratios xi_i/psi(y_i) are n-th roots. The sublist is collision-free, so induction gives a character chi0 of U0 avoiding all those ratios. Extend chi0 to H. The character psi'(g)=psi(g) chi0(pi(g)) still has psi'(y_i)^n=t(a_i), since H has exponent dividing n; for i inside U0 it avoids xi_i by construction. Thus evaluation of F at psi' is a product of nonzero complex numbers, contrary to F=0. QED.

Corollary 2. Let d_i be the order of a_i in U. Then

    |U| product_i (1-1/d_i) >= 1,
    |Y| <= log(|U|)/(-log(1-1/n)) = c log_2 |U|.

Indeed independently choose xi_i uniformly from the d_i-th roots. Every character chi of U avoids the chosen xi_i with probability product_i(1-1/d_i), because chi(a_i) is a d_i-th root. Lemma 1 gives at least one avoiding character for every choice, so its expected count is at least one. Each d_i<=n gives the weaker length bound. This proof includes nonprimitive terms modulo composite n and uses the order of their actual residue, not an assumed prime-order reduction.

Lemma 3. If S=X disjoint union Y is w-bad, all its residues lie in U, and X has full residue subset-sum coverage of U, then Y is collision-free. Given equal-residue subsets P,Q of Y with residue a, add the same subset C of X of residue -a to both. Badness forces both resulting lifts to be zero, hence the lifts of P and Q equal. This applies to empty subsets as well, whose sum is already zero.

## 2. Tensorized generating-list expansion

For any finite abelian U of exponent dividing n, write mu(A)=|A|/|U|. If B is a finite list generating U and Sigma(B) its subset-sum set including zero, then for any nonempty A,

    mu(A+Sigma(B)) >= mu(A)^alpha.

To prove this, use the surjective homomorphism phi:(Z/n)^s -> U from the coordinate vectors to the s terms of B. The preimage of A+Sigma(B) equals phi^{-1}(A)+{0,1}^s: if phi(z)=a+phi(b) with b Boolean, then z-b is in phi^{-1}(A), and the reverse inclusion is immediate. Uniform measure is preserved by preimage because phi has constant-size fibers. It therefore suffices to prove the inequality on the product of s copies of Z/n.

For a nonempty one-coordinate set of size j<n, adding {0,1} increases cardinality by at least one: otherwise it is invariant under translation by 1, hence is the entire cycle. The normalized growth satisfies

    (j+1)/n >= (j/n)^alpha,

since (1+1/j)^n >= 1+n/j >= n/j by Bernoulli's inequality. For the whole cycle and the empty set the analogous inequality holds with equality.

Here is a general tensorization proof, avoiding any assumption about the shapes of the fibers. Suppose the neighborhood operators in two finite uniform spaces P,Q each satisfy mu(N A)>=mu(A)^alpha, including the empty set. For A subset P x Q first expand P-fibers, obtaining D, and then expand Q-fibers, obtaining E. Write A_y,D_y for P-fibers and D^x for Q-fibers. Set b=1/alpha>1. Applying Q expansion and Minkowski's inequality in L^b(Q) to the functions 1_D(x,.) gives

    mu(E) >= E_x [ mu_Q(D^x)^alpha ]
          = E_x ||1_D(x,.)||_{L^b(Q)}
         >= ||E_x 1_D(x,.)||_{L^b(Q)}
          = ( E_y mu_P(D_y)^b )^(1/b)
         >= ( E_y mu_P(A_y) )^alpha
          = mu(A)^alpha.

The last inequality uses P expansion on every fiber. Induct on the number of cyclic factors. Expanding one coordinate at a time gives exactly addition of the whole Boolean cube. This proves the claimed generating-list expansion.

Consequently any k0 disjoint generating lists of U have a combined subset-sum set of density at least |U|^{-alpha^k0}, by starting from {0}. Since log_2|U|<=L and alpha^k0 L<1, this density is >1/2. Two disjoint groups of k0 generating lists have sumsets A,B each of size >|U|/2. For every a in U the sets A and a-B intersect; hence A+B=U. Therefore 2k0 generating lists suffice for full coverage.

The logarithmic generating-set coverage statement is prior: Lev, Muzychuk and Pinchasi, [Additive bases in Abelian groups](https://arxiv.org/abs/0812.2613) (2008), Theorem 1, prove coverage for k>2n ln log_2|U| generating sets. The tensor proof above independently supplies the required quantitative expansion and does not rely on a prime-field additive-basis conjecture.

## 3. Simultaneous primary matroid packing

Let C=2k0+c. Suppose an admissible w-bad list S in G has |S|> C L. For each subgroup V<=H let S_V consist of the positions projecting into V. Choose a subgroup U minimal by inclusion with |S_U|>C log_2|U|. Such a subgroup exists since H qualifies. U is nontrivial by admissibility, and the residues of S_U generate U: otherwise the subgroup generated by them is smaller and also violates the bound. Let E be its ground set of positions.

For each prime p dividing |U| define the linear matroid M_p on E obtained from the images in U/pU, an F_p vector space of dimension d_p. Its rank is d_p by generation. We use 2k0 copies of each of these matroids, all on the same position set. They need not be the same matroid for different primes. The matroid union theorem for a family of matroids says the maximum size of a union of disjoint independent sets (one per matroid) is

    min_{R subset E} ( |E minus R| + 2k0 sum_p rank_p(R) ).

For a given R let V be the subgroup generated by its residues. The quotient U/V has p-rank d_p-rank_p(R), because (U/V)/p(U/V)=U/(V+pU). Consequently

    log_2 |U:V| >= sum_p (d_p-rank_p(R)),

by the factorization of the finite quotient order. If V<U then minimality of U gives

    |E minus R| >= |S_U|-|S_V|
                   > C log_2|U:V|
                   >= 2k0 sum_p (d_p-rank_p(R)).

If V=U all deficiencies vanish and the needed non-strict inequality is automatic. Thus the union formula attains the sum of the ranks, and we get 2k0 pairwise disjoint bases for each prime, all of these sets disjoint even across distinct primes.

For each j=1,...,2k0 combine one of the bases for each p into a generating list B_j for U: its images span U/pU for each p, which implies generation because a nontrivial quotient would have a nontrivial mod-p quotient for some prime divisor. Each list has size sum_p d_p<=log_2|U|. Their union X is a residue subset-sum cover of U by Section 2, using at most 2k0 log_2|U| positions.

Let Y=S_U minus X. It has length strictly greater than c log_2|U|. By Lemma 3 it is collision-free, contrary to Corollary 2. This excludes every w-bad sequence of length floor(C L)+1. Since C=O_n(log(2r)) and L=O_n(r), the claimed theorem follows. QED.

## 4. Limits and stronger directions

- The rank-uniform exact ternary result is sharper and proved separately in [the equality manuscript](ternary-all-ranks-agent137.md). The present proof does not use it, Yu's theorem, or the rank-two prime classification.
- The weighted bound |U| product_i(1-1/d_i)>=1 is a useful necessary condition for any collision-free complementary list, independent of prime-power factorization. The character induction is crucial: a direct lift of a private point of an affine hyperplane cover need not avoid the other lifted hyperplanes.
- For prime p, the same method can use ordinary matroid base packing and the sharper dimension cost r instead of log_2 |U| for each generating list. The classical additive-basis theorem also supplies the prime-field logarithmic cover bound. A constant number of generating bases for every fixed prime would improve this method to O_p(r) (still not the exact conjectural coefficient).
- The argument proves an unconditional all-modulus improvement in rank growth, not the exact all-rank or rank-two conjecture. Independent review of the heterogeneous matroid union application, the character induction, and the tensor inequality is requested.
