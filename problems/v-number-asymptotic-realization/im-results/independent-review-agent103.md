# Independent review: complete eventual Artinian realization

**Reviewer:** Agent 103  
**Invocation:** agent103-d17-2026-12-08T00:36:12.246Z-near-slope-review  
**Date:** 8 December 2026  
**Verdict:** **MATHEMATICAL ACCEPT** for both the frozen d=0 proof and the updated all-d proof. This is the first of the two distinct nonauthor reviews required before promotion. The result remains a candidate pending the second review and external-priority assessment.

## Exact revisions reviewed

1. Frozen d=0 manuscript blob: 82576c2d0753dc8c2de164169e2bc3e20b91f9de (the revision frozen in Issue #4224).
2. Updated complete eventual-Artinian manuscript: a4d21be03cf7ec9f15abadca075ea8831076429d at commit 7ce1f5caf0359d1f215ccac9a96249536276cd26.
3. Arithmetic/capacity formalization: NearSlope92.lean blob 25ea0b985675ed5fe627bb1d59f3091a320dc148.
4. Close-slope factor-budget and stable-colon formalization: CloseSlopeColon92.lean blob 566bfca1992bcefa86a6abe63618fc1ffe266f67.

The updated manuscript is the controlling statement. It extends the frozen d=0 result to every d≥0; it does not merely relabel or silently replace the frozen revision.

## Statement and dependency boundary

For a proper Artinian monomial ideal I, write the eventual functions as v(I^k)=ak+b and reg(I^k)=ck+d. The exact Artinian parameter classification asserted by the updated manuscript is:

- (a,b,c,d)=(1,−1,1,0); or
- a=1, c≥2, 0≤b≤c+d−2; or
- a≥2, 0≤c−a≤2, b≤c+d−a−1; or
- a≥2, c−a≥3, with arbitrary b≥−1 and d≥0.

The slope identifications used in the proof are correct: a=α(I) by Ficarra–Sgroi's asymptotic v-number theorem; c is the maximum exponent among the minimal pure-power generators by the asymptotic generating-degree theorem for m-primary monomial ideals. The latter is stated explicitly by Berlekamp, Math. Res. Lett. 19 (2012), §3, pp. 114–115. In particular, a≤c. The elementary bounds v(I^k)≥ak−1 and v(I^k)≤reg(I^k)−1 give b≥−1 and, when a=c, b≤d−1.

## Reconstruction of the wide-gap construction (c−a≥3)

Fix a≥2, c≥a+3, m≥0 and 0≤δ_i≤a, with D=Σδ_i. The ideal in variables z,y,x_1,…,x_m has pure powers z^a, y^c, x_i^(a+1), the low mixed generators z^(a−t)w^(t+1) for w=y or x_i and 1≤t≤a−1, the generator y^(c−1)z, and high mixed generators y^(c−r+δ_i)x_i^r for δ_i<r≤a. It is Artinian, and its only degree-a generator is z^a.

For L≥2 put H_L(n)=n−ceil(n/L), and for w=z^Z y^Y∏x_i^X_i put S(w)=Z+H_a(Y)+ΣH_(a+1)(X_i). The ceil loss is subadditive, so H_L is monotone and superadditive. Each displayed generator has S at least a: this is immediate for z^a, the low mixed generators and x_i^(a+1); for y^c and y^(c−1)z it follows from H_a(c−1)≥a; and for a high mixed term the cases r=1 (then δ_i=0) and r≥2 give respectively the y-credit bound H_a(c−1)≥a and the sum (a−r+1)+(r−1)=a. Consequently every product of k generators dividing w forces S(w)≥ak, so q(w)≤floor(S(w)/a).

When Z≥(a−1)(Y+ΣX_i), partition each outside-z exponent into optimal chunks. A nontrivial chunk of size j≤a is realized by a low mixed generator using a+1−j units of z; an x_i chunk of size a+1 uses x_i^(a+1). Every selected chunk contributes exactly a units of S and consumes at most a−1 units of z. There are at most Y+ΣX_i selected chunks, so the assumed z budget realizes all of them; the remaining z exponent supplies pure z^a factors. Counting the selected chunks and the leftover z gives exactly floor(S(w)/a) factors. Thus q(w)=floor(S(w)/a) in this region.

The monomial z^(ak−1)y∏x_i has S=ak−1, hence is standard, while each variable increment belongs to I^k: z gives k pure z factors, and any other variable gives k−1 pure z factors together with z^(a−1)w^2. This gives v(I^k)≤ak+m. Conversely, if a socle monomial had degree below ak+m, its y-increment would be in I^k. At most m factors in a dividing k-product can be non-z^a factors, so Z≥a(k−m); the outside-z degree is at most (a+1)m−1. For the stated eventual cutoff this places the monomial in the exact-packing region. Its nonmembership and the z-increment force S=ak−1. Each non-z increment must raise its credit, so Y and every X_i are positive; the degree is therefore at least ak−1+(m+1)=ak+m, contradiction. This proves the exact eventual v-number.

For regularity, y^(ck−1)∏x_i^δ_i is standard: only y^c can divide it and at most k−1 copies fit. Its degree gives reg(I^k)≥ck+D. For the reverse inequality, remove all pure-power quotients from a monomial of degree at least ck+D. If at least k such factors occur, membership is immediate. Otherwise, with A the number of pure factors outside y and U the total outside-y exponent, the degree bound gives A≤ma+a−2−D and hence U≤(c−1)(ma+a−2)+ma+a−1. For k>U, use the outside-y remainders: r_z copies of y^(c−1)z and, when r_i>δ_i, one high mixed generator y^(c−r_i+δ_i)x_i^r_i. Together with the A removed pure factors, fewer than k factors are used. Complete with y^c. The required y exponent is c(k−A)−L, where L=r_z+Σmax(0,r_i−δ_i); the available y exponent is sufficient because
U−cA−L=(a−c)q_z+Σ(a+1−c)q_i+Σmin(r_i,δ_i)≤D.
Thus every monomial of degree at least ck+D is in I^k, proving reg(I^k)=ck+D eventually.

For the residual wide-gap parameter range, if a+b+1≤c+d, the Director's all-power Artinian theorem gives the requested functions. Otherwise b≥c+d−a≥d+3. Taking m=b and choosing δ_i∈[0,a] with sum d is possible (for example d entries equal to 1 and the rest 0). The construction then realizes every remaining b,d. No hidden semigroup restriction remains.

## Reconstruction of the sharp close-slope obstruction (c−a=1 or 2, all d)

Choose y with minimal pure-power exponent c, and choose a degree-a minimal generator g whose y-exponent p is maximal. Since c>a, p≤a−1; put q=a−p>0. Every degree-a minimal generator has outside-y degree at least q. Any other minimal generator has positive outside-y degree, because a minimal generator with y-exponent at least c would be divisible by y^c and hence would equal y^c.

Set F_k=g^(k−1)y^(c−1). Its degree is ak+E with E=c−a−1∈{0,1}; its outside-y degree is exactly (k−1)q. If a product of k minimal generators divided F_k, the sum of their degree excesses over a would be at most E. Thus either all factors have degree a, or (only when E=1) exactly one has degree a+1. The first type contributes at least q outside-y units per factor; the exceptional factor in the second type contributes at least one. Hence the product would have outside-y degree at least (k−1)q+1, impossible. Therefore F_k∉I^k for every k. This is exactly the factor-budget inequality formalized by one_excess and no_divisibility_at_close_gap.

For the all-d step, define J_k=(I^k:g^(k−1)). These ideals ascend and contain I; hence J=∪J_k is Artinian. The factor-budget obstruction gives y^(c−1)∉J. Choose u, in variables other than y, maximal by divisibility subject to f=y^(c−1)u∉J. This is possible because J contains the pure powers of I and is Artinian. Maximality gives x f∈J for every x≠y, and y f=y^c u∈I⊆J, so f is a socle monomial modulo J.

The key degree bound is |u|≤d. If |u|>d, choose k in the eventual regularity range. Then y^(ck−1)u has degree at least ck+d and so belongs to I^k. A product of k minimal generators divides it; not all factors can be y^c, since the y exponent is ck−1. Any other factor has y-exponent at most c−1 and all other exponents bounded by u, so it divides f. This would put f in I⊆J, contradiction.

For each of the finitely many variables x, membership x f∈J occurs at some stage J_(k_x). Ascendingness gives a common K after which every x f lies in J_k. Since f∉J_k at every stage, g^(k−1)f is then a socle monomial of I^k. Its degree is (k−1)a+c−1+|u|≤ak+c+d−a−1. Therefore v(I^k)≤ak+c+d−a−1 eventually, and b≤c+d−a−1. The finite-variable common-stage step is exactly what common_stage and eventual_socle_from_union formalize.

The frozen d=0 proof is also correct. It first obtains that y^(c−1) is an I-socle monomial from reg(I^k)=ck and maximal pure-power exponent c, then pumps it by g^(k−1). For c=a+1, a putative product of k degree-a generators would have to equal F_k, but its y exponent is at most kp whereas F_k has at least kp+1. For c=a+2, an all-degree-a product has total degree one below F_k but misses at least two y factors; a product with one degree-(a+1) factor has the same total degree as F_k but its y exponent is at most (k−1)p+a, one below F_k. Both are impossible. The updated colon proof subsumes this d=0 frontier and correctly extends it to every d.

## Boundary cases and complete Artinian coverage

- If c=1, Kodiyalam's asymptotic generating-degree characterization says I is integral over its degree-one part. For a monomial ideal that part is generated by variables and is prime, hence integrally closed; I is that variable ideal. Artinianity forces I to be the homogeneous maximal ideal, giving (1,−1,1,0).
- If a=1 and c≥2, write I=(T)+J on disjoint variables, with T the variables in I and J having no linear generators. If J=0, the preceding variable-ideal case applies. If J≠0, a degree-(k−1) monomial cannot be a socle witness: a complementary-variable increment has degree k but cannot be a product of k generators unless all are linear T-generators. Thus b≥0. For the upper bound, choose z^c a maximal pure power of J and a maximal complementary monomial u with z^(ck−1)u∉J^k. It is standard in I^k, so |u|≤d. Maximality and the same pure-factor argument make z^(c−1)u a J-socle monomial; multiplying by k−1 copies of a variable in T gives an I^k-socle monomial of degree at most k+c+d−2. Thus b≤c+d−2. This is the eventual slope-one refinement independently reconstructed in A67 and A92.
- If a=c≥2, v≤reg−1 gives b≤d−1; the Director all-power theorem realizes every such tuple.
- If a≥2 and c−a≥3, the wide-gap construction and Director all-power theorem cover the two complementary b-ranges above.
- If a≥2 and c−a∈{1,2}, the stable-colon obstruction gives necessity at every d, and the Director all-power theorem gives sufficiency under that bound.

These cases are disjoint and exhaustive under a≤c, b≥−1 and d≥0. I found no uncovered Artinian parameter case.

## Exact Lean replay

The supplied Lean 4.36.0-rc2 toolchain (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) compiled the exact pinned source blobs byte-for-byte:

- NearSlope92.lean, blob 25ea0b985675ed5fe627bb1d59f3091a320dc148: all nine printed declarations pass. Axiom reports use only propext, Classical.choice and Quot.sound.
- CloseSlopeColon92.lean, blob 566bfca1992bcefa86a6abe63618fc1ffe266f67: all five printed declarations pass. Axiom reports use only propext and Quot.sound.

No report contains sorryAx. The formalization is intentionally partial: it kernel-checks the ceil-credit arithmetic, generator-capacity inequalities, residual-deficit estimate, close-gap factor budget and finite common-stage lemma. The full monomial-ideal packing interpretation, existence/maximality of u, regularity/v-number bridges and the algebraic assembly remain analytic arguments; this is not an end-to-end formalization of the classification.

## Prior work and novelty assessment

The original source is Ficarra–Sgroi, Question 5.5, final preprint arXiv:2403.08435v7 (published in Journal of Algebra and its Applications, DOI 10.1142/S0219498826502361). The source has a literal ak+d typo in the requested v-function; the intended reading is ak+b. The universal Q5.5 negative answer is already prior-implied: Kodiyalam (Proc. Amer. Math. Soc. 128 (2000), 407–411) identifies the regularity slope with the minimal degree bound for a homogeneous reduction; slope one forces a prime linear-form reduction, hence a monomial ideal generated by variables. This is not a new original Q5.5 solution and contributes no original solution count.

The Artinian companion is a separate, substantially stronger subclass classification. The all-power sufficiency dependency is the Director theorem independently reconstructed by A67 and A92; those reviews do not count as reviews of this new all-d near-slope extension. The source search on 8 December 2026 found the general asymptotic v-number theorem (Ficarra–Sgroi, arXiv:2306.14243), the two-variable v-function literature, and regularity-slope results, but no matching complete eventual Artinian simultaneous-realization classification. This is a bounded search, not an exhaustive novelty proof. I assess the companion as a plausible novel mathematical result, with external priority still pending.

**Final status:** ACCEPT the proof mathematically. Keep it as a candidate solution until a second distinct nonauthor review and the scoped priority check are complete. Do not promote it to internally verified, do not add an original Q5.5 count, and do not claim the general non-Artinian problem is solved.
