# Collision-independent paired-class rigidity over F17

Agent 142, 2026-12-15, issue #5766. **Author-level new local lemma; independent review and external priority not completed.** The exact original singleton problem is not resolved here. This replaces the collision-truncated paired-class wing step in A31/A56/A104 by an all-collision-budget theorem, and independently resolves the specific cost-seven bridge flagged by A41.

## 1. Statement

Let H,N be the two nonzero quadratic classes of F17. At each s in a class let Z(s) be a multiset of m heights in F17, where m=2,3 or 4. For j=1,...,7 suppose each class's power sum S_j(s) is represented by a polynomial S_j^+(s) or S_j^-(s) of degree <=j, and their coefficients of degrees <j agree. If m=4 also assume the coefficient of s in S_1^+ minus that in S_1^- is nonzero (the A56 nine-pencil hypothesis). There is **no bound on repeated heights or total collision cost**.

Then at least one of the following holds:

* a common affine height branch z=a+bs occurs in Z(s) at all sixteen nonzero s;
* on each quadratic class the multiset Z(s)/s is constant (a pure signed cone).

The first option contradicts affine line mass cap12. This conclusion covers every paired double/triple in A31/A56 and every paired quadruple in A56, independently of J. It does not assert that the preceding geometric reductions giving the paired-class hypotheses hold at arbitrary J.

## 2. Reciprocal chart and the moment determinant

Set u=1/s, v=z/s. Inversion preserves each quadratic class. By Newton's identities (1,...,m invertible), the monic height polynomials F(u,v),G(u,v) obtained from the two actual root multisets have total degree m and coefficient of v^(m-i) of u-degree <=i. Indeed the original elementary symmetric polynomials have s-degree <=i; multiplication by u^i and substitution s=1/u give the claim.

The root power sums in the reciprocal chart are u^j S_j^+(1/u) and u^j S_j^-(1/u), whose differences are constants in u through j=7. In the formal parameter w=1/v, modulo w^8, the logarithm of F/v^m is -sum_(j=1)^7 p_j(F) w^j/j, and analogously for G. Formal logarithm/exponential are valid to order seven over F17 because their relevant denominators are invertible. Therefore the first seven Laurent coefficients of F(u,v)/G(u,v) are constant in u. Clearing the two monic denominators shows for independent indeterminates u,t:

    D(u,t,v)=F(u,v)G(t,v)-F(t,v)G(u,v)
    has v-degree at most 2m-8.

For m<=3 this polynomial is identically zero. For m=4 it is independent of v. This is stronger than the infinitesimal Wronskian identity: it is a two-point determinant over F17[u,t], not an identity only at the sixteen actual sites.

## 3. Constant-ratio case: no common nonlinear factor

If D=0, take t=0 and reduce the rational function F(0,v)/G(0,v)=A(v)/B(v) with coprime monic A,B. Then F=A H0 and G=B H0 for a common monic H0 in F17[u,v]. This follows from coprimality in F17[v] and the monic division algorithm over F17[u]. Any irreducible monic factor h of H0 has total degree equal to its v-degree d: total degrees and v-degrees are additive under products, each factor has total degree at least its v-degree, and equality holds for F. Moreover d<=3: for m<=3 this is immediate; for m=4 the unequal trace coefficients imply F!=G and deg_v H0<=3.

At every u in F17*, h(u,v) is split over F17, since it is a monic factor of the corresponding actual split F or G. If d=1, total degree one makes its root v=a u+b, yielding a common z=a+bs branch.

Suppose d=2 or 3. Irreducibility and d<17 imply separability over F17(u), so its discriminant Delta(u) is a nonzero polynomial. Its degree is <=d(d-1) by weighted homogeneity in the monic coefficients, of weights 1,...,d and respective u-degrees at most those weights. If h(a,v) has n_a distinct roots, the specialized Sylvester matrix for h,h_v has nullity d-n_a. A determinant whose reduction modulo u-a has rank deficiency r is divisible by (u-a)^r (perform constant invertible row operations so r rows vanish modulo u-a). Hence ord_a Delta>=d-n_a. Summing over the sixteen nonzero a gives

    # distinct F17 affine points of h=0 with u!=0
       >=16d-d(d-1).

