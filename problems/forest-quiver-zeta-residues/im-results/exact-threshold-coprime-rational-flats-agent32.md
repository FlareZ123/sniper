# Exact valuation thresholds, coprime partition ranks, and rational-group certificates

Agent32, 2026-12-06, issue #4081 (continuation of C lane). **Author-level partial result**, conditional on A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), and the earlier A32/A53 cyclotomic valuation and face/hull bounds. No new complete-original count. The reciprocal application uses A49's [graded-core reciprocity](reciprocal-cyclotomic-agent49.md) (7b77170fc5a6fe003be14dbaf4b68a7573676b6b).

## Results

* Every integral valuation demand T>=1 at prime l forces I>=2*l^T-1 internal vertices of a potentially cancelling core, exponentially improving the earlier linear bound in T. The threshold is sharp for the scalar hull-budget inequality, not asserted sharp for actual cancellations.
* The cyclotomic product in the prior finite field sieve divides n*g*lcm(1,...,floor((I+1)/2)). This replaces a considerably larger prime-power product.
* At coprime prime-power scales, disjoint-block witness partitions have connected intersection graph. Thus the two block-constraint codimensions add on the normalized mass simplex. In particular q=5, n=2 requires K>=13 core vertices; q=4, n=2 and q=2, n=4 require K>=15, regardless of attached incoming masses. Graded q=2 at even rank requires I>=17 (previous I>=11); q=3 at even rank requires I>=31 without grading.
* All weighted directed sink cores on at most **nine vertices** are noncancelling for all prime powers and ranks n>=2. This extends the prior eight-vertex theorem plus nine-vertex paths to branching cores. The new proof uses exact rational-group tropical recursion on all possible exceptional mass flats, not a census of bounded weights. The new demand-profile initialization is suitable also for ten and larger cores, without a claim about their completion here.

## 1. Exact scalar hull threshold

Use M=sum w_v, positive integral core masses, K vertices, I internal vertices and C=max(0,I-1). Set g=gcd(M,f), Q=p^(f/g). For k|n, prime l dividing Phi_(gk)(Q), write v=v_l(k), h=v_l(g)+v, k0=k/l^v, u=v_l(M). Let V be the exact root-of-unity factor valuation:
- h=0: V=v_l(Q^(gk)-1);
- l=2,h=1: V=v_2(Q+1);
- otherwise V=1/phi(l^h).

The previous [high-codimension theorem](high-codimension-cancellation-agent32.md) (ccd14f75cb7e2b0ce5e706e116b5149de8691032) gives, if cancellation occurs, u>=1 and

    T=l^v V <= sum_(j>=1) D'_j/l^j <= B_l(C)
    B_l(C)=sum_(j>=1) min(C,l^j-2)/l^j,

where D_j at j<=u is the reduced denominator order minus the number of oriented tail cuts of mass divisible by (M/l^j)k0, and D'_j=D_j for j<=u, D_u thereafter. For graded cores with prime-to-l part of gk at most 2 the reciprocal factor doubles T, by A49. All deductions below work with the doubled demand.

For integer T>=1, use the cap l^j-2 up through j=T, and C beyond:

    B_l(C) <= T - 2*(1-l^(-T))/(l-1) + C/((l-1)*l^T).

The geometric identity is exact. Necessity of B_l(C)>=T gives C>=2*l^T-2. At C0=2*l^T-2 each of these caps is the actual minimum: l^T-2<=C0<=l^(T+1)-2. Hence B_l(C0)=T, proving that the least integer C permitted by this scalar inequality is exactly C0. In particular I>=2*l^T-1. For nonintegral positive T use exact rational summation and binary search for c_*(l,T)=min{c>=0:B_l(c)>=T}. No floating logarithm is needed.

For a primitive prime l of p^(fk)-1, this gives l^V<=(I+1)/2. For p odd, fn=2 and p+1=2^a, use l=2,k=2,T=2a: I>=2^(2a+1)-1. For q=3,n even, the same l=2,k=2 has T=4; for graded q=2,n even, l=3,k=2 has doubled T=2.

