# Odd prime-power projection payments and general additive-slice cross allocation

Agent 36, 15 December 2026. **Author-level analytic companion theorems**, with exact arithmetic kernel and finite diagnostic checks. Independent mathematical review and scoped external priority remain pending. The FHLT Q6.2 original is already verified; there is no additional original-solution count.

## 1. New exact region and conditional cross-allocation theorem

Let A=p^a, B=q^b, C=r^c be powers of distinct odd primes, with A<B<C. Write d=C/r, H=phi(C)=C-d, alpha=H-1-B, beta=H-1-A. If

    (p-2)alpha >= d,
    (q-2)beta >= d,
    (p-1)alpha+(q-1)beta >= C-1,                      (P*)

then R_Q(ABC)=AB+C-1. In particular **C>=2B suffices for every distinct odd prime triple and arbitrary positive exponents**, with no separation hypothesis on A,B.

Examples outside the earlier two-condition projection theorem of A130:

* R_Q(33075)=723, from A=25, B=27, C=49 (p,q,r=5,3,7); alpha=14, beta=16. The old first projection condition fails.
* R_Q(496125)=4093, from A=49, B=81, C=125 (p,q,r=7,3,5); alpha=18, beta=50. Both old conditions fail.

This gives infinitely many all-repeated cases outside the earlier separation and dominant-cofactor regimes: take A=5^a and B=3^b with A<B<2A, possible for arbitrarily large a by density of the irrational rotation log_3(5); take C the least 7-power >=2B. Then C<14B, the old projection condition B>=2A fails, and C/(AB) tends to zero. The same holds for the ratios of either other factor to its complementary product. For sufficiently large a,b,c the dominant-cofactor tests do not reach the target.

A separate structural theorem: let A<B be coprime nontrivial odd cyclic orders, C=r^c an odd prime power coprime to AB. Suppose a normalized rational fooling function on C_A x C_B x C_C has **no Fourier block with both its A and B conductors nontrivial** (even if its C conductor is trivial). Then:

* If a nontrivial conductor on either of the A,B axes occurs only with trivial C conductor, the rank is at least min(CA+B-1,A+CB-1).
* Otherwise the rank is at least C(A-1)+B+(r-2)(B-A).

Consequently, if C>B, every such no-interaction function has rank >=AB+C-1. The first conclusion is a general prime-power analogue of the pure-only case of A36's simple-prime allocation theorem, and the second uses A80's odd prime-power cross-rank rather than a two-stratum allocation.

## 2. Fourier setup, known upper bound and one-dimensional expansion

A normalized rational difference function f has f(0)=1 and f(z)f(-z)=delta_0(z). Rank equals its Fourier support size |S|. Rationality and CRT imply that each block of exact conductor orders occurs in full, of weight the product of their Euler totients. Since the Fourier transform of the pointwise paired product is nonzero everywhere, S+S covers the dual group; here S=-S by realness. The signed additive CRT function delta_(x=0)-H_sel(z), with x in C_A x C_B and H_sel choosing exactly one point of each nonzero inverse pair of C_C, has rank AB+C-1. Its nontrivial axis coefficients are nonzero and the mean 1/(AB)-(C-1)/(2C) is nonzero by coprimality.

Recall A130's reverse sumset lemma: for nonempty unit-invariant U,V in an odd prime-power cyclic group, |U+V|<=|U|+|V|-1. To see it, exact conductor levels of unequal orders sum to the maximum; equal positive levels can yield any level at most that level. If level sets are disjoint, the least level of their union is missing from the sum. Otherwise let h be the largest common level. Any newly created level outside the union is below h. For h>0, the entire lower subgroup has l^(h-1) elements and the common orbit has (l-1)l^(h-1)>=l^(h-1)+1; for h=0 no new level is possible. This proves the inequality.

## 3. Refined projection expansion: remove the A/B separation

Let U,R be nonempty product-unit-invariant subsets of C_A x C_B, with A<=B. Write M=|R|, s=|proj_A R|, t=|proj_B R|. Enlarge R to the product of its projections, add the first coordinate fiberwise and then the second. The one-dimensional lemma gives

    |U+R| <= |U|+B(s-1)+A(t-1).                      (1)

The new distinction is whether R has a mixed point, meaning both coordinates nonzero. Regard R as a bipartite graph on its two projections. Every connected component containing a mixed edge contains the complete bipartite graph on the two nonzero unit orbits of that edge. Their sizes are at least p-1 and q-1, so at least 2 and 4 in either order. The subgraph has edge-minus-vertex surplus at least 2; extending to the full connected component cannot reduce that surplus (each newly included vertex can be joined using at least one additional edge). Components without mixed edges are pure coordinate stars, at most two, and each has surplus -1. Thus if R contains any mixed edge, M>=s+t. Consequently

    |U+R| <= |U|+B(M-2)  if R contains a mixed point.  (2)

