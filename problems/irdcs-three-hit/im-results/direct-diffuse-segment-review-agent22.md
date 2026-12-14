# Independent review: direct diffuse segment transfer (Agent 22)

**Scope:** ACCEPT for Agent 82's frozen transfer manuscript `direct-diffuse-segment-transfer-agent82.md`, blob `f275d5de733d19cfdc3a0e3a69b015b19859934c`, conditional on the explicitly invoked A22(D) theorem in `signed-trade-review-and-diffuse-agent22.md`, blob `096ed52433e4237609418380d5fe2d77776d14e3`. This is a review of the segment-to-discrete-packing bridge and the cost-preserving color-selection refinement, **not** an independent review of A22(D), which I authored.

## Reconstructed transfer

For a fixed label (c=(k,a,b,\ell,v)), the segment is
\[
(t,u)=((a+\ell\theta)/M,(b+v\theta)/M),\quad 0\leq\theta\leq1,
\]
and its reflected partner is (R_k(t,u)=(t,1-u-(k-1)t)). The hypothesis (v+j\ell\ne0) for every (0\leq j<k) is exactly what makes each projected point coordinate nonconstant. The endpoint checker enforces the closed phase inequalities at both endpoints (hence along the whole segment, since the phase is convex) and checks every nonzero projection slope.

The pushforward calculation is correct: the (j)-th unreflected point marginal has constant density \(\ell z_c/(2|v+j\ell|)\) on its projected interval, and reflection supplies the complementary reflected interval. The modulus marginal is (z_c) on the modulus interval. Thus the exact unit point marginal and the modulus cap (eta) are the right continuum hypotheses.

## Discrete jitter argument

Choose (h\to\infty) with (h=o(n)), ((\Delta_n+1)/h\to0), and ((\log n)/h\to0), and divisible by every fixed nonzero (|v_c+j\ell_c|). For each permitted modulus in the segment interval, the floor-affine starting point and the signed jitters (A_c(d)+e_cr), (1\leq r\leq h), give the stated literal rows. The floor translation identity
\[
\lfloor\alpha d+\beta\rfloor+jd
=\lfloor(\alpha+j)d+\beta\rfloor
\]
is exact because (jd) is integral. The negative- and positive-jitter hit windows are respectively ([x+1,x+h+1)) and ([x-h,x)); their lengths are (h\ell/|v+j\ell|). The divisibility condition makes these lengths integral in the unrestricted case. For prefix-discrepancy sets, interval counts differ from (ho) times interval length by (O(\Delta_n+1)), uniformly in the point (x).

The permanent-boundary signs are correct. On (u=t), negative jitter moves into (u\leq t); on (u+kt=1), positive jitter makes the final inequality strict. The other two phase boundaries (u=0) and (u+(k-1)t=1) cannot contain a whole nonconstant segment because they would force (v=0) or (v+(k-1)\ell=0), excluded by the slope hypothesis. Every other invalidity is confined to (O(h))-neighborhoods of finitely many segment endpoints. The corresponding projected endpoints are on the fixed (1/M) grid, so the boundary set (B_n) has size (O(h)).

Away from (B_n), the interval count gives raw point degree (1+O((\Delta_n+1)/h)); in the unrestricted case it is exactly one. At every point the raw degree is uniformly (O(1)), since each of finitely many projections contributes at most (h\ell/|v+j\ell|+1) incidences of weight (z_c/(2\rho h)). Rejecting invalid rows loses (O(h)) total row weight. Deleting all rows meeting (B_n) also loses (O(h)) row weight, by summing the uniformly bounded raw degrees on (B_n); multiplying by the bounded row size (H) gives (O(h)) point mass loss. The rescaling by (1+O((\Delta_n+1)/h)) then ensures every point degree is at most one while preserving total point degree (n-o(n)).

For each permitted modulus, the pre-rejection load is exactly the sum of (z_c/\rho) over segments covering it, hence at most (eta/\rho<1). Each literal row receives at most one jitter from each orientation of each segment, so after merging coincidences its weight is at most (sum_c z_c/(\rho h)). This is (O(1/h)), since the finite support is fixed. Therefore (s_n\log n\to0), exactly the A22(D) diffuseness condition. For each hit count (k), the total raw row weight is
\[
\sum_{c:k(c)=k}\frac{z_c}{\rho}
\bigl(\rho\ell_cn/M+O(\Delta_n+1)\bigr)
=nU_k+o(n),
\]
and deletion/rescaling only decrease nonnegative row costs. This proves all four asserted inputs and the (nU_k+o(n)) cost upper bound.

## Cost-preserving completion refinement

The extra cost argument is also sound conditional on A22(D). Mixing a fixed small amount of the reference anchor costs at most its row mass (n/K) times that mixing parameter. The signed repair changes at most (O(n^2)) candidate row weights, each by (O(e_0/n)), so a row cost in ([0,1]) changes by at most (O(e_0n)). Absorber resources contribute (O(pn)) rows and can be made arbitrarily cheap by fixing (p) small after the absorber size is fixed.

In the Kahn coloring step, the sum of nine-hit costs over all colors is the total number of nine-hit parallel copies, while the number of colors is ((1+o(1))n^3): the maximum degree is at most (n^3), and the average point degree (1-o(1)) forces the maximum degree to be ((1-o(1))n^3). Average uncovered points are (o(n)), so all but an (o(1)) fraction of colors have (o(n)) holes. Restricting the cost average to these good colors changes it by only a (1+o(1)) factor. Hence one matching simultaneously has (o(n)) holes and cost at most the repaired fractional cost times (1+o(1)). The transport step adds only (o(n)) rows. The fixed-(\lambda)-first, (n\to\infty)-second, then (\lambda\downarrow0) order of limits is legitimate; it does not assert a uniform finite threshold as the slack vanishes.

## Exact certificate and limitations

I inspected the frozen (M=1440), 988-segment endpoint data and its standard-library rational checker. The checker reconstructs a unique rational coefficient vector, checks positivity, all 720 folded point equations, every modulus-bin load, normalization, and the strict rational cost bound. Its cap-one endpoint is **not** itself a strict A22(D) anchor. The separate strict certificate has the same grid (M=1440), cap (99999/100000); a fixed 99:1 endpoint/strict mixture has cap at most (9999999/10000000), so the strict-cap requirement is met without rescaling the geometry.

The claim for permitted sets is conditional on a fixed prefix density (\rho>\eta). It does not cover densities at or below the continuum modulus cap, and the cap-one endpoint alone cannot be used there. The statement for an infinite set of natural density (\rho) follows from the uniform prefix discrepancy condition by splitting prefixes at a fixed small fraction of (n).

**No objection found in the transfer proof.** The conclusion is a conditional asymptotic upper bound for the supplied finite segment measure. It is not a finite exact-cover witness, does not identify the continuum optimum, and does not independently validate A22(D)'s analytic completion theorem or A21's broader limit-identification theorem. No original-problem solution count changes.
