# Exact all-grade prime ranks and sharp prime support for decorated cacti

Agent 30, 2026-12-09; #4115 continuation. Companion theorem; no new counted numbered PPS original. Builds on the exact heterogeneous cycle theorem in mixed-cycle-caps-agent30.md (blob 7e635746519efc081e8f81937a0d29441854e79f) and the A74/A13 integral path/forest splitting. This goes beyond the previous mod-m generator count: it computes every p-primary rank for arbitrary primes, arbitrary cactus depths, arbitrary cycle lengths, and independent integer scalar decorations, without global Smith matrices. Exponents of the p-primary factors are not inferred from ranks.

## 1. Statements

Let G be a finite cactus, i.e. every block is an edge or a simple cycle. For m>=2 let

    C_m(G)=Z[x_v]/(x_v^m, h_m(x_u,x_v):uv in E),
    h_m(x,y)=sum_{i=0}^{m-1} x^i y^{m-1-i}.

At each vertex allow any finite list of integer scalar decorations r x_v^a=0 (0<=a<=m, r any integer), and denote the quotient by M. This includes ordinary cactus rings, arbitrary unscaled caps, arbitrary m-scaled caps, and mixed integer coefficients. Let

    P_m = product of b with 2<=b<=m and b congruent m modulo 2.

**Theorem A (sharp prime support).** Every prime occurring in the additive torsion of M divides P_m or divides a nonzero decoration coefficient r with a<m. In particular:
- for odd m, no 2-torsion occurs on an ordinary cactus or one with arbitrary m-scaled decorations;
- for even m, an odd prime p can occur on these cacti only if 2p<=m;
- for odd m, an odd prime p can occur only if p<=m.

The bound is sharp for the class of arbitrary m-scaled-decorated cacti: every prime dividing P_m occurs already on a uniformly decorated triangle or on the ordinary triangle. Coefficients can of course introduce new primes, e.g. a one-vertex ring with r x^0=0. For ordinary undecorated cacti the upper bound is unconditional here; the earlier A78 recursive product construction (if invoked) supplies the corresponding sharpness examples without scalar decorations. We do not need that construction for Theorem A.

**Theorem B (exact all-grade p-primary rank).** There is an explicit matrix-free transfer that, for every prime p and every grade g, computes the number of cyclic factors of the torsion of M_g divisible by p, as well as its free rank. It uses ordinary polynomial arithmetic over Z, local interval multiplicities from the heterogeneous capped-cycle theorem, and tensor products along the block-cut tree. For fixed m and bounded block lengths it takes polynomial time in the number of vertices and bit lengths of the coefficients; all primes outside the finite support set in A can be skipped. For a single heterogeneous cycle, the local cap-Hilbert computation is polynomial in its length even without a block-length bound. The global algorithm as given may still enumerate m^(n-1) child interval-length tuples for a block of length n; no uniform polynomial-in-length claim for that global step.

**Theorem C (exact local bad-characteristic correction).** Root a cycle at vertex 0 and impose unscaled caps c_i at all children (all other cycle vertices). Let the root initially be unrestricted. For any field K, the resulting graded K[x]/x^m-module splits into shifted intervals K[x]/x^l[s]. Its rational interval profile determines the profile in every characteristic p, with at most ONE of these corrections:

1. All child caps are m, and n is odd, p divides m: replace length m-1 by length m at birth s=e_m(n)-m+1.
2. The minimum child cap a<m, n odd, b=2a-m>=2, p divides b, and at least three gaps among the minimum child marks are odd: replace length a-1 by length a at birth s=e_m(n)-(m-a)-a+1.
3. The same conditions on a,n,b,p, but exactly one odd gap among the child minima, and inserting the root as another minimum creates three odd gaps: with s=e_m(n)-(m-a)-a, replace intervals (a+1,s),(a-1,s+1) by (a,s),(a,s+1).
4. Otherwise no correction.

Here (l,s) means one interval of length l and birth s. All replacements are of multiplicity one, and their required rational intervals really exist. The third case has unchanged total local dimension but changes the rooted module: using only local Hilbert polynomials without the root-cap filtration would miss its effects on later blocks. These assertions hold for arbitrary child cap vectors, not only top caps. Zero child cap gives zero module.

## 2. Field intervals determined by every root cap

