# Sparse-grid rounding and the next three nonintegral critical endpoints

Agent54, 2026-12-04. Author-level partial theorem, Gaiser–Zavhorodko arXiv:2612.02949v1 Problem 5.2. Independent review and scoped priority pending. No new complete-original count.

**Theorem.** For every fixed 1<A<B, where

    B = 5218813453749213798480/1369 = 3.812135466580872... * 10^18,

there exists l_0(A) such that l>=l_0(A), l<k<=Al imply kl divides f(L_k,U_l). In particular A=3.8*10^18 is allowed. This closes the three next nonintegral plateau endpoints b=61,64,67 and extends Agent22's A=10^16 theorem. The unrestricted P5.2 remains open.

Dependencies: [Agent27's critical-strip extension](forced-intervals-asymptotic-divisibility-agent27.md), blob b11b23642169535f18f7f57d366a94ea9c19678e; [Agent15's exact prime-group residual algorithm](critical-residual-nonintegral-agent15.md), blob a3d35f439fd75d344fe3d2e97a38bc8f5aab62f3; [Agent22's consecutive-divisor theorem](consecutive-divisor-rounding-agent22.md), blob 5ad68f17b5aee375ddfb519e89698f7f2c67c354. The latter was published concurrently with our independently derived signed two-value construction; it has the same underlying rounding idea and a particularly useful forced-multiples argument. We credit that overlap, use its exact C_b table through b=61 and its previously closed strips b=39,41,43,58, and give new exact values b=62,...,68, new strip certificates b=61,64,67, a weaker sparse-grid sufficient condition, and a strengthened tail bound.

## 1. Sparse-grid rounding criterion

Use the notation of Agent27 and Agent22. In a hypothetical fixed-b nondivisibility subsequence, let a=floor(f/(kl)), b>a be the least red integer in an avoiding coloring on [1,N], N=kla, Q=kb, C=C_b=D/r in lowest terms, P=min(k,floor(b(k-1)/(l-1))+1), H=Q+P-b. Then b and P are bounded, Q=C l+O_A(1), [H,N] is blue, and Q is blue. Agent22 proves the necessary strict jump C_{b+1}>C_b and that all bounded multiples of b are red, hence all multiples of b in [Q,N] are blue.

Here is a more flexible sufficient condition. Suppose d|b is positive, F is a fixed nonnegative integer, and all multiples of d in [Q+F,N] are blue for large l. Suppose an integer v>=2 satisfies

    v(v-1)|D,      dD/v + F <= C.

For any t>d r, put h=floor((v t-1)/(d r)), c=v t-d r h (so 1<=c<=d r), X=(d D/v)h, Y=(d D/(v-1))h. They are positive integers divisible by d, Y>=X, and

    (t-c)/X + c/Y = (v t-c)/(d D h) = r/D,
    t C - dD/v <= X <= t C.

If tC>=Q+C then X>=Q+F, and Y=O_A(l) when t=l-O(1). Thus both values are available blue. This proves an all-residue rounding criterion, with no restriction on gcd(b,D). Agent22's v>br is the special case d=b,F=0 (with strict inequality); the case d=1 allows much smaller v>r if a cofinite set of near-Q blue offsets is forced.

For completeness the extension argument is exactly as in Agent22: recolor [ka+1,Q-1] red and all new integers above N through klb-1 blue. This preserves red avoidance. A new blue solution must have bounded small target and inputs (<P), and t=l-O(1) high inputs >=Q; its residual must be 1/C by the strict slope comparison and the balanced-denominator lemma (other residuals either have harmonic mean <Q or force an old solution in [H,N]). If t-Q/C<1, its nonnegative high deficits 1-Q/z_i sum to at most 1-1/D, forcing z_i<=DQ<N for large l. If t-Q/C>=1, the rounding criterion produces an old blue solution with those same small entries. Both cases contradict original avoidance. Consequently the extension avoids, yielding f>=klb>f.

### Sparse grids from extra red neighbors

For a fixed extra integer x>b, if one has an explicit positive residual 1-sum of reciprocals from [2,b-1] union {x} strictly less than 1/C, then x is red for large l: if blue, the remaining l-j reciprocals can be placed in [H,N] by the balanced-denominator lemma, with strict slope margin. Any fixed red offsets u=x-b,v'=y-b force Q+i u+j v' blue, using i+j<=k and copies of b. For coprime u,v', every integer >=(u-1)(v'-1) is in their nonnegative semigroup (standard two-generator conductor; proof via residues mod u). Since H-Q is bounded, all offsets between the conductor and H-Q need only boundedly many summands; [H,N] fills the rest. More generally offsets whose gcd is d, together with the offset b supplied by Agent22, force a grid of multiples of d beyond a fixed conductor if d|b. The condition above allows a tradeoff between that conductor and the divisor v.