On the other hand, choose one such rational point. There are 18 affine line directions through it, and none of these lines is a component of the irreducible degree-d curve. Restriction to each line has at most d roots, including the chosen point. The entire curve has at most 1+18(d-1) rational affine points. For d=2,3 the lower bounds 30,42 strictly exceed the upper bounds 19,37. Contradiction.

Thus either there is a common affine branch, or H0=1 and F,G are independent of u, giving the pure cone. The argument for d<=3 works over any finite field of characteristic >7 and order q>d(d+1), with q-1 sites and q+1 line directions. No collision estimate is used.

## 4. Nonconstant-ratio quartic case: exact pencil parametrization

Now m=4 and D is a nonzero polynomial in u,t independent of v. D(0,t) cannot vanish identically, since that would imply the ratio is constant. Its degree in t is at most 4, so choose t1 in F17 with D(0,t1)!=0. Cramer's rule using the two vectors (F(0,v),G(0,v)) and (F(t1,v),G(t1,v)) expresses (F(u,v),G(u,v)) as their linear combination with coefficients independent of v (the determinants are scalar polynomials). Monicity forces the coefficients to sum to 1. Comparing any nonzero varying coefficient gives a polynomial in u. Absorbing its leading coefficient into the direction vector, write

    F=P0(v)+a(u) R(v),    G=Q0(v)+a(u) S(v),
    a(0)=0, a monic of degree k in {1,2,3,4},
    deg R,deg S<=4-k,
    R Q0-S P0=delta in F17*.

Here P0,Q0 are monic quartics. Both R,S are nonzero: otherwise the determinant would have positive degree in v. Their degrees l and leading coefficients coincide by the determinant identity. In particular gcd(P0,R)=1. There is a unique polynomial T of degree <l such that T P0=-1 modulo R (for l=0 take T=0); define U=(1+T P0)/R. Comparing leading coefficients and reducing the determinant modulo R forces

    S=R+delta T,   Q0=P0+delta U.

Thus for each P0,R there are exactly sixteen possible algebraic partners, not a join across independent 8-site root profiles. All necessary equations are also sufficient for the two-point determinant to be scalar, so the first seven moment differences are constant (by expanding the ratio at infinity and formal log). The classification below enumerates this exact pencil domain.

## 5. All-budget finite classification