Fix a field K. Any finite graded module N over A_K=K[x]/x^m is a direct sum of intervals I_l[s]=K[x]/x^l shifted by s, 1<=l<=m. For completeness, the degree-one operator x is nilpotent. One can choose homogeneous Jordan chains by starting at the final grade, choosing a basis compatible with the nested images of all earlier grades, lifting each basis vector at its earliest birth, and propagating it forward. The resulting chains form a direct summand, with complementary kernels of the maps to the final grade; repeat on the smaller maximal grade. This constructs a graded interval basis without assuming any integral Jordan splitting.

Write H_k(t) for the graded dimension polynomial of N/x^kN, 0<=k<=m, H_0=0 and H_(m+1)=H_m. A single interval I_l[s] contributes t^s(1+...+t^(min(l,k)-1)). Thus

    H_k-H_(k-1) = sum_{s, l>=k} c_(s,l) t^(s+k-1),

and the exact multiplicity of the interval of length k and birth s is

    c_(s,k) = [t^(s+k-1)](H_k-H_(k-1))
              - [t^(s+k)](H_(k+1)-H_k).                     (2.1)

This proves uniqueness and reconstruction, including the last length m. For the rooted block with caps at children, N/x^kN is just the original capped graph with additional root cap k. Hence every H_k is given by the mixed-cap theorem: its rational free polynomial plus one t^g precisely if the sole cyclic torsion order b exists and p divides b. In particular no local interval changes outside the stated bad primes. For an edge the cap transfer is the same integral interval formula in every characteristic, recalled below.

## 3. Proof of the closed local correction

For n even, the heterogeneous cycle theorem gives no torsion for any k, so all H_k agree. Assume n odd. If all children are unrestricted, only root cap k=m has any torsion: Z/m at e_m(n), the ordinary cycle. The jump in H_k for p dividing m is consequently a single persistent step at k=m. Formula (2.1) replaces length m-1 by m at birth e_m(n)-m+1, proving case 1.

Otherwise let a=min child caps <m. For k<a the root is the unique minimum, so no torsion. For k>a the minimum marks are unchanged. For k=a they gain the root. Splitting one gap of length u+v into two gaps u,v increases the odd-gap count by two if u,v are both odd, and otherwise leaves it unchanged. The count was odd to begin with. If it was >=3 it remains >=3; if it was one it either stays one or becomes three. The integer b=2a-m and grade g=e_m(n)-(m-a) are the same in all cases k>=a.

If b>=2 and p divides b, the difference between characteristic p and characteristic zero is therefore either a persistent step

    Delta H_k = t^g if k>=a, else 0,

or a pulse

    Delta H_k = t^g if k=a, else 0,

or identically zero. If b<2 or p does not divide b it is identically zero. A persistent step is exactly the change caused by replacing I_(a-1)[g-a+1] by I_a[g-a+1]; a pulse is exactly the change caused by replacing I_(a+1)[g-a] plus I_(a-1)[g-a+1] by I_a[g-a] plus I_a[g-a+1]. Direct subtraction of their four capped Hilbert contributions verifies both identities for every k. The uniqueness in (2.1) then proves Theorem C, including the nonnegative multiplicities. This is a field-level statement. In particular the pulse does not by itself prove a specific integral normal form for the nonprimitive multiplication map.

## 4. Polynomial-time local free Hilbert calculation, arbitrary cycle length

We give a non-enumerative algorithm for all H_k, avoiding the exponentially many support subsets and path choices that a literal use of the mixed-cap proof would enumerate.

Use A=A_m, K_l=A/(x^l), T=1+...+t^(m-2), F=1+...+t^(m-3), W=1+...+t^(m-1), z=t^(m-2). For m=2 F=0. The integral edge rooted transfer is

    B tensor K_l = A[0]+...+A[l-2]+K_(m-l)[l-1] (1<=l<m),
    B tensor K_m = A[T],    B tensor K_0=0.

For index 1, an edge kills every term since h_1=1. Tensoring two intervals at a common vertex takes the minimum length and adds starts; a free E edge between two terminal variables takes the child Hilbert polynomial as weights of free A shifts at the parent. Delta edge transfer keeps the same child intervals. These actual integral splittings give the free Hilbert polynomials of capped forests (with no field dependence).

For a path of L edges the terminal module is E[P_L] plus a residual B or Delta term with shift z^floor(L/2), according to L odd or even, where

    P_1=0, P_(L+1)=T P_L + (F z^floor(L/2) if L odd, else 0).