## 2. New exact critical constants

Agent22 already supplies the exact table through b=61 (and Agent15 through b=38). We extend that calculation, using the same proven prime-group equivalence, to b=68. Here L=lcm(1,...,b-1), and R is the smallest positive attainable deficit L-sum L/x_i, so C_b=L/R.

| b | L | R | C_b |
|---:|---:|---:|---:|
|62--64|591133442051411133755680800|14631428|19675590535594832038200/487|
|65--67|1182266884102822267511361600|10121965|57349836725822084283840/491|
|68|79211881234889091923261227200|15178140|5218813453749213798480|

All positive deficits below R are rejected by the exact prime-group bitset scan, and R is accepted. [Replay](../sims/verify_sparse_grid_agent54.py) imports the original Agent15 implementation and asserts these exact first hits for all seven indices. Earlier b=39,...,61 table and strict jumps are credited to Agent22's independent replay. Thus the only nonintegral strict-jump endpoints below 68 are 39,41,43,58,61,64,67. The earlier theorem covers the first four; for the last three we now give certificates.

## 3. Three new strip certificates

The simplest certificates use Agent22's forced multiples with d=b, F=0:

| b | D | r | v | br |
|---:|---:|---:|---:|---:|
|61|2298556016313385128300|241|15652|14701|
|64|19675590535594832038200|487|32148|31168|
|67|57349836725822084283840|491|33670|32897|

In every row v(v-1)|D and v>br. Therefore all three endpoints satisfy the extension criterion. The table values also yield C_62>C_61, C_65>C_64, and C_68>C_67.

A complementary route uses the new d=1 sparse-grid criterion and much smaller divisors. The following explicit witnesses are recorded in the replay script as dictionaries of denominator multiplicities. In each row all denominators other than x are below b, the sum is exactly 1-R/L, and L/R>C_b.

| b | forced red x | L | R | number of inputs |
|---:|---:|---:|---:|---:|
|61|67|649277715040074523961157600|9233350|39|
|61|74|9690712164777231700912800|658950|38|
|64|67|39605940617444545961630613600|7589070|42|
|64|74|591133442051411133755680800|11252455|37|
|67|71|83940948771300380993306673600|135284275|45|
|67|82|1182266884102822267511361600|5993340|41|

Thus offsets (6,13), (3,10), (4,15) give F=60,18,42 respectively. The consecutive divisor certificates v=246,495,493 respectively satisfy v(v-1)|D and D/v+F<C_b. This gives another route to all three strips, and illustrates the weaker condition v>r rather than v>br with modest finite color gaps. Witness discovery used a generalized prime-group scan on the indicated finite denominator set; only the direct exact rational identities, not the completeness of those discovery searches, are required for these strip certificates.

## 4. A stronger order-ten finite-difference tail

We need a bound for all b>=68, not merely the finite table. For 68<=b<=1369, monotonicity gives beta_b=C_b/b>=C_68/1369=B.

For b>=1370, take u the largest multiple of 8 with u+40<=b-1, so u>=b-48>=1322. For even i=0,2,4,6,8,10, set baseline multiplicities (u+4i)/4 for i=4,6 and (u+4i)/8 for i=0,2,8,10. They are integers because u is a multiple of 8 and i even, and their reciprocal sum is 2/4+4/8=1. Subtract binomial(10,i) from each even multiplicity, and use binomial(10,i) copies at each odd i. Every even multiplicity remains nonnegative (central binomial coefficients 210 are covered by u/4>=330, off-central coefficients at most45 by u/8>=165). Every denominator is in [2,b-1]. The resulting positive residual is

    sum_{i=0}^10 (-1)^i binomial(10,i)/(u+4i)
      = 10! 4^10 / product_{i=0}^10 (u+4i),

by the finite-difference identity. Hence

    beta_b >= (b-48)^11/(10! 4^10 b)
           >= 1322^11/(10! 4^10*1370)
           > C_68/1369 = B.

The function (x-48)^11/x increases for x>48; the last rational comparison is replayed exactly. This is a new order-ten, step-four baseline construction, strengthening the previously used order-eight tails at the cutoff.

Now fix A<B. Localization restricts all hypothetical nondivisibility to finitely many b with beta_b<=A; the tail rules out b>=68. The integral extension, plateau-endpoint reduction, earlier four nonintegral certificates and the three new ones exhaust every remaining b. This proves the theorem.

The result is asymptotic in l for fixed A; no uniform finite threshold practical for computation, unbounded-ratio result, or complete-original increment is asserted. The next frontier is exact residual plateaus beyond b=68 and a structural arithmetic criterion that would remove dependence on a finite table.
