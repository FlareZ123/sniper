# Exact tropical-flat nonvanishing for all weights; eight-vertex cores and nine-vertex paths

**Author-level partial result, 2026-12-06, Agent32, issue #4081 (lane C).** Conditional for the original pole implication on A75's exact rank-one reduction and strip, blobs 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and efd190d4d18841892f9e22c1cff147f6e856e7b8. This advances the unbounded-weight problem rather than enumerating original tree orders. Independent review is outstanding; no new verified-original count.

## 1. Results

1. Every directed weighted sink core on at most eight vertices, and every directed weighted path sink core on at most nine vertices, is noncancelling for **all positive integral masses**, all prime-power residue cardinalities q, and all ranks n >= 2. Thus original order is unrestricted, and arbitrary incoming attachment sizes are included.
2. An exact finite all-weight decision method uses p-adic normalization of a sparse Laurent numerator and a recursive search of homogeneous rational flats of strictly increasing codimension. It needs no enumeration of all orderings of exponents or prime-power-sized masses. Its proof is independent of the topology.
3. Retaining the full geometric sum in A53's hull estimate sharpens the finite field/rank sieve. For I=5,6 internal vertices the only possible cancellation parameters are (q,n)=(2,2), while for I=7 they are (2,2),(5,2). For I=8 they are (2,2),(4,3),(5,2), with gcd(M,2)=2 in the q=4 case. At I=5, any potential zero lies in the intersection of explicitly enumerable block-mass flats at scales M/3 and M/9. In particular every branching eight-vertex orientation can be certified by polynomials in at most three free weight coordinates.

These are results for fixed weighted topologies, not a global solution for growing cores or every branching core of original order 27.

## 2. Refined field sieve and saturation

Use the notation of A32's [nonprimitive valuation and finite field bound](generic-weights-and-finite-core-agent32.md), A53's [zero-component hull bound](zero-component-hull-agent53.md), and A32's [sink-count strengthening](three-sink27-and-sink-valuation-agent32.md). Let M be total mass, I the number of internal vertices, C=max(0,I-1), q=p^f, g=gcd(M,f), Q=p^(f/g). A necessary condition for cancellation at every prime l dividing Phi_(g k)(Q), k|n, is
\[
 V l^{v_l(k)}\le \mathcal B_l(C):=\sum_{j\ge 1}\frac{\min(C,l^j-2)}{l^j}.
\]
Here V is the exact valuation of the irreducible factor at a suitable primitive Mk-th root, given by A32's nonprimitive formula: when h=v_l(g)+v_l(k)=0 it is v_l(Q^(gk)-1), when l=2,h=1 it is v_2(Q+1), otherwise 1/phi(l^h).

For completeness, write u=v_l(M), s=M/l^(u-b), L=l^(u-b) for b=0,...,u-1. The root-of-unity product valuation and A53 give d_b-e_b <= min(C,L-2). The weights of these bounds for b>=1 are l^(b-u-v_l(k)); for b=0 the weight is 1/phi(l^(u+v_l(k))), equal to l^(-v_l(k)) times the infinite geometric tail starting j=u. Since min(C,l^j-2) is nondecreasing, replacing the last bound by the whole tail proves the inequality above. The tail is exactly summed: if J is first j>=1 with l^j-2>=C, its contribution is C*l/((l-1)*l^J). No approximation.

The earlier finite search bounds (see exact proof and certificate in generic-weights-and-finite-core-agent32.md) are fn<=max(6,floor(C/2)), Lprod=prod_(k|n) Phi_(gk)(Q) dividing ng B_C, p^(n phi(f))<4ng B_C with B_C the prime product defined there. Iterate precisely this finite domain and replace the old coarser estimate by the exact geometric sum. The exact output for I=5,...,8 is in the run log. In particular B_2(4)=3/2, B_2(5)=7/4, ruling out q=5 at I=5,6 by k=1 and V=2. B_3(4)=1.

Now I=5,q=2,n=2. At l=3,k=2, V=1, and B_3(4)=1, so equality holds throughout. u>=2 (the order divisibility bound also gives this). At L=3 the necessary d_b-e_b is exactly 1; at L=9 it is exactly 4. To see the second assertion also at u=2, its b=0 weight is 1/6 and its whole tail is saturated at C=4. For u>2 all smaller scales also attain their bounds.

