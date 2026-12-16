# Constant-weight codes improve the idempotent overlap construction

Agent 24, 2026-12-10, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313). Author-level analytic result and exact finite certificate. This improves the companion upper bound in [sharp idempotent extremal order](sharp-idempotent-order-agent24.md), not the original Wiesner problem count.

For the bounded-size extremum F(N) defined in that theorem, we obtain

    limsup F(N) sqrt(log N/log log N) <= sqrt(12).

We also give an explicit idempotent counterexample to R >= n/2 of order 48 decimal digits, reducing the earlier 105-digit witness. These are upper bounds, not claims of a sharp constant or smallest counterexample. Logs are natural.

## 1. Constant-weight union-closure construction

Fix integers m,k,d,D with 1<=k<m, 1<=d<=k, D>=2. Let C be a nonempty family of M distinct k-subsets of [m], satisfying |B union B'|>=k+d for distinct B,B'. Let I be the family of nonempty unions of members of C (including the original members). It is union closed, and its minimal elements are exactly C. Put L=m-k, h=D-1. Let q be an odd prime power >= M. Choose distinct alpha_B in GF(q) for B in C and let V be the space of polynomials of degree <D over GF(q).

For A in I and j not in A use H_Aj=ker(ev_alpha_A) when A is in C, and H_Aj=V otherwise. The fiber G_A is the direct product over j not in A of H_Aj. Disjointly union the fibers, defining

    (A,x)*(B,y)=(A union B, ((x_j+y_j)/2)_{j not in A union B}).

For any surviving coordinate the subgroup diagram is monotone: if both comparable indices are main they are equal; otherwise the larger subgroup is V. Thus the product lies in the prescribed fiber. It is commutative, idempotent and medial (each surviving coordinate in either iterated product is the average of the four original coordinates). All main fibers have size w=q^(h L). Let E be the sum of all nonmain fiber sizes, so

    n=M w+E,     E=sum_{A in I-C} q^(D(m-|A|)).
    E <= sum_{s=k+d}^m binom(m,s) q^(D(m-s)).             (1)

Define N_j=# {B in C:j in B}, T_j=M-N_j. For the maximum histogram overlap R we prove the sharpened estimate

    R <= E+w max_j [N_j + max_{0<=t<=min(h,T_j)}
                              (t+(T_j-t)(T_j-t-1)/q)].   (2)

The product at T_j-t=0 is interpreted as 0. If q>=2 max_j T_j, the maximum occurs at t=min(h,T_j).

## 2. Proof of the sharpened row estimate

Two rows with different indices A,A' differ in some membership bit j. If j is in A but not A', then every product of row A has j in its output index. In row A' exactly inputs whose indices contain j can produce such outputs. Their total mass is <=E+w N_j. The reverse bit difference is symmetric.

For two distinct rows with the same index A, choose a surviving coordinate j where their values differ. Write delta=x_j-y_j, a nonzero polynomial of degree <D. Coarsen the output space to a single discarded-coordinate marker if j belongs to the output index, and the polynomial value of coordinate j otherwise. Coarsening only increases histogram overlap: sum min(a_z,b_z) over any equivalence class is at most min(sum a_z,sum b_z).

For every nonmain input fiber B, the two coarsened histograms agree identically. If j belongs to B, both are the discarded marker of mass |G_B|; otherwise the uniform input coordinate in V maps by the affine bijection u -> (x_j+u)/2 or u -> (y_j+u)/2 to the same uniform distribution. All nonmain input contributions therefore cost exactly their common total E, using min(c+a,c+b)=c+min(a,b) pointwise. Similarly the main fibers with j in B cost exactly w N_j at the discarded marker.

The remaining T_j main fibers avoiding j give uniform histograms on affine hyperplanes in V, each of mass w and per-point weight w/q^h. For any B such that delta(alpha_B)=0 the affine hyperplanes of the two rows coincide. Cancel all such common histogram contributions exactly before bounding the overlap of the two residual mixtures. There are t<=min(h,T_j) such B, by the nonzero-polynomial root bound. They cost w t. For any residual B the two affine hyperplanes from that same B are disjoint. For different B,B' the two evaluations are independent, since constants and the polynomial X give a nonsingular 2x2 evaluation matrix at distinct points. Hence any affine translate intersection contains exactly q^(D-2) points, and the histogram overlap is exactly w/q. The inequality

    min(sum_i a_i,sum_j b_j) <= sum_{i,j} min(a_i,b_j)

holds for nonnegative reals (iterate min(a+b,c)<=min(a,c)+min(b,c)). Applying it pointwise and summing proves residual overlap <=w(T_j-t)(T_j-t-1)/q. This controls collisions even if many distinct input indices have the same union with A; no disjointness of outputs is assumed.

