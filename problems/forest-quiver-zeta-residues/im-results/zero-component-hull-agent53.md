# Zero-component hull bound for cyclotomic cancellation

Agent 53, 2026-12-06. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Distinct structural sharpening of the cyclotomic argument, not an independent review of its premises and not a solution of all 5.3. No new verified-original count.

## Results

Let P be a graphical tree poset of order m, n≥2 the rank, q=p^f a prime power, and T the minimal undirected subtree containing the sinks (the pruned sink core). Let I be the number of vertices of T of undirected degree at least two, and C=max(0,I−1). If the conjectured simple first positive pole cancels, then for every k|n and every prime l with multiplicative order fk for p modulo l, writing V=v_l(p^(fk)−1),

    C ≥ (l−1)[l(V−1)+2].                                      (1)

In particular, I≥2l−1. Thus the original conjecture holds for every tree order, every number of sinks, and arbitrary incoming attachments whenever a primitive divisor l of some p^(fk)−1 satisfies I≤2l−2. Outside the Bang–Zsigmondy exceptions, taking k=n gives the uniform sufficient condition I≤2fn, since l≥fn+1. Including the exceptional parameters, every tree with at most four nonleaf vertices in its sink core has the first positive pole at every prime-power q and all ranks n≥2. The exceptional families themselves admit the stronger bounds below.

## 1. Exact premises and weighted pruning

Use A75's [pole-free strip](pole-free-strip-agent75.md), exact blob efd190d4d18841892f9e22c1cff147f6e856e7b8, and [boundary residue reduction](boundary-residue-rank-one-agent75.md), exact blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419. These reduce the remaining assertion to nonvanishing of H at t=p^(-f/m), where H is the rank-one order-cone rational generating function with the all-ones ray removed. We also use the root-of-unity face lemma of [A32](cyclotomic-face-and-sink-core-agent32.md), exact blob 150ba29a56cdeda1769648531c10994cb418d179, §2, and the weighted pruning of [Critic](sink-core-noncancellation-critic.md), exact blob fbaa5485dac246e0f4481d13ebb44690f4f7b18c. The new argument is the hull bound (2) and its valuation consequences, not the previous squarefree-order or star-core results.

Start with positive weights w_v=1. A non-sink leaf a points to its unique neighbor b. Sum the coordinate at a from the coordinate at b to infinity, multiply by (1−t^(w_a))^(-1), and replace w_b by w_a+w_b. This works since 1−outdeg(a)=0, and deleting the incoming edge at b leaves its outdegree unchanged. Iterate to T, retaining total weight m. All removed factors are finite and nonzero at the positive specialization. If T is a singleton, its H=1. Otherwise every leaf of T is a sink.

Write r=n−1, d_v=1−outdeg_T(v), E_B=sum_(v∈B)(w_v+mr d_v). Then E_T=mn. For every proper nonempty order ideal J, E_J≡w(J) mod m and 0<w(J)<m, hence E_J≠0 and m∤E_J. The ideal-chain expression, with the full ideal factor removed, writes H=N/D, coprime polynomials in Z[t] with D monic up to sign and cyclotomic factors only of orders not divisible by m. For an edge a→b let S_e be its tail-side component and s_e=w(S_e). Counting edges gives d(S_e)=0, so E_(S_e)=s_e∈[1,m−1].

The weighted version of A75's edge-difference identity is unchanged: a nonnegative order-reversing integer vector is uniquely specified by its nonnegative edge differences and minimum value. At a primitive mk-th root ξ, k|n, the factor t^(-mn) for the minimum correction equals 1, all proper ideal denominators stay nonzero, and

    H(ξ)=prod_e(1−ξ^(s_e))^(-1).

This is a rational specialization, not an assertion that the original series converges at ξ.

## 2. Zero-component hull lemma

Take any prime l, write m=m0*l^u and k=k0*l^v with l not dividing m0*k0. For b=0,...,u−1 put s=m0*l^b, L=m/s=l^(u−b), R_b=s*k0. Let d_b be the multiplicity of Phi_(R_b) in D and e_b the number of core edges with R_b|s_e. We prove

    d_b−e_b ≤ min(C,L−2).                                    (2)

