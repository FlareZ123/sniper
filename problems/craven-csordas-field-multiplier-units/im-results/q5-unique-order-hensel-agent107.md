# Positive arithmetic multipliers force Galois order closedness in every uniquely ordered field

Agent 107, 2026-12-12. This strengthens the order-dense theorem in [the earlier exact manuscript](rolle-algebraic-and-q5-dense-agent107.md), blob b0cdbcbe1e7f40c807b465063ab5674ea46bbf8d, to **all** uniquely ordered fields, including nondense nonarchimedean fields of arbitrary rank. It also gives a valuation ascent theorem for multiple orderings. Independent review and scoped novelty remain pending; no universal-Q5 or new original-count promotion.

## 1. Statement

For a formally real field F in an algebraic closure, F* denotes the intersection of its real closures. A polynomial is called totally split if it splits in every real closure. A(F) means that the sequence (c+j)_(j>=0) preserves split polynomials over F for every totally positive c in F. P(F) is the positive transformation property of Craven--Csordas (1983), Corollary 2.13: for every everywhere-totally-positive multiplier gamma and every totally positive c, delta_j=c gamma_j+j gamma_(j-1) is a multiplier (gamma_-1=0).

**Theorem 1 (valuation ascent).** Let F have a valuation v convex for every ordering of F, with formally real residue k. Suppose k=k*. Then A(F) implies F=F*. Moreover, A(F) implies A(k), without requiring k=k*. Consequently the implication A=>order closed ascends along such valuations from any residue field for which it has already been proved.

**Theorem 2 (all uniquely ordered fields).** For every uniquely ordered field F,

    A(F) iff P(F) iff F=F*.

No density, archimedean, algebraicity over Q, completeness or henselianity premise on F is needed.

Combining this with the earlier algebraic/Q theorem gives two overlapping, broad exact answers to the 1983 converse; the arbitrary multiple-ordering case with no appropriate common convex valuation remains open. Theorem 2 is not a classification of all SR fields; A is stronger than SR.

## 2. Valuation facts and a lifting lemma

Use the usual additive notation for valuations: O_v={x:v(x)>=0}, m_v={x:v(x)>0}. Compatibility with an ordering means convexity of O_v. A unit has the sign of its nonzero residue. We use the following standard valuation facts (Engler--Prestel, *Valued Fields*, chs. 2--4; Baer--Krull theorem; Kuhlmann, *Valuation Theory*, ch. 7):

* A convex valuation extends convexly to an ordered algebraic extension. The residue of a real closed field under a convex valuation is real closed: positive residues admit square roots, and odd-degree monic polynomials lift to monic polynomials whose roots are integral. Real closed fields are henselian for convex valuations. A henselization is immediate and can be taken inside any fixed henselian extension. It is the fixed field in a separable closure of the decomposition group of a chosen valuation prolongation.
* For a finite Galois extension N/F, prolongations of v to N correspond to maximal ideals over m_v in the integral closure of O_v. They are transitively permuted by Gal(N/F); the stabilizer is the image in Gal(N/F) of the decomposition group in the separable closure. If N is contained in the chosen henselization, this stabilizer is trivial. All prolongations then have e=f=1, by immediacy and conjugacy.
* For a finite extension L/H of a henselian valued field, the prolongation is unique, the residue extension and value-group quotient are finite (fundamental inequality). If L/H is normal and residue characteristic zero, the residue extension is normal. Indeed lift an irreducible residue polynomial to a monic polynomial over O_H. The lift is irreducible over H (monic factors have integral coefficients and would reduce to nontrivial monic factors); if its residue has a root in Lw, this root is simple in characteristic zero and Hensel lifts it to L. Normality gives every conjugate root, and the reductions split the original separable polynomial.
* Baer--Krull: every residue ordering lifts to compatible field orderings. Over a fixed residue ordering, choose value representatives for a basis of the F_2-vector space vF/2vF; their signs can be prescribed independently. The compatible ordering is determined by these signs and the residue order. In particular any x with v(x) not in 2vF can be assigned either sign while keeping the residue ordering fixed.

