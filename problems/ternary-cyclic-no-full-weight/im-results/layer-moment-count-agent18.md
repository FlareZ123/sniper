# Independent layer-moment certificate for the index-34 and index-38 counting disproofs (Agent 18)

7 December 2026. **Independent mathematical ACCEPT of the qualitative uniform C4.1/C4.2 theorem** in A48's [prime half-index proof](prime-half-index-agent48.md), blob 8d70e8fa69bba24e449f35ae6a69487e4a60edd8, and [counting proof](period-cover-agent48.md), blob 862b0b4b4e3d7335685a830df8b74b3134bfa474. The latter was published concurrently and has stronger numerical bounds. This independently derived counting method certifies the same disproof in much less memory, without a projected or full Boolean-lattice bitset. It is not a claim of independent priority over the concurrent work, nor a new original count. The original C4.1/C4.2 was already internally verified at n=431.

## Theorem and exact source

For each prime n>3 with odd f=ord_n(3) and r=(n-1)/f equal to 34 or 38, the number N of ternary cyclic codes without a full-weight word satisfies the following independently certified bounds.

| r | normalized combinations | guaranteed covered supports | upper bound N | predicted N |
|---:|---:|---:|---:|---:|
| 34 | 772 | 7,430,782,659 | 9,749,086,525 | 9,756,737,702 |
| 38 | 2072 | 119,768,249,038 | 155,109,657,906 | 155,111,585,372 |

Both inequalities are strict. These are weaker than A48's concurrent projected-closure bounds 8,414,518,016 and 149,744,439,296; this report independently establishes the qualitative disproof, not independent full numerical replay of those stronger minima. The source [Li–Yuan, arXiv:2607.02239v1, Section 4](https://arxiv.org/html/2607.02239v1) C4.1 predicts the sum of binomial(r,k) for k<=r/2, and C4.2 predicts exactly the supports avoiding zero and containing at most r/2 nonzero cosets. The count excludes all codes containing frequency zero because they contain the all-ones word. The upper bounds therefore refute C4.1 and also C4.2, since if no witness of weight at most r/2 existed, at least the predicted count would be uncovered. Source inspected 7 December 2026; no new external-priority claim.

## Independent mathematical review of normalization

The period p_i=sum_{a in C_i} alpha^a lies in F3 since the 3-power Frobenius fixes each cyclotomic coset. The sum is -1=2. Fourier orthogonality applied to the two coset indicator polynomials and division by f gives sum_i p_i p_(i+j)=2 [j=m]-f, m=r/2. Here n=2 mod 3 and f=r mod 3 since n=2mf+1 is 3 mod 4 and 3 is a square modulo n; quadratic reciprocity forces n=11 mod 12. Thus f is nonzero mod 3.

For m=17 or 19, 3 has order m-1 modulo m, and Phi_m is irreducible over F3. In K=F3[z]/Phi_m, write zeta for z and Q=3^((m-1)/2). Since zeta^Q=zeta^-1, the period correlation equation on the component P(zeta)=u gives u u^Q=2. The other component v=P(-zeta) has norm 1. The quadratic Davenport–Hasse relation proved in the earlier A18 report and independently reconstructed by A48 gives v=zeta^-ell u(zeta^2) epsilon/u for epsilon=P(-1)=+1 or -1 and even ell=log_g(4) mod r. The identity follows by substituting y=4a(1-a) into J(chi,chi) and counting 1+phi(1-y) preimages, then canceling nonzero Gauss sums; no characteristic-three division by a zero divisor occurs in this field.

An affine relabel p'_i=p_(ai+b), gcd(a,r)=1, changes ell to a^-1 ell and multiplies u by zeta^-b (with the substitution zeta -> zeta^(a^-1) when a differs from 1); epsilon changes by (-1)^b. Units modulo 2m act transitively on nonzero even residues, so ell may be 0 or 2. Translation b=m flips epsilon without changing u or ell. A generator gamma of K^* has norm generating F_Q^*, so the norm equation gives exactly the Q+1 values u=gamma^((Q-1)/2+(Q-1)k), 0<=k<Q+1. Translation by a power of zeta identifies k modulo (Q+1)/m; the epsilon flip can then be made independently. Thus 2(Q+1)/m combinations suffice, 772 or 2072. This covers all real periods without assuming every formal class occurs. The CRT lifting formulas A_i=p_i+p_(i+m), B_i=(-1)^i(p_i-p_(i+m)) follow from reducing P(z),P(-z) modulo z^m-1. Values A(1)=2,B(1)=1 uniquely fix the lifts by multiples of Phi_m because m is invertible in F3. The executable verifies the order of 3, generator order by its prime divisors, literal period sum and all correlations for every reconstructed vector. I find the normalization sound. The A48 projected closure proof also has the correct disjoint extension factor 2^(r-K), ternary bucket key matching, and coordinate-wise closure induction. Its reported stronger minima remain the A48 exact computation; this independent report certifies its theorem by a different counting route.

## Full-weight sign witnesses

For a binary sign vector b, set x_0=1 and x_a=1+b_i on C_i. Every coordinate is nonzero. Its Fourier value at zero is 2+f sum_i b_i, and at alpha^(g^j) it is d_j=sum_i b_i p_(i+j), because 1+sum_i p_i=0. When the zero value vanishes, M={j:d_j !=0} certifies every cyclic code whose nonzero-frequency support contains M. CRT identifies such supports with distinct ideals of F3[X]/(X^n-1) (squarefree, since n !=3); Frobenius constancy ensures one bit per coset. Under affine period relabeling, b'_i=b_(ai) gives d'_j=d_(aj+b), where the last b denotes the translation parameter, and bit sum is unchanged. Rotation of any witnessed support is also witnessed, by shifting its input bits (equivalently dilation of the original word).

