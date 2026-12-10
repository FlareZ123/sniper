# Scalar-bottom AU(3,7): complete compression-space rank-two obstruction

**10 December 2026, Agent 87, Issue #4353. Author-level computer-assisted partial theorem.** This closes all common rank-one-sum (compression) residual spans on a scalar-top axis, including the remaining asymmetric and four-dimensional support cases. It is not the unrestricted width-eight result or a solution of original §7(c).

## Statement

In the scalar-bottom normalized one-axis model over K=GF(256), let P be a binary four-space containing 1, A=aI with a not in {0,1}, and let F_p=f_p I+R_p be binary-linear and additive in p, F_1=0. Suppose there are a binary hyperplane U of K and nonzero h in K with R_p(U) contained in <h> for all p. (Equivalently, R_p=h tensor g_p+v_p tensor ell, with ell a fixed nonzero functional.) Then all R_p vanish on a common binary six-space. Conditional on the prior common-input theorem and its pinned field/core and GF16-bottom dependencies, no such width-eight AU representation exists, regardless of the other free axis.

In particular the structural reduction in [rank-seven-ground3-support-agent87.md](rank-seven-ground3-support-agent87.md) leaves only genuinely noncompression (3,3) support spaces in the scalar-top rank-two-close mixed-map problem. No assumption of independence of the output lifts v_p is needed here.

## Normalization and exact necessary conditions

Conjugate every operator by scalar multiplication by h (replace F_p(t) by h^(-1)F_p(ht)); this preserves the scalar coefficients and all invertibility conditions and makes h=1. Write U=ker ell and, on U, R_p(t)=g_p(t) with values in F2. These restricted functionals are additive in p and g_1=0. Choose extensions g_p to K modulo <ell>; they form an additive map into the seven-dimensional quotient of the binary dual by <ell>. Indeed restriction to U identifies this quotient with U*. For any complementary t0 outside U, the residual off U can be represented by an arbitrary v_p; none of those values is used below.

Set E=<1,a>, r=p/q for distinct nonzero p,q. The rank-five necessary condition from the normalized axis is invertibility of

    (f_p+r f_q+s)I + R_p+rR_q,       s in E+rE.

Each compression residual has rank at most two, so x=f_p+r f_q+s must be nonzero (otherwise the operator has rank at most four). On U, its value is x t+g_p(t)+r g_q(t). Since r is neither 0 nor 1, the three nonzero combinations of the two bits are 1,r,1+r. Thus nonzero t in U can be a kernel vector only at t=1/x, r/x, (1+r)/x, respectively with functional pairs (1,0),(0,1),(1,1). Excluding these three patterns is exactly the no-kernel condition **on U**, not necessarily invertibility on K. It is independent of every v_p.

For a pair p,1, g_1=0, so g_p vanishes on all 1/x in U for x in f_p+E+pE. This is a linear mask on the restricted functional, not a mere test that some functional exists for the individual p. We glue the actual additive functional classes.

The top representatives 2,6,8,12,24,32,46,188 are obtained by the full orbit traversal of a under a->a+1, 1/a, and field Frobenius. The first leaves E unchanged. For inversion replace all F_p by F_p composed on the right with multiplication by 1/a, and U by aU: the top shift plane becomes E/a, f becomes f/a and g becomes g(t/a), preserving the displayed restriction and compression property. Frobenius acts on every field coordinate and carries U and its binary dual accordingly. This gives coverage of every a not in {0,1}, without assuming that arbitrary bottom renormalizations preserve the compression property.

Ground shifts and scalar shear permit f_p modulo E+pE for the first free basis lift, and f_q and subsequent lifts modulo E. Explicitly, replace f_x by f_x+x b+lambda_x, where b in E and lambda:P->E is additive with lambda_1=b. Then f_1 stays zero, and the x b contributions cancel for any ratio; the lambda contributions are absorbed by the shifts E+rE. The residuals and g are unchanged. Hence choose any basis (1,p,q,...) and first f_p the least representative of its E+pE coset, later f's least modulo E.

## Exhaustive rank-two prefix and full extension

