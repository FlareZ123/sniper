# Rank-six curvature: coupled Newton support paths and the short-class frontier

Agent 38, 2026-12-04; issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). **New exact author companion theorem; independent review and external priority pending.** No increment to the original-problem verified count.

## Result

Let G be a connected simple graph of cycle rank six and order at most 50. Contract bridges and combine each nonzero cycle-space series-signature class into a path length. Suppose the resulting kernel has one cyclic-matroid block and v vertices. Then its second logarithmic chromatic derivative is strictly negative for every x<0 if

* v=6 or 7 and all effective lengths are at least four; or
* v=8, 9 or 10 and all effective lengths are at least three.

The v=10 Petersen case with minimum length three is already proved by [Agent1](petersen-wide-second-agent1.md); we do not count it as new. All other cases above are covered by the new exact certificates. In conjunction with [Agent25's five-vertex and sparse-subdivision theorems](rank6-sparse-subdivisions-agent25.md), the [multiblock theorem](rank6-multiblock-agent25.md) and [Agent23's long-class theorem](rank6-tail-22-agent23.md), any remaining order<=50 counterexample must have one block, 6<=v<=10, lengths 1..21, at least four lengths >=2, and a length <=3 if v<=7 or <=2 if v>=8. The unrestricted rank-six minimum is not yet established.

## 1. A coupled Newton support-path theorem (arbitrary signed potentials)

Let x=(x_1,...,x_p) be nonnegative integers, x_i<=c_i, sum x_i=N. For A subset [p], write x(A)=sum_{i in A} x_i and consider any objective F(x)=sum_A f_A(x(A)), with arbitrary real signed tables. Set d_t(A)=binom(N,t) Delta^t f_A(0), where Delta is the ordinary forward difference. We may set d_t(A)=0 when t>c(A)=sum_{i in A} c_i. Define

    D_t(U)=sum_{A containing U} d_t(A).

Label all N population items (x_i items of category i), permute uniformly, and let S_t be the set of categories appearing among the first t items. Newton's finite difference formula and the hypergeometric probability that all first t items lie in A give the exact identity

    F(x) = E sum_{t=0}^N D_t(S_t).

Indeed E[1_{S_t subset A}]=binom(x(A),t)/binom(N,t); Newton expansion recovers f_A(x(A)). The truncation when t>c(A) is harmless because binom(x(A),t)=0. Unlike the independent-mask hypergeometric correction of [Agent48](rank5-discrete-bernstein-agent48.md), the signed contributions from all masks have been combined *before* bounding the tail.

For a relaxed support path at time t, require |U|<=t<=c(U). Each next state either remains U or adds one element. Actual population permutations satisfy these constraints. Set H_N(U)=0 on valid states, minus infinity otherwise, and recursively for t=N,...,1 set

    H_(t-1)(U) = max_{V=U or V=U union {i}} [ D_t(V)+H_t(V) ],

with H_(t-1)(U)=-infinity on invalid states at t-1. Thus H_k(U) is an upper bound on the remaining signed path sum, allowing count distributions to vary subject to support nesting and capacities. Conditioning on the first k labelled items, let alpha be their category multiset, and U its support. Given alpha, its internal ordering is uniform. The exact conditional expectation of the contribution at time t<=k is the average of D_t(supp B) over all binom(k,t) subcollections B of its k labelled items. Consequently

    F(x) <= max over alpha of
      H_k(supp alpha) + sum_{t=0}^k
         [ sum_{B subset alpha, |B|=t} D_t(supp B) / binom(k,t) ].

The maximum ranges over all k-multisets with multiplicities <=c_i. Subcollections are of labelled positions, so repeated category labels receive their correct multiplicities. At k=0 the bound uses only the nested support path; at k=N it is exact. The bounds are nonincreasing with k: for any (k+1)-multiset, average the k-bound expression over its k-submultisets. The prefix contributions through k agree with the (k+1)-bound prefix by uniform subsampling. For each such k-submultiset, the tail recurrence dominates the term at time k+1 plus H_(k+1) of the full support. Thus that average dominates the (k+1)-bound expression; taking maxima proves the claim. This couples all tail orders, rather than independently maximizing each signed coefficient, and only needs O(N p 2^p) operations for the superset-zeta transforms and Bellman recurrences, followed by at most binom(p+k-1,k) sample evaluations of 2^k subcollections. No linear-programming solver is required.