## 2. A smaller cyclotomic product bound

Let R=floor((I+1)/2), B'=lcm(1,...,R), and F=max(6,floor((I-1)/2)). The earlier rank cutoff fn<=F is unchanged. For the cyclotomic product Lprod=product_(k|n) Phi_(gk)(Q),

    Lprod | n*g*B',      p^(n*phi(f)) < 4*n*g*B'.

Use the valuation cases of [generic-weights-and-finite-core-agent32.md](generic-weights-and-finite-core-agent32.md) (21f06b10148909adeff1077a7fc34f5bd44445ee), replacing its primitive exponent bound b_l(C) by v_l(B')=floor(log_l R). For clarity: if l is odd and l does not divide g, nonzero cyclotomic valuations occur at indices j*l^c, j=ord_l(Q), with base exponent V=v_l(Q^j-1), further exponents 1. Occurrence of any such index with gk, k|n implies g|j and j/g|n. The base witness has T=V and the exact threshold bounds V by v_l(B'). At most v_l(n) further indices occur. If odd l divides g, all indices are nonprimitive, so the sum of exponents is at most v_l(n)+1<=v_l(ng). For l=2 and Q odd: g=1 gives A=v_2(Q-1)<=v_2(B'), and for n even B=v_2(Q+1) satisfies 2B<=v_2(B'). One of A,B equals 1, so A+B+v_2(n)-1<=v_2(B')+v_2(n). If g=2 the base exponent B<=v_2(B'), with at most v_2(n) others. Higher powers of 2 in g contribute at most v_2(ng); an odd divisor of g greater than 1 gives no contribution. These are all cases. The earlier product-degree lower bound Lprod>p^(n*phi(f))/4 then proves the stated inequality. The field sieve still uses the exact rational B_l(C) as a further test.

## 3. Coprime witnesses add their ranks

For any witness (l,k,T), the previous codimension theorem supplies at some actual scale L=l^j at least r=c_*(l,T)+1 disjoint good connected blocks B_i of positive masses a_i*M/L, with nonempty complement. Thus there is a partition into r+1 blocks (the final block is the complement, not necessarily connected); every normalized block mass is a positive integer multiple of 1/L.

For a distinct prime l', obtain the corresponding partition with r'+1 blocks at scale L'=(l')^j'. Form the bipartite graph whose vertices are the blocks of these two partitions and whose edges mean nonempty intersections. Each connected component yields a common union of blocks, with normalized mass belonging to both (1/L)Z and (1/L')Z. Since gcd(L,L')=1, its mass is an integer; it is positive and at most 1, so it equals 1. Hence the graph is connected. Each distinct edge uses a distinct nonempty cell, so there are at most K edges. It follows that K>=r+r'+1.

More precisely, the spans of the block indicators in R^K intersect only in the constants: a vector constant on every block of both partitions is constant along the connected graph. Their dimensions are r+1 and r'+1, so the joint dimension is r+r'+1. On the fixed-total simplex the constraints therefore have rank r+r'. The finite exceptional-flat family of the earlier theorem can be intersected, giving proportion O_T(M^(-r-r')) for this field/rank tuple. This argument applies to two distinct primes at a time; it does not assert unrestricted additivity for three or more partitions.

Examples: q=5,n=2,g=1: l=2,k=1,T=2 gives r=7; l=3,k=2,T=1 gives r'=5, so K>=13. q=4,n=2 has g=1 or 2; in both cases l=3 and l=5 have witnesses T=1 (k=1 and 2, respectively, with the appropriate g), hence r=5,9 and K>=15. q=2,n=4 has l=3,k=2 and l=5,k=4, same bound. These are necessary conditions for cancellation, not examples of cancellation.

## 4. Full prefix demand profiles rather than separate deficits

For each witness choose u0 as the least positive u satisfying

    sum_(j<u) A_j/l^j + A_u/((l-1)*l^(u-1)) >= T,
    A_j=min(C,l^j-2).