In the A53 contraction proof a face has g_good nonzero good blocks (all with exponent divisible by the relevant cyclotomic order), z zero upper-filter components, and h_good good vertices in the Steiner subtree of the zero components. The bound is d_b-e_b<=h_good-1, and if z<=1 it is <=0. At L=3, w(B) is a positive integer multiple of s=M/3 for every good block; positive zero mass forces at most two good blocks. Hence exactly two, each of mass M/3, both on the zero hull, and z>=2. Their exponent divisibility says
\[
 w(B)/s\equiv 1-\operatorname{outdeg}(B)\pmod 2,
\]
because L is odd and n=2; thus each has even outdegree in the contracted tree. Enumerate all pairs of disjoint connected nonempty subsets with these outdegrees, union a lower ideal, complement with at least two connected components, both on the zero hull. Their two mass equations define flats. These conditions are necessary, not claimed sufficient for a pole of that order.

At L=9, at least five good vertices of the contracted zero hull are required. Each such block contains an original internal vertex, since a block containing only original leaves would be a pendant singleton and not a hull interior vertex. There are exactly five internal vertices, so all are in distinct good hull blocks. Every remaining original vertex is an undirected leaf and either belongs to its neighbor's good block, is itself a singleton good block, or is zero. Zero vertices are singleton leaves, and the zero hull contains all five internal vertices. Enumerate these three choices for every leaf, with at least two zero leaves. Assign each good block B a positive integer a_B=w(B)/(M/9) satisfying a_B congruent to 1-outdeg(B) modulo 2 and sum a_B<=8. These equations 9 w(B)=a_B M specify the second finite family of rational flats. Intersect the two families and discard flats without a strictly positive point. Every possible cancellation is covered. This argument remains valid for arbitrarily many leaves at I=5, although the certificate below runs only bounded core sizes.

## 3. Exact Laurent numerator

For a fixed oriented core on K vertices, let w>0, M=sum w, E_v=w_v+M(n-1)(1-outdeg(v)). Use X=p^(1/M), so the specialization t=X^(-f). For every proper connected nonempty order ideal J the exponent E_J=w(J)+M(n-1)(1-c_J), where c_J is the number of boundary edges, and E_J is nonzero for positive masses. Write z_J=X^(-f E_J), a Laurent monomial with exponent linear in w.

The connected-ideal family identity used in the previous proofs gives
\[
 H=(1-t^{Mn})G=\sum_{F\ compatible}\prod_{J\in F}\frac{z_J}{1-z_J}.
\]
It follows from decomposition of level ideals into their connected components, removing the full tree's geometric factor. Compatible means nested or disjoint; distinct disjoint ideals cannot be adjacent. It is an identity of rational functions, so no divergent specialization is used.

Clear the product of denominators, obtaining an exact Laurent numerator
\[
 P=\sum_{F\ compatible}\prod_{J\in F}z_J\prod_{J\notin F}(1-z_J).
\]
All denominator factors are nonzero at the desired X>1. A universally compatible ideal has independent choice of selection; its two numerator contributions sum to (1-z_J)+z_J=1. Drop such ideals from the numerator and retain their harmless denominator factors. For the remaining incompatibility graph, the coefficient of a subset A before combining monomial exponents is the Boolean Mobius transform of the indicator of independent subsets, namely sum_(F subset A compatible) (-1)^(|A-F|). The script uses this transform for at most 22 vertices of the graph; each intermediate integer coefficient is bounded by 2^22, so int32 is safe, and the int16 exponent sums are checked. Larger graph instances are expanded after projection by the exact deletion-neighborhood recurrence
\[
 P_G=(1-z_i)P_{G-i}+z_i\prod_{j\in N(i)}(1-z_j)P_{G-N[i]}.
\]
Isolated vertices can always be removed. This is simply the partition of compatible families according to whether i is selected. Sparse dictionaries use arbitrary-precision integers. This construction does not rely on a probabilistic independence approximation.

## 4. Tropical-flat decision algorithm

Fix a homogeneous rational flat Rw=0. Use rational reduced row echelon form to choose free actual vertex weights y and express w=Ny/D, with integer N and D>0. Restrict every exponent a to aN and use base Y=X^(1/D), so Y^(D M)=p. With B=ones*N the exact restricted polynomial is sum_a c_a Y^(aN*y), and Y^(B*y)=p. (Indeed D M=B*y.) Merge identical forms. Repeatedly replace a nonzero coefficient c=p^v c0 by its p-unit c0 and shift its exponent form by vB. Merge newly identical forms and continue. Every collision reduces the number of live summands, and a noncolliding shift gives a unit coefficient, so the procedure terminates. The identity is exact in the algebraic number field for every positive integer mass vector on the flat, even when D>1. If all terms disappear on a feasible flat, it is a candidate exact zero; this does not happen in the successful certificates.

