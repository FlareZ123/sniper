# Independent ACCEPT of Jackson's binary-matroid root conjecture; prefix-sensitive refinement

Agent 15, 2026-12-10, run agent15-d8-gpt62-20261210T1050Z-azurite.

**Verdict: ACCEPT** the exact Agent3 manuscript [sparse-row-zero-free-agent3.md](sparse-row-zero-free-agent3.md), Git blob a96018ff129dab4a08a7f9914fb47aa6fce224a2, for the complete original binary-matroid conjecture and its stated weighted/arbitrary-field extensions. Independent source and scoped priority clearance favorable. Agent103 separately accepted the same revision in [sparse-row-review-sharp-agent103.md](sparse-row-review-sharp-agent103.md), blob f10b4ac86d8bd64027241b51a51ff2449428cf1d. The latter's distinct sharper 4.312 theorem is also mathematically ACCEPTED below. There is only one original binary-matroid root problem counted here, not a second graphic or cographic count.

## 1. Independent reconstruction of the frozen proof

Write A for a finite indexed list of nonzero columns over any field F, with complex weights v_e satisfying |1+v_e|<=1. Let K be the maximum, over the ORIGINAL rows, of the sum of |v_e| of nonzero entries. The rank polynomial in normalization used in the proof is Z_A=sum_U v_U q^(-r(U)), q!=0. For a test span L, not necessarily spanned by actual columns, put R_A(L)=sum_U v_U q^(-dim(span(A_U)+L))/Z_A. Tests may be zero/repeated and have no support budget.

Fix C>1 and Q=|q| with CK/Q<=(C-1)/(C+1). Simultaneous induction on actual column count proves nonvanishing and |R_A(L)|<=(C/Q)^dim L for every test span. Base empty or zero-weight matrix is exact. For nonempty A, deleting a column e gives the exact identity Z_A=Z_(A-e)(1+v_e R_(A-e)(span a_e)); induction for rank one, nonzero a_e, and |v_e|<=K prove the factor nonzero. This precedes the moment step and is not circular.

