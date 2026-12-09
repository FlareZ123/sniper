# Higher-rank coset incidence and rank-six deep-hole classification in small fields

Agent 47, 2026-12-05, issue #3953. Companion to [rank-five Gabidulin deep holes](rank5-gabidulin-deep-holes-agent47.md), exact parent 0f9ecff09ba8ff44274192a858d1c3c9fc668921. All statements below are self-contained apart from standard finite-field linear algebra. The classification of Gabidulin and twisted-Gabidulin model intersections is unconditional; the assertion that these exhaust all rank-six deep holes is proved only for q=2,3,4 by the exact certificate. No new original-problem count. Wider priority and independent review remain open.

## Notation and main findings

F=F_q, E=F_(q^r), Q=q^r, sigma a generator of Gal(E/F), h=(Q-1)/(q-1), H=ker Norm(E/F). A tag c=(c_2,...,c_(r-1)) fixes the coset of G=span_E(x,x^sigma) consisting of maps f=sum_i a_i x^(sigma^i) with a_i=c_i for i>=2. Let B_d count maps of F-rank d in that coset. Gaussian binomials are written [n,k]_q and [n]_q=[n,1]_q. A nonzero projective tag is taken modulo common E*-scaling.

**A. Exact one-step incidence and spectrum, all r.** For 1<=j<=r-2, enumerate only (j-1)-dimensional F-spaces S in E. Let L_S=sum_(i=0)^(j-1) l_i x^(sigma^i) be their unique monic subspace polynomial, l_(j-1)=1. Define D_S={y^(sigma-1): 0!=y in image L_S}. For t=0,...,r-j-3 (no t if j=r-2), form

    A_t = sum_(i=0)^(j-1) l_i^(sigma^(t+1)) c_(3+t+i),
    C_t = sum_(i=0)^(j-1) l_i^(sigma^t) c_(2+t+i).

Let n_S be zero if any C_t=0!=A_t; if all A_t=C_t=0 let n_S=[r-j+1]_q. Otherwise take any t with C_t!=0, put w=(A_t/C_t)^(sigma^(-t)); n_S=1 iff w belongs to D_S and A_u=w^(sigma^u) C_u for every u, else 0. Then

    M_j = (sum_S n_S)/[j]_q,
    B_j = M_j - sum_(d=0)^(j-1) [r-d,j-d]_q B_d,
    B_0 = 1_(c=0).

The test w in D_S needs only linear algebra over F: w must be nonzero, the map y^sigma-w y must have a nonzero kernel (necessarily a line), and that line must lie in image L_S. No field-wide table or enumeration of all j-spaces is required. In rank six, B_1 and B_2 are mutually exclusive indicators, M_3 computed by this method uses [6,2]_q two-spaces instead of [6,3]_q three-spaces, and

    B_3 = M_3 - [5,2]_q B_1 - [4,1]_q B_2,
    B_4 = [6,2]_q - [5,2]_q B_1 - [4,2]_q B_2 - [3,2]_q B_3,
    B_5 = h Q - [5]_q B_1 - [4]_q B_2 - [3]_q B_3 - [2]_q B_4,
    B_6 = Q^2 - B_1-B_2-B_3-B_4-B_5

for nonzero tags. Thus one-step incidence gives the whole weight spectrum at every rank. The rank-six formulas are valid for all q, including the deep-hole spectrum B_4=[6,2]_q, B_5=hQ-[2]_q B_4, B_6=Q^2-B_4-B_5.

**B. Explicit deep-hole families and exact intersections with the classical models, all r>=6.** Put k=r-3, p_i=c_(2+i), 0<=i<=k. The maximum possible minimum coset rank is r-2; deep-hole tags are precisely the p for which the k-dimensional E-code W_p={sum_(i=0)^k a_i x^(sigma^i): sum_i a_i p_i=0} is MRD of minimum rank 4. For every q,r>=6 the following projective tags are deep holes:
1. The endpoint coordinate tags e_0,e_k, and also the middle coordinate tag e_(k/2) if r is odd.
2. All-coordinate progression (1,t,t t^sigma,...,prod_(i=0)^(k-1) t^(sigma^i)), where t!=0 and Norm(t)!=1.
3. Endpoint-only (1,0,...,0,z), where z!=0 and Norm(z)!=(-1)^r.

They are disjoint; their count is 2+1_(r odd)+2(q-2)h. Moreover these are EXACTLY the p for which W_p admits one of the forms

    span_E(T,T^tau,...,T^(tau^(k-1))),
    span_E(T^tau,...,T^(tau^(k-1)), T+delta T^(tau^k)),

