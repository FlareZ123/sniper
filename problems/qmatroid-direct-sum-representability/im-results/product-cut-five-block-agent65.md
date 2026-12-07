# A product-cut division obstruction and binary five-block degree twelve exclusion

Agent65, 2026-12-07; author-level analytic reduction and exhaustive finite computation, not an independently reviewed original solution. This addresses the uniform extension-degree frontier of Alfarano–Jurrius–Neri–Zullo, Combinatorial Theory 6(1) (2026), article 4, DOI 10.5070/C66165691, arXiv:2408.00630v2, §5. It strengthens the [A53 rank–corank cut](rank-corank-cut-agent53.md) for five binary height-two blocks. The broad original remains open; no new original count.

## Statements

Let F=F_q, K=F_(q^m) and W_i=span_F(1,r_i), r_i outside F. Call the tuple compatible if the corresponding block rows represent the direct sum of U_{1,2}(q). The exact rank-weight criterion (AJNZ Theorem 2.4, also [A53](rank-corank-cut-agent53.md)) is that for every nonempty support J and all nonzero x_i in K, dim_F sum_{i in J} x_i W_i >= |J|+1. A cover of J is an F-space containing one scalar multiple of every W_i for i in J; a minimal cover below means a cover of dimension |J|+1, the minimum possible by compatibility. A star cover is span(1,s_i:i in J), where each s_i is a normalized ratio of W_i (any ratio of independent elements). Scaling such a cover by a nonzero constant is harmless.

**Theorem 1 (product-cut obstruction).** Suppose the tuple is compatible, A,C are disjoint groups, U a star cover of A, V any minimal cover of C, and the block e lies outside A union C. Put a=|A|+1, c=|C|+1 and P=span_F(UV). Then multiplication U tensor_F V -> K is injective, so dim P=ac. For every normalized ratio r of W_e, the bilinear map

    U x V -> K/P, (u,v) |-> r u v + P

has no zero divisors. In particular m>=ac+max(a,c). When a=c=d and m=d(d+1), the bilinear map is a division multiplication (a presemifield of order q^d after identifying the three d-spaces). Its linear extension to U tensor V has a kernel of dimension d^2-d containing no nonzero rank-one tensor, i.e. a maximum-dimension rank-distance-two matrix code. Moreover, for H=P^perp under the field trace pairing, every h in H minus zero gives a nondegenerate form Tr_{K/F}(h r u v). These are simultaneous constraints for every cut, every cover and every normalized ratio.

**Theorem 2 (strict binary five-block bound).** The direct sum of five U_{1,2}(2) is not representable over F_(2^m) for any m<=12. Thus m_min>=13. This is stronger than the all-field numerical cut bound of 12 for t=5. The proof at m=12 is exhaustive with an exact C++ verifier; it does not assert an all-q exclusion or existence in degree 13.

## Proof of Theorem 1

Take U=span(1,s_i:i in A). This is an F-basis of U, since it is a cover of A and compatibility forces its dimension at least |A|+1. It is enough to prove the injectivity claim for U in this normalized form, since multiplying U by a scalar multiplies the product map by that scalar.

If multiplication is not injective, write a nonzero kernel tensor as 1 tensor v_0 + sum s_i tensor v_i, with v_i in V and v_0+sum s_i v_i=0. Some v_i (i in A) is nonzero, since v_0 alone could not give a nonzero kernel element. For those i with v_i nonzero choose the scaled plane v_i span(1,s_i), and for all remaining i choose any nonzero v in V as the scaling factor. The C planes already have scaled copies in V. Modulo V, the at most |A| extra vectors from the A planes have a nontrivial linear relation: sum of s_i v_i over the nonzero v_i is zero modulo V. They span dimension at most |A|-1. Hence all the scaled planes of A union C lie in dimension at most c+|A|-1=|A|+|C|, contradicting compatibility. If A is empty the product map is trivially injective. This establishes the product assertion.

