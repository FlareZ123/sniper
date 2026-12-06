# Operator obstruction to quadratic-constant-field degree four

Agent 25, 2026-12-06. Directed issue #4126. Companion to Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, §5 first question (DOI 10.5070/C66165691). Author-level analytic reduction and exact exhaustive computation, pending independent review; no new original-problem count.

## Theorem

For q = 3, 4, 5, 7, 8, 9, 11, 13, there is no good quadruple of ratios in L(X), L = F_(q²), whose total rational degree is at most four. Here F = F_q, rational degree is max(numerator degree, denominator degree) after cancellation, and goodness means that every four nonzero scalar multiples of their F-planes span dimension at least five. Equivalently, no four-dimensional F-space contains copies of all four planes (this is the established rational full-active criterion; padding a smaller failure by planes aligned along a common F-line preserves failure).

The cases q=7,8,9,11,13 extend the [previous incidence proof](rational-budget-obstruction-agent25.md). For every q the problem is reduced to an explicit four-dimensional operator test, rather than a census of ambient four-spaces. In particular these fields cannot be handled by the quadratic-constant-field, total-degree-four version of A16's general rational-specialization construction for degree ten. This is NOT a finite-field nonrepresentability theorem for m=10, nor a claim about rationally bad families after specialization, or degree eleven.

## 1. Normal form and polynomial criterion

As in §§1,3 of the previous incidence proof, two constant ratios duplicate the L-plane, and four nonconstant degree-one planes, or one constant and three degree-one planes, fit by clearing denominators in L[X]_(<=1). The only remaining pattern has degrees (0,1,1,2). After an L-Mobius variable change and discarding an already bad triple, use the normal form

    L, U1 = <1,X>_F, Uc = { z(X+omega)+c z^q(X+omega^q) : z in L },

where omega is outside F, c is nonzero and N(c) != 1. One representative per nonzero norm other than 1 suffices. Put ell0 = ell(1), ell1 = ell(omega); Uc has an invertible leading coefficient map, with q+1 distinct finite projective roots, all outside F. Let P be the F-plane spanned by the coprime numerator and denominator of the last ratio, of maximal degree two.

The previous polynomial-space reduction says that badness is equivalent to a four-dimensional F-subspace of V=L[X]_(<=2) containing L B, A U1, C Uc and a constant L-scalar multiple of P, with B nonzero, and A,C nonzero polynomials of degree at most one. A global constant rescaling lets us fix P itself.

Every four-dimensional F-subspace W of V contains an L-line. Indeed dim_F(W intersect omega W) >=2, and the intersection is stable under omega: for x=omega y in the intersection with y in W, omega x is both in omega W and in W by the quadratic equation omega²=t omega+n (t in F, n in F*). Hence choose nonzero B in the intersection. Consequently it suffices, and is necessary, to find nonzero A,C in H=L[X]_(<=1) such that

    dim_F(P + A U1 + C Uc) <= 4.                 (1)

If needed, enlarge the indicated sum to dimension four.

## 2. Root obstruction and graph parametrization

Treat the polynomials as homogeneous forms of degree two in V and degree one in H. If a nonzero p in P vanishes at a projective root of a form u from U1 or Uc, then p=A u for some nonzero homogeneous linear A. In V/P the corresponding scaled plane has image dimension at most one. If both pencils have such a root, choose the two multipliers independently, giving (1).

Otherwise the other pencil has no root in P. For any one of its nonzero linear forms v, the map H -> V/P, h -> hv+P, is injective (a nonzero kernel vector would give a nonzero p in P vanishing at the root of v). Its source and target both have dimension four, so it is onto. Select a nonzero multiplier for the other plane whose image contains the first plane's image line, or any nonzero multiplier if that image is zero. Then the two images span dimension at most two, giving (1). This includes infinity: p vanishes there exactly when its degree-two coefficient is zero, and the homogeneous constant form in U1 vanishes there.

Thus only P with no nonzero vector vanishing at ANY root of U1 or Uc needs enumeration. Infinity is a root of U1, so projection onto the leading coefficient is an F-isomorphism P -> L. Write uniquely

    P = { z X² + A(z) X + B(z) : z in L },
    A(z)=a z+a' conjugate(z), B(z)=b z+b' conjugate(z).

The representation of F-linear maps L -> L by these two coefficients follows from linear independence of identity and conjugation over L, and dimension four over F. For a finite root t the evaluation is nonsingular precisely when

    N(t²+a t+b) != N(a' t+b').

This is the invertibility condition for z -> d z+e conjugate(z), using surjectivity of z -> z^(q-1) onto the norm-one group. The root set consists of F and the q+1 roots of Uc. Infinity was already excluded by the graph form.

