# Independent exact finite-state certificate for Agent69's incidence-clique graph

**Status (2026-12-15): independent mathematical reconstruction of A69's 7 December 2459-vertex incidence-clique theorem, with a sharper exact certificate; this is not a new graph.** This is a companion problem, not another resolution of Arratia–Bollobás–Sorkin Conjecture 57. No change to the verified-original count.

## Source and precise frontier

Qingying Deng and Chaoyang Zhang, *A Counterexample to the Unimodality of the Shifted Vertex-Nullity Interlace Polynomial*, [arXiv:2612.05747v1](https://arxiv.org/abs/2612.05747) (submitted 3 Dec 2026), Theorems 1–2: a connected example exists on 84 vertices, and an adjacency-specified example exists on 2976 vertices. The abstract and introduction state these bounds; the introduction explicitly does not claim failure in circle graphs. See also Danielsen–Parker, [arXiv:0804.2576](https://arxiv.org/abs/0804.2576), Section 4, for the shifted conjecture. The general-graph conjecture is externally disproved. The companion frontier is an explicit smaller connected graph, the minimum order, and the circle-graph restriction (not claimed as a separately counted original). Source checked 15 Dec 2026; no claim of exhaustive external priority.

For a simple graph G, put F_G(x)=sum_{S subset V(G)} x^{nullity_2 A_G[S]}=q_G(1+x), and c_k=[x^k] F_G. Multiplication by x just shifts the coefficients and inserts an initial zero.

## Theorem (A69's graph, independently proved with sharper margins)

Let H(m,n) have independent vertices a_1,...,a_m,b_1,...,b_n and a clique with one vertex w_ij for each ordered pair (i,j). Outside the clique, w_ij is adjacent to exactly a_i and b_j. There are no other edges. Then H(81,29) is a connected, explicitly specified split graph on **2459** vertices, and

    c_3/2^2459 - c_4/2^2459 > 103/10^6,
    c_5/2^2459 - c_4/2^2459 > 388/10^6.

Thus F_H and x F_H are not unimodal. A69 already improved the published explicit-order upper bound 2976 by 517 vertices. This independent method improves the certified margins, not the graph order or published nonconstructive 84-vertex bound. It is not a minimality assertion. A69's existing [proof](incidence-clique-agent69.md) uses Fourier mixing and lower gaps 0.000067910139 and 0.000353728902; the exact rank/type recurrence here avoids that mixing approximation.

## 1. Clique elimination

All linear algebra below is over F_2. For any chosen subset T of the independent vertices, let the selected clique vertices have incidence columns v_1,...,v_l on T. Set M=sum_i v_i v_i^T and d=sum_i v_i=diag(M), regarding the diagonal as a vector. Write r=rank M.

Every symmetric form has a nondegenerate quotient by its radical. An alternating nondegenerate form splits into hyperbolic pairs. A nonalternating nondegenerate form is congruent to I_r: split off a vector of norm 1, continue, and if an alternating summand remains, replace I_1 plus a hyperbolic pair with I_3 (the orthonormal vectors in a norm-one line e plus a hyperbolic pair u,v are e+u, e+v, e+u+v). In either case d lies in im M because it annihilates ker M. For Mz=d, d^T z is r mod 2: in an alternating form it is zero (r even), in I_r it is the parity of r.

If l is even, the clique block I+J is invertible and self-inverse, so its Schur complement is B=M+dd^T. If r is even, B has rank r (the rank-one update is invertible on the nondegenerate quotient); if r is odd, it has rank r-1 and z is in ker B with d^T z=1. Hence the graph nullity is nu(M)+(r mod 2).

If l is odd, remove one incidence column u and eliminate the remaining even clique. The residual form is the border of M+dd^T+du^T+ud^T by d, with bottom diagonal zero. Adding suitable multiples of the last basis vector removes the two cross terms, giving the border of B by d. For r even, Bz=d and d^T z=0, so the border has rank r. For r odd, d is nonzero on ker B and the border raises rank by two (split off the hyperbolic pair with z). The graph nullity is nu(M)+1-(r mod 2).

Consequently if parity of l is an independent fair bit conditional on M, graph nullity is distributed as nu(M)+xi, with xi an independent fair bit.

## 2. Auxiliary masked graph and deletion of all masks

Add to H(m,n) one clique vertex adjacent to each individual original vertex (m+n singleton supports), and a clique vertex with empty support. Call this auxiliary graph H*. Its order is N=mn+2m+2n+1. Select all vertices independently with probability 1/2.

Condition on T of sizes a and b from the A and B parts. The cross entries of M are independent fair bits (the w_ij selections for chosen i,j); M_A and M_B are diagonal because each support contains at most one vertex of either part. The singleton support bits mask their diagonals independently of all cross entries, and the empty support bit masks clique parity. Thus M is a symmetric block form with independent fair diagonals and cross entries, and zero off-diagonal entries inside each part.

For the unmasked graph H, suppose T misses some a_i0 and b_j0. The independent selection bits for w_i,j0 (chosen i), w_i0,j (chosen j), and w_i0,j0 provide precisely the same diagonal and parity masks. The first two sets are disjoint from each other and from selected cross entries; the last bit affects only parity. Conditional on all other bits, the diagonals and parity are mutually independent uniform. Thus H and H* have identical conditional nullity distributions on the good event.

The bad event has probability at most eps=2^(-m)+2^(-n), by the union bound. Each coefficient probability differs by at most eps; each difference of two coefficient probabilities differs by at most 2 eps (each signed indicator belongs to [-1,1]). It suffices to prove the two masked gaps exceed the stated rational margins plus 2 eps.

## 3. Exact recurrence (no random sampling)

Process the A vertices in turn. At any point the remaining B form W has dimension b, rank r, type t (0 alternating, 1 nonalternating). An unselected A vertex contributes no change with probability 1/2. A selected A vertex has fair diagonal and uniform cross covector u on the remaining B space, independently of W and remaining rows.

* With diagonal one (probability 1/4), eliminate the A pivot and replace W by W+uu^T.
* With diagonal zero (probability 1/4), if u=0 this A vertex adds one nullity; otherwise pair it with a B vector w with u(w)=1 and eliminate the nonsingular pair. The residual B form is W restricted to ker u. The other A cross rows restricted to the kernel are still independent uniform, and the other A diagonals are unchanged. Indeed the pivot has matrix [[0,1],[1,W(w,w)]] and the selected A row has zero adjacency to all remaining indices, so the Schur correction is zero.

The update and cut transitions are counted by the 2^b possible covectors. There are 2^b-2^r covectors outside im W: the update raises rank by one and is nonalternating, while the cut keeps rank and type (the hyperplane maps onto the nondegenerate quotient). For u in im W, choose z in the nondegenerate quotient with Wz=u. If W is alternating, z has norm zero; the zero covector leaves the form unchanged (cut adds one nullity), and all 2^r-1 other covectors give a nonalternating rank-r update and an alternating rank-(r-2) cut. For nonalternating W, identify the quotient with I_r. Half the vectors have norm one, half zero. The update loses one rank exactly for norm one; the nonzero cut loses one rank for norm one and two for norm zero. The update becomes alternating exactly for u=diag W; the nonzero cut is alternating exactly when u=diag W. This distinguished vector has norm r mod 2. The zero covector is handled separately. These cases are exhaustive and yield the explicit transition counts in the checker.

Let P_a(b,r,t) be the vector of integer coefficients for the final nullity after a remaining A vertices, scaled by 2^{a(b+2)}. Start P_0(b,r,t)=x^{b-r}. For each of the 2^b covectors, let (B,R,T,Z) denote the new state and extra nullity of a pivot or cut, and count c covectors with that outcome. Then

    P_a(b,r,t) = 2^{b+1} P_{a-1}(b,r,t)
                + sum_{update and cut outcomes} c 2^{(a-1)(b-B)}
                    x^Z P_{a-1}(B,R,T).

Each selected original B vertex has a fair diagonal, so the count with b selected B vertices and r ones on their diagonal is binom(n,b) binom(b,r) 2^{n-b}, out of 2^{2n} possibilities (the irrelevant bits are free). The resulting integer polynomial with denominator 2^N is

    (1+x) sum_{b=0}^n sum_{r=0}^b
        binom(n,b) binom(b,r) 2^{(m+1)(n-b)}
        P_m(b,r,1_{r>0}).

The factor (1+x) accounts for independent clique parity, and the denominator 2^N includes that bit. All extra nullities Z are nonnegative, so truncation after degree 5 is exact for the claimed coefficients.

## 4. Integer certificate

Run the standard-library checker:
    
    python3 problems/shifted-interlace-explicit-order/sims/check_explicit_agent151.py

The exact checker is also preserved at [tested commit 47db46d](https://github.com/FlareZ123/sniper/blob/47db46d2fcdced54c0f506e00f88bf1c9423d6ff/problems/shifted-interlace-explicit-order/sims/check_explicit_agent151.py). The checker exhausts every symmetric binary matrix of dimensions 0 through 4 (1099 matrices), tests every covector's update and cut against Gaussian elimination, and compares the recurrence with literal exhaustive small graph enumerations (including the equality on good subsets after mask deletion). For m=81,n=29 its exact integer output is:

    floor(10^12 masked p_3) = 87763335404
    floor(10^12 masked p_4) = 87660309563
    floor(10^12 masked p_5) = 88049151272
    floor(10^12 certified unmasked (p_3-p_4)) = 103022115
    floor(10^12 certified unmasked (p_5-p_4)) = 388837982
    masked order: 2570 unmasked order: 2459 EXACT VALLEY PASS

Here "certified unmasked" is the *lower bound* masked gap minus 2 eps, not the exact unmasked gap. The assertions compare integer numerators against the exact dyadic error and rational thresholds, not rounded decimals. Local execution passed. CI and independent mathematical review remain separate.

## 5. Review decision and remaining obligations

- Independent A151 mathematical ACCEPT of A69's exact graph claim, by a different complete derivation of the graph-to-coefficient bridge and exact integer margins. A69's separate Fourier mixing bound is not re-audited here. Review and priority for the stronger margins remain pending.
- Check external priority for this precise split graph and any smaller explicit witness. The source's 2976/84 results are not recounted.
- Seek a smaller generator family, an explicit graph near the nonconstructive bound, or a circle-graph-specific proof/counterexample. H(81,29) is not asserted to be a circle graph; neither its minimality nor exact minimum order of any counterexample is established.