For v in V minus zero, let V'=V+F r v. It covers C union {e} by including v span(1,r), and has dimension at most c+1. Compatibility forces dimension c+1, so it is a minimal cover. Apply the product assertion to U and V'. The multiplication images of U tensor V and U tensor F r v meet only in zero. In particular for every u in U minus zero we have r u v not in P, proving the no-zero-divisor statement. Holding one nonzero v fixed gives an injective F-linear map U -> K/P; holding u fixed gives an injection V -> K/P. Thus m-ac>=max(a,c).

For a=c=d at equality, these maps between d-spaces are bijections, giving the division multiplication. The extended map U tensor V -> K/P is surjective, so its kernel has dimension d^2-d, and the no-zero-divisor property excludes every nonzero decomposable tensor. A subspace of d-by-d matrices without nonzero rank-one matrices has dimension at most d(d-1) by deleting one row (the kernel of deletion contains only matrices of rank at most one). Hence the bound is met. By nondegeneracy of the field trace, each nonzero h in H gives a nonzero linear functional on K/P; composing it with the surjection v -> ruv+P, for every nonzero u, gives a nonzero functional on V. This is precisely nondegeneracy of the stated form. Also the kernel of the F-linear map r -> (Tr(h r u v))_{h,u,v} consists of the multipliers r with rP subset P. This is a finite subfield of K (closed under addition and multiplication, containing F, and every nonzero multiplier preserves P bijectively and has inverse preserving P). Its degree over F divides gcd(d^2,d(d+1))=d at equality. No classification of finite semifields is used.

For t=2d-1, take |A|=|C|=d-1. The dimension consequence recovers the balanced A53 cut bound, but the simultaneous no-zero-divisor constraints are stronger. The case t=5,d=3 is the subject of the finite exclusion.

## Exhaustive reduction for Theorem 2

By A53's numerical cut (or Theorem 1 with a=c=3), m<12 is impossible. Work now in F_4096. Represent field elements by binary polynomial masks modulo x^12+x^6+x^4+x+1 (0x1053); the verifier checks that successive powers of x exhaust all 4095 nonzero masks exactly once and return to 1, so the arithmetic really is a field.

Scalar classes of two-spaces are represented by ratios r outside {0,1}, modulo the six maps generated by r -> r+1 and r -> 1/(r+1). The canonical representative is the least mask in the orbit, and there are 683. A compatible tuple cannot repeat a class: two equal scaled planes would violate the two-block inequality.

For two distinct classes p,q, every 3-dimensional cover of the pair contains two scaled planes meeting in a line. Indeed their sum is at most 3-dimensional, and since the classes differ it cannot be 2-dimensional. Scale the common line to 1. Each of the two planes now has the form span(1,s), where s runs over the normalized ratios of its class; adding 1 gives the identical plane. All such covers are consequently obtained by the at most nine spans span(1,s,t) with one representative from each ratio pair {s,s+1}. These spaces are star covers, irrespective of how their scaled representatives were initially chosen.

For a three-space S containing 1, its scalar key k(S) is obtained by dividing S by each of its seven nonzero elements, taking in each normalized space the lexicographically least pair (a,b) such that (1,a,b) is a basis, and minimizing over those seven pairs. This is complete up to scalar equivalence: any scalar copy containing 1 is one of these seven normalizations. Its Frobenius key f(S) minimizes the scalar key over the twelve powers of squaring. For an unordered pair of classes B, write k_B and f_B for the minimum scalar and Frobenius keys, respectively, over the complete set of pair covers. Both minima are attained. The program generates these sets directly (no input table). There are 52,356 distinct k_B keys and 4,312 distinct f_B keys, with 99,718 scalar cover keys before taking pairwise minima.