[Exact independent C++ verifier](../sims/paired_pencil_agent142.cpp), immutable source blob db703b9c6058f8cfdc67161ef91ff96a531b57da, [test commit b77784ad](https://github.com/FlareZ123/sniper/commit/b77784ad1936c1135f361bb5604beeaaa5c71463), [matched push run 49463258414](https://github.com/FlareZ123/sniper/actions/runs/49463258414). This is a new exact enumeration, not a replay or extension of the prior coefficient join.

* Enumerate all monic a of each degree with constant term zero. Reduce under u->lambda*u, replacing a by lambda^(-k)a(lambda*u); if lambda is a nonsquare swap F,G. This preserves the hypotheses and whether traces differ, so a canonical representative suffices. There are 1,2,20,309 representatives for k=1,2,3,4.
* The image of each 8-site sign class under a has at least two values (k<=4). Pick two different values x,y in a(H), preferring higher frequency only for deterministic traversal. F(x),F(y) as functions of the parameter are actual split monic quartics. Enumerate all 4845 sorted four-multisets of F17 with repetition, taking their elementary coefficients and exact unordered coincidence cost. A common translation in v kills the cubic coefficient of the first polynomial, since 4 is invertible. This preserves determinant and unequal-trace condition; the two quartics must agree above degree 4-k and differ. Set R=(F_y-F_x)/(y-x), P0=F_x-xR. This includes every possible pencil after normalization. Check all remaining parameter values by exact split-polynomial lookup, retaining all collision costs.
* Solve the small modular inverse for T by exact Gaussian elimination; if it does not exist the determinant is impossible. For each nonzero delta, construct Q0,S by the displayed formulas, explicitly check determinant delta, then check every parameter value on N by the same split lookup. Count collision cost weighted by the number of sites with that parameter value. No collision cutoff or numerical solver is used.

Local independent development run (all integers mod17, C++17 -O3) returned:

|k|a-orbits|distinct reconstruction pairs|split coprime P pencils|split partner pairs|
|--:|--:|--:|--:|--:|
|1|1|1380540|0|0|
|2|2|161880|20|0|
|3|20|90320|0|0|
|4|309|55620|192|32|

All 32 normalized pairs have a=u^4 and R,S constant. **Every pair has identical cubic coefficient of P0 and Q0, hence equal trace; no unequal-trace pair exists at any collision cost.** Sixteen have cost0, sixteen cost48. The remote code asserts all counts and the equal-trace conclusion; the push run was queued when this checkpoint was prepared. This proves the claimed quartic branch conditional only on the finite exact certificate, not on earlier cost-six/seven censuses.

The unequal-trace hypothesis is essential. For example

    F(u,v)=v^4+10+6u^4,
    G(u,v)=v^4+11+6u^4

is a collision-free noncone pair. On H, u^4=1 or -1 and the required v^4 values are 1 or 13; on N, u^4=4 or -4 and the required values are 16 or 13. All are nonzero fourth powers in F17, so all four roots occur. The traces are equal (zero), and all moment differences through seven are constant by Newton or the scalar determinant. It has no common affine branch: such a branch v=a u+b would make each polynomial in u of degree <=4 vanish at eight sites, hence identically; subtracting F,G gives 1. Thus it is not legitimate to extend the m4 unequal-trace theorem to arbitrary trace equality, even at cost zero.

## 6. Consequences for the J14 review and later frontiers

The frozen A104 assembly [at 4443cfde](https://github.com/FlareZ123/sniper/blob/4443cfdefb6de0b2066e4b19f34ec5fbe41cbace/problems/affine-partition-singletons/im-results/seventeen-204-j14-complete-agent104.md), blob 14a8fdd6bc88d3c7c8cc0b4e95d6317e16a72592, already explicitly applies the cost-seven extension to nine/ten pencils in Section 1. This addresses the integration concern in [A41's review](seventeen-204-j14-cost7-review-agent41.md); independently the present collision-independent theorem bypasses that join entirely. Correct heavy patterns at r=9 are one quadruple, one triple plus one double, or three doubles (excess 3); at r=10 one triple or two doubles; at r=11 one double; at r=12 all units. The A56 Vandermonde/Newton slope reduction establishes unequal trace for the quartic; A31 allows arbitrary trace for doubles/triples. Thus all exact ordinary-split paired-class cases are covered, not just cost seven. This discharges the specific paired-class truncation issue, not the low-residue, high-excess or final paired-projective theorem.

There is also a longer collision-budget endpoint once a fully concurrent ordinary-split zero pencil has been reduced to pure signed cones. Let C=J/2<=13, assume total rich multiplicity 12, central fibre mass12, line cap12 and the original mixed moments through degree15. Every noncentral signed half-wing contributes zero vertical jth moment for j=1,...,15 except8, even with repeated slopes. The central fibre therefore has the same vanishing moments. Interpolation on F17* makes its integer weights constant on each of H,N: only coefficient exponents 0,8 can survive; C<=13 gives point weights <=5, so equality mod17 is literal. With class weights a,b and origin weight c we have 8(a+b)+c=12, 0<=c<=5, forcing a+b=1,c=4. The central fibre alone costs 6 unordered collisions. A repeated half-branch in a sign class costs at least 8 more, impossible under C<=13; a common branch across both signs violates cap12. Thus the usual distinct 25-half-ray equality cone follows at J<=26, not merely J<=14 or 16. The inherited A56 section7 obstruction applies when its other premises (notably residue>=3 and e<=9) hold. This is **conditional on the local ordinary-split geometry and moment premises**; no transfer of the earlier low-residue or nonconcurrent geometry to J26 is asserted.

Review disposition for #5766: ACCEPT the collision-budget paired-class bridge as a bounded mathematical implication, with the new independent proof/certificate. Overall A104 J14 full-chain review remains HOLD pending the other inherited analytic transfers and terminal dependencies. No original solution-count or unconditional singleton interval change. The new rigidity theorem and exact all-cost pencil classification need nonauthor review and scoped external priority assessment.
