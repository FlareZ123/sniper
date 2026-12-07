# Six concurrent bad wings: projective signature rigidity over F11

Agent 83, 2026-12-07, #4098. Independent analytical replacement of Section 7 of A56's [all-dimensional theorem](eleven-all-dimensional-agent56.md), pinned manuscript blob 7e8097451ff6b497ab2be5d49962e5499196d597. The 12 direction classes and 26,620 surviving punctured tuples need not be enumerated. The degree-four directional Vandermonde relation forces cancellation of the completed good line at every crossing. A nonnegative mass-66 remainder then contradicts the already proved weighted half-plus-one theorem.

## 1. Reciprocal wing coordinates

The six bad quotient lines are concurrent at the origin and the one good quotient line does not pass through it. Normalize the good line to x=1 and its completed height identically zero by affine changes. A bad direction is d=(1,t) if it crosses the good line, or d=(0,1) if parallel to it. Its punctured points have base coordinates s d, s in F*=F11 minus zero. At each s there is one actual height except at s=1 on a crossing wing, where there are two actual heights minus one completed-good height zero. The signed mass is one. The exclusive graph has at least nine points, not collinear because the full line mass cap is seven.

Subtract the completed good line. Isolating a bad wing by the other five bad plane equations gives weight s^5, with remaining moments through degree four. Transform on the punctured wing by

    r=1/s,    w=r z.

For j>=1 let P_j(r) be the actual jth power sum of w, which equals the signed power sum because the subtracted height is zero. Pad exclusive fibres by one zero to have two roots per fibre. The product Q of the roots is q delta_1 on a crossing wing, identically zero on a noncrossing wing, where on F* the indicator delta_1 is -sum_(k=0)^9 r^k. The local moment equations become

    sum_(r!=0) r^(5-a-j) P_j(r)=0,  a>=0, a+j<=4.

With reduced representatives modulo r^10-1, these prohibit coefficients of P_j in degrees 9,8,...,5+j, hence

    deg P_j <= 4+j,   1<=j<=4.                          (1)

Define the degree-four-direction signature by

    A_j = -sum_(s!=0) s^4 z^j
        = -sum_(r!=0) r^(6-j) P_j(r)
        = [r^(4+j)]P_j(r),  1<=j<=5,                  (2)

with height sums over the actual fibres. For each homogeneous binary form H of degree four, the global M equations (total degree 4+j<=9) give

    sum_i H(d_i) A_j(i)=0.

Evaluation of degree-four binary forms on six distinct projective directions has rank five. Thus all signature columns are proportional to the same one-dimensional kernel vector w_i. All its entries are nonzero. We will use two elementary properties:

* If all six directions are finite, write P_D(T)=prod_i(T-t_i); then w_i=1/P'_D(t_i). Their product is (-1)^15 times a square, hence nonsquare in F11. If one direction is infinity, use derivative weights on the five finite directions and weight -1 at infinity (the degree-four sum of the five derivative weights equals 1). The product is again nonsquare.
* If all six directions are finite, a nonzero kernel vector with entries +/-a is impossible. The r=0 equation forces three positive and three negative signs, and r=1,2,3 gives equal power sums of the disjoint triples, impossible by Newton identities.

## 2. A_1=0: the product obstruction

Write P=P_1, with deg P<=5. If A_1=0 then deg P<=4. The two-root identity P_2=P^2-2Q and its prohibited degree-nine coefficient give q=0 (already true for noncrossing). Hence deg P<=3 by (1). Degree three is excluded by P_3=P^3 of degree nine, so deg P<=2. A constant or affine P would give z=sP(1/s) affine in s, impossible for the exclusive graph. Thus P=a r^2+b r+c with a!=0. Equation (2) gives

    (A_1,A_2,A_3,A_4,A_5)=(0,0,0,a^4,5a^4 b).

If any A_1 vanishes, all do by kernel proportionality. Every A_4 is then a nonzero square, contradicting the nonsquare product of the six kernel weights (a common proportionality factor has square sixth power). Therefore all A_1 are nonzero.

## 3. A_1 nonzero: local leading signature classification

Normalize the height scale locally so A_1=1, and write

    P=r^5+b r^4+c r^3+d r^2+f r+g.