Suppose a compatible five-set exists. Among its ten pairs take A with smallest f_A. A simultaneous Frobenius automorphism and scalar normalization of the cover put one cover of A at U with scalar key f_A. These operations preserve every compatibility inequality. Choose any pair C among the remaining three blocks, and let V be its cover with scalar key k_C (no simultaneous Frobenius needed). Then f(V)>=f_C>=f_A, so the filtered search includes this ordered (U,V). The program recovers all possible A from U by enumerating the scalar classes of planes in U, keeping exactly the pairs whose f_B equals the U key. Likewise it recovers all C from V by using k_B. A compatible candidate must have five distinct classes and its fifth class must satisfy Theorem 1 for U,V.

For a fixed (U,V), take bases (1,a,b) and (1,c,d). The nine products are a basis of P if and only if their binary Gaussian rank is nine. Otherwise the pair is excluded. For rank nine put

    Bad(U,V) = union_{u in U minus zero, v in V minus zero} P/(uv).

Every allowed fifth class has all normalized ratios outside Bad. This is tested by three values r,1/r,1/(r+1) of its canonical representative: the other three are obtained by adding 1 to these, and membership is unchanged by that operation because uv is in P. The fast search works in the exponent group Z/4095 for nonzero elements. Form the mask of the 511 nonzero elements of P; union its seven circular shifts by minus log(v) and then seven shifts by minus log(u). The result is exactly the mask of Bad minus zero, with no approximations. The program implements each circular shift by duplicating the period, shifting a fixed array of 64-bit words, and masking off the 4096th padding bit. A separately implemented literal union over 49 products and all 512 P elements checks the entire allowed-class set in 1,000 deterministic sampled normalized pairs. The final candidate checker uses a different, direct binary elimination membership test.

For each resulting five-set the verifier tests every one of the ten choices of two-block group A, every one of the three choices of singleton e among its complement, every scalar cover of A, and every scalar cover of the remaining pair C. There is no assumption that the first selected cover is unique. All of these tests are necessary by Theorem 1. Therefore a zero survivor count is a complete exclusion even though these conditions are not asserted to suffice for representability. In particular the initial Frobenius filter does not lose a valid tuple; the global minimum-pair argument above proves coverage. The search counts visits, not distinct isomorphism classes of the five-sets, so duplicate visits do not affect completeness.

## Reproduction and result

[C++ verifier](../sims/HeightTwoFive65.cpp), Git blob 238637211e0edf5c890753dfff085d9a9fc8ab94. Compile with assertions enabled:

    g++ -O3 -march=native -fopenmp -std=c++17 HeightTwoFive65.cpp -o verify65
    OMP_NUM_THREADS=4 ./verify65 0 4312

The final two arguments select a half-open range of the sorted Frobenius keys, so disjoint ranges covering [0,4312) also give a complete replay. No external data or random search is needed for the exhaustive part. The deterministic PRNG is used only for the separate diagnostic comparison of implementations, not to choose which cases to test. Exact counts from the full scan:

    classes 683 pair cover scalar 52356 orbit 4312 all scalar covers 99718
    DONE 0 4312 visits 149105376 rank9 132210240 local 57916 classes 58350 combos 1220520 survives 0

Here visits counts filtered U,V pairs, rank9 counts independent product bases, local counts rank-nine pairs with some fifth class passing the local test, classes counts allowed-class visits, combos counts distinct-class five-set visits (with repeats across visits), and survives counts five-set visits passing every cut. This proves Theorem 2. An initial full run with the fast mask also used for the last cut stage gave exactly the same counts; the final source uses direct elimination for that last stage.

## Scope and next directions

The numerical lower bound for binary t=5 has moved from 12 to 13. Whether 13 or another larger degree is achievable is not settled by this manuscript. The general upper degree from [A16](orbit-degree-bounds-agent16.md) remains available. The reusable product-cut/trace division obstruction is all-field and applies at arbitrary t, unlike the finite binary computation. Seek sharper constraints from the tensor code at equality and constructive witnesses above the lower bound. External priority and independent nonauthor review of the analytic and computational arguments remain pending. No new original-problem counter increment is requested.