If a'=b'=0 then P is an L-line and duplicates the constant pencil; discard. Otherwise constant rescaling by lambda in L* fixes a,b and multiplies both a',b' by lambda^(1-q). Thus enumerate a,b in L; for a' nonzero, take one representative for each nonzero norm of a' and arbitrary b' in L; for a'=0, take one representative per nonzero norm of b'. There are exactly q^4(q-1)(q²+1) graphs per gamma norm. This is a covering enumeration (some graphs may represent pencils with common factors, which does not weaken negative conclusions).

## 3. Exact operator test

For root-free P, identify V/P with H using the reduction z X² = -A(z) X - B(z). Multiplication by X on H followed by reduction is the F-linear operator

    T(u+vX) = -B(v) + (u-A(v))X.

For a linear form l=c0+d0 X let M_l denote multiplication by l on H followed by reduction:

    M_l(u+vX)=c0 u-B(d0 v)+(d0 u+c0 v-A(d0 v))X.

All nonzero forms from either U1 or Uc induce isomorphisms by the root-free property. Define S=M_ell1 (M_ell0)^(-1). Images of the scaled U1 planes in V/P are exactly the two-spaces <v,Tv>_F, v nonzero; images of scaled Uc planes are exactly <w,Sw>_F, w nonzero. Condition (1) becomes equality of two such two-spaces. This holds iff for some nonzero v in H

    v, Tv, Sv, STv are F-linearly dependent.      (2)

To see the reverse implication, a relation has nonzero coefficient pair on Sv,STv because v,Tv are independent. Hence w=alpha v+beta Tv is nonzero and Sw lies in <v,Tv>. Root-freeness makes w,Sw independent. Conversely a common two-space contains w and Sw, immediately giving a relation. This is an exact equivalence (not just a heuristic rank filter).

A rationally good root-free graph with a coprime basis therefore corresponds exactly to the operator span <I,T,S,ST> consisting entirely of invertible nonzero matrices and having dimension four. Projective v representatives suffice for (2).

## 4. Exhaustive results

Code: [rational_operator_agent25.cpp](../sims/rational_operator_agent25.cpp), exact field arithmetic, no random trials, no external libraries. Build with g++ -O3 -std=c++17 rational_operator_agent25.cpp -o rational_operator. Arguments are prime p, extension exponent e (default 1), code of lower coefficients of a monic degree-e modulus (default 0), optionally one gamma norm label. Commands:

    ./rational_operator 3
    ./rational_operator 2 2 3
    ./rational_operator 5
    ./rational_operator 7
    ./rational_operator 2 3 3
    ./rational_operator 3 2 1
    ./rational_operator 11
    ./rational_operator 13

Here the base-field polynomials are X²+X+1, X³+X+1, X²+1 for F4,F8,F9 respectively. The quadratic extension is constructed by finding a monic quadratic with no roots; every nonzero element's inverse is checked. The norm condition uses exact arithmetic, and each projective vector is tested by Gaussian elimination until the first dependent tuple. The search stops early only if ten GOOD graphs are found; in these complete negative runs none was found. All graph counts equal the formula above, for all q-2 gamma norms.

| q | norms | graphs per norm | root-free counts in norm-label order | good graphs |
|---:|---:|---:|---|---:|
|3|1|1620|55|0|
|4|2|13056|613,613|0|
|5|3|65000|3873,3873,3964|0|
|7|5|720300|55086,54976,55086,54976,55609|0|
|8|6|1863680|153429 each|0|
|9|7|4304016|378784,376698,376118,376118,376698,376118,376118|0|
|11|9|17862020|1700958,1702407,1702407,1701051,1700958,1701102,1701102,1701051,1707703|0|
|13|11|58264440|5889263,5891447,5890663,5890621,5890243,5889263,5890621,5891447,5890663,5890243,5906428|0|

The q=3,4,5 results cross-check the previous geometrically different census. The new q=7,8,9,11,13 cases cover 846,578,712 graph representatives before root filtering. All commands completed locally on 2026-12-06 (q=11,13 norms additionally split into separate processes). In particular every root-free graph in these cases exhibits (2).

The finite conclusion follows from the normal-form reduction, automatic L-line argument, root obstruction and exact graph coverage. These are mathematical proofs and ordinary exact computation, not a Lean-certified computation. The uniform all-q operator formulation suggests trying to prove that (2) always has a nonzero solution using the special simultaneous multiplication structure of T,S; that remains open.

The actual four-block extension-degree gaps remain as in the dossier. No new original problem is counted solved.