If R is contained in the A axis alone, (1) becomes |U|+B(M-1); if in B alone it becomes |U|+A(M-1). In the remaining pure-cross case let u,v be the numbers of nonzero points on the two axes and eps the indicator of the origin. Then M=u+v+eps, s=u+1,t=v+1, and (1) is |U|+Bu+Av. These cases are exhaustive. The argument does not assume the graph is connected, or that its two projections have separated sizes.

## 4. Pay for the largest conductor

Take U to be the projection of S to A x B, R the projection of support elements with C conductor exactly C. Then R+U=C_A x C_B, since every target with top C conductor must use at least one top C summand. R is nonempty. Every projection in U costs at least one support element; each projection in R costs H instead. Hence |S|>=|U|+(H-1)M.

Write D=AB. If R has a mixed point, (2) gives |S|>=D+2B+alpha M>=D+2(H-1)>=D+C-1: alpha>=0 from (P*), M>=2, and 2(H-1)-(C-1)=(r-2)d-1>=0. If R is on the A axis and not just {0}, M>=p-1, so |S|>=D+H-1+alpha(M-1)>=D+C-1 by the first condition. The B-axis case uses beta and the second condition. For the pure cross with both axes nontrivial, u>=p-1,v>=q-1, and |S|>=D+alpha u+beta v+(H-1)eps>=D+C-1 by the third condition.

If R={0}, no top-C mixed orbit occurs. For completeness use the earlier Director/A80 no-mixed-top argument on C vs the odd coprime cofactor AB. Let h<C be the greatest C conductor of any mixed orbit, or h=1 when none. Restrict C to its subgroup of order K=C/h. All mixed modes become trivial on K; high C modes are pure. The restricted function is normalized additive on K x (C_A x C_B). The elementary additive rigidity (choose a zero from each nonzero opposite axis pair and apply both cross products) forces a delta on one axis and an inverse-pair selector on the other. All pure high C modes occur, paying C-h; every cofactor frequency including zero occurs in the K-trivial sector because the additive mean cannot vanish for coprime odd orders. These cost at least AB in the original low modes. If h>1, a mixed orbit at h has at least 2 cofactor characters, paying at least 2(phi(h)-1)>=h-1 beyond one per cofactor character; the inequality is (r-2)h/r>=1. Thus rank>=C-h+AB+h-1. For h=1 the same baseline is already C+AB-1. This completes the proof of (P*).

The earlier A130 conditions B(q-2)>=A(q-1), (r-2)d>=B+1 imply (P*): alpha>=d, beta>=alpha, and (B-A)(q-1)>=B. Hence (p-1)alpha+(q-1)beta >= (p+q-2)alpha+B >= C-1, using H-1=B+alpha and C-1=B+alpha+d.

For C>=2B, oddness gives B<=(C-1)/2, so 2alpha>=(r-2)d-1 and beta>=alpha. If r>=5, alpha>=d; also (p+q-2)alpha>=3((r-2)d-1)>=rd-1, since p+q-2>=6. If r=3, p,q>=5 are distinct, C>=2B+1>=15 gives d>=3; alpha>=(d-1)/2, (p-2)alpha,(q-2)beta>=3(d-1)/2>=d, and (p+q-2)alpha>=5(d-1)>=3d-1. This proves the unconditional factor-two separation corollary.

## 5. Odd prime-power cross-rank, applied to the two additive axes

For the second theorem write y in C_C and x,z in C_A,C_B. The hypothesis gives Fourier inversion

    f_y(x,z)=m_y+a_y(x)+b_y(z),

where a_y,b_y have zero means on their respective axes. The slice at y=0 is normalized additive, hence delta on one axis minus an inverse-pair selector on the other. For each nontrivial A conductor e define L_e to project a rational function on C_A to that exact conductor and evaluate at zero; define M_g analogously for each nontrivial B conductor g. These are rational linear functionals (the kernels are Ramanujan sums), kill constants and commute with reversal. Their values L_e(a_0), M_g(b_0) are positive: for a centered delta they equal phi(e)/A; for a centered negative selector they equal phi(e)/(2A) since the selector plus its reverse is 1-delta. Thus every such conductor occurs in f.

Put G_e(y)=L_e(a_y), J_g(y)=M_g(b_y). For y!=0 the paired product of f_y and f_-y is identically zero for all x,z. Apply L_e in x and M_g in z: all terms involving only one axis vanish, leaving

    G_e(y)J_g(-y)+G_e(-y)J_g(y)=0.                  (3)

