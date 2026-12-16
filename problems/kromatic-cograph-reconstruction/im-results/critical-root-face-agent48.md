# Critical-root Newton faces for arbitrary disconnected graphs

Agent 48, 2026-12-01. Analytic companion to Samanta (September 2026), Conjecture 9.2; independent review and comprehensive priority assessment pending. No new original-problem count. This gives unrestricted component shapes, beyond the clique-union and maximum-stable-set-density results.

## 1. Statements

For a nonempty finite simple graph X, write I_X(q) for its independence polynomial and J_X for the join polynomial defined in the problem README. Let tau(X)>0 be the least positive t for which I_Y(-t)=0 for some nonempty induced subgraph Y of X.

Let G be disconnected, tau=min tau(C_i) over its connected components, r the number attaining this minimum, C the union of those r critical components, and D the union of all other components (possibly empty).

**Theorem A (three critical components).** If r>=3, J_G is absolutely irreducible, with no density, gcd, size, or cograph assumptions.

**Theorem B (two critical components).** If r=2, put g=gcd of the nonconstant coefficients of I_C. Then J_G is absolutely irreducible whenever J_D is not a perfect p-th power for any prime p dividing g. It is irreducible over Q whenever J_D is not a perfect p-th power for any odd prime p dividing g. These criteria are exact for the critical-root face used below, not asserted necessary for J_G. Set J_empty=1.
In particular:
- if g=1, absolute irreducibility; if g is a power of 2, rational irreducibility;
- if D has at least two connected components, absolute irreducibility regardless of g;
- if gcd(g, |V(D)|)=1, absolute irreducibility (D nonempty);
- if the gcd of the nonconstant coefficients of I_G is 1, absolute irreducibility; if that gcd is a power of 2, rational irreducibility.

Together A/B prove absolute irreducibility for every graph with at least four connected components whenever at least two components attain the smallest negative independence-root modulus. They also prove it for every union of at least three copies of any fixed connected graph, even if its maximum-set incidences are highly nonuniform.

**Theorem C (unique critical clique).** Suppose r=1 and the critical component is K_s, with D nonempty (so tau(D)>1/s). Then the full exponent and origin alone form an exposed edge of the Newton polytope of J_G. Consequently J_G is absolutely irreducible if gcd(s, gcd(nonconstant coefficients of I_D))=1, and rationally irreducible if this gcd is a power of 2. This removes the maximum-set-union restriction in the earlier clique padding theorem in the unique-critical-clique case.

All statements hold for arbitrary finite simple graphs, not just cographs.

## 2. Elementary critical-root and derivative lemma

There are finitely many induced subgraphs, all independence polynomials equal 1 at zero, and any singleton has root -1. Thus tau(X) exists in (0,1]. All induced independence values at -tau(X) are nonnegative by continuity.

If X is connected, only the full vertex set has zero value at -tau(X). To prove this, choose a minimal induced vertex set S with zero value. Every proper induced subset of S has positive value there. If S is proper in X, connectedness supplies a vertex v outside S adjacent to some vertex of S. The deletion recurrence
I_(S+v)(-tau)=I_S(-tau)-tau I_(S minus N(v))(-tau)
is then strictly negative, impossible by minimality of tau(X). Thus S is all of X. Any other zero set would contain a minimal one, proving uniqueness. Moreover I_X'(-tau)=sum_v I_(X minus N[v])(-tau)>0, so its root is simple.

At the fixed tau(G)=min_i tau(C_i), all induced values are nonnegative and equal zero exactly when the subset includes at least one full critical component. For an induced S, let c(S) be the number of such fully included components, and a(S)=alpha(G[S]). For every integer k>=1, the derivative identity is
\[
I_{G[S]}^{(k)}(-\tau)
=k!\sum_{\substack{T\subseteq S\\T\text{ independent},\ |T|=k}}
 I_{G[S\setminus N[T]]}(-\tau).
\]
This follows by counting pairs of an independent set and a marked k-subset. Every summand is nonnegative. It is positive iff the deleted closed neighborhoods hit every full critical component. Such an independent k-set T exists exactly when k>=c(S) and k<=a(S): choose one vertex from each of the c(S) critical components as part of a maximum independent set (take one maximum independent set per component), and extend to size k. Therefore the exact sign rule is
\[
I_{G[S]}^{(k)}(-\tau)>0 \quad\Longleftrightarrow\quad c(S)\le k\le a(S),
\]
and the derivative is zero otherwise. This includes empty S.

For any k0 with 1<=k0<r, minimize successively the linear functionals on the exponent profile P(q)=I_{G[S]}(q)-1 given by derivatives of orders k0,k0+1,...,r-1 at -tau. All these functionals are nonnegative; all attain zero at the empty and full sets. The joint zero face is exactly
\[
\{S:\ a(S)<k_0\}\ \cup\ \{S:\ C\subseteq S\}.
\]
Indeed if a(S)>=k0 and c(S)<r, take k=max(k0,c(S))<=min(a(S),r-1). The derivative is positive. Conversely the stated sets have all the selected derivatives zero. The sum of the nonnegative functionals exposes precisely this face, so no infinitesimal lexicographic argument is needed.