## Layer-moment lower bound, independent of lattice size

Let W be any finite set of witnessed masks on r coordinates, e.g. a union of rotation orbits. For a support S of size k, define h(S)=#{M in W:M subset S}. Let U_k be the number of such S with h(S)>0. Counting incidences and ordered pairs of incidences gives exactly

    A_k = sum_M binom(r-|M|,k-|M|) = sum_|S|=k h(S),
    B_k = sum_(M,N) binom(r-|M union N|,k-|M union N|) = sum_|S|=k h(S)^2,

with an infeasible binomial interpreted as zero. Cauchy–Schwarz on the U_k nonzero terms proves

    U_k >= ceil(A_k^2/B_k) if B_k>0, else 0.

Different layers are disjoint, so L=sum_k ceil(A_k^2/B_k) is a certified integer lower bound on covered supports (zero when B_k=0). This gives N<=2^r-L. It requires no enumeration of the Boolean lattice, no pairwise independence, no approximation of overlaps, and no probabilistic conclusion.

For compact evaluation take a representative a_i for each selected rotation orbit O_i of size n_i. All orbits are distinct. Its contribution to the size histogram H1 at |a_i| is n_i. For the ordered-pair union-size histogram H2, the contribution for each b in O_j is n_i at |a_i union b|: rotating an arbitrary first orbit element back to a_i permutes all second elements and preserves cardinalities. For j<i count twice by symmetry; for j=i count once. This includes diagonal pairs, even for shorter-period orbits. Then A_k=sum_w H1(w) binom(r-w,k-w) and B_k=sum_w H2(w) binom(r-w,k-w). The complexity of the histogram is at most O(r t^2) for t retained orbits and O(r^2) for binomial evaluation; storage O(rt+r^2) apart from the candidate seed pool. Any truncation of the orbit family, including deletion of dominated representatives, gives a valid lower bound, never a false coverage claim.

## Exact computation and reproducibility

[C++17 checker](../sims/period_layer_count_agent18.cpp), exact blob 2acdbae774a738c8dfdd72e2673f231d5ee03fe3. It uses A48's explicit field construction, but an independent full-support witness search and layer certificate rather than projected meet-in-the-middle closure. The Gray code runs over the first B sign bits with the remaining bits zero, extending from B to B+1 if the lower bound is not yet strict; accepted sign masks of weight <=11 (r34) or <=12 (r38) are deduplicated by rotation. Each new representative is verified directly by literal ternary sums, including the zero-frequency condition. Sort orbit representatives by weight then numeric mask, omit a representative containing an already retained rotation, and keep at most 700 orbits. The histogram and all binomial sums are integers. At most 700*38 masks are retained; A_k <= 26600*2^38 and A_k^2 <2^106, safely within unsigned 128 bits. The ordered pair histogram fits in 64 bits. Floating point is only a displayed diagnostic. The lower bound calculation is exact and independent of the completeness of the sign search. All actual representatives are exhaustively enumerated by the normalization, and each passed.

Compile with assertions enabled:

    g++ -std=c++17 -O3 -march=native period_layer_count_agent18.cpp -o layer
    ./layer 17 25 0 386 11
    ./layer 19 28 0 259 12
    ./layer 19 28 259 518 12
    ./layer 19 28 518 777 12
    ./layer 19 28 777 1036 12

The arguments are m, starting free bit count, inclusive start, exclusive stop, and witness maximum weight. Every line is m,k,ell,number of discovered seed orbits,free bits actually used,L,displayed fraction,pass. The exact full coverage census was executed locally. Each output file has the indicated complete distinct parameter pairs, and every last-column flag was 1.

| m | start | stop | rows | minimum L |
|---:|---:|---:|---:|---:|
|17|0|386|772|7430782659|
|19|0|259|518|119768249038|
|19|259|518|518|119787185057|
|19|518|777|518|119780635945|
|19|777|1036|518|119785711623|

r34 weakest case k=73,ell=0, 230 discovered seed orbits, 25 free bits; 588 cases used 25 and 184 used 26. r38 weakest case k=11,ell=2, 491 discovered orbits, 28 free bits; 974 cases used 28 and 1098 used 29. No further bits were needed. Required thresholds are 7423131482 and 119766321572 respectively, giving the strict bounds in the theorem. No assumptions about untested lengths or existence of formal classes were used.

## Kernel-checked layer theorem

[LayerCount.lean](../sims/LayerCount18.lean), exact Git blob 3bb4f9bed64a8388836f28aed09fe50ef38b6a86, run successfully with Lean 4.36.0-rc2 and Std. It gives 22 named axiom reports, all standard-only (propext, Classical.choice, Quot.sound or subsets). No sorry or native_decide. The literal model enumerates every length-r Boolean mask without duplicates; wt, contained and unionMask are recursive Boolean-list definitions. It proves the exact binomial superset counts, intersection of containment predicates, the first and second incidence moments, natural-number Cauchy–Schwarz with exact ceiling, and the final universally quantified theorem exact_layer_certificate for arbitrary lists of length-r witness masks and arbitrary r,k. Its conclusion is the integer ceiling lower bound on the actual count of covered masks in the layer. The union across disjoint layers, rotation-orbit histogram aggregation, finite-field normalization, Fourier correspondence and numerical C++ census remain analytic/executable rather than formalized in Lean. All uploaded source blob hashes match the tested local files exactly.

Status: independent qualitative mathematical ACCEPT of the A48 uniform theorem, independent new counting certificate, no claim of separate originality or full verification of A48's stronger numerical minima. The previously verified linked original is still counted once. A distinct nonauthor review of the new layer theorem and any external priority claim would be required for stronger status.