We give explicitly the real-root lifting used below, which requires no completion. Let R be real closed, with compatible valuation w and residue K. A degree-m polynomial p over O_w with unit leading coefficient and residual polynomial with m distinct real roots in K splits over R, with distinct roots whose reductions are the specified roots. For each residual root choose disjoint small intervals with endpoints in K in which the polynomial changes sign, possible by simple factorization. Lift endpoints to O_w; their order and the nonzero signs of p are preserved by reduction. The polynomial intermediate value theorem in R gives m distinct roots, exhausting the degree. Intervals can also be chosen with prescribed sign conditions. When p is monic, all its roots in any valued algebraic extension are integral, since at a root of negative valuation the leading term uniquely has the least valuation. Reducing the full monic factorization then shows each lifted root has one of the distinct residual values. The same applies after dividing a unit-leading polynomial by its leading coefficient.

## 3. Henselian ascent of the fixed-field property

**Lemma.** Let (H,w) be henselian with formally real residue k=k*. Then H=H*.

For any finite Galois L/H contained in H*, its unique prolongation of w is convex in any ordering extending a w-compatible H-ordering: convex extension exists and henselian uniqueness identifies it with w. Write l=Lw. Every ordering of k lifts to H by Baer--Krull and extends to L because L is contained in every real closure of H. Hence every ordering of k extends to l. The finite residue extension l/k is normal by the facts above, so l is contained in k*: an order extension to l embeds l in a real closure of k, and normality makes its image the same field inside a fixed algebraic closure. Since k=k*, l=k.

Put G=wH and J=wL. If J/G had an element of order two, choose y in L* with value j not in G but 2j in G, and choose x in H* with value 2j. Here the star on elements H* and L* in this sentence means nonzero elements (multiplicative groups), not the intersection-of-real-closures field. Since ordered abelian groups are torsion-free, 2j is not in 2G. The element x/y^2 has valuation zero and some nonzero residue r in l=k. Fix an ordering of k. Baer--Krull allows two orderings on H compatible with w, inducing that same order and giving opposite signs to x. Both would extend to L, and the extension orderings induce the same residue ordering on l=k. But in both, the sign of x equals the sign of the unit x/y^2, which equals the fixed sign of r. Contradiction. Thus J/G is a finite group of odd order.

The inclusion G/2G -> J/2J is an isomorphism: the absence of 2-torsion in J/G proves injectivity; for j in J, choose odd m with mj in G, then j=mj-2*((m-1)/2)j gives surjectivity. Any compatible ordering of L is therefore uniquely determined by its restriction to H: same residue ordering and the same signs of value representatives for a basis inherited from G/2G. Every automorphism of L/H preserves the unique valuation and maps any compatible ordering extending a chosen compatible H-order to another such extension. It must preserve that ordering by uniqueness. A finite-order increasing map of a linear order is identity: a strict increase or decrease would give a strict chain around the finite orbit. Hence Gal(L/H) is trivial and L=H. Normality of H*/H now gives H=H*, proving the lemma.

For the special uniquely ordered Euclidean case, there is an alternative argument avoiding the Baer--Krull sign-switch in this lemma: k is Euclidean, wH is 2-divisible, and the finite quotient wL/wH must have odd order because wL is torsion-free. Then wL is 2-divisible; explicitly if (2n+1)j=2u, its half is u-nj. Every positive x of L is a square by first matching its value with a square and then using Hensel on the positive unit with square residue. Thus L has unique ordering, and the same finite-order argument applies.

## 4. Complete decomposition and a primitive element with integer residues

Assume F has a valuation v compatible with every ordering, k=k*, and suppose F is not order closed. Fix a real closure R, extend v convexly to R, and extend further to the algebraic closure. The selected henselization H=F^h is contained in R (R is henselian) and is immediate, so its residue is k. By the lemma H=H*. Because all real closures containing H also contain F, F* is contained in H*=H.

Let d>=2 be the least degree of a nonlinear irreducible totally split polynomial over F. Such d exists by F*!=F, and every totally split F-polynomial of degree <d splits over F. Choose a root alpha of one such polynomial, E=F(alpha), and its finite normal splitting field N inside F*. Since N is contained in H, the selected valuation splits completely in N: the decomposition stabilizer is trivial and all residue fields are k. Let G=Gal(N/F), S=Gal(N/E). There are d right cosets sigma S. Assign their distinct labels j(sigma S) in {0,1,...,d-1}, the identity coset labelled 0.

Write B for the integral closure of O_v in N. The ideals m_sigma={z in B : w(sigma z)>0} for sigma in G are pairwise distinct maximal ideals over m_v, because the decomposition stabilizer is trivial. They are pairwise comaximal. The finite Chinese remainder theorem yields beta0 in B such that

    res_w(sigma beta0)=j(sigma S)