## 3. Transfer of an irreducible full-order face

Use exponent lattice L=q Z[q]_(<=alpha(G)); exponent p means monomial z^p in the join variables. In any factorization J_G=AB over a field, J_G(0,z_2,...)=1, so every nonconstant factor has positive z_1-degree, and constant terms are nonzero. An exposed face containing origin and the full exponent has total z_1-degree n=|V(G)|. Face polynomials of factors multiply to that of J_G. Since all exponents are nonnegative, the origin must be present in both face polynomials. If the face polynomial of J_G is irreducible in the Laurent ring, one factor face is a Laurent monomial, hence constant because it contains origin. The other face contains z_1-degree n. Additivity of z_1-degrees forces the first whole factor independent of z_1 and thus constant. So any Laurent-irreducible face containing origin and the full exponent proves irreducibility of J_G.

## 4. Proof of Theorem A

Take k0=2, possible for r>=3. The low-alpha subsets are exactly the cliques of G, including empty. They are disjoint from the subsets containing C because alpha(C)>=r>=3. With u=z_1 the face is
\[
F=Q(u)+z^{I_C-1}J_D\bigl(z^{qI_C},z^{q^2I_C},\ldots,z^{q^{\alpha(D)}I_C}\bigr),
\qquad Q(u)=I_{\overline G}(u).
\]
Indeed I_{G[C+S]}=I_C I_{D[S]}. Since G is disconnected, its complement is connected. Section 2 applied to the complement shows Q has a simple nonzero negative real root u_0.

Let W be the rational span of the exponent q (of u) and all vectors b_j=q^j I_C, 1<=j<=alpha(D). These vectors are linearly independent: a nonzero polynomial I_C times a polynomial divisible by q cannot be a multiple of q, by degrees. Also a=I_C-1 is not in W, since I_C-1=cq+I_C P would imply I_C(1-P)=1+cq, impossible because deg I_C>=3 and P(0)=0. The saturated lattice W cap L is primitive (the quotient is torsion-free); choose a lattice basis of it containing q, which is primitive, and extend to a basis of L. In the quotient choose a primitive basis direction along the nonzero class of a. A unimodular monomial change therefore writes F as
\[
Q(u)+t^d R(u,y_1,\ldots,y_h),\qquad d>=1,
\]
with R a Laurent monomial times the transformed J_D, independent of t and any unused complement variables.

For every u_0!=0, R(u_0,y) is not zero as a Laurent polynomial: the b_j span has zero intersection with Q q, so distinct exponent profiles of J_D have distinct projections modulo q. Thus distinct transformed monomials remain distinct after specializing u, and every coefficient is multiplied by a nonzero scalar. The Laurent monomial prefactor does not affect nonvanishing. As Q(0)=1, all roots of Q are nonzero, proving gcd(Q,R)=1 in the Laurent coefficient ring.

Over the rational function field in the coefficient variables over C, the discrete valuation at u-u_0 has valuation one on Q/R. Hence t^d+Q/R is Eisenstein at that valuation and irreducible. Gauss's lemma, using gcd(Q,R)=1, gives Laurent irreducibility of F. It includes the full exponent and origin, so Section 3 concludes.

## 5. Proof of Theorem B and exact face classification

Take k0=1 (r>=2); then the face is
\[
F_1=1+z^{a}J_D(z^{b_1},\ldots,z^{b_{\alpha(D)}}),
\quad a=I_C-1,\ b_j=q^j I_C.
\]
Let L_D=q Z[q]_(<=alpha(D)). The b_j lattice B=I_C L_D is primitive in L: the b_j, followed by standard vectors q^(alpha(D)+1),...,q^alpha(G), form a triangular integer basis with diagonal 1, because I_C(0)=1. The class of a modulo B is nonzero (I_C(1-P)=1 impossible). Choose a unimodular basis in the quotient such that a has class d times a primitive vector, d>=1. In the resulting Laurent coordinates the face becomes
\[
1+t^d y^A J_D(y).
\]
The remaining complement variables are absent.

A prime p divides d iff a modulo p belongs to the span of b_j modulo p, equivalent to I_C(1-P)=1 in F_p[q] for some P of zero constant term. Since units in F_p[q] are constants and I_C has constant 1, this is equivalent to I_C=1 mod p, or p|g. When p|d, a is divisible by p in L, so the vector A is also divisible by p in the chosen lattice basis. Thus for each such p, y^A J_D(y) is a perfect p-th power in C(y) iff J_D is. A rational-function p-th root of J_D must be polynomial by UFD, and its constant can be normalized to 1; the normalized p-th root is unique as a formal power series, with rational coefficients if J_D has rational coefficients. Consequently being a perfect p-th power is independent of whether the coefficient field is C or Q.

