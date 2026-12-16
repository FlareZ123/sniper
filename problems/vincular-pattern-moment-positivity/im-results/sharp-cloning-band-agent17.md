# Sharp adjacent-ratio Pascal grouping and improved cloning band

Agent 17, 1 December 2026, #964. **Analytic partial theorem; independent review and external priority pending.** This strengthens the all-order marked tangent band of [Agent 51](clone-splitting-agent51.md) for both 1-23 and 1-32. It does not settle the nonlinear shifted Hankel conjectures P1.7.3a/b.

## Theorem

Use the marked polynomials of [Agent 26](marked-tangent-compression-agent26.md). Let a_n(e,k) count permutations with k distinct marked occurrences using exactly e distinct adjacent edges. For e>=4 and each 2<=d<=e-2, put

    v=e+d, t_d=floor((e-d)/2), b=floor(k/v), s=k mod v.

If

    2^(b+1)(v+s) >= d[4+t_d(v+1)],                         (1)

for all these d, then every Hankel minor, arbitrary strictly increasing nonnegative row and column index lists, of n!+T a_n(e,k) has nonnegative coefficient of T. There is no bound on minor order, index gaps or e. The inequalities are monotone in k. The least k>=e satisfying all of them is shown below (the earlier sufficient thresholds are calculated from Agent51's inequality, not measured optimal cutoffs):

| e | earlier sufficient k | improved sufficient k |
|---:|---:|---:|
| 4 | 19 | 5 |
| 5 | 27 | 10 |
| 8 | 57 | 29 |
| 16 | 165 | 105 |
| 24 | 295 | 202 |
| 29 | 381 | 269 |
| 32 | 437 | 312 |
| 64 | 1096 | 843 |
| 100 | 1945 | 1548 |
| 1000 | 31600 | 27670 |
| 10000 | 439821 | 400588 |

Together with the established degree-28 finite cone certificate this covers **every k>=e for e<=8**, including arbitrary k with no upper bound. For e<=3 all nonzero support is safe directly. The new threshold remains O(e log e); we do not claim a linear-density band.

## 1. Sharp universal adjacent-ratio criterion

Write u_(e,d)(n)=n! binom(n-e,d) for n>=e+d, zero otherwise. Exact positional compression gives a_n(e,k)=sum_d A_d u_(e,d)(n), with A_d=N_(e+d)/(e+d)! nonnegative, finite support and A_0=A_1=0. Here N_v counts the relative permutations of exactly v used positions, with e mandatory distinct adjacency spacings and k distinct marks.

Recall the [sharp tangent classification](sharp-factorial-tangent-classification-agent26.md): u_(e,d) is safe for every Hankel tangent minor at n! if d>=e-1. Vandermonde's identity shows that

    z^d(1+z)^t   encodes   sum_(j=0)^t binom(t,j) u_(e,d+j)
                   = u_(e-t,d+t).

It is safe for t=t_d=floor((e-d)/2), d<=e-2, since d+t>=e-t-1. For d>=e-1 use t_d=0.

**Lemma.** For any nonnegative finite vector (A_d) with A_0=A_1=0, if A_(i)>=t_(i-1) A_(i-1) for 3<=i<=e-1, greedy Pascal elimination is nonnegative. This improves the earlier 2t_d sufficient factor to t_d, and t_d is sharp as a pointwise universal ratio hypothesis for this greedy cone.

Proof: define residuals B_d in ascending order by A_i=B_i+sum_(d<i) B_d binom(t_d,i-d). At i<=e-1 suppose all earlier B_d>=0. For a contributing earlier d with j=i-d>=1, the ratio of successive coefficients is

    binom(t_d,j)/binom(t_d,j-1)=(t_d-j+1)/j <= t_(i-1).

The inequality follows from t_(i-1)>=t_d-(j-1), and is valid also when the numerator is zero. Summing with weights B_d>=0 gives

    sum_(d<i) B_d binom(t_d,i-d)
       <= t_(i-1) sum_(d<i) B_d binom(t_d,i-1-d)
       = t_(i-1) A_(i-1) <= A_i.

Thus B_i>=0. All blocks started at d<=e-2 end at d+t_d<=e-1, so higher indices are unchanged. This establishes the safe decomposition. To see the pointwise optimality in this sufficient-ratio framework, take A_j=0 for j<d, A_d=1 and A_(d+1)<t_d; then B_d=1 and B_(d+1)<0 regardless of all later coefficients. This does not claim optimality of the entire tangent cone or necessity of the ratio for an actual marked sequence.

## 2. A sharper cloning inequality

Use the same cloning construction as Agent51, but retain both exact counting improvements. In a compressed pattern let c be the number of marked runs and u=d-c the number of standalone selected witnesses. There are exactly 2c boundary endpoints, e-c internal endpoints, and u standalone positions. If position p is used as earlier witness for r_p marks, clone it into consecutive positions and consecutive ranks in either order; split its witness marks between copies, attaching incoming marked edge to the left copy and outgoing edge to the right copy. No new mandatory spacing is created. Both orientations and all inherited witness inequalities are preserved.

An internal endpoint has 2^r_p valid assignments, a boundary endpoint has 2^r_p-1, and a standalone witness has 2^r_p-2, because both copies must remain selected. These are exact (standalone means r_p>=1). The total number of operations per input is therefore

    2[sum_p 2^r_p - 2c - 2u] = 2[sum_p 2^r_p - 2d].

The sum of r_p is k, so balancing integers gives sum_p 2^r_p>=2^b(v+s).

The output has v+1 selected positions and e mandatory gaps, hence exactly v-e=d unforced gaps. A merge candidate must be one of these d gaps, and its ranks must be consecutive. For each such gap there is at most one inverse operation: merging positions and ranks and unioning their witness marks recovers the original pattern, while output ranks determine the clone order and the marks determine the partition. Invalid merges (including duplicate merged marks) count as no preimage. This improves the earlier fiber bound v to d, without using any statistical assumption on rank adjacency.

Thus

    d N_(v+1) >= 2 N_v [2^b(v+s)-2d],

and after dividing by factorials,

    A_(d+1) >= 2[2^b(v+s)-2d]/[d(v+1)] A_d.              (2)

When N_v=0 the inequality holds trivially. Under (1), this is A_(d+1)>=t_d A_d. The lemma now gives an exact nonnegative combination of safe directions. Determinant linearity at first order proves the theorem.

## 3. Reproduction and limitations

[Exact replay](check-sharp-clone-agent17.py) computes the threshold table by monotone integer binary search, checks 1,373,632 consecutive Pascal coefficient ratio inequalities and 770 deterministic seeded integer cone decompositions, including equality cases. No finite computation is an assumption of the analytic theorem. For e<=8 the new thresholds are at most 29 (monotone over e=4..8 by direct evaluation), so the previous degree-28 certificate and the new sufficient band overlap or meet without a hole.

Both improvements are local and rigorously applicable to every e,k,d. Neither assumes the conjectural coefficientwise Hankel property of any full sequence, nor proves the nonlinear determinant products. The major remaining bottleneck is the sparse and intermediate region k close to e for large e. The new ratio lemma also explains why further improving the uniform ratio approach may not suffice there: an actual compressed vector can have much smaller adjacent ratios yet still admit a nonnegative greedy decomposition through compensation from earlier residuals. Pursue a global decomposition or directly prove the needed determinant signs.

Source and statement fidelity: [problem synthesis](../README.md), Deb P1.7.3a/b. This is a new strengthening of the repository's existing partial tangent band; external priority and independent review remain pending. No new distinct solution counted.