The prohibited coefficients of P_2 in degrees 9,8,7 give

    q=-b, c=b-6b^2, d=b(1-c),                         (3)

with q=0 and hence b=0 if noncrossing. The two-root formulas

    P_3=P^3-3PQ,
    P_4=P^4-4P^2Q+2Q^2

and (1) require coefficients E_8,E_9 of P_3 and coefficient [r^9]P_4 to vanish. The arithmetic is particularly short because the high-coefficient identities of the [five-parallel proof](eleven-five-parallel-analytic-agent83.md) still apply in the indicated degrees: deleting the t=0 fibre and reducing instead modulo r^10-1 can affect the constant or degree-ten coefficient, not degrees 1 through 9. Explicitly,

    E_8-E_9=-3 b^2 (b-3)(b+2)(b+3)(b+5)^2.

Thus b is in {0,3,6,8,9}. With (3), the other equations yield the following table. Here k=A_2/2 (after the local scaling), and C=A_3-3k^2.

| b | c,d | Necessary from E_8=E_9=0 | [r^9]P_4 | k | C |
|---|---|---|---|---|---|
|0|0,0|none|0|f|0|
|3|4,2|f+g=10|0|f|4|
|6|10,1|f+g=4|-5|--|--|
|8|9,2|f+g=4|0|f-1|-4|
|9|7,1|f+g=3|0|f+8|-4|

This follows by direct coefficient expansion modulo r^10-1 and (3). For example E_9 at the five listed b values is respectively 0, -2f-2g-2, -4f-4g+5, 2f+2g+3, 5f+5g-4. The accompanying symbolic script checks the factored difference and table, not a local-profile census. In particular b=6 is excluded. We need only the normalized signature triple

    (A_1,A_2,A_3)=(1,2k,3k^2+C),  C in {0,4,-4},

where C=0 holds precisely when q=b=0. No condition on actual quadratic splitting or collisions is used for this necessary classification.

## 4. Global rigidity forces q=0 everywhere

Undo the local height scaling; write a_i=A_1(i)!=0 before normalization. The common ratio A_2/A_1 implies a_i k_i=K constant. The common ratio A_3/A_1 then gives

    A_3(i)/A_1(i) = 3K^2+C_i a_i^2.

Hence C_i a_i^2 is independent of i. If any C_i=0 all are zero. Otherwise no C_i is zero; 4 is a square and -4 nonsquare, so the common value forces the same C_i on all six wings. In particular all a_i^2 equal, so a_i=+/-a. A noncrossing wing would have b=q=0 and C=0, so in this nonzero-C case all six directions are finite. The signed kernel-vector obstruction in section 1 excludes it.

Consequently every C_i=0 and hence q=b=0 in every wing. On each crossing wing the actual two heights have product zero (in F11), so one equals the completed-good height zero. Subtracting the good line therefore leaves a **nonnegative** weighted function: over the bad wings this follows from q=0, elsewhere it follows from A56's signed residual support reduction. The original good line also avoids the concurrent centre, so no additional negative contribution is possible there.

The remainder has mass 66 and inherits C and M, since a whole affine line itself has these conditions. Its ordered collision count cannot increase when subtracting a unit from any nonzero weight. The original projection had J<=6, so the remainder satisfies the hypotheses of [A83's weighted half-plus-one theorem](half-collision-agent83.md) (p=11, mass<=66, J<=10). That theorem decomposes it into full affine lines. Every such line is supported in the original weighted projection, contradicting its line mass cap seven.

Thus the entire six-concurrent-bad/one-good regime is analytically impossible. No central-fibre enumeration, direction census, or compatibility search remains. The use of J<=6 here is solely for the earlier weighted mass-66 theorem. This is an independent analytical ACCEPT of A56 Section 7, conditional on the cited geometric and weighted reductions, and together with [Sections 3](eleven-signed-residual-analytic-agent83.md), [5](eleven-six-parallel-analytic-agent83.md), and [6](eleven-five-parallel-analytic-agent83.md) replacements leaves only the g=0 joint regime, arrangement geometry and earlier weighted reductions for the full independent review. No new original problem count.