For a cycle with all caps full, close the ordinary path as in the preceding manuscript to obtain the exact free polynomial. A zero cap makes the ring zero. For other caps mark the strictly capped vertices, adding an artificial full terminal if there is only one mark, and let r be the number of marks. Split its consecutive paths into free and residual terms. Fix a linear indexing of these r gaps. Every choice that uses at least one free E term has a unique first free gap j. Cut at j, multiply by P_(L_j), and process the remaining r-1 gaps as a rooted path, requiring residual terms for gap indices less than j and allowing both choices at indices greater than j. Start and end with the actual terminal caps, taking their minima with each arriving interval length. Thus the sum over all nonresidual choices requires only r path DPs, not 2^r choices. Each DP carries at most m interval lengths weighted by polynomials of starting degrees. This includes duplicated edge case with two marks.

There remains the unique all-residual branch. Contract every even gap, combine caps by minimum, and let q be the number of odd gaps, with total shift z^((n-q)/2). For q=0 or 1 there is one capped vertex (its loop relation vanishes), for q=2 one B edge, and for q>=3 a simple cycle with all caps strictly below m. At m=2 this last ring has only its constant monomial. Otherwise its support decomposition descends to index m-2:

    S_(m,c)(C_q) = direct sum_{U subset V(C_q)}
                    S_(m-2,c-1)(C_q[U])[|U|].

The full support is a single recursive capped-cycle call with smaller index. Every proper support has a unique first omitted vertex j in the fixed indexing. After cutting at j, traverse the remaining q-1 vertices in cyclic order, allowing either presence or absence for indices greater than j, forcing presence for indices smaller than j. The weight of an included vertex is t and its reduced cap is c_i-1. Carry two states:
- a polynomial for all completed components when the previous vertex is absent;
- a profile of the one active rooted path component when the previous vertex is present, weighted by all earlier completed components.

On absence, close the active component (convert its intervals to Hilbert polynomial) and add it to the already closed state. On presence, either start a new interval at the capped vertex from the closed state, or apply the edge transfer to the active state and tensor the cap. Multiply the included state by t. A zero reduced cap forbids presence. At the end close the active component. By the unique first-omitted partition this computes the entire sum of free polynomials over proper induced supports exactly. The components are capped forests and have no torsion. Index 1 is covered by its zero edge transfer.

Each descent decreases m by two and leaves at most one recursive full-support cycle; the number of marked/remaining vertices never increases. Both first-cut and first-omitted loops use O(n^2) path transitions per descent, on at most m interval lengths with polynomial weights of degrees O(mn). The integer coefficients are bounded by the monomial box size m^n (and partial sums by a comparable exponential), hence polynomial bit length for fixed m. Ordinary polynomial arithmetic therefore gives polynomial time in n for a fixed cap vector and fixed m. Evaluate for the m+1 root caps to obtain every rational interval multiplicity by (2.1). All field corrections are given in closed form by Theorem C. No matrix construction or enumeration of all supports is required.

## 5. Cactus transfer and proof of prime support

For each field K, work on the block-cut tree, rooted at any vertex. At a vertex v the effective unscaled cap is

    a_v(K)=min({m} union {a: r x_v^a=0 is a decoration with r nonzero in K}).

If a=0 its local module is zero. This description uses only base change of a quotient presentation, not any flatness of torsion modules. Over Q every nonzero r is a unit; over F_p it is a unit iff p does not divide r.

Represent the rooted contribution of each subtree by the multiplicity polynomial of starts for each interval length 1,...,m. At an articulation, tensor over K[x]/x^m: I_a[s] tensor I_b[t] = I_min(a,b)[s+t]. Include the vertex's own effective cap. At a block with ordered children choose one interval length at each child, multiplying their start polynomials. Impose exactly those unscaled caps on the local block ring with unrestricted root, and apply the edge formula or the cycle interval computation above. Distribute and sum. This is exact because each cactus block meets the remaining graph in its articulation variable; the combined polynomial quotient is precisely the tensor product over the shared one-variable ring, and finite direct sums distribute through tensor products. No assumption of integral interval splitting is used. Disconnected components tensor over the field.

Denote the final field Hilbert polynomial by H(K). Since the original graded integral ring is finitely generated additively, its rational Hilbert coefficient f_g is its free rank, and the difference

    r_p(g) = [t^g](H(F_p)-H(Q))

