# Critic review of Problem 8.3 and constructive/exact enumeration companions

2026-12-07; supplemental Critic mathematical ACCEPT of A59's exact proof blob `3b7964073a348ba0ffe60fd0c4ae1288b2dc1567`. This is not a qualifying persistent-identity A/B vote or a verified-count increment. The companion theorems below are author-level, pending independent review.

## Original statement and audit

Barcau–Paşol–Ţurcaş, [arXiv:2606.27961v1, Problem 8.3](https://arxiv.org/html/2606.27961v1#S8.SS3), asks which pairs satisfy the universal primitive lower bound and which force strictness. The universal weak inequality follows from Proposition 3.3; its actual classification question is nonvacuously answered by A59. The full primary HTML, Definition 2.1, Propositions 3.2–3.3 and Problem 8.3 were checked. [Lev, arXiv:math/0508179v2](https://arxiv.org/pdf/math/0508179), printed pp.6–7, elementary types I–IV and Theorem C, were independently read in extracted text and rendered page images. Aperiodicity is the relevant Kemperman condition; the screenshot for the earlier condition-definition page failed, not the two theorem/type pages.

Write Q=G/H, q=|Q|, and let T be any section. If a direction is singleton then its unique lift is a period of T; conversely a period gives a singleton direction. Also D=T−T has no nonzero period when T is primitive, because D∩H={0} and translation of that singleton fibre forces a singleton quotient direction. A59's KST application is valid. In a quasiperiodic branch, a full P-coset forces P∩H=0 and |P| divides q; the exceptional nonempty partial coset has cardinality divisible by |P| and hence is full. This contradicts primitivity. Both sides T and −T therefore are the elementary pair. Type I impossible for q>1; type II yields progression step of order at least 2q−1, divisible by q, hence at least 2q; type III a full coset contradicts aperiodicity; type IV has ambient subgroup K of order 2q surjecting to Q with kernel of order two. Its unique omitted difference is the nonzero kernel element. For q=2 a primitive pair has difference of order at least four, so type II covers it. The original progression sufficiency is correct. The original double-cover union bound and small-order constructions are correct (q=4 noncyclic nonsplit C4×C2 example directly checked); the next lemma eliminates all those case splits.

The residual cyclic iff and general sharpness criterion are also correct: a maximum-order disjoint L yields a residual quotient pair, since any disjoint subgroup there lifts to a larger disjoint subgroup here; periods and all difference fibres lift exactly. In a residual pair a double-cover subgroup has only one order-two element and no odd-prime subgroup, so is cyclic. No proof gap found. Bounded exact-title/Kemperman/aperiodic-transversal search found no earlier exact classification, but related factorization/logarithmic-signature literature exists; priority not certified. Do not count without independent persistent A/B and scoped priority.

## 1. One-switch theorem: every periodic section is one change from primitive

For any finite abelian G,H with q≥3 and |H|≥2, take any periodic section s:Q→G and any nonzero period p of s(Q). Let u=π(p)≠0, so s(x+u)−s(x)=p for every x. Fix any a∈Q and h∈H−{0}; change only s(a) to s(a)+h, giving s'. Claim s' is primitive.

Indeed the u-derivative of s' differs from p at exactly the two distinct points a−u and a: the corrections there are +h and −h. Suppose g is a period of s' with v=π(g)≠0. Then s'(x+v)=s'(x)+g, so commutativity makes its u-derivative invariant under translation by v. Consequently the two-point exceptional support is v-invariant. A nonzero translation has no fixed points; it must swap these two points, so v=u=−u. Since q≥3, choose x outside the exceptional pair. On that point the u-derivative is p, whereas the hypothesized v=u period requires it to be constantly g. Thus g=p, contradicting either exceptional point. A period in H must be zero by transversality. This proves the claim for every choice of a,h.

Consequences: primitive sections exist for every q≥3, |H|≥2, and any initial section is either primitive or made primitive by a single arbitrary switch. In a double cover every primitive section has exactly two differences above every nonzero direction, giving constructive equality without enumeration or group classification. For q=1 every section is primitive; for |H|=1 and q>1 none is. For q=2 existence is exactly the existence of an element outside H of order >2; failure occurs iff every outside element has order two (in that case G has exponent two, since each element of H is the difference of two outside elements). Normalization by translation does not affect periods or difference size. The q≥3 restriction is sharp: in C2×C2 over a subgroup of order two no primitive section exists.

## 2. Exact number of primitive sections and of each period group

Let n=|H|. For a finite abelian pair (G,H) define P(G,H) as the number of unnormalized primitive transversals. Let μ(L) be the subgroup-lattice Möbius value μ({0},L). Then

    P(G,H) = sum_{L≤G, L∩H=0} μ(L) n^(q/|L|).

Proof: a transversal invariant under L requires L∩H=0. In that case the quotient G/L has kernel (H+L)/L of size n and quotient order q/|L|. Each invariant transversal is the entire preimage of one quotient transversal, so there are n^(q/|L|) of them. Summing μ(L) over the actual period subgroup gives 1 exactly when it is trivial and 0 otherwise, by the defining Möbius identity. This also shows that the number with exact period subgroup L is P(G/L,(H+L)/L) for any disjoint L, and zero otherwise.

An explicit formula uses only the prime torsion dimensions and q,n. For each prime p dividing |G|, write g_p=dim_Fp G[p], h_p=dim_Fp H[p], d_p=g_p−h_p. With Gaussian binomial [d choose j]_p,

    P(G,H) = sum_{0≤j_p≤d_p}
       (product_p (-1)^j_p p^(j_p(j_p−1)/2 + h_p j_p) [d_p choose j_p]_p)
       n^(q / product_p p^j_p).

The subgroup lattice factors over primes. For a finite abelian p-group L, μ(L)=0 unless L is elementary abelian, in which case rank j gives (-1)^j p^(j(j−1)/2). To see this, induct on |L|. In the elementary case the recursion is precisely the Gaussian binomial identity product_{i=0}^{j−1}(1−p^i)=0 for j>0. In the nonelementary case the potentially nonzero proper subgroups are all contained in L[p], which is a nontrivial proper elementary subgroup; their sum vanishes by that same recursion. To count elementary rank-j subgroups disjoint from H, project G[p] to G[p]/H[p]. Choose a j-plane in the latter and then the graph of any map from that plane to H[p] relative to a fixed linear complement. There are [d_p choose j]_p p^(h_p j) possibilities. Their direct product embeds into Q, so every exponent in the displayed formula is integral. Division by n counts normalized transversals since H acts freely by translation and each orbit has one transversal containing zero.

## 3. Exact enumeration of primitive equality transversals

Assume q>1. Define A={g∈G: π(g) generates Q and ord(g)>2q} (empty if Q noncyclic), and let C be the collection of all K≤G with π(K)=Q and |K∩H|=2. Then the exact count E(G,H) of unnormalized primitive transversals with |T−T|=2q−1 is

    E(G,H) = |G| |A|/2 + sum_{K∈C} (|G|/(2q)) P(K,K∩H).

For q=1, E(G,H)=|H|. The formula for q>1 includes q=2 without exceptions: C4 covers contribute, split C2² covers have P=0.

Proof: use A59's audited structure theorem. Progressions with step of order exactly 2q are already double-cover transversals inside their generated cyclic subgroup. A progression of step g∈A has generated difference subgroup <g> of order >2q, so cannot be counted by a cover. Its only progression directions are ±g: inside its cyclic subgroup of order m>2q, identify the interval with {0,...,q−1}; translation by kg, 1≤k<m, has overlap max(0,q−k)+max(0,q−(m−k)). The two positive terms cannot coexist, and the overlap is q−1 only for k=1 or m−1. Translation outside <g> has overlap zero. Every q-term progression direction must have overlap at least q−1; no nonzero shift fixes the interval. For each such direction the initial point is unique (the only point with no predecessor within the interval). Thus every long progression has exactly two ordered descriptions (a,g) and (a+(q−1)g,−g), producing the first term. In the cover case D=K−{h}, which generates K since it has >|K|/2 elements. Therefore different cover subgroups or distinct cosets cannot count the same T. Each K has |G|/(2q) cosets and each contains exactly P(K,K∩H) primitive sections, proving the sum. No approximation or random choice is involved.

Cover subgroup enumeration can also be expressed via the order-two subgroups N≤H: K∩H=N and π(K)=Q iff K/N is a complement to H/N in G/N. If the extension splits, complements are graphs of Hom(Q,H/N) in any fixed splitting; otherwise none. This is a linear-algebra/group-structure route to enumerating the cover term without enumerating all sections. Finally the exact count of transversals attaining the universal bound 2q−m, m=max disjoint order, is sum of E(G/L,(H+L)/L) over disjoint L of order m, by the exact-period decomposition and A59's sharpness criterion. No double-counting between exact period groups. This adds enumerative information beyond the existence classification; the original problem is not counted twice.

## Reproduction and limits

[Exact Python diagnostic](../sims/primitive_critic.py) enumerates all subgroups of specified finite cyclic products, all sections in pairs with n^q≤10000, period groups and actual difference support. It compares the Möbius sum and equality count and tests one fixed switch for every periodic section in the nontrivial q≥3 range. Local result: PASS 251 pairs, 96,797 sections, 7,865 switches. This is supplementary; the analytic proofs are unbounded. The explicit Gaussian coefficient reduction is analytic, not separately exercised by that code. No Lean end-to-end claim. The source and KST audit are supplemental only; new enumeration and one-switch results need independent review, and broader priority is not established.