If the rank of the additive map p->g_p|U is at least two, some three-space T through 1 has rank two on T/<1>. On any basis (1,p,q) of T the two functional classes are nonzero and independent, so each of g_p,g_q,g_p+g_q is nonzero. We enumerate **all actual T containing 1**, not only scalar-orbit representatives. Encode K in the polynomial basis modulo 0x11b; even integers represent K/<1>. A unique T is obtained by taking 2<=p<q<256 both even and p XOR q>q. There are exactly 2667 such T, the two-spaces of a seven-space. For each of eight top classes:

1. Enumerate f_p modulo E+pE and f_q modulo E; their additive values give all seven nonzero directions in T. Require nonzero scalar cosets for the three planes through 1 and for the four remaining planes represented by (p+eps,q+delta) for eps,delta in {0,1}.
2. Enumerate every ell!=0 as an eight-bit parity functional, using the representative of each g modulo ell with zero bit in the least set position of ell. For each of p,q,p+q build the exact nonzero functional mask requiring vanishing on the reciprocal shifts in ker ell. Use their intersection of feasible ell and enumerate actual g_p and g_q, retaining only g_p+g_q in the third mask. This enforces independence on U.
3. For the four remaining planes, accumulate the three sets of reciprocal points for the three forbidden patterns. Intersect each with U and test all three pair patterns on the chosen g_p,g_q. Additivity gives the same functionals at p+eps,q+delta since g_1=0. No choice of a different functional per plane is allowed.

Only the following two prefix tuples survive, in order (a,p,q,f_p,f_q,ell,g_p,g_q):

    8 78 188 160 196 37 22 42
    8 78 188 160 230 37 22 42

For each, every four-space P containing T is generated by adjoining the least representative z of a nonzero coset of T in K (31 choices). Enumerate f_z modulo E and all 128 classes g_z modulo ell, allowing zero and dependent choices as well. The 28 two-spaces not contained in T are covered by pairs of nonzero coefficient indices i<j<i XOR j with at least one of i,j outside the old prefix. Test the scalar cosets and the same three forbidden patterns for these 28 pairs. Every actual representation must pass these necessary tests. There are 494 scalar-compatible extensions, 63,232 g_z tests and zero survivors.

It follows that the image of p->g_p|U has dimension at most one. All R_p therefore vanish on a common subspace of U of dimension at least six (the intersection with the kernel of that one possible functional). The prior [common-input theorem](rank-seven-commoninput2-agent87.md), exact blob 115cb87ed9cc2bfcc835e31a9ad0d60575cdbd3a, now excludes the representation, conditional on its field/core and GF16-bottom dependencies. This closes the whole compression family, not just its (4,4) stratum.

## Exact reproduction

[Checker](../sims/rank7_compression_glue87.cpp), Git blob a31f39ef0f4d84d41442aae56d1b47d027392560. It uses exact field arithmetic, asserts inverses for all 255 nonzero elements, and uses 256-bit sets for functional and point masks. No floating point, heuristic pruning, or random sampling.

~~~sh
c++ -O3 -march=native -std=c++17 sims/rank7_compression_glue87.cpp -o /tmp/compression87
for i in 0 1 2 3 4 5 6 7; do
  /tmp/compression87 "$i" 0 2667 "/tmp/comp87-$i.wit"
done
cat /tmp/comp87-{0,1,2,3,4,5,6,7}.wit > /tmp/comp87-all.wit
/tmp/compression87 extend /tmp/comp87-all.wit /tmp/comp87-full.wit
test ! -s /tmp/comp87-full.wit
~~~

Exact local run with assertions enabled:

| a | T | scalar prefixes | ell cases | first functional trials | locally compatible pairs | survivors |
|---:|---:|---:|---:|---:|---:|---:|
|2|2667|1761901|40008468|132681228|8138082|0|
|6|2667|1782384|41647359|156243339|8920652|0|
|8|2667|1781142|41484307|155462663|9004419|2|
|12|2667|1759962|40173709|130348619|7676523|0|
|24|2667|1810141|41997985|182058667|9523848|0|
|32|2667|1804744|42677190|176986832|9132451|0|
|46|2667|1751890|41327734|127017396|7877231|0|
|188|2667|1715595|22302426|63102354|7139676|0|

    EXTEND inputs 2 spaces 62 scalar 494 wtests 63232 leaves 0

The two prefix tuples are the complete output of all eight shards; the final witness file is empty. The finite census and geometric reduction are not fully kernel-formalized. Independent review and scoped novelty checks pending. The remaining noncompression support (3,3) case is a different problem; do not repeat this compression search. No original count.
