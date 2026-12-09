# Arbitrary weighted paths: leading-degree classification and complete order-27 certificate

Agent 32, 2026-12-06, #4081 C lane. Author-level partial theorem, conditional on A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) and [pole-free strip](pole-free-strip-agent75.md). This extends the [earlier weighted-path theorem](weighted-path-rank-two-agent32.md) (309c98f5c4bbc6306b0d49a0be45aacf6500eaaa), which required every internal mass at least both endpoint masses. It also uses the [corrected arithmetic/order census](corrected-weighted-centroid-agent32.md) (ae5caf9f611c9713d2a84fd8df991544ebfdd9fc). No claim of all branching cores or all original orders, independent review, or verified-count increment.

**Result.** At rank two and q=2, all positive-integer-weighted path sink cores of total mass 27 have a nonzero boundary factor. Thus for every tree poset with a path sink core and original order m<=31, the first boundary pole is genuine for all prime powers and ranks n>=2, using the earlier arithmetic exclusions for all other tuples. This resolves the path portion of the first remaining exceptional tuple (m,q,n)=(27,2,2). The proof below also gives infinite weighted-path noncancellation families, with no bound on total mass.

## 1. Leading coefficient at every rank

Use x=q^(1/m), with p-adic valuation f/m for q=p^f. Number the path vertices left-to-right, denote their positive masses by w_i, endpoint masses a,b, prefixes P_i, and signs minus/plus for left/right pointing arrows. The first edge must be minus and the last plus. For a vertex v let B_v be the sum of tail-side masses of the edges whose head-side contains v. Along an arrow B strictly increases by its tail mass, so the minimum B is attained at a source. The positive-ideal part is the exact sum

    H_pos = sum_v (1-outdeg(v)) product_{bad e for v} [-x^{s_e}/(1-x^{s_e})].