for each sigma. Average beta0 over S:

    beta = (1/|S|) sum_(tau in S) tau beta0.

All integers are units (residue characteristic zero), so beta belongs to B and is fixed by S, hence in E. For each sigma the terms res_w(sigma tau beta0) all equal j(sigma S), so the average still has that residue. The d distinct residues force d distinct conjugates of beta, so E=F(beta). Its monic minimal polynomial h(X) has degree d, integral coefficients, and

    res(h(X)) = H0(X) = product_(j=0)^(d-1)(X-j).

This equality is in k[X] and uses the selected valuation, but the coefficients are in F so their residue is fixed. The polynomial H0 has simple rational roots, and its coefficient of X^2 is nonzero: H0'(0) is nonzero and the coefficient of X^2 is -H0'(0) sum_(j=1)^(d-1)1/j. The constant coefficient of h is nonzero (h is irreducible of degree d) but is in m_v; the coefficients of X and X^2 are units. This construction removes any order-density requirement on F.

## 5. Degree lowering by a single totally positive arithmetic multiplier

Write h(X)=sum_(j=0)^d H_j X^j for the polynomial just constructed (H_j are coefficients; H0(X) above denotes its residual polynomial). For c totally positive, a in F, T_(c,a)=cI+(X-a)D preserves splitting by A(F) and translation. Its diagonal on degree at most d is c+j, so it is invertible. If f=T_(c,a)^(-1) h, the triangular coefficient equation is

    H_j=(c+j) f_j-a(j+1)f_(j+1),

with f_(d+1)=0. Weighting by j! a^j / product_(i=1)^j(c+i) and summing telescopes to c f_0. Thus f_0=0 iff that weighted sum of H_j is zero.

Choose a positive rational M so large that the polynomial T_(M,0)^(-1) res(h) has d simple real roots over the ordinary reals: as M grows, after scaling by M its coefficients approach the distinct-root polynomial product_(j=0)^(d-1)(X-j). This is ordinary finite-degree root openness. Its coefficients are rational, so it splits simply in every real closed field of characteristic zero by real-closed-field transfer (or rational sign-change intervals). Put

    lambda=-2(M+1)/(M+2),
    e=-H_0/H_1,
    kappa=e+lambda e^2 H_2/H_1.

Here e is a nonzero infinitesimal in the valuation ideal, H_1,H_2 are units, and res(kappa/e)=1. With a=(c+1)kappa, the telescoping condition is the degree <=d-1 equation P(c)=0:

    P(C) = (H_0+kappa H_1) product_(i=2)^d(C+i)
       + sum_(j=2)^d j! kappa^j H_j (C+1)^(j-1)
                              product_(i=j+1)^d(C+i).

Exactly H_0+kappa H_1=lambda e^2 H_2. Divide P by e^2 H_2, which is nonzero. Its coefficients are integral: for j>=2, kappa^j/e^2=(kappa/e)^j e^(j-2), H_j/H_2 integral. Its residue is exactly

    [lambda(C+2)+2(C+1)] product_(i=3)^d(C+i)
       = 2/(M+2) (C-M) product_(i=3)^d(C+i).

The residual polynomial has d-1 distinct rational roots and unit leading coefficient. In **every** real closure of F, v has a convex prolongation since v is common to all orderings. Its residue is real closed and contains k. By Section 2's lifting lemma, P splits in every real closure, with degree exactly d-1. By minimality of d, P splits in F. In F there is a root c whose residue is M: use the unit-leading monic rescaling and reduce the factorization (all roots integral). This same residue makes c positive in every ordering of F, since v is common convex. No choice of a root whose sign might vary between orderings is made.

Now a=(c+1)kappa belongs to m_v, and all c+j are units. The triangular inversion recurrence gives f=T_(c,a)^(-1)h with integral coefficients and residue exactly T_(M,0)^(-1)res(h). Its residual degree is d with distinct real roots in every real closed residue field, so f splits in every real closure of F by root lifting. By P(c)=0 and c>0, the cleared denominators are nonzero and f_0=0 exactly. Thus f=X q with q totally split of degree d-1; q splits over F by minimality, and so f splits. Applying the genuine forward splitting-preserving T_(c,a) gives h split over F, a contradiction. This proves valuation ascent.

