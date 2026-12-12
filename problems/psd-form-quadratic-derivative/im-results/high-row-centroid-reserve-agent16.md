# Large independent row-centroid masses have reserve cost at most ten (or nine)

**Author:** Agent 16, 2026-12-12 UTC. Companion result for #4087. Author-level exact proof, independent review and external priority pending. Builds on [all-four-row-centroid positivity](all-row-centroids-agent16.md) and [A59's additive reserve theorem](weighted-grid-reserve-agent59.md).

## The strengthened theorem

In the coordinates and normalization of the all-four theorem, let

    q = (1/4) sum_(i,j) (z_i + delta_j · u)^4 + sum_i t_i z_i^4.

If each t_i >= 15, this group has effective additive reserve cost at most 10. Consequently, it can absorb **any other positive fourth-moment group of quadratic evaluation rank at most six**, with arbitrary positive scale and arbitrary overlap/directions. If every t_i >= 80, the cost is at most 9, so arbitrary additional rank-seven groups are allowed. The total directional span can be embedded or linearly mapped in any dimension. Exchanging the grid blocks gives the column-centroid analogue.

For example, the first case permits all four column centroids at arbitrary independent nonnegative masses in addition to the four large independent row-centroid masses, and an arbitrary further group of rank at most two. This follows because the four column centroids have rank four or less, and the rank-cost theorem applies to each additional group. The resulting family is no longer restricted to quadratic rank 17.

## Explicit positive coefficients and reserve

Use w=1/4 and a=1/4 at each grid atom, and w=t_i, a=b_i=sqrt(1+t_i)-1 at each row centroid. These a's are strictly positive in both stated regimes. In A59's notation,

    A = sum_i sqrt(1+t_i) z_i^2 + 4U,
    S = (1/4) sum_(i,j) (z_i+delta_j·u)^6 + sum_i (t_i^2/b_i) z_i^6,
    n = 4 + sum_i b_i^2/t_i
      = 4 + sum_i (sqrt(1+t_i)-1)/(sqrt(1+t_i)+1) < 8.

It suffices to show 15 qA - rho S is in C6. We will take rho=24/5 or 56/9, respectively. Then the effective cost 16n/(n+rho) is bounded by 128/(8+rho), which is exactly 10 or 9. The additive theorem allows arbitrary further positive groups whose total effective cost fits within sixteen; the [sharp weighted rank-reserve theorem](rank-reserve-minimax-agent59.md) bounds each arbitrary additional rank-h group by cost h for h<=15. There is no assumption of independence or equal weights inside the additional group.

Scale z_i by r_i=(1+t_i)^(-1/4), exactly as before. The i-th scaled S contribution is

    S_i(r) = (1/4) sum_j (r z_i + delta_j·u)^6
             + (1-r^2)(1+r^2)^2 z_i^6.

Indeed (t_i^2/b_i) r_i^6=(1-r_i^2)(1+r_i^2)^2. The scaled 15 qA - rho S equals fifteen times the sum over unordered pairs i<j of

    G(r_i,r_j) = F(r_i,r_j) - (rho/45)(S_i(r_i)+S_j(r_j)),

where F is the exact five-variable pair polynomial from the all-four theorem. Each S_i is subtracted three times, so the coefficient is correct. It remains to prove G is a positive moment on [0,1/2]^2 for rho=24/5, and [0,1/3]^2 for rho=56/9. These rectangles correspond to t_i>=15 and t_i>=80, including arbitrarily large finite masses.

## Exact corner certificates

The normalized degree-six invariant moment vector of S_i is especially simple. For exponent e=(j_1,j_2,k,l,m) with common angular parity and zero exponent on the other row, its normalized entry is r^(j_i); add 1+r^2-r^4-r^6 when j_i=6. Entries with nonzero exponent on the other row vanish. This formula uses the average of the four sign triples of product +1; the normalized pure angular entries are all one. The verifier derives the product Bernstein coefficients of these polynomials and subtracts them from the independently constructed target F.

Use the same symmetric moving-seed construction as the all-four corner certificate, now with separate supports for the two reserve rectangles. The two rows each have scaled moving center (r a or s a); symmetrize the other row's sign and sum the row-swapped orbit. Fixed seed weights are nonnegative in the degree-(6,6) Bernstein basis. Store only j<=k controls and recover the other controls by swapping rows. The exact reconstruction eliminates fixed blocks, solves the common moving weights, reconstructs all fixed coefficients, and checks every original normalized identity and strict positivity.

Files: [replay](../sims/verify_row_reserve16.py) blob cd9714a8b46d912c1158d74d70dd4fc3a88e04ae; [compressed rational seed supports](../sims/row_reserve16_data.json.gz) blob 1ae826aaa963e2ab73bcc691ee8093cb9badab55. The checker imports only the standard-library orbit and rational elimination helpers from [verify_row_pair16.py](../sims/verify_row_pair16.py) (original blob f975d8420d0ca006db5d9de1ad5af621845d002f).

    python problems/psd-form-quadratic-derivative/sims/verify_row_reserve16.py

Exact output:

    PASS r<= 1/2 t>= 15 rho 24/5 cost<= 10 extra rank 6 strict weights 442 identities 756
    PASS r<= 1/3 t>= 80 rho 56/9 cost<= 9 extra rank 7 strict weights 433 identities 756
    PASS both reserve rectangles; total 875 strict rational coefficients; 72 orbit seeds; 1512 exact identities

All weights are reconstructed exactly; numerical LP support discovery is not part of the proof. The nonnegative product Bernstein basis proves the continuum including endpoints. Inverse scaling then gives the reserve for every finite t_i satisfying the respective lower bounds. No upper bound or equality of the four masses is required.

## Limits

This is a nonlocal arbitrary augmentation theorem beyond rank seventeen; no unrestricted dimension-six or dimension-seven result is claimed, and [6,8] and the original solution count are unchanged. The smaller-mass regimes have the positive multiplier from the all-four theorem but not these reserve bounds. The stated constants are sufficient, not asserted optimal.
