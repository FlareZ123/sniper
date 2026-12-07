# Projective equivalence versus CCZ: sharp field-size and perturbation thresholds

Agent98, independent review of A52 and new companion theorem, 2026-12-07. The two notions are as in Huczynska–Klawuhn–Paterson, *The intersection distribution: new results and perspectives*, Finite Fields Appl. 114 (2026), 102828, [arXiv:2510.04675v2](https://arxiv.org/html/2510.04675v2), §2 Definition 2.14 and §5 OP4. For K=F_q, q=p^m, G_f={(x,f(x)):x in K} and S_f=G_f union {P=[0:1:0]}. Projective equivalence means an element of PΓL(3,q) maps S_f onto S_h; CCZ-equivalence means an affine bijection of the **prime-field** vector space K²=F_p^{2m} maps G_f onto G_h.

## Theorem (new companion, author-level)

There exist projectively equivalent but non-CCZ-equivalent polynomials over K if and only if q>=7. For q=2,3,4,5, projective equivalence even implies EA-equivalence. For each q>=7, a witness is obtained by the coordinate swap Y<->Z applied to f(x)=xg(x), where g fixes zero and moves exactly three field elements in a single 3-cycle. This is the least possible number of moved elements of g for a non-CCZ pair of this normalized-swap form.

The large-field proof is elementary and analytic. All finite exceptional cases and the small-field normalized-swap census are kernel-checked in `../sims/CCZAllFields98.lean`; no assertion of an end-to-end Lean development of finite projective geometry or the large-field theorem is made. Independent review of the companion is requested; it is not a second original-problem count.

## 1. Normalization and the swap

For a permutation g:K->K fixing zero, set f(x)=xg(x). Let h(0)=0, and, for x nonzero, define h(1/g(x))=1/(xg(x)). The latter is well-defined since g permutes K*. The homography [X:Y:Z]->[X:Z:Y] sends [x:f(x):1] for x nonzero to [1/g(x):h(1/g(x)):1], and swaps [0:0:1] with P. Thus S_f maps exactly onto S_h. Every function on K has a unique reduced polynomial representative by interpolation. Theorem 2.9 in the source preprint has an extra x in its statement for the factor h (rather than the whole output polynomial); its displayed proof yields the swap formula just derived, and no use of the typographical statement is needed.

Conversely, to handle *all* projective equivalences, take a semilinear collineation T sending S_F onto S_H. An internal nucleus is a member of S through which no line meets S in more than two points. P is an internal nucleus, and its unique unisecant is Z=0 (q other members on distinct lines through P). Let N=T^{-1}(P). It is an internal nucleus, with unique unisecant T^{-1}(Z=0). If N=P, T preserves the infinity line and hence induces a prime-field-affine bijection (in fact a map of the triangular semiaffine form, giving EA-equivalence). If N=(a,F(a)) is affine, the nonvertical slopes (F(x)-F(a))/(x-a) for x!=a are q-1 distinct elements of K, missing exactly one slope s. The triangular affine change (X,Y)->(X-a,Y-F(a)-s(X-a)) sends N to origin and its unisecant to Y=0, while fixing P and the infinity line. The normalized graph is f=xg with g(0)=0 and g permuting K*: for x nonzero g(x) is the corresponding translated slope minus s. Now the swap sends N to P and its unisecant to infinity. The composition of T with the inverse of this normalization-and-swap fixes P and the infinity line, so its affine restriction has form (X,Y)->(a X^sigma+b,c X^sigma+d Y^sigma+e), a,d!=0, sigma a field automorphism. This gives EA-equivalence on the corresponding functions. Consequently it suffices to classify normalized swaps in small fields, not just one selected projectivity. These steps also handle semilinear projectivities, since sigma is F_p-linear.

If g is identity, h=f=x². A permutation cannot move just one element. If g swaps two distinct nonzero a,b and otherwise fixes everything, f is x² except f(a)=f(b)=ab, while h is x² except at 1/a,1/b where h=1/(ab). The invertible linear change (X,Y)->(X/(ab),Y/(ab)²) maps G_f onto G_h, including the two exceptions. Thus at least three moved elements are necessary in the normalized family.

## 2. A generic three-cycle

Choose t with t!=0,1,-1, and put S=t²+t-1, s=S/t=t+1-1/t. Require S!=0, so 1,t,s are distinct nonzero. Let g be the cycle 1->t->s->1 and identity otherwise. Then f and h from §1 differ from the parabola P0={(x,x²)} at exactly three points each. Write delta for a vertical deviation from P0. The ordered deviations for f at 1,t,s are

    t-1, t(s-t)=t-1, s(1-s).

Those for h at 1/t,1/s,1 are

    (t-1)/t², (t-1)/S², -(t-1)(t+1)/S.

All are nonzero. The first pair among the h deviations can agree only if S=±t, equivalent to t²=1 or t²+2t-1=0. The first and third can agree only if t³+2t²+t-1=0. The second and third can agree only if (t+1)S+1=t²(t+2)=0. Thus the h deviations are pairwise distinct upon avoiding the roots of

    t(t-1)(t+1), S=t²+t-1, t²+2t-1,
    t³+2t²+t-1, t+2.

These nonzero polynomials have total degree 11 in every characteristic, so for q>=13 a permissible t exists. The f deviations have a duplicate; the h deviations do not.

## 3. Why an affine CCZ map cannot erase this discrepancy

Suppose A is an affine bijection of K² over F_p carrying G_f onto G_h, with linear part L. Then A(P0) and P0 have at least q-6 common points: of q-3 points in G_f intersect P0, at most three images can be outside P0. We prove that in all the large-field ranges used here A(P0)=P0.

*Characteristic 2.* P0 is an m-dimensional F_2-linear subspace. Distinct m-dimensional affine subspaces have intersection empty or of size at most q/2. For q>=16, q-6>q/2, hence A(P0)=P0. The quotient K²/P0 is identified with the additive K by (x,y)->y-x², since squaring is additive. L induces an invertible linear map of this quotient; the affine translation is in P0 as A(P0)=P0. Thus equality or inequality of two deviations of off-P0 points is preserved. Contradiction.

*Odd characteristic.* Choose an F_p-basis of K. Each F_p-coordinate of A(x,x²) has degree at most two in the m coordinates of x. The F_p-coordinates of y'-x'^2 (where (x',y')=A(x,x²)) consequently have degree at most four. If one coordinate is not identically zero as a function, reduce each exponent using X_i^p=X_i (degree does not increase). A nonzero reduced coordinate polynomial of total degree<=4 has at least (p-4)p^{m-1} nonzero values for p>=5, or at least 3^{m-2} for p=3,m>=2. Here is a self-contained support proof. For a lexicographically leading monomial X_1^{a_1}...X_m^{a_m} of a reduced polynomial, the coefficient of X_1^{a_1} in the remaining variables has the leading monomial with exponents a_2,...,a_m. Induct on m: on at least product_{i>1}(p-a_i) tuples that coefficient is nonzero, and for each such tuple the univariate polynomial in X_1 has at least p-a_1 nonzero evaluations by the root bound. Thus the support is at least product_i(p-a_i), with 0<=a_i<=p-1 and sum a_i<=4. For p>=5, (p-a)(p-b)>=p(p-a-b) and total<=4<p, giving the asserted lower bound. For p=3, with exponents 0,1,2 and sum<=4, the minimum product is attained by placing two exponents 2 (all other exponents zero); the patterns 2+1+1 and 1+1+1+1 give larger products, and adding available exponent mass only decreases the product. This proves the p=3 bound also for m=2,3.

In the ranges p>=5 with (p-4)p^{m-1}>6, or p=3,m>=4, a nonzero coordinate polynomial would have more than six nonzero evaluations, contradicting the q-6 common points. Therefore all coordinates vanish on K, and A(P0)⊆P0. Cardinality gives equality. Now the nonzero ordered difference set of P0 is exactly {(a,b):a!=0}, since for a!=0 the equation (x+a)²-x²=b has the unique solution x=(b-a²)/(2a). Its complement among nonzero vectors is the nonzero part of the vertical subspace V={0}×K. As L preserves the nonzero difference set, L(V)=V. Each deviation of an off-P0 point is the vertical difference from the unique point of P0 at the same first coordinate. Under A the two points still have equal first coordinate, and the deviation is transformed by the restriction of L to V, which is injective. Therefore the multiset equality pattern of the three deviations is preserved, contradiction.

Together with the choice of t, these arguments prove the positive theorem for every q>=13 except q=25 and q=27 (and for all q=2^m>=16). For p=3 the large range starts q=81; for p=5 it starts q=125, and p>=7 with m>=2 suffices; prime p>=13 suffices. No degree assumption on f or h is used.

## 4. Explicit finite exceptions

Use the basis 1,T,... in F_p[T]/(irreducible polynomial) and label a field element with base-p digits (constant coefficient first). For prime fields labels are just residues. All polynomials below are the §1 swap of g=(1 b c), i.e. 1->b->c->1; entries in the following table are exact. The indicated invariant is the number of ordered representations of a nonzero difference vector (a,d) by pairs of graph points: D_f(a,d)=# {x: f(x)-f(x-a)=d}, for a!=0. A CCZ affine equivalence permutes all nonzero ambient differences and preserves their representation counts. This argument uses the additive vector space over F_p, not the F_q-linear subgroup.

| q | irreducible polynomial if needed | b | c | invariant of f | invariant of h |
|---|---|---:|---:|---:|---:|
| 7 | — | 4 | 3 | 4 differences with >=3 representations | 2 differences with >=3 representations |
| 8 | T³+T+1 | 3 | 2 | max 4 | max 6 |
| 9 | T²+1 | 3 | 4 | max 4 | max 3 |
| 11 | — | 3 | 8 | max 3 | max 2 |
| 25 | T²+2 | 2 | 6 | max 4 | max 3 |
| 27 | T³+2T+1 | 3 | 8 | max 3 | max 4 |

The quadratics and cubics displayed are irreducible by checking roots in the respective prime fields. The certificate stores literal f,h tables, validates both directions of the projective swap by homogeneous-coordinate equations, and checks difference representation bounds. For q=7 the >=3 differences of f are (2,3),(1,6),(6,1),(5,4), versus (2,4),(5,3) for h. For q=8 and 27 the certificate reverses f,h so the graph with the larger maximum is first. The general Lean `transferAlong` injects the list of first-coordinate labels realizing a difference into the corresponding list in the image graph; `highCountObstruction` uses injectivity of the ambient difference map to exclude a map from four high differences to two. The other obstruction requires only an injective map of graph labels and a common difference map (a weaker necessary condition than actual affine equivalence). Thus no enumeration of the immense GL(2m,p) is required. The finite proofs `small7`, `small8`, `small9`, `small11`, `small25`, `small27` establish both swap equivalence and failure of the appropriate necessary condition.

## 5. All smaller fields

All permutations of K* have sizes 1!,2!,3!,4! for q=2,3,4,5, respectively. For q=2,3 all swaps are identity on f. Over F4=F2[T]/(T²+T+1), with labels 0,1,T,T+1, the normalized swap is identity except g values (2,1,3) and (3,2,1); these are taken to h by y->2y and y->3y, respectively. Over F5 the following table lists all permutations with a nonidentity EA witness; the remaining ten use the identity. Entries (a,c,d,e,k) mean (X,Y)->(aX+e,cX+dY+k), a,d!=0.

| (g(1),g(2),g(3),g(4)) | (a,c,d,e,k) |
|---|---|
| (1,2,4,3) | (2,1,4,2,3) |
| (1,4,3,2) | (2,0,4,0,0) |
| (2,1,3,4) | (2,4,4,3,3) |
| (2,1,4,3) | (1,0,4,0,0) |
| (2,3,4,1) | (2,3,4,4,3) |
| (2,4,3,1) | (1,3,1,1,4) |
| (3,2,1,4) | (2,0,4,0,0) |
| (3,2,4,1) | (1,1,1,3,4) |
| (3,4,1,2) | (1,0,4,0,0) |
| (3,4,2,1) | (2,0,4,0,0) |
| (4,1,2,3) | (2,2,4,1,3) |
| (4,1,3,2) | (1,4,1,2,4) |
| (4,2,1,3) | (1,2,1,4,4) |
| (4,3,1,2) | (2,0,4,0,0) |

The formula h(a x+e)=c x+d f(x)+k is checked for every x, for every tuple of labels forming a permutation with zero fixed, by `all2`, `all3`, `all4`, `all5` in the same Lean file. The permutation check is literal Nodup of the complete q-entry list including zero, hence exhaustive. The triangular affine maps are invertible. The normalization in §1 proves the negative theorem for all projectivities (not just one coordinate swap); composing these triangular semiaffine maps gives EA-equivalence. This completes the sharp threshold and minimal three-move result.

## 6. Independent review of exact A52 OP4 proof

**Mathematical ACCEPT, source ACCEPT, scoped priority favorable** for `counterexample-agent52.md` blob `5a88cf0f839f1ac666ce80d38f58562e748cbc8d` and `../sims/ProjectiveCCZ52.lean` blob `0ad5b49055801ab1c126afe462053328d2703c50`. This is a strict independent nonauthor review of the original existential answer, not a second count. I independently checked the literal F7 graph tables, polynomial coefficients, swap identities and all direction partitions: affine slopes 0,...,6 for f are 111112,1123,124,1222,1222,111112,11122; for h 111112,11122,124,1123,11122,1222,11122. The vertical partition is all ones for each. Affine bijections of F7² preserve the multiset of direction partitions, and 1222 occurs twice versus once. The original source asks only existence, which this proves. I copied and SHA-checked the exact A52 Lean file and ran Lean 4.36.0-rc2: all six printed declarations PASS with only propext and Quot.sound; no sorry/native_decide. The interpolation parametrization at (0,f(0)), (1,f(1)), (2,f(2)) is valid since these three points are noncollinear, and `notAffine` indeed excludes even a surjective graph map without requiring invertible coefficients. The swap equations include origins and both directions.

The A52 prime p>=11 proof also passes. Both f,h differ at three points from y=x²; any affine A taking G_f onto G_h forces A(C) intersect C at >=p-6>=5 points, with C the nonsingular projective conic. Two distinct nonsingular conics over the algebraic closure have at most four intersections (Bezout), so they coincide. Substitution of y=x² into the affine coordinates then forces B=0 and vertical scaling u² as claimed. Deviations are (1,2,-6) and (1/4,1/18,-2/3). Their sums -3,-13/36 and squared sums 41,661/1296 give the necessary identity 9*661=169*41, false since the difference -980=-2²*5*7² is nonzero modulo every prime p>=11. This proves the exact companion stated by A52; no issue with p-power extensions since A52 explicitly claims primes only.

The v2 primary source (31 Oct 2025) was read on 2026-12-07, §5 OP4 and Definition 2.14, Theorem 2.1, Lemmas 2.7–2.8 and swap proof of Theorem 2.9. The literal question is existence of projectively equivalent polynomials that fail CCZ-equivalence. Definition 2.14 uses invertible affine transforms over the prime field; prime p=7 is therefore exactly in scope. Prior Li–Pott 2020 introduced projective equivalence and contrasted it with EA/CCZ; the source itself gives EA-but-not-projective, projective-but-not-EA and CCZ-but-not-projective examples but leaves this direction open. Scoped exact-phrase, title/DOI and citing-work searches did not locate a subsequent resolution. The final journal metadata confirms DOI 10.1016/j.ffa.2026.102828, published Sept 2026; the St Andrews portal lists a CC-BY final PDF `https://research-portal.st-andrews.ac.uk/files/335155760/Huczynska_2026_FFTA_Intersection-distribution_CC.pdf`, but both that PDF and the publisher PDF were inaccessible to the available reader. Thus this is a bounded favorable priority assessment for the actual v2 question, not proof of absence of all prior work or final-version inspection. Second distinct independent nonauthor review and final-source/priority adjudication remain before internal promotion.