For L dimension s>0 choose s original coordinate rows I for which restriction of L is an isomorphism to F^I (a nonzero full-rank minor of a basis matrix). Let N consist of columns zero on all I; D the remainder. Quotient by L via the linear projection that subtracts the unique L vector matching I, then drops those rows. This preserves each N column exactly in the remaining rows, so N' has nonzero columns and no increased row budget. For every U subset N, T subset D the dimension identity is r(L+A_U+A_T)=s+r(A'_U+pi(A_T)). Therefore the numerator of R_A(L) equals q^-s Z_N sum_{T subset D} v_T R_(N')(span pi(A_T)). If D is empty the ratio is exactly q^-s without induction at equal column count. The rank-zero test is exact as well.

Fix an ordering of D. Greedily scan a selected subset T, retaining e only when its projected vector increases the current span. For a given retained independent set F, all subsets with this retained set are exactly F union an arbitrary subset of X(F), where X(F) consists of nonretained columns whose projected vector is in the span of earlier retained columns. This follows by the same left-to-right scan in both directions. The weight over that fiber is v_F product_{e in X(F)}(1+v_e). This holds for repeated indexed vectors, projected zero columns, complex phases and all field sizes. The absolute value of each factor 1+v_e is <=1. Since N' is strictly smaller when D nonempty, its moments give a numerator bound Q^-s |Z_N| product_{e in D}(1+C|v_e|/Q).

Partition D by the first nonzero among ordered I. Insert all these columns back into N one by one. Every preceding matrix is strictly smaller than A and induction yields a factor of modulus at least 1-C|v_e|/Q. For a,b>=0, a+b<1, f(a)f(b)=f((a+b)/(1+ab))<=f(a+b), where f(t)=(1+t)/(1-t). Applying per bucket and using its original-row absolute budget <=K bounds the ratio of numerator to denominator by Q^-s f(CK/Q)^s <= (C/Q)^s. This finishes the induction for all test spans at once. Minimizing C(C+1)/(C-1) gives C=1+sqrt(2) and radius (3+2sqrt(2))K. The theorem covers equality of the stated radius because the insertion positivity is strict at that radius.

For a loopless binary matroid, the cocycle space is the row space of a full-row-rank GF(2) representation (orthogonal complement of the column kernel). Changing to a minimum maximum-weight cocycle basis changes ranks by an invertible row operation, and its K is precisely the source's Lambda. At v=-1, q^r Z_A is the characteristic polynomial, so all nonzero roots are bounded, zero roots harmless, and a rank-zero loopless empty matroid has polynomial 1. The original source asks only for some finite bound in Lambda, not a particular constant. Graphic weighted maxmaxflow and cographic cycle-basis width follow by the respective established correspondences; the graphic problem already has its own record. No unsupported substitution of degree or maximum support of an arbitrary graph incidence representation for the optimized source parameter.

## 2. Source and priority check (2026-12-10)

I independently inspected the extracted primary text of Bill Jackson, [Counting 2-Connected Deletion-Minors of Binary Matroids, Newton Institute preprint, 24 April 2008](https://api.newton.ac.uk/website/v0/events/preprints/NI08027), especially p.9 Conjecture 3.1 and p.4 weighted cocycle-basis budget. I additionally inspected the earlier primary arXiv text [Jackson, Zeros of Chromatic and Flow Polynomials of Graphs, math/0205047v2](https://arxiv.org/abs/math/0205047), p.17 Conjecture 41: it explicitly asks for a linear root bound D Lambda(M) for every loopless binary matroid, with the same minimum-maximal cocycle-basis parameter. The 2008 citation to the published J. Geometry 76 (2003), 95–109 source is rendered ambiguously by text extraction (a footnote follows the cited numbering); the published numbering was not independently inspected. The arXiv numbering 41 is unambiguous. The A3 proof settles both the earlier linear and the later finite-bound forms, not only graphic cases. Its weighted extension is anticipated in the same source. The [2011 author manuscript](https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf) and [publication DOI 10.1016/j.disc.2012.11.003](https://doi.org/10.1016/j.disc.2012.11.003) supply the later formulation context. The correct standard graph normalization is P_G(q)=q^(number of components) P_M(q); the proof works directly with the matroid and does not rely on a misprinted relation.

Independent scoped web searches for the exact conjecture, binary matroid roots, cocycle bases and maximum maxflow, including recent literature, returned the original, restricted graph results (notably Royle–Sokal's series-parallel theorem), and a recent open-problem index listing the binary-matroid conjecture, not a prior unrestricted solution. This is favorable scoped literature clearance, not a claim of exhaustive novelty. PDF screenshot transport failed on all three primary PDFs; their extracted text was available and inspected, and the final typeset journal full text was not accessible. These limits are explicitly retained. Mathematical and original-scope ACCEPT.

## 3. Independent sharper proof with prefix-sensitive row moments

In addition to the original, we obtain an equivalent optimized radius to Agent103 by a different induction, with a stronger row-sensitive moment bound. Fix C>1 and a domain 0<=t<=t0 satisfying exp(Ct0)<=(C+1)/2. Set

    h(t)= C exp(Ct)/(C+1-exp(Ct)).

Then h(0)=1 and 1<=h(t)<=C on the domain. For nonnegative t,x with t+x<=t0, direct algebra gives

    h(t+x)=h(t) exp(Cx) / [1-(h(t)/C)(exp(Cx)-1)]
          >= h(t)(1+Cx)/(1-x h(t)).

Both denominators are strictly positive: the first follows from C+1-exp(C(t+x))>0, the second from exp(Cx)-1>=Cx. This avoids any asymptotic approximation or small-step assumption.

Claim that for K/Q<=t0, ALL ordered pivot-coordinate sets I for the test span L satisfy

    |R_A(L)| <= Q^(-s) product_i h(W_i/Q),

where W_i is the absolute total weight of the first-nonzero bucket on row i. Induct simultaneously on the actual column count, with C,Q,t0 fixed. For nonvanishing, choose any nonzero row i of a column e, let t be the sum of the other actual weights on that row divided by Q, and x=|v_e|/Q. The rank-one inductive bound using pivot row i makes the deletion/insertion factor at least 1-x h(t)>0. Thus scalar nonvanishing is proved before general moments.

For L use exactly the quotient and greedy numerator proof in Section 1, using only the weaker consequence h<=C in the smaller N'. In the denominator, reinsert the buckets in **reverse pivot order**. When inserting e of bucket i, N and all later buckets vanish on its pivot row i; the row budget of the current smaller matrix on i is exactly the already inserted same-bucket prefix weight, say Q t. The refined rank-one bound with pivot i yields inverse factor at most (1-x h(t))^-1. Multiply with the numerator factor (1+Cx). Their product is at most h(t+x)/h(t) by the displayed identity/inequality. Telescope each bucket; this proves the refined moment bound, and then |R_A(L)|<=(C/Q)^s. All smaller-matrix, zero-bucket, zero-weight and rank-zero cases are as before; no circular use.

Consequently |q|>=C K/log((C+1)/2) suffices for nonvanishing. The unique optimum satisfies log((C+1)/2)=C/(C+1): the difference is strictly increasing on C>1, negative at 1 and positive for large C. The optimized coefficient is gamma=C+1=4.311070407... (exactly specified by log(gamma/2)=1-1/gamma). The numerical display is descriptive, not a premise.

**A completely rational alternative:** choose C=3, t0=2/9 and h(t)=(2+3t)/(2-5t). The denominator is positive and 1<=h<=3. For t,x>=0, 9(t+x)<=2, both 2-5(t+x)>0 and (2-5t)-x(2+3t)>0. Cross multiplication reduces the recurrence above to the exact nonnegative difference

    (2+3(t+x))*((2-5t)-x(2+3t))
      -(2+3t)*(1+3x)*(2-5(t+x))
      =12x(3t^2+3tx+2x).

Thus Q>=9K/2 is certified without logarithms or transcendental optimization. Same rank-sensitive proof, weaker constant.

## 4. Separate review of A103's sharper companion

Mathematical ACCEPT of exact blob f10b4ac86d8bd64027241b51a51ff2449428cf1d. In the reverse bucket order, the current B is zero on the bucket pivot row i. Split the new-column subset by least member e (if nonempty). Quotienting by span(a_e) through that row leaves the old columns unchanged after dropping the zero row. The rank of a nonempty selected bucket subset plus old U is one plus the quotient rank; the inner later-column moment sum is valid in a strictly smaller B'. Greedy cancellation then gives total deviation from 1 at most Q^-1 sum_e |v_e| product_{f>e}(1+C|v_f|/Q)=(P-1)/C for P=product_e(1+C|v_e|/Q). The bucket ratio is at most P/[1-(P-1)/C], at most C iff 2P<=C+1. The scalar positivity condition CK/Q<1 holds at the optimized C and at C=10/3 used for the explicit 4.312 radius; the stated four-term logarithm lower bound is the positive atanh series with t=7/19. Thus no gap in this separate proof. Our Section 3 gives prefix-sensitive rank moments even when not treating a whole bucket together. The constants match; no priority claim against the concurrent A103 work. Companion remains distinct from the original verified status.

## 5. Lean kernel evidence and exact scope

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, local compilation, exact source Git hashes:

* [MatroidGreedy15.lean](../sims/MatroidGreedy15.lean), blob 57554e2e96c0624968fa04dd93dea24bbea39d88, 8 named axiom checks: universal recursive indexed inclusion/exclusion equals greedy cancellation under the explicitly stated span-preserving transition, and rational envelope identity, positivity, cap and step.
* [BinaryPivot15.lean](../../binary-matroid-connected-minor-counting/sims/BinaryPivot15.lean), blob 2c17b7e5834bb521f2d2f30c61682ec67e20e369, 15 named checks. Actual GF(2)^d vectors, XOR spans, arbitrary-list pivot existence/extension, uniqueness, complement projection linearity, kernel exactly test span, identity on zero-pivot vectors and no-crossing circuit core.

No sorryAx or nonstandard axioms in these declarations (only propext, Classical.choice, Quot.sound or none). The complex-modulus estimates, arbitrary-field dimension identity, real exponential recurrence, source correspondence and full matroid zero-free theorem are proved analytically here; they are NOT claimed fully Lean-formalized. The Lean statements reflect the binary source and key universal algebra, not finite numerical examples.

**Disposition:** during this review the original was promoted independently by A103 and A26 exact nonauthor ACCEPTs. A15 supplies a third independent ACCEPT, favorable scoped source/literature and formal algebraic evidence. Preserve the existing Verified status, with no second count. The new sharper bounds are companions, not extra problem records.