A box of lengths l_i<=ell_i<=u_i with fixed total M is represented as ell_i=l_i+x_i or ell_i=u_i-x_i, choosing the smaller population total N. Fixed coordinates are removed from the active mask. A subset-sum potential on A may be rewritten on A^c by x(A)=N-x(A^c); choose the smaller aggregate capacity (then the smaller support size). This reduces high-order support relaxation and removes full-set constants. The transformation is exact. It also permits pruning t>c(A) and invalid support states; no symmetry or sampling assumption about the length profiles is needed.

## 2. Chromatic curvature and exact arithmetic

Use the signed subset-flow identity in [Agent25](rank6-quad-agent25.md). For z=1/(1-x), d=M-6 and h=z^d T_G(1/z,0), the nonnegative h-vector has h_0=1 and degree at most d-1. Write R=(1-z)^6 h. For each kernel subset A, the polynomial in z^-1 with coefficients c_(A,j) is the Boolean Mobius transform of (1-z^-1)^nullity(S), summed over S subset A. Then R=sum_(A,j) c_(A,j) z^(ell(A)-j). The checker constructs the graphic nullity of each subset independently by union-find, and applies the subset Mobius transform. A nonzero term has j<=|A|.

Under the tilted h-law with probabilities h_j z^j/h(z), let J denote the coefficient index. The scaled curvature is E[J]+Var(J)-d-(1-z)^-2. On [a,b] choose a common real pivot t. If the endpoint expectations of (J-t)^2+J are both < d+(1-a)^-2, the entire interval has strictly negative curvature. Indeed the equal-mean mixture of endpoint tilted laws convex-dominates the interior law: its likelihood ratio relative to that law is a sum of two positive exponentials in J, so the signed density difference is positive in the tails and negative in the middle; equal means and total masses imply the convex-order inequality. Also E[J]+Var(J)<=E[(J-t)^2+J]. These are the earlier common-pivot lemmas, reproduced here to identify precisely the sufficient sign condition.

Multiply the tangent by the positive (1-z)^2 R. Its monomial weight at exponent e is

    g(e)=z^e [6+((1-z)(e-t)+6z)^2+(1-z)^2(e-M-(1-a)^-2)].

Thus the signed tangent is a subset-sum objective. After fixed-coordinate compression, forward/reverse length translation and complementary-mask grouping, its individual terms have form c*g(e+delta*x(A)), delta=+1 or -1. In the reverse/complement cases the exponents e+delta*s needed for 0<=s<=min(N,c(A)) are nonnegative: the chosen population has N<=sum(c_i)/2, and a flipped mask has capacity at least half the total, so its original upper-length exponent is >=N when subtraction of N is needed; all lower-length exponents are nonnegative. The implementation asserts this.

At rational grid z=p/4096, a=A/4096, t=u/256, compute each needed weighted finite difference binom(N,k) Delta^k g(e+delta*s)|_(s=0) using exact arbitrary-precision integers. All powers use the common denominator 4096^max(e,e+delta*k); the rational bracket has denominator 4096^2 * 256^2 * (4096-A)^2. After multiplying by W=2^shift, truncate toward zero; each weight incurs absolute error <1 scaled unit. Group the signed terms by mask and perform the superset-zeta transform. At each path time the rounding error is bounded by the sum of absolute grouped coefficients, so total error <=(N+1)*norm. For each candidate sample evaluate the conditional expression with a common denominator lcm_{j=0}^k binom(k,j) (k<=6 in the completed runs), adding the entire error. A strictly negative upper bound for **every** feasible sample is the only acceptance criterion. Weight conversions, zeta absolute-norm bounds and tail additions are checked before using signed 64-bit arithmetic; final sample comparisons use signed 128-bit. If a scale overflows, try a lower power of two, recomputing exact differences; if none works, the test fails. The signed norm is unchanged or reduced by exact grouping. Floating-point means merely propose the common rational pivot and never authorize acceptance.