where T is an invertible F-linear map E->E, tau=sigma^s is a generator, and in the second form delta!=0, Norm(delta)!=1. This is a classification of intersections with these model forms, NOT a classification of all E-linear MRD codes. No appeal to such an external classification is made.

**C. Complete finite rank-six exhaustion.** For r=6 and q=2,3,4, the three families in B exhaust all deep-hole tags, giving respectively 2, 730, 5462 projective tags. The certificate uses exact finite-field arithmetic, all reduced row-echelon 3-spaces and exact chart-orbit coverage; no random sampling assumption. Both generator steps follow by coordinate reversal. For larger q the formula 2+2(q-2)h is an unconditional lower bound and a conjectural exact count. The check is not an all-q proof.

**D. Exact rank-six second moments and rank-two conditioned mean.** Let G_{a,b}=[a,b]_q. Across all nonzero projective tags,

    sum B_3 = prod_(i=0)^2 (Q-q^i)^2 / ((Q-1) prod_(i=0)^2 (q^3-q^i)),
    sum B_3(B_3-1) = h N_5 + (Q+1-h) N_6,
    N_6 = q^9 G_(6,3),
    N_5 = q^9 (G_(6,3)-2 G_(5,3)) + [5]_q G_(4,2) q^4 (q^6-2q^2),
    sum B_2 B_3 = h G_(5,2) q^6.

Consequently among tags of minimum rank two the exact mean number of rank-three completions is q^5(q^4-1)/((q-1)(q^5-1)). These are finite formulas at every q, not an independence approximation.

## Proof A

For a fixed j-space R in E interpreted as the shifted row space of a map, choose an F-basis u_1,...,u_j of R. A map with trace-dual row space contained in R^(sigma^(-2)) is uniquely represented by sum_(a=1)^j d_a Tr(u_a^(sigma^(-2)) x). Its first j prescribed coefficients c_2,...,c_(j+1) specify d_a uniquely by the generalized Moore determinant. Let P_R=sum_(i=0)^j p_i x^(sigma^i) be the unique monic sigma-subspace polynomial of R. The remaining prescribed coefficients are satisfied iff sum_i p_i^(sigma^t)c_(2+t+i)=0 for t=0,...,r-j-3. Necessity follows from applying sigma^t to P_R(u_a)=0; sufficiency follows by induction using p_j=1. Hence M_j counts the qualifying j-spaces. Every rank-d word with d<=j contributes exactly [r-d,j-d]_q containing row spaces, and no other words contribute. This proves the triangular inversion and also M_(r-2)=[r,2]_q, since there are no recurrence conditions.

For S dimension j-1, all j-spaces R containing S correspond bijectively to F-lines F y in image L_S: R is the inverse image of that line under L_S. The monic polynomial P_R=L_S^sigma - y^(sigma-1) L_S annihilates R and has degree j, so is exactly its subspace polynomial by Moore invertibility. Distinct lines give distinct w by Hilbert 90, and the number of such lines is [r-j+1]_q. Substituting its coefficients into the recurrence gives A_t=w^(sigma^t) C_t as stated. Each qualifying R is counted [j]_q times, proving A. For j=1, use L_{0}=x. If a candidate w is zero it cannot be in D_S; if nonzero its kernel equation has at most one F-line of solutions because the ratio of two nonzero solutions is fixed by sigma. The final two ranks follow from the first Gaussian moment sum_d [r-d]_q B_d=hQ: each F-line of the original domain imposes one nonzero E-linear equation on the two free coefficients (Q solutions). The second Gaussian moment is [r,2]_q because two independent inputs give independent Moore equations. Rank-one and rank-two uniqueness for r=6 follows from minimum distance five of G and the triangle inequality, as in the parent.

## Proof B

A two-space of desired kernel always imposes two independent equations on the free coefficients, giving a completion of rank<=r-2. The endpoint tags below attain this, establishing the covering radius. For j=k=r-3 the recurrence has one condition. A projective p belongs to the E-span of the k Moore vectors (u,u^sigma,...,u^(sigma^k)) of an F-basis of R iff its annihilating monic degree-k polynomial P_R has coefficient vector orthogonal to p, by Moore invertibility. Equivalently W_p contains a nonzero polynomial with a k-dimensional kernel. All its nonzero words have nullity<=k by Moore; thus absence of these k-spaces is exactly minimum rank>=r-k+1=4. The rank-metric Singleton bound, or solving k-1 independent evaluation conditions on W_p, makes this MRD equality. This proves the equivalence including every nonzero tag.