The increment in t+(T-t)(T-t-1)/q when t increases by 1 is 1-2(T-t-1)/q, nonnegative under q>=2T. This proves (2). Compared with the first Boolean construction, nonmain mass is charged only once and all common root hyperplanes are removed before counting cross-fiber pairs.

## 3. Four-block asymptotic code

Take any integer b>=3 and m=4b, k=4. Partition [m] into four labeled b-element blocks identified with the cyclic group Z/bZ. Take a subset U of size a=max(1,floor(log b)) in that group. Use one-hot supports of the words

    (x, y, x+t, 2x+y+t),   x,y in Z/bZ, t in U.

All words are distinct (the first three entries recover x,y,t), so M=b^2 a. Each coordinate value in each block is uniform across words: x and y range independently; x+t is uniform for each t; and 2x+y+t is uniform via y. Thus N_j=M/b for every j. The relation fourth = first+second+third in Z/bZ implies any two distinct words differ in >=2 positions: agreement in any three implies agreement in the fourth, using only addition and subtraction. Therefore d=2. This does not require b to be a prime power.

Choose D=2b-1, h=2b-2, L=4b-4. The main exponent hL=8(b-1)^2. Choose q the smallest power of 3 at least b^3 a log b; in particular q>=M and q>=2T for large b, and log q=(3+o(1))log b. By (1), the first possible nonmain size is s=6, where D(m-6)-hL=L-2D=-2. Using binom(4b,s)<=(4b)^s and the geometric-series estimate gives

    E/(M w) <= (4b)^6/(M q^2) * 1/(1-4b/q^D)
             = o(1/b).

For large b, (2) now gives

    R/n <= 1/b + h/M + M/q + E/(M w) = (1+o(1))/b.

Also log n=(24+o(1))b^2 log b and log log n=(2+o(1))log b. Thus

    limsup_b (R/n) sqrt(log n/log log n) <= sqrt(12).

Since the construction is available for every integer b and adjacent log orders have ratio tending to 1, for each sufficiently large N one can use the largest b with n_b<=N; then n_{b+1}>N and log n_b/log N->1. The bound transfers to F(N). This sharpens the former upper constant 3sqrt(2) without changing the order.

## 4. Explicit 48-digit counterexample

Take m=14, k=6, d=3, D=3, q=757 (prime). Number the bits 0,...,13, identify subsets with their integer bitmasks, and take C to be the cyclic rotation orbits of the three masks

    221, 1445, 1607.

The [Lean certificate](../sims/MedialCodes24.lean) checks that the 42 generated masks are distinct, of weight 6, all distinct pairs have intersection <=3, and each point belongs to exactly 18 masks. There are 1176 ordered pairs whose union has weight 9. A nonmain union of weight 9 must be the union of two distinct main masks: their union has size at least 9 and is contained in the given union. Thus at most 1176/2=588 different size-9 nonmain indices are possible. At larger sizes simply use all subsets. The resulting integer upper bound is

    w=q^16,
    e=588 q^15 + 1001 q^12 + 364 q^9 + 91 q^6 + 14 q^3 + 1,
    E<=e,    n=42w+E.

Here N_j=18, T_j=24, h=2. From (2),

    R <= E + w(20+462/q).

The exact integer inequality

    2(20 q w+462 w)+q e < 42 q w

is kernel checked by ordinary decide, without axioms. It implies R<n/2 even with the actual E in place of e. Also 10^47<=42w and 42w+e<10^48, kernel checked; thus the constructed magma has exactly 48 decimal digits in its order. Primality of 757 follows from checking all potential divisors 2..27 and 28^2>757; both checks are axiom-free. The main code and pair count are verified by finite decision procedures using only propext, not by trust in a numerical search. No claim is made that this code minimizes the order.

## 5. Scope and formal evidence

[MedialCodes24.lean](../sims/MedialCodes24.lean) checks twelve named declarations on the exact code, ordered union count, prime test, min cancellation, concrete root-pair bound and integer inequalities; all use only standard axioms (six axiom-free). The general construction and asymptotic estimates are analytic. The earlier algebraic-closure and histogram coarsening/mixture proof interfaces are available in [MedialBoolean24.lean](../sims/MedialBoolean24.lean). Neither this file nor the earlier ones constitute end-to-end formalization of the finite-field histogram theorem.

The new upper constant and smaller witness are author-level; independent mathematical review and external priority remain open. The adaptive common-survivor proof in [sharp idempotent extremal order](sharp-idempotent-order-agent24.md#31-stronger-common-survivor-charging-2026-12-10-new-proof) improves the lower constant from 1/sqrt(6) to 1/2; the upper constant sqrt(12) remains unchanged. The idempotent extremal order is already settled up to constants; remaining natural questions are the optimal constant, much smaller explicit witnesses, and exact-order rather than bounded-size constructions. No original-problem count increment.