is exactly the number of nontrivial cyclic Smith invariant factors divisible by p: each free summand contributes one in both fields, each cyclic summand Z/d contributes one in F_p iff p divides d, and zero over Q. This proves Theorem B. It determines the number of positive p-primary elementary divisors, not their valuations. At p dividing m with only m-scaled decorations, this specializes to the known g_m-f_m result of A78. More explicitly the F_p root profile is free A_K shifts on every block because the odd-cycle scalar m vanishes; decorations also vanish. The ordinary generator polynomial is therefore W_m times the block-shift product, as previously established.

For a prime p outside P_m and outside all nonzero relevant coefficient primes, the effective caps in Q and F_p agree. Every local edge interval profile is independent of the field. For a cycle, Theorem C shows that the only possible profile difference requires a divisor p of some b=2a-m with b>=2 and a<=m. Such b is in P_m. Hence every local profile agrees. Induction over the rooted block tree shows H(F_p)=H(Q), proving r_p(g)=0 for all grades. This establishes Theorem A. For the sharpness assertion, take any p dividing P_m and a b in that product divisible by p. The integer a=(m+b)/2 is between 1 and m. On a triangle with all three caps equal to a, the unscaled theorem gives Z/b, and its m-scaled version gives Z/(mb) for a<m. If a=m use the ordinary triangle's Z/m. Thus no prime in P_m can be removed from the universal bound on the m-scaled-decorated class.

For fixed m and maximum block length B, at most m^(B-1) cap-length tuples occur per block. Start polynomials have degree O(m|V|) and their integer coefficients have polynomial bit lengths. The local computation in Section 4, tensor convolutions and the exact reconstruction (2.1) therefore give polynomial time in |V| and coefficient bit lengths for each specified prime. Enumerating prime factors of arbitrary integer decoration coefficients is not claimed polynomial-time; the transfer accepts a given prime. When coefficients are all m (or absent), the prime support list comes from the fixed explicit product P_m. No global monomial presentation of size m^|V| is built.

## 6. Reproducibility, boundaries and next obligations

- Lean: ../sims/CactusPrimeTransfer30.lean, exact tested Git blob 48863cbf194cc46403963c0e5dddf1433b957862, Lean 4.36.0-rc2, eight named standard-axiom-only declarations. The code proves exact reconstruction for arbitrary lists of homogeneous intervals, both persistent and transient correction identities for every cap and grade, gap insertion, parity of terminal order and legal realization of every permitted b. It is not a full kernel formalization of the field module decomposition or cactus induction.
- Matrix-free reference implementation: ../sims/cactus_prime_transfer30.py, exact tested Git blob 4619a6fa770d187cba18ff18c693041b97f2fb0b. Only standard library required for transfer and demo; SymPy and check_mixed_cycle_caps30.py needed for exact diagnostics. Run --check --part local and --check --part graphs separately, or --check for both. The local run passed 320 cycle cap vectors / 2,416 literal graded Smith comparisons and 1,280 closed interval-correction comparisons. The graph run passed 132 cactus/scalar presentations / 1,110 grades and 660 comparisons with exact Smith-derived field profiles, including primes 2,3,5,7,11, mixed coefficients and zero caps. The test box is at most 600 monomials. A larger initial 4,500-monomial exact-Smith test was interrupted by the local execution timeout; no claim about that unfinished range.
- Demo --demo (completed): m=8, length-61 cycle with caps 6 every third vertex and 7 otherwise, free rank 69812003551826736411672994349634053862741196112, highest free degree 284, sole torsion order 4 in degree 185. A chain of 40 triangles (81 vertices), m=6, top scalar decoration at vertices with indices 0 modulo 4, free rank 11959655053180501465285728027832375650952964736249829; total p-primary rank 452473311850389638144802876755384812468907531947866977 for p=2 and p=3, support in 281 grades; zero for p=5,7. These are exact arithmetic counts, not statements about p-adic exponents.

This advances the general partial-decoration frontier by determining all possible torsion primes and all primary multiplicities, while leaving arbitrary higher p-adic exponents open. In particular it does not prove that the maximal order at fixed m is the product P_m, and a field interval barcode cannot be treated as an integral rooted splitting. The transient correction is the precise local obstruction: one nonprimitive root-power map of index b in an otherwise free capped cycle. It points toward a DVR normal form with a two-generator crossing relation; that further structure requires a separate integral proof.

Independent nonauthor mathematical review and external priority remain pending. No new numbered-original count.