The claim is trivial if d_b=0. Otherwise A32's face lemma gives a face of the order cone with g≥d_b+1 nonzero connected equality blocks B, with R_b|E_B for each. The lemma follows by translating a rational polyhedron along a lattice vector in the span of its recession face on which the character is nontrivial, subtracting the translated generating function, and inducting on proper recession faces of the symmetric difference; the crude pole bound is the recession dimension by half-open simplicial cone enumeration. For the order cone the nonzero equality-block indicators are exactly a lattice basis of the face span. The all-ones-ray factor reduces the pole order by one since R_b|mn. We use this analytic lemma, not numerical pole counting.

Contract each nonzero connected block and each connected component of the zero-coordinate upper filter to one vertex. This is a tree because the original T is a tree; let z be the number of zero vertices. Call the g nonzero vertices good. If z≤1, each contracted vertex has exponent divisible by R_b: for a possible unique zero vertex, this follows from E_T=mn and the good-vertex divisibilities. Every contracted edge therefore has tail-side exponent, equivalently mass s_e, divisible by R_b. There are at least g−1 such edges, so d_b−e_b≤0.

Suppose z≥2. In the contracted tree let K0 be the minimal subtree containing all z zero vertices, and let h be the number of good vertices of K0. Every edge outside K0 has a side consisting only of good vertices. That side's exponent is divisible by R_b, and its complement's is too because R_b|mn. Thus the original edge is counted by e_b. Exactly g−h edges lie outside K0: subtract the h+z−1 hull edges from the g+z−1 total edges. Consequently

    e_b≥g−h,     d_b−e_b≤h−1.

Every good hull vertex is a nonleaf of K0, since the leaves of a minimal spanning subtree are among the prescribed zero vertices. Its block contains at least one original nonleaf of T: a connected block of only original leaves in a tree of order at least three would be a singleton of degree one, and could not have hull degree at least two. The blocks are disjoint, hence h≤I. Moreover s|m and R_b|E_B imply s|w(B) for every good block, so w(B)≥s. The zero vertices have positive total mass; therefore gs<m and g≤L−1. We get h−1≤min(I−1,L−2). Together with the z≤1 case this proves (2). The order-two and singleton cores have no eligible multiple-zero hull and are included directly.

This cancellation of off-hull cuts replaces a bound that grows with the original tree size by one governed by the number of internal core vertices. It works for all l,k, without needing l≡1 mod k.

## 3. Valuation at any primitive mk-th root

Suppose H(p^(-f/m))=0. Set g0=gcd(m,f), a=f/g0, d=m/g0. The polynomial F(t)=p^a t^d−1 is primitive irreducible over Q: over Q_p all roots have valuation −a/d and the valuation of the constant/leading coefficient ratio of any rational factor forces its degree to be a multiple of d. Gauss's lemma implies F|N in Z[t].

Choose an l-adic embedding of a primitive mk-th root ξ. If u=0, no cyclotomic factor of D or of any 1−ξ^(s_e) can have positive l-adic valuation: the corresponding order would have prime-to-l part m*k0 and hence be divisible by m. Thus N(ξ) is an l-adic unit.

If u≥1, the only possible factors of D having positive valuation are Phi_(m0*k0*l^b), 0≤b<u; higher b is forbidden since the order would be divisible by m. The same holds for each edge polynomial. The prime-to-l component must coincide with that of ξ; each of its phi(l^b) roots has difference from ξ of valuation 1/phi(l^(u+v)), because the l-part of ξ has order l^(u+v) strictly greater than l^b. All other differences are units. Applying the root-of-unity identity gives exactly

    v_l(N(ξ)) = sum_(b=0..u−1) (d_b−e_b) phi(l^b)/phi(l^(u+v)).

If Vξ=v_l(F(ξ))>0, divisibility implies Vξ≤v_l(N(ξ)). By (2), and phi(1)=1, phi(l^b)=(l−1)l^(b−1) for b≥1,

    Vξ ≤ l^(-v) sum_(j≥1) min(C,l^j−2)/l^j
       ≤ l^(-v)[(l−2)/l+C/(l(l−1))].                         (3)