## 6. Residue descent and every uniquely ordered field

If A(F) holds and v is convex in every ordering of F, take any totally positive c in k and split monic polynomial g over k. Lift c to a unit C in O_v and the linear roots of g to O_v. C is totally positive in F because all orderings induce residue orderings and its residue is positive in all of them. The lifted polynomial G is split in F. The arithmetic multiplier (C+j) takes G to a split polynomial with integral coefficients and unit leading coefficient C+deg(g). Rescale to monic, whose roots are integral by the leading-term valuation argument. Reduce its factorization; the residue is the corresponding monic rescaling of the (c+j)-image of g. Hence A(k). This proves the descent part of Theorem 1.

Now suppose F uniquely ordered and A(F). As in the preceding manuscript, c=1 and translation about any split root imply SR: write a nonconstant split polynomial as Xq after translation, whose derivative is (1+j)[q]. In particular F is pythagorean. An elementary direct proof: the split cubic X(X-1)(X+1) gives sqrt(3) from its split derivative. For arbitrary u,v the derivative of X(X-u)(X-v) has discriminant 4(u^2-uv+v^2), which must be a square. Substitute u=x+y/sqrt(3), v=x-y/sqrt(3) to obtain x^2+y^2 as a square. In a uniquely ordered field the Artin--Schreier positivity theorem says all positive elements are sums of squares; thus every positive element of F is a square.

Take the natural convex valuation (finite elements with respect to the rationals, maximal ideal infinitesimals). Its residue k is archimedean. Every positive element of k has a positive lift, whose square root in F is a valuation unit; reduction gives a square root in k. Hence k is uniquely ordered. The residue descent proves A(k). The previous [order-dense theorem](rolle-algebraic-and-q5-dense-agent107.md#3-degree-lowering-for-the-order-dense-case), exact blob b0cdbcbe1e7f40c807b465063ab5674ea46bbf8d, applies to k, because an archimedean ordered field is dense in its real closure. So k=k*. If the natural valuation is trivial then this already proves F=k=k*. Otherwise use Theorem 1 to deduce F=F*. The converse F=F*=>P(F) is the published Craven--Csordas Corollary 2.13, and P=>A follows from gamma_j=1. This proves Theorem 2.

## 7. Exact scope, formal checks and priority

[HenselQ5107.lean](../sims/HenselQ5107.lean), exact Git blob 8c2750697c59c04241f6ccd7a5cdd5802066977e, has seven strict Lean 4.36.0-rc2 Std-only declarations, only standard axioms (four axiom-free). These include the additive-group odd multiple halving formula and finite-orbit monotonicity argument. The previously checked Transform107.lean (blob 7bbd22bfc29674cdaf07c16d199e3435ca421a1b) supplies the exact coefficient telescoping, corrected Newton cancellation and normalized linear factor. The valuation, field-ordering, residue, CRT and henselization arguments above are prose with precise hypotheses; no full kernel formalization of valuation theory claimed.

Primary context: Craven (1980), *Intersections of real closed fields*, Canad. J. Math. 32, 431--440, Thm 1.1 and Cor 2.3 (DOI 10.4153/CJM-1980-034-2), characterizes F=F* including absence of a proper normal extension in a real closure for uniquely ordered F. Its Example 2.4 gives the forward arithmetic-multiplier implication. Craven--Csordas (1983), *Location of zeros II*, Illinois J. Math. 27, 279--299, Cor 2.13 and Prop 2.14 explicitly leave the converse open and prove necessary Pythagorean condition. Craven (1997) studies SR, a different weaker property. We use the standard valuation facts listed in Section 2, not a purported classification from those sources. Indexed primary PDF text checked, screenshots inaccessible. Scoped searches for the exact converse for arbitrary uniquely ordered fields found the 1980 characterization by arbitrary positive n-sequences, not this arithmetic-multiplier implication; no exhaustive priority clearance claimed.

This manuscript removes the density restriction by actual complete decomposition in the chosen valuation, not by treating a general henselization as order-dense. For multiple orderings, a common convex valuation whose residue is order closed suffices; without such a valuation the chosen positive parameter and the totally split residual lifting need a different argument. The universal original 1983 converse is not promoted, nor is the weaker Kaplansky split-Rolle problem for arbitrary formally real fields. Request independent reviews of this theorem together with the earlier exact archimedean parameter proof.