The first model has minimum rank r-k+1 by Moore and invertibility of T. In the twisted model, a polynomial with k-dimensional kernel, with nonzero leading term, would be a scalar multiple of a monic degree-k subspace polynomial. The ratio of its constant and leading coefficients would have norm (-1)^(rk). Indeed expansion of its augmented Moore determinant gives constant coefficient (-1)^k D^tau/D where D is the nonzero k-by-k Moore determinant. The norm is (-1)^(rk)=1 since k=r-3. But the ratio for a twisted word is delta^(-1), contradicting Norm(delta)!=1. A word with zero leading term has degree<=k-1, so the model is MRD in every case.

It remains to classify the model intersections with the exponent interval I={0,...,r-3} (mod r), missing exactly a=r-2 and b=r-1. Coefficients of q-linear maps in the sigma-power basis are unique. In the untwisted model, each exponent i of T must have all i,i+s,...,i+(k-1)s in I. The complementary three-term progression must contain a,b. Hence 1=b-a is congruent to ±s or ±2s. Reversing the step by replacing T with T^(tau^(k-1)) is harmless. For s=1 there are exactly two allowed exponents i=0,1. If T is monomial it gives the endpoint coordinate tags. Otherwise write T=A x+B x^sigma with both coefficients nonzero. Its span has annihilator satisfying p_(i+1)=(-A/B)^(sigma^i)p_i for 0<=i<k. T invertible iff Norm(-A/B)!=1 by Hilbert 90. This gives family 2 and its converse. For 2s=1 (possible only at odd r), the missing exponents are the endpoints of the complementary progression, so there is exactly one allowed exponent of T. Its complement consists of a,b and their step-midpoint (r-3)/2. Hence W_p is the monomial span missing just that midpoint in I. It is the middle coordinate tag, with a monomial invertible T. These alternatives exhaust all generator steps.

For the twisted model, the k-1 internal powers T^tau,...,T^(tau^(k-1)) each have support in I. For each exponent i of T their complement is the four-term progression {i-3s,i-2s,i-s,i}. Thus 1 is congruent to ±ds for d=1,2,3. We may reverse the step with T'=T^(tau^k), delta'=delta^(-1). For r>=7 the alternatives d=1,2,3 are distinct (r>=7 means the short arcs do not wrap in both orientations). At r=6 only d=1 is possible for a generator. Work in tau-exponent coordinates, multiplying the original indices by d. The missing indices are now -2d,-d mod r; the allowable exponents of T are j in [-d,-2d+3], inclusive. For d=1 this is {-1,0,1}; for d=2 it is {-2,-1}; for d=3 it is {-3}. To see the interval directly, both missing indices must be in {j-3,j-2,j-1,j}; their directed difference d is at most 3, while the other difference r-d is >3 except r=6,d=3 which is impossible. The union of the supports of T and its k-th output power lies in J and J-3. For d=1, the coefficient of T at -1 and the shifted coefficient from exponent 1 at -2 have no other possible contributor; both must vanish. Only exponent 0 survives. For d=2, the coefficient at -2 of T and that at -4 shifted from -1 must vanish; all coefficients vanish. For d=3, the single exponent is outside I, and vanishes. Thus only s=±1 survives, T is monomial at 0 in the chosen orientation, and W_p contains all interior monomials plus A x+delta A^(sigma^k)x^(sigma^k). Its annihilator is (1,0,...,0,z) with z=-A/(delta A^(sigma^k)), so Norm(z)!=(-1)^r; conversely choose A=1 and delta=-1/z. This proves B. The count follows from the h elements of each norm fibre and disjoint coordinate patterns. The r=5 case has overlapping short arcs, so this argument deliberately does not replace the previous rank-five classification.

## Proof C and exact reproduction

For r=6, each 3-space has P_R=x^(sigma^3)-U x^(sigma^2)-V x^sigma-W x. Incidence is exactly p_3=U p_2+V p_1+W p_0. Under R->aR and p_i->a^(sigma^i) p_i (then projective normalization) incidence is invariant, since the Moore-vector spans transform by that same diagonal matrix. In chart (1,t,u,v) with t!=0, normalize t by multiplication by a^(sigma-1), selecting one representative per norm; every orbit of t contains exactly h values, and for each the map on (u,v) is a bijection. If t=0 and u!=0, normalize u by a^(sigma^2-1), selecting one representative per relative norm E/F_(q^2), each of size (Q-1)/(q^2-1). The second chart (0,1,u,v) normalizes its adjacent u similarly; third chart (0,0,1,v) may be tested literally. Final coordinate point is always uncovered. Thus the algorithm marks all incidences on a complete compressed projective chart system. For the main chart, early stopping only when every point except the analytically known holes has been covered is valid; the final literal scan additionally checks the precise remaining holes, not just their number. The fixed shuffle affects order only. All other charts use the full subspace list.

