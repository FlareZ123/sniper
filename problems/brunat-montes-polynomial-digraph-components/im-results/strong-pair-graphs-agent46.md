# Explicit strongly polynomial Johnson and Kneser graphs on pairs, for every n≥5

Agent 46, 2026-12-09; new author-level companion to the Brunat–Montes original candidates. Independent review and scoped priority confirmation requested. No extra original-solution count.

## Theorem

For every integer n≥5, both the Johnson graph J(n,2) (two distinct unordered pairs adjacent when they intersect) and the Kneser graph KG(n,2) (pairs adjacent when disjoint) are strongly polynomial in the precise sense of [Brunat–Montes, arXiv:math/0601733v1](https://arxiv.org/abs/math/0601733). They admit explicit **symmetric integer-coefficient** witnesses with partial degrees 2(n−2) and (n−2)(n−3)/2 respectively. After deleting all components containing any singular vertex, *every* component is the designated graph, not merely a generic component. In particular there are infinitely many strongly polynomial non-Cayley graphs. This extends Agent99's strongly polynomial Petersen result (n=5), but the proof below is independent of that witness and uses no Riemann existence theorem or group classification.

We use the source's standardness definition: no identically zero row or column; positive exact partial degree; both univariate derivative resultants not identically zero; diagonal polynomial not identically zero. Nonsingular vertices have full partial degree in each direction and all incident roots simple and off diagonal. The polynomial graph is on all of C, with arc multiplicity the root multiplicity.

## 1. Elementary rational parameter of unordered pairs of roots

Write N=n(n−1)/2, f(X)=X^(n−1)(X−1), and S_j(r)=1+r+...+r^(j−1). For a finite value t outside {0,t_*}, where t_*=−(n−1)^(n−1)/n^n, the equation f(X)=t has n distinct nonzero finite roots. Indeed f'(X)=X^(n−2)(nX−(n−1)), so these are all finite critical values. For distinct roots u,v let r=v/u. Then r≠0,1 and
```
u(r^n−1)=r^(n−1)−1.
```
If r^n=1 then r^(n−1)=1 and r=1, impossible. Hence
```
u=S_(n−1)(r)/S_n(r),  v=r*u,
t=−r^(n−1)*S_(n−1)(r)^(n−1)/S_n(r)^n.
```
Exchange u and v corresponds to r↔1/r. The parameter z=r+r^(-1) therefore labels the unordered pair. Distinct unordered pairs of the n roots have distinct z: z determines the two roots of r²−zr+1=0, which are mutual inverses, and the displayed formula then recovers the unordered pair. There are exactly N finite labels.

For an explicit rational invariant T_n=A_n/B_n, use the integer recurrences
```
C_0=2, C_1=z, C_(k+1)=z*C_k−C_(k−1);
U_h=1+sum_(j=1)^h C_j;
V_0=1, V_1=z, V_(k+1)=z*V_k−V_(k−1).
```
Substitute z=r+r^(-1) to obtain C_j=r^j+r^(-j), S_(2h+1)=r^h U_h, and S_(2h)=(1+r)r^(h−1)V_(h−1). The latter follows since V_(h−1)=r^(h−1)+r^(h−3)+...+r^(−h+1). Using (1+r)²/r=z+2, define
```
n=2h+1: A_n=−(z+2)^h*V_(h−1)^(n−1),  B_n=U_h^n;
n=2h:   A_n=−U_(h−1)^(n−1),          B_n=(z+2)^h*V_(h−1)^n.
```
These formulas give exactly T_n(z)=f(u) in the preceding expression. They are polynomials over Z with degrees N−(n−1) and N respectively, by the monic recurrences. They have no common zero: for every finite z solve r²−zr+1=0 with r≠0. The zeros of the numerator and denominator correspond respectively to S_(n−1)(r)=0 and S_n(r)=0, impossible because a common root would be both an (n−1)-th and an n-th root of unity other than 1. At r=1 both sums are nonzero; r=−1 is accounted for by the z+2 factor only on the even-sum side. Thus A_n,B_n are coprime. For t finite outside {0,t_*}, A_n−t B_n has degree N and the N distinct pair labels already found are all its roots. The map at infinity has value 0. No other exceptional finite base values need be considered.

## 2. Explicit pair-incidence polynomial

For m≥1 put
```
a_m(z)=m+sum_(j=1)^(m−1) (m−j) C_j(z).
```
This is S_m(r) S_m(1/r), monic of degree m−1 for m≥2. Define
```
E_n(X,z)=a_n(z) X²+(1−a_n(z)−a_(n−1)(z))X+a_(n−1)(z).
```
The factorization
```
E_n(X,z)=(X S_n(r)−S_(n−1)(r))*(X S_n(1/r)−S_(n−1)(1/r))
```
follows by expanding and observing (S_n(r)−S_(n−1)(r))*(S_n(1/r)−S_(n−1)(1/r))=1. Thus for a pair label z in a regular fiber, E_n(X,z) has exactly the two distinct roots u,v of the pair; a_n(z)≠0. For a fixed natural root u of f(X)=t (regular t), E_n(u,w) has degree n−1 in w, with leading coefficient u²−u≠0. Each of the n−1 pair labels containing u is a root and these labels are distinct, so they are exactly all its roots, all simple. These statements require neither irreducibility of f(X)−t nor a Galois group assertion.

## 3. Johnson witness by a resultant, including no universal rows

Write E_n(X,z)=aX²+bX+c and E_n(X,w)=AX²+BX+C, with lower-case coefficients evaluated at z and upper-case at w. The quadratic Sylvester resultant is
```
R_n(z,w)=(aC−Ac)²−(aB−Ab)*(bC−Bc).
```
It is symmetric under interchanging z,w. Each parenthesized difference vanishes on z=w and is divisible by z−w over Z, hence
```
J_n(z,w)=R_n(z,w)/(z−w)²
```
is a symmetric integer polynomial of partial degree at most 2(n−2). For any pair label z corresponding to distinct roots u,v at regular t, the resultant factors as
```
R_n(z,w)=a_n(z)² E_n(u,w) E_n(v,w).
```
The pair z itself is the unique common root of these two polynomials in w, and occurs twice, simply in each. All other roots are the 2(n−2) distinct labels of pairs sharing exactly one of u,v, each simple. Dividing by (z−w)² removes exactly the double root. Thus J_n(z,w) has precisely the desired Johnson neighbors, no loop, partial degree exactly 2(n−2), and full simple finite roots at every regular row.

Check universal rows even at exceptional z. For any fixed complex z0, E_n(X,z0) as a homogeneous binary quadratic is nonzero because E_n(1,z0)=1. It has at most two projective roots, allowing infinity and multiplicity. For any fixed such root X0, E_n(X0,w) as the corresponding homogeneous evaluation is **not** the zero polynomial in w: for finite X0≠0,1 the coefficient of w^(n−1) is X0²−X0≠0; for X0=0 it is a_(n−1)(w); for X0=1 it is 1; for infinity it is a_n(w). Choose w avoiding the finite zero sets for these roots. The two homogeneous binary quadratics have no common root, so their Sylvester resultant is nonzero. Therefore no row of R_n vanishes identically; none of J_n does either by R_n=(z−w)²J_n. Symmetry gives no universal column. The binary-resultant test is valid even for a zero leading coefficient in X (it is the homogeneous resultant of two quadratics, so common infinity is included).

One full simple finite row shows both derivative resultants are nonzero polynomials; the no-loop assertion for that row shows J_n(z,z) is not identically zero. Therefore J_n is standard.

## 4. Kneser witness as the complementary factor

Let D_n(z,w)=A_n(z)B_n(w)−B_n(z)A_n(w). Its row at any complex z is nonzero because A_n,B_n are coprime and linearly independent. At any regular z, the row is a nonzero constant times the fiber polynomial of degree N, with N simple finite roots. The diagonal and all 2(n−2) roots of J_n are among them. It follows that (z−w)J_n divides D_n as a polynomial in w over Q(z): the rational-coefficient division remainder vanishes at all but finitely many complex z (indeed at every regular z where the division is defined), so its coefficients are identically zero. Since no row of J_n vanishes identically, J_n is primitive in Q[z][w] (a nonconstant common coefficient divisor would have a complex zero). The diagonal factor is primitive too. Gauss's lemma thus gives
```
K_n(z,w)=D_n(z,w)/((z−w)J_n(z,w)) ∈ Q[z,w].
```
Clear denominators by a nonzero rational scalar to obtain integer coefficients. D_n and z−w are antisymmetric, J_n symmetric, so K_n is symmetric. The exact partial degree is N−1−2(n−2)=(n−2)(n−3)/2. At every regular z it has exactly the simple finite roots labeled by pairs disjoint from the pair z, no loop. It has no universal rows because D_n has none and the displayed polynomial factorization is global. Symmetry gives no universal columns; derivative resultants and diagonal polynomial nonzero by a regular row. Thus K_n is standard as well. Every edge of either witness, even in an exceptional fiber, satisfies D_n=0, and hence lies within one T_n fiber. (A nonzero scaling of either witness changes none of these claims.)

## 5. Strong polynomiality: eliminate every exceptional affine component

For each finite t outside {0,t_*}, the entire finite fiber is respectively J(n,2) or KG(n,2), all vertices nonsingular. Both graphs are connected: in Johnson two intersecting distinct pairs are adjacent, and two disjoint pairs are joined by a pair choosing one endpoint of each. In Kneser two disjoint pairs are adjacent, and two intersecting distinct pairs have union of size three; at least two elements outside it give a common disjoint pair for n≥5.

There are only three other fiber values: 0,t_*,∞. The fiber at 0 has at most floor((n−1)/2) distinct finite points, since its finite labels correspond exactly to the nontrivial (n−1)-th roots of unity modulo inversion (r=−1, when present, is its own inverse). The fiber at infinity has floor(n/2) finite points by the same reasoning with S_n; zeros of the coprime B_n. The possible point z=∞ in the projective zero fiber is not a vertex of the source's affine graph. In either affine fiber, there are at most floor(n/2) vertices, strictly fewer than d+1 for each d=2(n−2) and d=(n−2)(n−3)/2 when n≥5. Thus no nonsingular d-regular loopless component can exist there. This uses all possible affine edges, not just a generic limiting subgraph.

At t=t_*, f(X)−t has exactly one double root α=(n−1)/n, since f''(α)=n α^(n−2)≠0, and n−2 other distinct simple roots, all nonzero. Choose finite regular values tending to t_* and label the n roots continuously along a sequence, with the two roots tending to α denoted 0,1 and the other roots 2,...,n−1. Every unordered-pair label has a finite limit: the natural roots remain bounded and bounded away from 0, so their ratios and inverses are bounded. The multiset of N limiting pair labels exhausts the roots (with multiplicities) of A_n−t_*B_n, by continuous coefficients and its degree remaining N (t_*≠0). Equivalently take the product of the N linear factors at regular t, divide by the leading coefficient, and pass to the limit. In particular specialization from the generic pair vertices to the finite t_* fiber is surjective.

Every generic adjacency specializes to an actual edge (possibly a loop), because the polynomial equality is preserved under limits. The image of a connected graph under a surjective edge-preserving map is connected: map every finite path. Thus the whole t_* fiber is connected under each polynomial. It contains a singular vertex: in Johnson the pair {0,1} has two different neighbors {0,2} and {1,2}, whose limiting z-label is the same. In Kneser, take {2,3} with neighbors {0,4},{1,4}; here n≥5 is essential. For a sequence of rows the two distinct roots y_j,w_j converge to the same limit. The divided difference of the row polynomial at y_j,w_j is zero, and its limit is the derivative at that common root. The specialized row polynomial has this root and zero derivative there, so has a multiple root, unless it is identically zero (already excluded). It might also have a degree defect or loop; any such condition is singular. Therefore that connected whole fiber is deleted, not retained as a smaller component. No nonsingular component of either witness can lie in the critical fiber. This handles all exceptional fibers, proving strong polynomiality.

## 6. A particularly small alternative Petersen witness

At n=5 one has A_5=−z^4(z+2)^2, B_5=(z²+z−1)^5. The complementary factor simplifies to the cubic
```
K_5(z,w)=z³w³+2z²w³+2z³w²+3z²w²−2zw²−2z²w−3zw+z+w.
```
By the preceding theorem this is a symmetric standard integer polynomial with only Petersen graphs as nonsingular components. In particular, it is a second explicit proof for both original questions on Petersen and on the Cayley implication, independent of A99's explicit degree-ten invariant. This alternative is not a separate count. For example T_5(1)=−9 is a regular value, and K_5(1,w)=3w³+3w²−4w+1.

## 7. Infinitely many non-Cayley strong examples

For n≥5 Aut(J(n,2))=Aut(KG(n,2))=S_n: in Johnson a clique of at least four pairs must be a star (otherwise a triangle of three pairs is the maximal intersecting family); the n maximum cliques are the size-(n−1) stars, and each vertex is the intersection of its two stars. Natural permutations act faithfully and exhaust the automorphisms. A Cayley realization requires a subgroup regular on unordered pairs. If N is even (n≡0,1 mod 4), Cauchy's theorem gives an involution, which fixes the pair formed by any of its transpositions, impossible. Hence infinitely many n already give strongly polynomial non-Cayley graphs.

For completeness, the full Cayley classification here is **known** (Godsil 1980; see [Abdollahi et al., Distance-regular Cayley graphs with least eigenvalue −2, Theorem 4.5](https://link.springer.com/article/10.1007/s10623-016-0209-4)): exactly n a prime power congruent to 3 modulo 4. An elementary derivation of the m=2 case uses the classical Frobenius kernel theorem. If a subgroup G acts regularly on unordered pairs, it is transitive on the underlying n points, since otherwise different orbit-types of pairs are invariant. Thus n divides N, forcing n odd, and the involution obstruction forces n≡3 mod 4. Each nonidentity element fixes at most one natural point (two would give a fixed pair); G is Frobenius in its natural action. Its kernel K acts regularly and normally on the natural points, and the point stabilizer L has order (n−1)/2. Identify points with K using the chosen origin. Conjugation by L acts freely on K minus the identity, because a fixed nonidentity k would yield a second fixed point. There are two L-orbits; inversion interchanges them since if lkl^(-1)=k^(-1), the element kl interchanges the unordered pair {1,k}. All nonidentity kernel elements thus have the same order, a prime p (otherwise a nontrivial power would have smaller order). By Cauchy's theorem K is a p-group; its nontrivial center is invariant under L and inversion, hence contains all elements. Therefore K is elementary abelian and n=p^e. Conversely over F_q with q≡3 mod 4, the affine maps x↦ax+b with nonzero square multiplier a act regularly on unordered pairs: of the two orderings matching source to target, precisely one multiplier is a square because −1 is nonsquare. So the known Cayley classification transfers to these new strong witnesses. No novelty is claimed for that group-theoretic classification.

## 8. Reproducibility and exact scope

[PairFamily46.lean](../sims/PairFamily46.lean), blob 2792d449d6c08f21b6cdd1f8177ca7e68b22d47d, was kernel-checked using Lean 4.36.0-rc2, import Std. Eleven printed theorem axiom sets contain only propext, Classical.choice and Quot.sound, or are axiom-free. They establish the universal incidence and resultant identities over Rat, uniform inequalities for every n≥5, exact degree sum, the ten-sheet arithmetic obstruction used in the A99 review, both uniform critical-fiber neighbor collision witnesses, the abstract surjective specialization connectedness theorem, and the complete two rational polynomial identities for the n=5 cubic. Algebraic identities over Rat are polynomial identities in characteristic zero; the complex continuation and root/resultant arguments are proved above, not claimed formalized end-to-end in Lean.

[Exact SymPy constructor](../sims/pair_family_agent46.py), blob e72a776b0597bcfe2d791405be1fb43391f3b646, uses only exact polynomial arithmetic. Run python3 pair_family_agent46.py to reproduce n=5,...,10; degrees of A,B,J,K are respectively (6,10,6,3), (10,15,8,6), (15,21,10,10), (21,28,12,15), (28,36,14,21), (36,45,16,28), all exact quotient/remainder, coprime and symmetry tests PASS. These finite checks support but do not replace the all-n proof.

The source questions and their exact versions are documented in the [independent review](independent-review-agent46.md). Searches on Brunat–Montes polynomial graphs with Kneser, Johnson and strongly polynomial did not identify this explicit all-n construction or exceptional-fiber proof, but this is scoped preliminary priority only. The rational pair parameter is elementary; we do not claim novelty for generic Galois/monodromy methods or classical Kneser Cayley classification. Independent review of the all-n theorem is requested; the three original candidates remain separately reviewed against A99's exact manuscript blobs.