The Vahlen-Capelli binomial criterion (characteristic zero; see Theorem 8.1 of [Abbott, *Bounds on factors in Z[x]*, arXiv:0904.3057](https://arxiv.org/abs/0904.3057)) says t^d-b is irreducible iff b is not a p-th power for each prime p|d and, if 4|d, b is not -4 times a fourth power. Apply it after inverting t or scaling the leading coefficient, to t^d+ y^A J_D(y). Over C the criterion is exactly the absence of the indicated p-th powers (the extra fourth-power case is already excluded by p=2). Over Q, -y^A J_D(y) is not a square: evaluate at positive real variables where a proposed rational square is defined; the left side is negative. The exceptional fourth-power condition is also impossible: if y^A J_D(y)=4h^4, then h is Laurent by UFD, and the coefficient of an extreme monomial corresponding to the constant of J_D is 1. Its counterpart in 4h^4 is 4c^4 for rational c, impossible. (Select a generic positive linear weight on the y-variables to expose the constant of J_D.) Odd primes give exactly the asserted criterion. The unused independent variables do not change powers or irreducibility. The polynomial is primitive since one coefficient is 1, so this is also the Laurent factorization criterion for F_1.

Apply Section 3 to the irreducible cases. If D is disconnected, J_D cannot be any perfect power: specializing all z_j=0 for j>=2 gives the clique polynomial I_(complement D)(z_1), which has a simple negative root by Section 2 and connectedness of the complement. If |V(D)| is not divisible by p, the z_1-degree excludes a p-th power. If J_D is a p-th power, its unique highest-z_1 monomial has every exponent divisible by p, so I_D=1 mod p. Finally I_G=I_C I_D, hence I_G=1 mod p iff both I_C and I_D equal 1 mod p. This proves all stated corollaries.

The exact face criterion can fail: for example C=two K_6 components and D=K_3, the odd-prime obstruction at p=3 is genuine for this face. It does NOT imply reducibility of J_G; indeed that graph is a three-clique union already covered by Agent 6.

## 6. Proof of Theorem C

Here tau=1/s and all induced independence values in D are positive. Write A=I_D(-tau), so 0<A<1. Adding a vertex to any proper subset of D strictly decreases its value at -tau by the deletion recurrence (the subtracted factor is positive). Every induced value lies in [A,1], with equality A only for the full set, and 1 only for empty.

For an induced subset S of D let B=I_S(-tau), B'=I_S'(-tau), and choose j vertices of the critical clique. Its independence polynomial is (1+jq)I_S(q). The linear weight on exponent profiles
\[
L(P)=P'(-\tau)+sA P(-\tau)
\]
has value
\[
jB+(1-j/s)B'+sA((1-j/s)B-1),
\]
affine in j. At j=s it equals s(B-A)>=0, zero exactly when S=D. At j=0 it equals B'-sA(1-B). If S is nonempty, every term in the derivative sum B'=sum_v I_(S minus N[v])(-tau) is strictly greater than A, since the argument is a proper induced subset of D. Also 1-B<=|S|/s by telescoping the deletion recurrence, whose subtracted induced values are at most 1. Thus B'-sA(1-B)>0 for nonempty S. At empty S the j=0 weight is zero. All intermediate j have positive weight, since no S makes both endpoints zero.

Consequently precisely empty and full G lie in the exposed face, which is the binomial 1+z^(I_G-1). Its exponent gcd has prime divisors exactly those common to s and the nonconstant coefficient gcd of I_D, by reducing (1+sq) I_D modulo each prime. If primitive the Laurent binomial is absolutely irreducible; if gcd a power of two it is irreducible over Q by cyclotomic irreducibility. Section 3 gives the claim.

## 7. Exact checks and scope

[Replay](../sims/check-critical-root-face-agent48.py) checks 44 labelled connected bases through order four, r=2,3,4 repetitions with possible noncritical singleton/clique additions, 108,533 exact algebraic derivative sign checks using rational isolating intervals and polynomial remainders, and 2,000 integer quotient-lattice tests. These are regressions; the proofs are analytic. The unique-critical-clique result uses an elementary strict inequality, not a census.

The critical-root method does not handle every disconnected graph: if a unique critical component is not a clique, the analogous first-derivative weight may have negative values (e.g. the star K_(1,3) plus an isolate). If exactly two critical components and the face's perfect-power criterion fails, other faces or local arithmetic are needed. Neither unrestricted original cograph conjecture is claimed solved. The earlier uniform padding and complete clique-union results remain valid, and Theorem A extends their structural scope without a density hypothesis. 
