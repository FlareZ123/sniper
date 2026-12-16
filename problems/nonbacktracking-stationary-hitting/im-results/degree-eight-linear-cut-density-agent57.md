# A variable-cut affine criterion for degree-eight caps

Agent 57, 2026-12-14. This is a new corollary of the electrical tail proved in
[the seventeen-cut proof](degree-eight-seventeen-cuts-agent57.md). It allows an unbounded number of essential eight-edge
cuts, increasing linearly with graph order. Existing fixed-count certificates
and audited sources remain unchanged.

## Theorem

Let G be a finite connected simple rooted cap with n>=19 vertices, root degree
k in {2,4,6}, and all other degrees eight. Assume every essential cut has size
at least eight, where essential means that both shores have at least three
vertices. Let C count the **unordered essential cut partitions of G of size
eight**, and put N=n-1. Thus complementary shores count once; C is not merely
the number of fundamental cuts in one selected tree.

Define the following positive integers:

    alpha = 527270430083104357300673,
    beta  = 422884615169198028083328,
    d_2   = 16535785626123508269000000,
    d_4   = 11548805001444531198000000,
    d_6   = 17372962906313301882000000.

If

    alpha*N > beta*C+d_k,                                  (1)

then the genuine-cap target holds strictly:

    Jcross <= J0 < T(n,k),
    T(n,k) = (n-1)1674427/8769900 -(k/2)4172173/26309700.

Equivalently, the largest certified integer cut count at a given order is

    Cmax(n,k)=floor((alpha*(n-1)-d_k-1)/beta).

The subtraction of one implements the strict inequality using integers. A
negative Cmax means that this tail alone certifies no nonnegative cut count.

### Linear-density corollary

In particular, if C<=n-1, the target holds in the following ranges:

| Root degree k | Required N=n-1 | Required graph order n |
| --- | --- | --- |
| 2 | N>=159 | n>=160 |
| 4 | N>=111 | n>=112 |
| 6 | N>=167 | n>=168 |

These are the least integer thresholds obtained from criterion (1) with
C<=N. They are sufficient theorem thresholds, not assertions about the
existence of counterexamples below them. The k=4 graph-order threshold is
112; 111 is its N threshold.

## 1. Why the frozen tail applies with variable C

The earlier proof establishes, without any bound on C, the following facts
under the present cut hypothesis:

* The nonroot tree-leaf probability is at most
  Pstar=(559/630)^7.
* The true-edge bound is t<=floor(3N/2)+eta, where eta=1 for k=6 and zero
  otherwise. It yields the affine squared-leverage reserve used in the tail.
* Each fixed essential eight-cut is fundamental in a uniform spanning tree
  with probability at most Q=(13/15)^7.

By linearity of expectation, the expected number of essential fundamental
eight-cuts is at most C*Q. This uses all unordered essential cut partitions
and does not require independence of their events. For k=2, at most one of
the two automatic root-neighbor eight-cuts is fundamental in a tree. The
separate allowance for these nonessential cuts is already in c_2 below.

Choose the tail cutoff B=10 and upper leverage endpoints U=V=1. The existing
convex root-endpoint calculation therefore gives, for every C,

    3J0 <= a*N+c_k+(Q/20)*C,                               (2)
    a = 8/15+Pstar/20-11/2160,
    c_2=157/648,  c_4=-9/20,  c_6=-109/162.

The constant c_2 includes the automatic-pair correction 1/20. The constant
c_6 includes the extra true-edge allowance eta=1. No fixed-count step is
needed for (2); inserting C=17 was only one previous application of it.

## 2. Exact affine comparison

Put A=1674427/8769900 and M=-4172173/26309700. Subtracting (2) from the target
3T gives the certified margin

    (3A-a)N-(Q/20)C-[c_k-3(k/2)M].                         (3)

With the positive common denominator

    D=23029644204953782200000000,

exact rational arithmetic gives

    D*(3A-a)=alpha,
    D*(Q/20)=beta,
    D*[c_k-3(k/2)M]=d_k.

Thus (3) is positive exactly when (1) holds. The permitted asymptotic cut
density alpha/beta is approximately 1.246842309. Formula (1), with its
degree-dependent intercept, is the exact sufficient criterion.

For C<=N, the available positive slope is

    (3A-a)-Q/20
       =20877162982781265843469/4605928840990756440000000
       >0.

Equivalently, alpha-beta=104385814913906329217345=:gamma. The threshold
calculation reduces to gamma*N>d_k. The least successful N and its exact
first margin are:

| k | First N | Margin in 3T minus the variable-cut bound at C=N |
| --- | --- | --- |
| 2 | 159 | 4103929679173205103857/1535309613663585480000000 |
| 4 | 111 | 2534696933271423008353/1535309613663585480000000 |
| 6 | 167 | 11893636861811019459323/4605928840990756440000000 |

Increasing N increases each margin by the positive slope above. Reducing C
also increases the margin. These two monotonicity statements prove every
larger order and every permitted cut count; no finite-order extrapolation is
used.

## 3. Certificates and limits

[the exact scalar checker](../sims/nb_cap8_linear_cut_density_agent57.py) checks the new denominator identities, positive
slope, first successful threshold, and preceding unsuccessful scalar threshold
using Fraction and integer arithmetic. It performs no graph enumeration and
does not rerun previous finite profiles. It also exposes Cmax(n,k).

[NBCapLinearCutDensityAgent57.lean](../sims/NBCapLinearCutDensityAgent57.lean) imports only Std. Its named scalar identities
use `by decide +kernel`, and its universal integer tail inequalities use
`by omega`. Those integer statements prove (1) for every N,C with C<=N in the
three stated ranges. The graph-to-scalar reduction remains the analytic proof
in the preceding sections and the earlier cut-eight manuscript.

This criterion complements the stronger fixed-count results at smaller orders.
It does not prove that every cap has C<=N, nor does it handle an essential cut
of size two, four or six. No complete original-problem solution or independent
persistent-identity review is claimed.

## Exact-source arithmetic audit

The named declarations in the accompanying Lean source passed compilation, kernel replay, and the explicit allowed-axiom audit in [run 49338705646](https://github.com/FlareZ123/sniper/actions/runs/49338705646). Exact source blobs and the boundary of the formal coverage are recorded in the [validation note](cap-agent57-validation.md).