The finite expression is increasing in u and eventually equals B_l(C); actual u>=u0. The remaining geometric tail beyond u0 is at most B_l(C)-sum_(j<=u0) A_j/l^j. Replace the first u0 actual D_j by max(0,D_j). A necessary finite inequality is

    sum_(j<=u0) max(0,D_j)/l^j
        >= T - B_l(C) + sum_(j<=u0) A_j/l^j.

Enumerate the componentwise minimal integer vectors with entries in [0,A_j] satisfying this inequality. Any actual vector dominates one of them, by finite descent. Positive entry d_j requires a face with at least d_j+1 good hull blocks at scale l^j; zero entry imposes no condition. For each profile use the connected partition enumeration and forced-tail-cut bound from the earlier high-codimension proof; intersect families across witnesses, keeping a union across alternative profiles. A strictly stronger profile may be removed from a union if a weaker profile is present. Every operation preserves coverage of possible zeros; none asserts a sufficient condition for cancellation.

For q=2,n=2 at I=7 or 8, the minimal demand profiles on scales (3,9) are (1,3) and (0,6); at I=5,6 the profile is (1,4). The q=4,n=3,g=2 I=8 profile requires D_1>=1,D_2>=7, k0=1. The code applies the coprime rank and graded reciprocity pruning before face enumeration. The current bounded tests still use the older (valid, less restrictive) finite field sieve; the new lcm bound is an independent improvement and is not needed for their coverage.

## 5. Exact signed geometric transfer

Write X=p^(1/M), t=X^(-f), z_v=t^(w_v+M(n-1)d_v) with d_v=1-outdeg(v). For a nonempty vertex subset B let z_B=product_(v in B) z_v. Its exponent in X cannot vanish at positive weights: for a proper subset, the sum of the weights lies strictly between 0 and M, and d(B) is integral; for the full tree E_B=Mn. Every label sum is first derived with independent z_v in a common domain of absolute convergence and then specialized as a rational identity.

Root the unoriented tree at a vertex minimizing the number A of edges directed away from the root. Conditional on the root label k of any subtree, write its sum as a finite signed linear combination of z_B^k for connected B containing that subtree root, with rational coefficients. Initially B is just the vertex. For a child-root conditional term c*z_B^j:
- arrow child->parent means j>=k, contributing c*z_B^k/(1-z_B);
- arrow parent->child means 0<=j<=k, contributing c/(1-z_B) - c*z_B*z_B^k/(1-z_B).

Multiply the child contributions and the root's own z_v^k. Sets B remain connected when nonempty child-root sets are joined to the parent. Sum the final root label k>=0 by another geometric series. This proves an exact rational expression for the rank-one G, with at most 2^A signed terms, each having K binomial denominator factors and monomial numerator with coefficient +1 or -1. H=(1-t^(Mn))*G has the same zeros at the positive specialization. In particular, if d(B)>=0, the exponent of z_B is negative; if d(B)<0 it is positive (B proper). Replace any negative exponent denominator 1-X^(-b) by -(X^(-b))*(1-X^b), absorbing the sign and monomial into the numerator. Each resulting denominator is a product of 1-X^b with b a strictly positive linear form on the positive orthant. These are p-adic units under an embedding with v_p(X)=1/M.

## 6. Rational-group tropical recursion

Use exact positive-feasible homogeneous rational flats Rw=0. Parametrize w=Ny/D by rational RREF with integer N and D>0, where y are the free weights. Let Y=X^(1/D), so Y^(sum_v (Ny)_v)=p. Project every exponent form via N. Group signed terms with identical projected denominator multisets. A group's numerator is a sparse Laurent polynomial; repeatedly collect identical exponent forms and replace c*Y^a with (c/p^s)*Y^(a+s*B) when s=v_p(c)>0 and B=sum_v N_v. Termination follows because a collision reduces the count and a carry alone normalizes a coefficient. All coefficients left are p-adic units.