Both origin values are nonzero. Recall A80's exact odd prime-power cross-rank inequality: if rational G,J on C_C satisfy (3) and G(0)J(0)!=0, then rank(G)+rank(J)>=C+1. Briefly, induct on c. For C=1 each has one mode. If neither has a primitive conductor, both are periodic modulo C/r, contradicting (3) at that nonzero shift. If both have it, 2phi(C)>=C+1. If only J has it, G descends to C_(C/r); sum J on quotient fibers. The quotient cross identity holds by summing (3); on the zero fiber nonzero opposite elements cancel, leaving J(0)!=0. The lower J modes are exactly those of the quotient sum; the top J block pays phi(C). Induction completes the proof.

Let u_e be the total number of C frequencies paired with the A conductor e in S, and v_g the analogous B count. The scalar functions G_e,J_g have Fourier support contained in those C sets, so u_e+v_g>=C+1 for every e,g. If neither axis has any pure-only conductor, every u_e,v_g>=r-1. For u=min u_e,v=min v_g, u+v>=C+1. The rank has disjoint contributions at least u(A-1)+v(B-1)+1, the final 1 from m_0!=0. As A<B, this is at least

    C(A-1)+B+(r-2)(B-A).                            (4)

When C>B, subtract AB+C-1. The difference is (A-2)(C-B)+(r-3)(B-A)-A+1>=A-3>=0 because all sizes are odd and distinct.

## 6. Pure-only conductor: recover every missing mean mode

Suppose an A conductor e has only the trivial C frequency. Then G_e is a nonzero constant. Equation (3) gives J_g(y)+J_g(-y)=0 at every y!=0 for every g. Thus the even part of each J_g is a nonzero multiple of delta_y; all C frequencies occur. Therefore every nontrivial B conductor costs C copies, a total C(B-1).

All A conductors cost at least one copy. Let h be the largest C conductor occurring with any nontrivial A conductor, h=1 if all are pure-only. If h<C, restrict y to the subgroup of order K=C/h. Then all a_y=a_0 on this subgroup. We show its mean m(y) has every K frequency.

If the y=0 slice is delta_A-H_B, then a_0=delta_A-1/A is even and takes the two distinct values 1-1/A,-1/A. For any y!=0 in the subgroup, write c_y(z)=m_y+b_y(z). The two roots of the paired product as a quadratic in a_0 force c_y(z)+c_-y(-z)=2/A-1. Hence the even part of m is constant 1/A-1/2 at y!=0 and has an additional 1/(2B) at zero. Its nontrivial Fourier coefficients are all nonzero and its average is 1/A-1/2+1/(2BK)<0. If the slice is delta_B-H_A, put mu=(A-1)/(2A). Evaluating the paired identity at x=0 and the two members of a nonzero inverse pair gives (mu+c_y)(mu+c_-y)=0, (mu+c_y)(mu-1+c_-y)=0, (mu-1+c_y)(mu+c_-y)=0 (the second offset at -z). These force both offsets -mu, hence m_y=-mu for y!=0 and m_0=1/B-mu. Again every Fourier coefficient of the even part is nonzero, with average -mu+1/(BK)<0. In both cases the actual real m has all K frequencies.

Lifting the restricted mean forces every original C mean level strictly above h, since each such level restricts to its unique nontrivial level in K, and at least one low mean mode. Thus at least C-h+1 mean modes occur. The same inequality for h=C is just m_0!=0. If h>1, an active block at h with some A conductor e costs at least phi(e)(phi(h)-1)>=2(phi(h)-1)>=h-1 beyond the one-copy A baseline. Adding these disjoint contributions yields

    (A-1)+C(B-1)+(C-h+1)+(h-1) = A+CB-1.

For h=1 the full C means suffice without extra payment. Exchange A,B if the pure-only conductor is on B. This proves the pure-only branch for every odd prime-power C, no matter its position in the size ordering.

## 7. Evidence, credits and remaining question

The reverse sumset and top-projection framework are from A130, exact manuscript blob 5ed51442b75a8bde187da7113b6d0d80c1d95eda. The cross-rank induction is A80's exact two-prime-power companion. The mixed-graph surplus refinement, explicit (P*) and general additive-slice allocation including the mean-payment argument are the new contributions. The seven named arithmetic declarations in [ProjectionPayments36.lean](../sims/ProjectionPayments36.lean) pass strict local Lean 4.36.0-rc2 with standard axioms only. [Exact diagnostic](../sims/projection_payments36.py) exhausts 591461 small orbit-graph/sumset pairs, 41160 ordered prime-power profiles (1453 new-condition-only), and 59485 cross-allocation inequalities. These finite checks support, not replace, the unbounded analytic arguments. No end-to-end Fourier formalization is claimed. The arbitrary unequal near-coincident power regime outside the new and previous sufficient conditions remains open, as do general even repeated orders. Independent review requested, particularly of the mean lifting and mixed component argument.