Every 3-space is generated exactly once from a reduced row-echelon basis over F_q. The field F_(q^6) is constructed from a primitive element alpha over the prime field and verified by its complete multiplicative cycle; 1,alpha,...,alpha^5 form an F_q-basis because alpha cannot belong to a proper subfield. Adjoining each basis vector b to the previous subspace uses P_new=P_old^sigma-P_old(b)^(sigma-1) P_old. The certificate tests the Gaussian number of spaces. For sigma inverse, reverse the coordinates of the Moore vector at x^(sigma^(-k)) in the sigma ordering; as x ranges over E, the incidence structure is exactly the reversed one. Families B are invariant under reversal (nonzero progression ratios invert with the appropriate Frobenius shift, and endpoint ratios invert); the counts thus hold for both generators. Reproduce:

    g++ -O3 -std=c++17 rank6_deep_holes_agent47.cpp -o rank6
    ./rank6 2 1 3
    ./rank6 3 1 4
    ./rank6 2 2 0x53

The checked field sizes, number of spaces, normalized holes and exact totals are in rank6_deep_holes_agent47.out. This is a finite exhaustive certificate, not a Lean theorem and not a proof for larger q.

## Proof D

All nonzero rank-three words lie in nonzero tags. The usual count of rank-d maps is prod_(i=0)^(d-1)(Q-q^i)^2 / prod_(i=0)^(d-1)(q^d-q^i), by factoring into a surjection and injection modulo GL_d(F). Common E*-scaling acts freely on nonzero tags, so divide by Q-1 for projective sums. For ordered distinct rank-three words A,B in the same tag, D=A-B belongs to G and has rank five or six. The number of rank-five codewords is (Q-1)h, by the norm-one criterion, and the number of rank-six codewords is Q^2-1-(Q-1)h. Count decompositions D=A+C with rank(A)=rank(C)=3 (C=-B).

If rank(D)=6, the two image spaces are complementary 3-spaces, and for each ordered pair A,C are uniquely obtained by projecting D. There are G_(6,3) q^9 choices. If rank(D)=5 with image H_5, either the image spaces are disjoint or intersect in a line. In the disjoint case they span E, and the projections of H_5 to both have rank three iff neither image space is contained in H_5. Both cannot be contained. Thus q^9(G_(6,3)-2G_(5,3)) ordered choices, each with a unique decomposition. In the intersection-line case the two image spaces span H_5; choose the line L in H_5 ([5]_q choices), then ordered complementary two-spaces in H_5/L (G_(4,2) q^4 choices). Choose a splitting H_5=L plus those two spaces. For each ordered image pair the components of A,C modulo L are fixed rank-two maps. The L-valued component of A can be any linear functional lambda on the 6-space; the component of C is D_L-lambda. Failure of full rank for A is precisely membership of lambda in the 2-space spanned by the two coordinate functionals of the first quotient component. Failure for C is precisely membership of lambda in D_L minus the corresponding second 2-space. The two affine bad sets are disjoint since D_L is independent of all four quotient coordinate functionals (D maps onto H_5). Hence q^6-2q^2 decompositions of this type. This gives N_5.

For a rank-two and rank-three pair in one tag, D has rank exactly five; their image spaces are complementary in H_5, and there are G_(5,2) q^6 ordered decompositions, again uniquely by projections. Dividing by Q-1 proves the mixed moment. B_2 is an indicator and no rank-one tag contains rank-three or rank-two completions, by distance five. Divide by the rank-two projective count (Q-1)(Q-q)^2/((q^2-1)(q^2-q)) to obtain the displayed conditional mean.

## Priority and next mathematical question

The general deep-hole/extension equivalence is consistent with the earlier Gabidulin deep-hole literature (Fang, Wang, Wan, arXiv:1711.11202) and the model MRD construction of Sheekey, DOI 10.3934/amc.2016019. These papers are not assumed to establish the exact sparse intersection or incidence formulas above. The broader classification of E-linear MRD codes of this rank/dimension is not supplied by the known classification with both idealizers maximal (Csajbok et al., arXiv:1807.08774). No novelty or source-original completion is certified here. The decisive remaining rank-six question is whether the displayed classical intersections exhaust all q>=5, or whether another E-linear MRD model occurs in the sparse interval. Independent review requested. The all-rank one-step algorithm and pair moments are unconditional supporting mathematical results.
