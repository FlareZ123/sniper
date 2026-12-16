# Rank-six four-mark subdivision exclusion by chromatic signatures (Agent 49)

**Theorem (exact computational companion, 2026-12-05).** Every connected simple graph of cycle rank six, order at most 50, whose bridge/series-reduced single cyclic-matroid-block kernel has six to ten vertices and exactly four classes of effective length at least two, has strictly negative second logarithmic chromatic derivative throughout x<0. Together with the previous multiblock, low-vertex, long-class and sparse-subdivision theorems, any order<=50 rank-six counterexample must have at least FIVE lengthened classes. The known upper witness remains order 51. **Subsequent extension:** the [five-mark theorem](rank6-five-mark-agent49.md) also excludes k=5, so the current necessary condition is k>=6. This does not resolve the unrestricted rank-six minimum, and independent persistent review and external priority are pending; no original-count increment.

## 1. Complete reduction and a general marked-signature identity

Use the complete 469 loopless, 2-connected, 3-edge-connected reduced kernel types from [Agent25's sparse subdivision theorem](rank6-sparse-subdivisions-agent25.md). For v=6,...,10 their counts are 148,159,111,37,14; p=v+5 edges. The existing [catalogue generator](../sims/rank6-skew-catalog-agent25.py) (blob 6161be71d5252d4b5b3bd92c6e9fcc8810bb4d5f) supplies the indexed kernels, from the 388 connected cubic multigraphs by contractions. The prior [long-class theorem](rank6-tail-22-agent23.md) excludes lengths >=22. Bridges contribute strictly negative second log curvature and may be discarded, so it suffices to exclude the reduced core through order 50.

Let B be the set of k marked edges (here k=4), U the complement. Replace marked edge i by a path of length x_i+1 with 1<=x_i<=20; leave unmarked edges unit. Simplicity is equivalent to at most one unmarked edge per parallel bundle. Write N=sum x_i, n=v+N, M=p+N, d=n-1=M-6. Require N<=55-p.

Put z=1/(1-x), so 0<z<1 for x<0, and let

    H_S(z) = (-1)^v z^v P_(V,U union S)(1-1/z)/(1-z), S subset B,
    [a]_z = 1+z+...+z^(a-1).

The normalization is polynomial even for disconnected spanning subgraphs (they all have a chromatic root zero). Given colors on the two terminals of a path with a internal vertices, its number of extensions at q=1-1/z, after removing the factor (-1)^a z^(-a), is [a]_z if the terminal colors agree, and [a]_z+z^a if they differ. This follows either from the two-state recurrence or from (q-1)^(a+1) and (-1)^(a+1) divided by q. Expanding the product of path extension counts over all terminal colorings proves

    h(z) = (-1)^n z^n P_G(1-1/z)/(1-z)
         = sum_(S subset B) H_S(z) product_(i notin S) [x_i]_z product_(i in S) z^x_i.

The derivation holds first for positive integers q>=2 and hence as a rational-polynomial identity. It applies for any number of marks and any loopless kernel. In particular, two marked cores having identical tuples (H_S) after a permutation of the marked coordinates have exactly the same chromatic polynomial for corresponding path lengths, not merely the same curvature or sampled moments. This gives a lossless compression across distinct kernel types and mark placements. No assertion that the converse holds is needed.

Compute all H_S simultaneously by the subset zeta transform of the Whitney terms

    (-1)^(|F|-r(F)) z^r(F) (1-z)^(v-r(F)-1),

where r(F) is the graphic rank from union-find. Use the complete coefficient vector as the equality key (integer IDs are assigned to distinct vectors, not hashes). Canonicalize the tuple over all k! permutations. Independently enumerate vertex set partitions into t color classes; a partition is proper exactly when its internal-edge mask is disjoint from U union S. Its normalized falling-factorial contribution is

    (-1)^(v+t) z^(v-t) product_(j=1,...,t-1) (1+(j-1)z).

An independent subset zeta transform over the internal-edge mask gives all H_S without the Whitney rank calculation. The checker compares the full multiset of canonical tuples and multiplicities, including the number of tuple automorphisms, with the first method. The canonical order may differ because the generator uses vector IDs; the checker canonicalizes actual coefficients.

The mark-set count is independently the coefficient of y^k in product over bundles of (m*y^(m-1)+y^m), where m is bundle multiplicity. For each signature, all labelled bounded positive compositions of N into k parts are tested; the compression does NOT divide by the signature automorphism number. The independent count of those compositions is the coefficient of (y+...+y^20)^k, equivalently sum_i (-1)^i binom(k,i) binom(N-1-20i,k-1), omitting impossible terms. Thus representative coverage is exhaustive; multiplying by mark-set multiplicity counts original indexed profiles (not isomorphism classes).

## 2. Signed numerator and convex-order tangent

The nonnegative-coefficient polynomial h has h_0=1 and degree <=d-1 (standard reversed chromatic/Tutte coefficients for a connected simple graph with at least one edge). From the identity above,

    R=(1-z)^k h=sum_(A subset B) R_A(z) z^x(A),
    R_A=sum_(S subset A) (-1)^(|A|-|S|) (1-z)^|S| H_S,
    x(A)=sum_(i in A) x_i.

This is exact; coefficients of R_A can be signed. For each z define J with distribution Pr(J=j)=h_j z^j/h(z). Let mu=E J and V=Var J. Differentiating with respect to the negative chromatic argument x gives

    (log((-1)^n P_G(x)))'' / z^2 = mu+V-d-(1-z)^(-2).

For z>=23/24 the bound mu<=d-1, V<=(d-1)^2/4, d<=49 gives the right-hand side <=-1. Thus only z from 0 to 3926/4096 need be checked. The value at z=0 is interpreted by continuity.

For 0<=a<=z<=b<1, the z-tilted distribution is convex-order dominated by the mixture of endpoint tilted distributions with its mean. For a>0, the mixture density relative to the z-distribution is a nonnegative linear combination of exponentials in j and is convex. Its difference from 1 has a central nonpositive interval and nonnegative exterior. Equal mass and first moment show that the integral against any convex function is nonnegative, by subtracting an affine secant through the crossing points. The a=0 limit follows by continuity, or by the same sign argument including a possible positive atom at j=0. Degenerate equal means are immediate. Monotonicity of the tilted mean follows from its derivative with respect to log z being V.

Consequently, for a common real pivot t, it is sufficient that at both endpoints

    E[(J-t)^2+J] < d+(1-a)^(-2).

Indeed mu+V <= E[(J-t)^2+J], and the quadratic is convex in j. Multiply the endpoint inequality by h(z)(1-z)^(k+2)>0. Applying the Euler differential operator z*d/dz to the signed numerator identity gives each numerator monomial z^e the weight

    g(e)=z^e * ( k+((1-z)*(e-t)+k*z)^2
                  +(1-z)^2*(e-d-k-(1-a)^(-2)) ).

At each endpoint, the task is to upper bound sum_A sum_e R_A[e] g(e+x(A)). All upper bounds below operate on this signed expression, so no triangle-inequality loss from taking absolute values of the R coefficients.

## 3. Exact box support

Use integer boxes l_i<=x_i<=u_i with sum x_i=N. The feasible range of x(A) is the intersection of [sum_A l_i,sum_A u_i] and [N-sum_complement u_i,N-sum_complement l_i]. Tightening each coordinate to its feasible range does not delete feasible profiles.

For any fixed N, combine complementary masks: a potential F_A(s)+F_(B\A)(N-s) depends only on s. In the four-mark case this yields a constant, four unary potentials U_i(x_i), and three pair potentials P_i(x_0+x_i), i=1,2,3. Upper bound the signed expression by (i) independent maxima, (ii) arbitrary affine slopes with intercepts the maximum residual over each attainable subset-sum interval and exact greedy linear maximization under the box and sum constraints, or (iii) condition on x_0. In (iii) the other three coordinates have unary potentials V_i(j)=U_i(j)+P_i(x_0+j), subject to their fixed remaining total. Independent maxima or any shared Lagrange multiplier lambda give the upper bound

    constant+lambda*(N-x_0)+sum_i max_j (V_i(j)-lambda*j).

If necessary maximize the remaining three unary potentials exactly by enumerating the first two coordinates, with the third forced by the sum. All feasible x_0 are included. This conditional method generalizes: with any k marks, condition on k-3 coordinates; every remaining subset-sum term is either constant, unary, or a two-element sum, which is the complement of a unary term at fixed residual total. Hence a three-variable exact max-plus join suffices after conditioning.

The integer checker uses z-grid denominator 4096, t denominator 16, and outward powers at scale 2^36. It evaluates the rational bracket of g exactly in signed 128-bit arithmetic, rounds downward/upward based on its sign, and uses the upper g for positive R coefficients and lower g for negative R coefficients. Each table entry is therefore an integer upper bound for the scaled true signed contribution. Signed accumulation is guarded by norm times maximum weight <2^60. Affine support uses exact integer slopes (any slope is valid), residual maxima and signed 128-bit totals. Floating-point means merely propose t, never accept a sign.

For every signature and feasible N, begin with [1,20]^4 and the adjacent intervals on grid 0,2048,2560,2816,3072,3328,3584,3840,3926. Strict negativity at both endpoints with one common pivot accepts a whole interval-box. Otherwise split the axis if its width exceeds 128, else split the widest unfixed integer coordinate. At a single profile, recover h by four successive prefix sums of R_A and shifts. Check h_0=1, all h coefficients nonnegative, support below d and coefficient mass <=binom(M,6) (spanning-tree bound). The fallback uses outward scaled endpoint moments: the mean-preserving mixture argument gives

    mu(z)+V(z) <= max(mu(a)+V(a),mu(b)+V(b))+(mu(b)-mu(a))^2/4.

Use rational interval comparisons and bisect to grid width 1 if necessary, reporting failure if an unresolved interval remains. The fallback integer scale is 2^20. All calls passed. The bounding of coefficients during repeated prefix sums is guarded by a binomial factor times the total signed norm; no floating-point comparison is used for the certificate. No reliance on a numerical grid sign sample between endpoints.

## 4. Completed exact census (local execution)

| v | kernel types | admissible mark sets | distinct signatures | signature/total bands | signature-indexed profiles | original indexed profiles | interval/box nodes |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 148 | 15,101 | 1,046 | 42,886 | 97,542,638 | 1,408,213,553 | 347,798 |
| 7 | 159 | 34,781 | 5,255 | 210,200 | 462,387,450 | 3,060,380,190 | 1,713,420 |
| 8 | 111 | 47,787 | 11,922 | 464,958 | 985,591,740 | 3,950,551,290 | 3,798,866 |
| 9 | 37 | 29,612 | 11,118 | 422,484 | 859,754,940 | 2,289,895,960 | 3,448,180 |
| 10 | 14 | 19,110 | 3,823 | 141,451 | 275,294,230 | 1,376,111,100 | 1,156,002 |
| Total | 469 | 146,391 | 33,164 | 1,281,979 | 2,680,570,998 | 12,085,152,093 | 10,464,266 |

All five independent color-partition signature comparisons PASS. All independent mark counts, composition counts and per-signature log coverage PASS. There were 1,699 point fallback calls, 4,767 fallback nodes, no unresolved box or interval. The five .err files were empty and all census processes returned 0. Indexed counts include possible overlap with earlier exclusions and are not counts of distinct graphs or original problems.

Reproduce in an empty working directory using the pinned sources below (compiler GNU C++17 with OpenMP; assertions must remain enabled).

    python3 /path/to/sims/rank6-skew-catalog-agent25.py
    g++ -O3 -std=c++17 /path/to/sims/rank6-four-signatures-agent49.cpp -o signatures
    g++ -O3 -std=c++17 /path/to/sims/rank6-four-signature-check-agent49.cpp -o signature-check
    g++ -O3 -std=c++17 -fopenmp /path/to/sims/rank6-four-census-agent49.cpp -o census
    for v in 6 7 8 9 10; do
      ./signatures "$v" "sig-$v.txt"
      ./signature-check "$v" "sig-$v.txt" || exit 1
      OMP_NUM_THREADS=4 ./census "sig-$v.txt" 0 10000000 >"census-$v.log" 2>"census-$v.err" || exit 1
    done
    python3 /path/to/sims/rank6-four-count-agent49.py

- [Signature generator](../sims/rank6-four-signatures-agent49.cpp), blob 33baaaaee8579035dc39d31173dca96d21c6cdb7.
- [Independent color-partition checker](../sims/rank6-four-signature-check-agent49.cpp), blob 917c958333a1addc7d539492c3c2c4a64baaee6d.
- [Exact curvature census](../sims/rank6-four-census-agent49.cpp), blob f923877fbf2153712b6186f17602e8c8ea0972ee.
- [Independent counting and log coverage checker](../sims/rank6-four-count-agent49.py), blob 1013ab9a83d823b051b86b79302b7e535565438c.
- [Per-order exact counts and signature/log SHA256 digests](rank6-four-counts-agent49.csv), blob a5974afe7b72d978b1090eceac679e2e810ae897. Sorted log digests remove parallel output-order differences.

The long-class theorem handles the omitted x_i>=21; the earlier sparse subdivision theorem handles k<=3. This established k>=5 as necessary. The [completed five-mark extension](rank6-five-mark-agent49.md) strengthens the current frontier to k>=6.
