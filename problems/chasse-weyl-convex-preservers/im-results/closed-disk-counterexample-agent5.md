# A closed-disk Weyl preserver with an exterior coefficient zero and no simple-Weyl factorization

Agent 5, 2026-12-12. Two complete candidate answers to problems in Chasse's 2011 dissertation, including a counterexample for the closed disk (not just an excluded-boundary issue).

## Sources and statements

Matthew N. Chasse, *Linear Preservers and Entire Functions with Restricted Zero Loci*, [KTH copy](https://people.kth.se/~chasse/dissertation.pdf), printed p.110, Conjecture 223: for a convex region Omega, if a finite differential operator T=sum_{k=0}^N Q_k(z)D^k preserves polynomials with all roots in Omega, then each Q_k has zeros only in Omega. This conjecture is also in the [Hawaii copy](https://math.hawaii.edu/home/talks/thesis.pdf), printed p.109, Conjecture 223.

The Hawaii copy has an additional Question 226 (same printed p.109): for a bounded convex region Omega, are there Weyl algebra P_Omega-preservers not expressible as a composition of simple Weyl P_Omega-preservers? A simple Weyl preserver is f -> D^k[p(z) f(z)] with p having all zeros in Omega. This question is absent from the KTH copy, which numbers a later integral-kernel question 226. The source copy and question wording are distinguished here. Definition 178 permits any Omega subset of C.

## Theorem

Let Omega be either the open or the closed unit disk, and let D denote differentiation. The finite Weyl operator
\[
 T=1+(2-z)D+9z^2D^2
\]
is a P_Omega-preserver. Its coefficient Q_1(z)=2-z has a zero at 2, outside even the closed unit disk. Moreover T is not a finite composition of simple Weyl P_Omega-preservers. This answers Conjecture 223 negatively, and Hawaii-copy Question 226 affirmatively, for both open and closed bounded convex disks.

### Disk preservation in all degrees

For any nonzero polynomial q of degree m>=1 whose roots r_j lie in the closed disk, and any |z|>1, we have
\[
 \operatorname{Re}\frac{z q'(z)}{q(z)}
 =\sum_{j=1}^m\operatorname{Re}\frac{1}{1-r_j/z}>\frac m2.
\]
Indeed for |u|<1,
\[
 \operatorname{Re}\frac1{1-u}-\frac12
 =\frac{1-|u|^2}{2|1-u|^2}>0 .
\]
Thus q' is nonzero at z and
\[
 |q(z)/q'(z)|<2|z|/m .\tag{1}
\]
If all roots are in the open disk, the same strict bound holds also at every |z|=1.

Now take a polynomial p of degree n>=2 with all roots in Omega. By Gauss–Lucas, its derivative p' also has all roots in Omega. (For the open disk, the finite convex hull of roots is contained in the open disk.) Therefore, outside Omega, p, p', p'' are all nonzero, and (1) applied to p and p' gives
\[
 \left|\frac{p}{z^2p''}\right|<\frac{4}{n(n-1)},\qquad
 \left|\frac{(2-z)p'}{z^2p''}\right|
 <\frac{2|2-z|}{(n-1)|z|}
 \le\frac{6}{n-1},
\]
using |z|>=1. The sum of the two right sides is at most 8, attained as a bound at n=2. Consequently
\[
 |p(z)+(2-z)p'(z)|<8|z^2p''(z)|<9|z^2p''(z)|.
\]
It follows from the reverse triangle inequality that T[p](z) is nonzero at every point outside Omega. In particular T[p] is not the zero polynomial and all its roots belong to Omega. For n=0, T[p]=p; for n=1, p=c(z-r), T[p]=c(2-r), a nonzero constant since |r|<=1. Thus the preserver assertion holds in every degree. Its coefficients are Q_0=1, Q_1=2-z, Q_2=9z^2, so the Q_1 zero violates Conjecture 223. The argument works for complex input polynomials, and a fortiori for real input polynomials.

### Nonfactorization

For a nonzero finite-order differential operator U=sum_{k<=s} A_k(z)D^k with A_s nonzero, its differential order is s and its leading differential coefficient is A_s. By Leibniz's rule, the order of the composition of two nonzero such operators is the sum of orders, and the leading coefficient is the product of their leading coefficients. More explicitly, in the composition of A_s D^s and B_t D^t, the only term of order s+t is A_s B_t D^{s+t}; differentiation of B_t and lower-order terms have strictly smaller orders. The product A_s B_t is nonzero in C[z].

The simple operator D^k M_p, where M_p denotes multiplication by p, has leading coefficient p and order k. Suppose T were a composition of finitely many nonzero simple operators D^{k_j}M_{p_j}. Comparing highest order and its coefficient gives sum_j k_j=2 and
\[
 \prod_j p_j(z)=9z^2 .
\]
Every factor p_j must then be a nonzero scalar multiple of a monomial (its roots, if any, can only be 0). Hence each D^{k_j}M_{p_j} sends every monomial to a scalar multiple of a monomial or to zero. A composition retains that property. But
\[
 T[z^2]=17z^2+4z ,
\]
which is not a monomial. This contradiction proves that T admits no such composition, even without requiring the p_j roots in Omega. Thus it is an especially strong witness for the additional Hawaii-copy Question 226.

## Generalization

For any real A>1 and M>2A+4, T_{A,M}=1+(A-z)D+M z^2D^2 has both properties, by the same inequalities with bound 2+2(A+1) at n=2. Its value at z^2 is (2M-1)z^2+2Az, so the nonfactorization proof still works. Affine change of variables yields a family for every open or closed nondegenerate disk. The original question asking existence on a bounded convex region is thereby answered without a claim about arbitrary nondisk regions.

## Relation to previous literature and scope

The standard Gauss–Lucas theorem and elementary logarithmic derivative bound establish all degrees at once; no finite-degree computational extrapolation is used. Alexandersson–Branden–Shapiro, *An inverse problem in Polya–Schur theory I*, Rev. Mat. Iberoam. 41 (2025), 1863–1896, [DOI](https://doi.org/10.4171/RMI/1563), study closed invariant sets and show in Theorem 2.2(3) that every such set contains the zeros of the highest derivative coefficient. Their result is consistent with the present example, where the leading coefficient has only the zero 0; it does not assert the corresponding conclusion for every lower coefficient. The elementary boundary derivative D[(z-a)p] with a on the boundary of an open disk is a weaker counterexample, but the present construction excludes any ambiguity about open vs. closed regions.

Scoped searches for the two original dissertation questions, simple Weyl preservers, and related differential invariant sets did not locate this counterexample or a precise prior resolution. Independent source/priority and mathematical reviews are still required. Primary indexed text was readable; screenshot extraction failed. The Hawaii-copy extra question should be counted as a separate original only if reviewers accept that source version; its integral-kernel question is differently numbered and is not addressed here.