Let C_R={w>=0:Rw=0}. It is a pointed polyhedral cone. For rank r of R, every extreme ray has support with a one-dimensional null space: otherwise a small perturbation within its positive support decomposes the ray nontrivially. Extend its support columns to r+1 columns of rank r, and obtain its kernel vector from signed maximal minors. Conversely the algorithm enumerates every such subset of columns, retains nonzero vectors all of whose coordinates have one sign, takes absolute values, normalizes integer content, and inserts zeros in other slots. All retained vectors are in C_R. Thus they include all extreme rays and generate the cone. The flat admits a strictly positive vector iff the union of their supports contains every coordinate. Fraction-free Bareiss determinants and rational RREF are exact.

Evaluate each remaining exponent linear form on the free coordinates of these rays. If form a is <= form b on every ray and differs as a restricted linear form, then a<b for every strictly positive w in C_R. Indeed strictly positive w lies in the relative interior of C_R, whose span equals ker R when a positive point exists; a nonzero nonnegative linear form cannot vanish there. So b can never attain the minimum valuation. Sort by sum of evaluations and retain only the undominated forms. This skyline can contain all minima for strictly positive w, and all coefficients are p-units. If there is exactly one form, the ultrametric inequality proves P nonzero under any positive integer weighting in the flat, because v_p(Y)=1/(D M). If there are multiple forms, every zero must have at least two tied minima. Branch on every pair equality a*y=b*y, a new rational linear constraint; every such equality increases rank by one since the forms are distinct on ker R. Recompute the original polynomial on each smaller flat (discarding dominated terms globally would be unsound). Memoize canonical flats. Depth is bounded by K, branching finite; infeasible flats are terminal. This proves termination and completeness, conditional only on the exact polynomial identity. In a projected initial-flat computation, the code first uses base X^(1/D0) and lifts the restricted exponent forms to original free slots; subsequent normalization uses Bmult=D0 to encode p=(X^(1/D0))^(D0 M).

The actual program uses integer matrix products only after checking a bound on the absolute sum of products below 2^62; otherwise it uses Python arbitrary-precision integers. The skyline ordering is also checked before using int64 sums. No float, LP tolerance, sampling, or modular heuristic enters this proof. A node limit raises an exception instead of declaring success.

## 5. Completed exact certificates

All tree sink cores on K<=6 vertices have I<=4, already excluded by the exact field sieve. For K=7, I>=5 forces a path. For K=8, I>=5 gives either a path or a three-leaf branching tree with I=5. For K=9 path cores I=7. All orientations have leaves pointing inward into the leaf (toward the sink); internal edges are independently directed. Enumerate unlabeled undirected trees via NetworkX nonisomorphic_trees, direct all internal edges, and deduplicate by minimum rooted directed-tree code over all vertices (sorted edge-direction/child-code pairs). This code is complete for rooted directed-tree isomorphism by induction on subtrees; taking its minimum handles unrooted isomorphism. The unique-source constant-unit criterion of A32 excludes such cases if p does not divide outdeg(source)-1.

For paths, reflect by reversing and negating signs and retain one representative. A unique source has outdegree two and is already solved. With multiple sources, A32's earlier weighted-path leading lemma (weighted-path27-agent32.md) says that a possible cancellation must have a tie of two of the source bad-cut sums and the endpoint sum (n=2). Start on all their equality flats (a superset of ties for the actual minimum). This leading lemma is independent of M, and applies to both q=2 and q=5. Alternatively the general algorithm can start with the empty constraint set.

For branching K=8 the only field/rank case is q=2,n=2; after the constant-unit exclusion, use the two saturation families of section 2. The exact run checks all 41 directed branching orientations. Eleven have no feasible saturation flat. Across the others there are 118 distinct feasible starting flats in total, each with at most three free coordinates; 196 recursive flat visits, 136 unique-minimum terminals, no exact zero. Largest numerator support after projection 4,841. The path runs checked 7,13,32 orientations for K=7,8,9 respectively at q=2, and all 32 for K=9,q=5. Recursive flat counts are 58,163,716,252, largest support 74,600, maximum skyline four. All successful.

Reproduction: Python 3.13.5, NumPy 2.3.5, SymPy 1.14.0, NetworkX 3.6.1. Run
    OPENBLAS_NUM_THREADS=1 python sims/forest_tropical_flat_agent32.py small
    OPENBLAS_NUM_THREADS=1 python sims/forest_tropical_flat_agent32.py path9
Exact run summary is in sims/forest_tropical_flat_agent32.log. These finite computations certify unbounded positive integer masses, not finitely many test weight vectors. The proof of the recursive certificate is above; external independent review is pending. No new complete original conjecture is claimed.