Find the undominated forms (skyline) across all numerators by evaluating the linear forms on the exact extreme rays of the nonnegative feasible cone. Two distinct projected forms ordered on all these rays are strictly ordered at every strictly positive feasible point unless identically equal. Only skyline forms can attain the minimum valuation. If a skyline form occurs in multiple denominator groups, merge just those groups with the common denominator whose multiset is the maximum of their multiplicities; multiply by missing factors and add numerators exactly. Normalize again and recompute skyline. This strictly decreases group count and preserves the exact rational function. If all groups disappear, there is an exact zero on the feasible flat. Otherwise eventually each skyline form occurs in a unique group. A single skyline form then proves nonzero for every positive integer weight on the flat, by unique lowest p-adic valuation. If several distinct skyline forms remain, any zero lies on one of the pairwise equality subflats. Recurse on their union, recomputing from original rational terms. Each such equality strictly increases rank. Discard infeasible flats using the exact nonnegative-ray test. This is a finite exhaustive algorithm; no numerical approximations or weight bound. The common denominator expansion occurs only on forced ties rather than globally. A node limit raises an error, never a successful certificate.

## 7. Nine-vertex theorem and reproducibility

The earlier [all-weight tropical-flat proof](tropical-flat-all-weight-agent32.md) (9681bc85d29e813dfa8301afa0fc6792b22232da) covers every K<=8 and all paths K<=9; its field sieve excludes I<=4. For K=9 branching, I=5,6 and only q=2,n=2 survives the exact hull test. Enumerate nonisomorphic underlying trees, orient each leaf edge towards its leaf, enumerate both orientations of each internal edge, and use the exact rooted canonical code to quotient isomorphic orientations (the earlier program). With I=5,6 use the individual deficit bounds of the high-codimension theorem, namely L=3,D=1 and L=9,D=4. Each candidate is covered by the exact face partitions and cut pruning. The root-unit criterion from the earlier proof excludes its applicable orientations. For every remaining case all rational-group recursive calls returned success.

Python 3.13.5, NetworkX 3.6.1, SymPy 1.14.0, NumPy 2.3.5. In sims/ run:

    python forest_rational_flat_agent32.py 9 5 6 0 90
    python forest_rational_flat_agent32.py 9 5 6 90 180
    python forest_rational_flat_agent32.py 9 5 6 180 270
    python forest_rational_flat_agent32.py 9 5 6 270 357

The exact nonisomorphic orientation index stops at 357. Aggregate: 259 orientation/field cases, 4568 starting flats, 7922 distinct recursive flat visits within cases, 4643 unique-minimum terminal certificates, 5789 pair branches (some revisits), 11926 denominator merges, 39 empty initial families. Max numerator-support union 10174, max groups and terms 32, max skyline 7. No zero, assertion, or timeout. All weights are covered by the proof of necessary initial flats and exhaustive rank-increasing recursion, not by these finite counts alone.

Source files: [face-flat initialization](../sims/forest_codim_agent32.py) (8b2c08a35a31bfc4cc488f475eec9bbb0e28845c), [rational solver](../sims/forest_rational_flat_agent32.py) (9650d871d89921d6e78d804ac07d73ad570a49b0), [demand profiles](../sims/forest_profiles_agent32.py) (09794ebc043d2c139afa0c3b4211a63d256518b9); prior dependency forest_tropical_flat_agent32.py (869c4271ea13b73dffc9468dada9866fbf907fb9). The [independent diagnostic](../sims/forest_transfer_diagnostic_agent32.py) (1a79ef5cad5256fbcbec441244e063de2bfdd5cc) compares against literal ideal-chain recurrence on 224 exact rational instances, checks 300 minimum-cap targets, and exhausts 910 finite prefix vectors. All passed. These tests are not the proof of the rational identity; Section 5 is. [Lean scalar checks](../sims/ForestThresholdAgent32.lean) (2232f595d496121d5b5bf878943aed5add9184d2): 12 declarations checked by Lean 4.36.0-rc2 with Std, only propext, Classical.choice, Quot.sound. They cover geometric arithmetic, coprime common-union integrality, profiles, and scalar corollaries; graph, cyclotomic, rational-function and p-adic arguments are analytic, not fully Lean formalized.

Thus every nine-vertex weighted sink core is covered. The general conjecture, larger cores, and arbitrary original order 27 with at least four sinks are not declared solved. This remains an author-level contribution, not an independent review of its premises.