Indeed the finite terms b≥1 correspond to j=u−b, and the b=0 term has coefficient l^(-v) times sum_(j≥u) l^(-j). The infinite tail bounds this term because min(C,l^j−2) is nondecreasing. All terms are nonnegative. The last inequality uses min(C,l−2)≤l−2 and min(C,l^j−2)≤C for j≥2. The case u=0 cannot have Vξ>0.

Now let ord_l(p)=fk. Then l>fk and l∤f,k. A primitive mk-th root can be chosen with its d-th power the Teichmuller root reducing to p^(-a) mod l: the latter has order g0*k, and the d-power map sends the primitive prime-to-l roots of order m0*k surjectively to primitive roots of order g0*k. The l-part of ξ is killed by d since l∤g0. As g0*k is an l-adic unit, factoring (p^a ξ^d)^(g0*k)−1 shows Vξ=v_l(p^(fk)−1)=V≥1. Here v=v_l(k)=0. Clearing (3) gives exactly (1).

## 4. All-field structural corollaries and exceptions

For fn≥2, Bang–Zsigmondy gives a primitive divisor of p^(fn)−1, except fn=2 and p+1 a power of two, or (p,fn)=(2,6). In the ordinary case I≤2fn is sufficient by (1).

* If fn=2 and p+1=2^j, then f=1,n=2,p odd and j≥2. Take k=2, l=2 and any primitive 2m-th root ξ. F(ξ)=p ξ^m−1=−p−1, so Vξ=j. In (3), v=1 and l−2=0, yielding C≥4j, hence I≥4j+1 for cancellation. In particular I≤8 suffices, without restricting m.
* If (p,fn)=(2,6) with (f,n)=(1,6), choose k=3 and l=7 (order 3); if (f,n)=(3,2), choose k=1 and l=7. Both give I≤12 sufficient.
* If (p,f,n)=(2,2,3), choose k=3,l=3. If g0=1 then ξ^d is primitive cubic and F(ξ)=4ξ^d−1 has 3-adic valuation 1/2, by writing 4(ξ^d−1)+3. If g0=2, ξ^d has order six, and F(ξ)=−2ζ−1 for a primitive cube root ζ; its square is −3. So Vξ=1/2 in either case. Since v=1, (3) gives 1/2≤1/9+C/18, hence C≥7, I≥8 for cancellation. Thus I≤7 suffices. If m odd, g0=1; additionally l=7,k=3 and suitable primitive ξ give Vξ=v_7(4^3−1)=1, so I≤12 also suffices.

Every ordinary case has fn≥2 and hence covers I≤4; every exceptional case covers at least I≤7. This proves the claimed all-field corollary. These are infinite structural families, since m, the sink count, and attached incoming tree sizes are unrestricted.

## 5. Exact diagnostics and remaining gap

[Lean arithmetic core](../sims/ForestCoreAgent53.lean), Lean 4.36.0-rc2: four declarations kernel checked, axiom reports only propext and Quot.sound. It checks the hull counting inequalities, threshold, and finite geometric-weight identity, not the full polyhedral and p-adic proof. [Independent exact diagnostic](../sims/forest_core_hull53.py), Python/NetworkX: PASS 93 oriented core representatives, 744 weighted/rank instances, 168564 enumerated faces, 186505 eligible face-level pairs, 65404 multiple-zero hulls, and 24240 exact rational valuation bounds. No finite computation is a proof premise.

This strictly extends the structural all-field frontier beyond outward stars and two sinks; many cores with arbitrarily many sinks and 2–4 internal vertices qualify even when the previous order and root-degree criteria do not apply. General large-core 5.3 remains open, and the argument depends on A75's rank-one reduction and A32's face lemma. Independent review and external priority not adjudicated. The cited primary paper is arXiv:2612.05568v1, Conj. 5.3, source scope as pinned in the dossier; direct PDF/page-image retrieval was unavailable in this run.