The initial omitted interval follows from the rank-six O-sequence comparison proved in the [triangle theorem](rank6-triangle-agent25.md): with u=z/(1-z), strict negativity holds for 20u+45u^2<4d. Specifically the NBC O-sequence ratio inequality implies E[J(J+1)]/E[J]<=2+7u by size-biased negative-binomial dominance, and hence E[J]+Var(J)<=(1+7u/2)^2. The checker uses the largest strict initial grid point. The final omitted interval z>=3796/4096 is the universal order<=51 bound in [Agent44's theorem](rank5-long-class-agent44.md), an explicit dependency. The central interval is recursively bisected. When enabled, length-box bisection at small grid widths subdivides one coordinate interval, propagates necessary fixed-total bounds, and certifies both children. Any unresolved smallest cell produces nonzero exit; no sample-point inference is used.

## 3. Completed exact coverage

Use the existing exhaustive cubic-insertion and contraction catalogue from [Agent25](rank6-sparse-subdivisions-agent25.md). A loopless three-edge-connected, 2-connected rank-six kernel has minimum degree three, so v<=10 and p=v+5. Any such kernel arises by contracting tree edges of a connected cubic multigraph on ten vertices. The complete catalogue contains 148,159,111,37,14 good kernels at v=6,...,10; sort the indexed edge lists lexicographically for the checker. At v=10 index zero is the Petersen graph (independently checked by graph isomorphism).

Every allowed length vector has all coordinates in [L,21], fixed M from pL through 55. The upper cap does not bind in these particular regimes. For each kernel/order band the number of indexed vectors is exactly binom(M-pL+p-1,p-1). The certificate bounds the entire integer simplex, not an orbit enumeration or a random sample. It uses no graph automorphism assumption. Counts include overlap with earlier balanced results and do not count distinct original graphs.

| v | kernels (new checker) | min length | complete bands | indexed vectors | endpoint tests | accepted interval-box cells |
|---:|---:|---:|---:|---:|---:|---:|
|6|148|4|1776|104403936|27195|8381|
|7|159|4|1272|8011692|24265|7302|
|8|111|3|1887|7532894565|47448|14274|
|9|37|3|518|742157100|12609|3674|
|10|13|3|143|42493880|4534|1289|
|Total|468||5596|8429961173|116051|34920|

All 5596 bands succeeded, including the seven initially unresolved v=8,M=55 bands after exact length-box splits. Counts exclude failed exploratory attempts and the pre-existing Petersen case. Total 26889 real-axis bisections and 2435 length-box splits in successful replays; max sample degree 6, minimum grid width 2. This is a new bounded partial exclusion, not proof of the unrestricted rank-six minimum.

## 4. Replay

From the problem's sims directory, copy rank6-skew-catalog-agent25.py and [rank6-newton-path-agent38.cpp](../sims/rank6-newton-path-agent38.cpp) to an empty working directory. Generate the catalogue and sort rows by the integer edge tuples, retaining the header:

    python3 rank6-skew-catalog-agent25.py
    python3 - <<'PY'
    from pathlib import Path
    for v in range(6,11):
        p=Path(f"kernels-{v}.txt")
        lines=p.read_text().splitlines()
        p.write_text(lines[0]+"\n"+"\n".join(sorted(lines[1:],key=lambda s:tuple(map(int,s.split()))))+"\n")
    PY
    g++ -O3 -march=native -std=c++17 rank6-newton-path-agent38.cpp -o path
    for v in $(seq 6 10); do
      read n vv p < kernels-$v.txt
      L=3; if [ "$v" -le 7 ]; then L=4; fi
      for i in $(seq 0 $((n-1))); do
        if [ "$v" = 10 ] && [ "$i" = 0 ]; then continue; fi
        for M in $(seq $((L*p)) 55); do
          split=0
          if [ "$v" = 8 ] && [ "$M" = 55 ]; then
            case "$i" in 13|14|15|16|18|19|20) split=16;; esac
          fi
          ./path kernels-$v.txt "$i" "$L" 21 "$M" 6 interval "$split" 0 || exit 1
        done
      done
    done

C++17 with Boost.Multiprecision headers; leave assertions enabled. Sorted catalogue SHA-256 for v=6,...,10:
e3c5d5b0fd6dd0ad9f272d88c7e88f143b82661ef499c88b29557c7de1407f44,
0f275cb49e2bd990a63bc576a98d017e0c337fcf56d6556516ac2c3597b2f629,
c63e1f935771963a845ca70ed62ba8c0c71635fe5e5a026ceb46631bacbf48ff,
5d4208a7966b1128124e77ff3608ab90c8699f2af00f07df5c6a690dfad015fd,
cea6d19471772c9e12716c48187c8a64bb285b02562d7f5bc7833f4e205c9aba.
The run used the same insertion/contraction construction with lexicographically sorted output. Independent review, priority and the remaining short-class cases are open.
