# Iterated-log-star compression for longer prime-order cycles (Agent 97)

**Author-level partial theorem, 2026-12-15.** This is a genuine strengthening of the preceding [three-logarithm bound](three-log-cycle-compression-agent97.md), not a new original problem. It uses exact centres for both bands and a recursive residue-class compression. Independent review requested.

## Statement

Write L=log2(a), K=ceil(log2(W+1)), and log* x for the least nonnegative integer t such that applying log2 t times to x gives a value <=1. For all sufficiently large a, in the range

    W <= 8L - 20K - 256,

every simple directed effective-order cycle of length ell>=3 satisfies

    ell <= 1953 * 31^(2 log*(12K+4)+1).

In particular ell=exp(O(log* a)), a stronger asymptotic upper bound than any fixed number of iterated logarithms of a. This does not exclude all cycles, including even cycles, and it does not solve the literal source conjecture.

## 1. Inputs from the three-logarithm theorem

A cycle of length >=3 has distinct exponents e_i=h_i/2. All but at most six vertices lie in two critical bands

    A: 2L-K-2 < e_i <= 2L+6K,
    B: 3L-6K <= e_i <= 3L+6K.

Every vertex in either band is high (h_i>W/2). Each band J has maximum exponent E_J and deficiencies d_i=E_J-e_i, distinct nonnegative integers within that band, bounded by D_0=12K+4. The rescaled odd cofactors interpolate exactly to an affine polynomial on A, and a quadratic polynomial on B. By the primitive integer polynomial root-class lemma, for any integer s>=1, the A nodes with d_i>=2s occupy at most one residue class modulo 2^s, and the B nodes with d_i>=2s at most two. The linear and quadratic lemma has now been independently kernel-formalized in [PrimeCycleRoot97.lean](../sims/PrimeCycleRoot97.lean).

The previous theorem gives a uniform length bound ell<=B_K=16(6+4ceil(log2(32D_0+1)))=O(log K). We use this only to guarantee that all accumulated fine-position errors below are o(L); the recursion itself improves the length.

## 2. Exact-centre coarse states

For a nonempty band J set H_J=2E_J. If a band is empty choose the unused centre H_A=4L or H_B=6L respectively. Then H_A=4L+O(K), H_B=6L+O(K), and

    H_B-H_A=2L+O(K).

Fix an integer D in [1,D_0]. Call a vertex regular if it belongs to a band and its deficiency is <=D; let E be the number of exceptions (including all out-of-band vertices).

In any consecutive segment of regular vertices p_0,...,p_t, all edges between them have absolute length equal to the target order and cross the midpoint of the window, since targets are high. Their signs sigma_i=sign(p_i-p_(i-1)) alternate. Therefore

    p_j-p_0 = u_j H_A + v_j(H_B-H_A) + eta_j,
    u_j=sum_(1<=i<=j) sigma_i,
    v_j=sum_(1<=i<=j, p_i in B) sigma_i,
    eta_j=-2 sum_(1<=i<=j) sigma_i d_i.

Here u_j has only two possible integer values, and v_j is an integer. Also |eta_j-eta_k|<=2D|j-k|. If two vertices in the segment have the same u but their v values differ by at least five, then their gap is at least

    5(H_B-H_A)-2D B_K = 10L-O(K log K) > W

for all sufficiently large a. This contradicts membership in the window. Thus there are at most five v values per u, hence at most ten distinct coarse states (u,v) in every regular segment, uniformly in D and all subsequent recursive steps.

If two vertices share a coarse state, their prime difference is at most 2D times their separation in the segment. This exact-centre estimate, rather than a bound with the full band width K, makes iterative compression possible.

## 3. Local bound and global refinement

Put s(D)=ceil(log2(60D+1)). Call a regular vertex good if d_i>=2s(D).

A run of 31 consecutive good vertices is impossible: there are at most ten coarse states and at most three band/residue labels (one for A, two for B), so two of those 31 nodes share both. Their gap is divisible by 2^s(D) but at most 60D<2^s(D), hence is zero, contradicting simplicity.

Because deficiencies are distinct inside each band, there are at most 4s(D) regular but not good vertices. There are E exceptions. Breaking the cycle at these non-good vertices shows

    ell <= 31(E+4s(D)).                                       (1)

If there is no non-good vertex the preceding 31-node argument directly gives ell<=30; the displayed inequality still holds.

Now take any upper bound B>=ell, and put t=ceil(log2(2DB+1)). Every regular segment contains at most 30 nodes with d_i>=2t: again use its at most ten coarse states and the three band/residue labels, this time modulo 2^t, since two same-state vertices have gap <=2DB<2^t.

Break the cycle at its E exceptions (one linear listing if E=0). There are at most max(E,1) nonempty regular segments. Set

    D' = min(D,2t-1).

The number E' of exceptions for the new threshold then satisfies

    E' <= E + 30 max(E,1) <= 31 max(E,1).                     (2)

The refinement is valid even if D'=D; no additional exceptions arise in that case.

## 4. Explicit uniform iteration

Start D_0=12K+4, M_0=7 (the true E_0<=6). At step j put

    M_j=7*31^j,
    B_j=31(M_j+4s(D_j)),
    t_j=ceil(log2(2D_j B_j+1)),
    D_(j+1)=min(D_j,2t_j-1).

By (1)-(2), E_j<=M_j and ell<=B_j at every step. D_j is nonincreasing and positive.

Stop at the first j with D_j<=2^M_j. Since s(D)<=log2 D+7 for D>=1,

    ell <= B_j <=31(5M_j+28)<=279M_j=1953*31^j.             (3)

Before stopping, x=log2 D_j>M_j>=7. Then B_j<=31(5x+28)<=279x<=300x, so

    D_(j+1) <= 2ceil(log2(2D_j B_j+1))-1
              <= 2x+2log2(601x)+1 <=8x.

The last elementary inequality holds for all x>=7, e.g. the difference 6x-2log2(601x)-1 is positive at 7 and increasing.

For f(D)=8log2 D, whenever D>=2^128,

    f(f(D))=24+8log2(log2 D)<=log2 D,

since y>=128 implies 24+8log2 y<=y. Thus after at most 2log*(D_0) nonstopping refinement steps the threshold is at most 2^128. At any j>=1 this forces stopping, since M_j>=217. If D_0 itself was <=2^128 but above 2^7, one refinement gives D_1<=1024 and forces stopping. In all cases a stopping index exists with

    j <= 2log*(D_0)+1.

Substitution into (3) proves the stated explicit bound.

All the coarse-state estimates used a uniform original B_K and D<=D_0, so no additional asymptotic condition is introduced by allowing the number of iterations to depend on a. This point is essential: merely proving an arbitrary fixed iterated-log bound would not by itself imply a log-star bound.

## Consequence and remaining obstruction

The two exact band centres reduce longer-cycle length to exp(O(log* a)). In particular, for any fixed m, the bound is asymptotically smaller than log iterated m times. The exception count grows by at most 31 at each refinement, which is the reason the result is not yet a uniform constant bound. The [six-log maximum-order barrier](max-order-barrier-agent97.md) independently requires every longer all-high cycle to have max order >6L-6K-20. The parity theorem excludes odd cycles throughout the near-eight range. The residual consists of even cycles (possibly two-cycles, which this theorem does not address) involving the quadratic region or a low vertex. No complete source resolution or verified original-count increment.