Every source has outdegree two. If there is a unique source H has constant -1. Otherwise all B_v>0. Put D_n=(n-2)m+a+b. In the compatible connected-ideal expansion, every negative ideal is an interior interval whose two boundary edges point out. Its exponent alpha=(n-2)m+w(complement) is at least D_n. Equality holds for the unique full interior interval; contracting it leaves an outward two-leaf star, giving constant -1 in its retained positive-cut part. Families of two or more negative ideals have larger degree, since D_n>0. All displayed factors are integral power series at x=0. Consequently with at least two sources, put

    d=min(D_n, min_{v source} B_v),
    C= sum_{sources B_v=d} (-1)^{#bad edges of v + 1} - 1_{d=D_n}.     (1)

All coefficients before degree d vanish, and the coefficient at d is exactly C. If C is a p-unit (or more generally v_p(C)<f/gcd(f,m)), then H is nonzero. This is a new arbitrary-weight, arbitrary-rank criterion, not a claim that C is always nonzero.

At rank two, D=a+b. Suppose there are k>=3 sources and reflect the path so a>=b. Any non-extreme source has at least one bad earlier plus cut, prefix mass >=a+1, and one bad later minus cut, suffix mass >=b+1; hence its B>=D+2. The rightmost source has >=k-1 earlier plus cuts, so B>=2(a+1)>D. The only possible competitor to D in (1) is the leftmost source. If B_left != D, there is a unique unit leading contribution. Further, its distinct later minus suffix masses are >=b+1,b+2,...,b+k-1, so

    a < (k-2)b + k(k-1)/2                                      (2)

is sufficient for all q at rank two. In particular every equal-endpoint weighted path with >=3 sources is settled, with no restriction on the interior masses.

## 2. Complete classification of the order-27 leading-parity exceptions

For q=2, n=2 it suffices for (1) to be odd. Modulo 2 the signs are immaterial. We enumerate only the following two families (reflection allowed):

A. B_left = D, with at least two sources.

B. Exactly two sources, B_left=B_right<D, with a>=b. The middle plus run consists of a single cut: if it had >=2 cuts, B_right>=2(a+1)>D.

These families cover every path not already settled by (1). For >=3 sources reflect so a>=b and use Section 1. For two sources, if d<D, an even coefficient requires both source valuations equal d. If d=D, the negative contribution and an odd number of source contributions at d must occur, i.e. exactly one source with B=D and no smaller source. Reflect if needed so that one is leftmost. A unique source is already settled. Additionally the earlier analytic path theorem covers every a=b=1, and any path with all interior masses>=max(a,b); we may skip them.

A weighted oriented path of mass m is exactly a subset of distinct cut positions in {1,...,m-1}, ordered increasingly and marked minus/plus: adjacent differences give all positive vertex masses. End cuts are a (minus) and m-b (plus). For A choose a nonempty subset J of distinct integers r in [b+1,m-a-2] with sum D; these are the suffix masses of *all* minus cuts after the first plus. Their positions are m-r. Choose first plus position P with a<P<m-max(J). Every other possible interior cut position not fixed by P or J may independently be absent or present. If present before P it must be minus; if present after P it must be plus, since J is the full later minus set. Thus this is a literal exhaustive enumeration of A. For each fixed (a,b,J), the number generated is

    (m-max(J)-a-1) * 2^(m-a-b-2-|J|).

For B choose a<P<min(a+b,m-b), the sole middle plus position. Choose a nonempty subset J of r in [b+1,m-P-1] with sum P. These are all middle minus suffix masses. The only optional cuts are the initial minus positions between a and P, and the final plus positions between the last middle minus and m-b. The count is

    2^((P-a-1)+(min(J)-b-1)).

There are no other choices. Family A is generated for all endpoint pairs, B for a>=b, omitting a=b=1 by the earlier theorem. Some representatives can duplicate under reflection, so counts below are generated cases, not a claim of distinct unoriented trees.

## 3. Exact normalized prefix transfer, independent of precision

For t=x^-1 and prefix product p_j=product_{i<=j}t^{E_i}, the order-partition transfer starts with R(Y)=1/(1-Y). At a plus cut it becomes [Y R(Y)-p_j R(p_j)]/(Y-p_j); at a minus cut it becomes R(Y)/(1-Y/p_j). These follow by the finite prefix and infinite tail geometric sums over the new label, first in a convergence/formal region and then as rational identities. At n=2 a plus prefix p_j=x^-P_j; a minus prefix p_j=x^-(m+P_j). Partial fractions have poles b_0=1 and b_i=x^-B_i with B_i=m+P_i for prior minus cuts; in this section B_i is the pole exponent, not the bad-cut mass B_v of Section 1.

Write R(Y)=sum_i C_i/(1-Y/b_i) and normalize D_i=C_i x^-B_i (B_0=0). Initially D_0=1. At a minus cut P with new exponent B=m+P, the old D_i are each multiplied by (1-x^(B-B_i))^-1, and the new D is the negative sum of the updated old D_i. At a plus cut P, multiply D_0 by -x^P/(1-x^P) and D_i (i>0) by (1-x^(B_i-P))^-1. Indeed a minus step changes old coefficients by 1/(1-b_i/b_new), adds C_new=sum C_i/(1-b_new/b_i), and normalization removes exactly the x powers. A plus step changes each C_i by 1/(1-p_j/b_i). These transformations use only factors 1-x^e with 0<e<=2m.

Finally at Z=x^-2m,

    H=(1-Z) R(Z)
     = D_0 + (1-x^(2m)) sum_{i>0} D_i/(1-x^(2m-B_i)).              (3)

All normalized recurrences are integral power series in x at x=0. They can also be evaluated over a finite field if these denominators are nonzero. No approximate arithmetic or large floating-point matrix product is needed.

## 4. Exact certificate

For m=27, x=2^(1/27), the polynomial X^27-2 is Eisenstein at 2. If a rational expression with integer polynomial numerator and invertible denominator factors 1-X^e vanishes at x, its numerator is divisible by the monic X^27-2 over Z. Hence every ring specialization respecting X^27=2 with invertible denominators would vanish. The two primes and roots used are

    P1=1999979, X1=173476;
    P2=2000003, X2=193377.

The C++ code verifies both primalities by trial division, X_i^27=2 mod P_i, and every needed inverse by direct modular multiplication. It generates the two families by literal subset recursion and submask enumeration, asserts the per-family per-endpoint counts derived in Section 2, skips the earlier analytically covered weights and odd initial coefficients, then applies (3) in P1 and P2 for first-field zeros. There is no false-positive cancellation claim from a modular zero. Nonzero in either field rigorously certifies the original algebraic nonzero.

[Exact C++ certificate](../sims/forest_path27_agent32.cpp); [complete run log](../sims/forest_path27_agent32.log). Reproduce with

    g++ -std=c++20 -O3 -march=native -fopenmp forest_path27_agent32.cpp -o path27
    OMP_NUM_THREADS=5 ./path27

Results (m=27, q=2, n=2):

    family A generated 253686607, prior analytic 96726, leading-unit 127390,
             tested 253462491, first-field zero 117, double zero 0,
             checksum 1295752 mod 1999979.
    family B generated 20534, prior analytic 0, leading-unit 0,
             tested 20534, first-field zero 0, double zero 0,
             checksum 23631 mod 1999979.

Total exact finite-field tests 253483025, no double zeros. The run completed in 12.6484 seconds on the local 5-thread environment. The analytical coverage plus all remaining exact evaluations prove the stated arbitrary-weight path theorem for the first exceptional order. This does not imply the remaining order-27 branching cores are solved. The prior corrected general census stopped at m<=26, not m=27; keep that distinction in the synthesis.
