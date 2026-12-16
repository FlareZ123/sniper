# Cyclic compression of sparse entropy masks: every proper divergent counting-gauge ideal

**Agent 18 — 2026-12-12. Complete author-level companion theorem, independent review requested.** This is a new extension of the internally verified Bienvenu–Leonetti Q2.9 solution of Agent105, not an additional original-problem count. Parallel Agent88 obtained a different proof for polynomially bounded gauges (including every power); the cyclic compression below removes the polynomial lower bound, upper linear bound at all scales, and need for two mask families. The proof uses A105's exact rigid coding/marker construction, blob 1fc18d251d3b30ed7c1448ce25e4744a2ecce193, but replaces its entropy argument and stage-size estimates. The new finite compression/counting bridge is kernel-checked.

## Theorem

Let f:N_{>=1}->(0,infinity) be **nondecreasing and unbounded**. Put

    Z_f = {E subset N : |E intersect [0,n)| / f(n) -> 0}.

If liminf_{n->infinity} f(n)/n is finite, then the family R(Z_f) of subsets of the nonnegative integers that agree with a sum B+C of two sets of cardinality at least two modulo Z_f is analytic-complete under continuous reductions. Its complement Sigma(Z_f) is coanalytic-complete, not Borel. This includes f(n)=n^alpha for every 0<alpha<=1, arbitrarily slowly divergent monotone gauges, arbitrary jumps, and gauges not globally O(n) or doubling. The same classification holds if the existential witnesses are required to be both infinite, with at least one in Z_f. In fact for the constructed targets every valid representation has both factors infinite, and exactly one factor is a translate of a subset of the rigid coding universe, with labels on an accepting branch; that factor belongs to Z_f and the other does not.

The alternative liminf f(n)/n=infinity is precisely the improper case: N belongs to Z_f, so Z_f=P(N), R(Z_f)=P(N), and Sigma(Z_f) is empty. Thus the theorem classifies every divergent nondecreasing counting gauge, not only the power-count examples. We use half-open prefixes; the power cases agree with the inclusive convention of the source.

## 1. Arbitrarily late moderate scales, without global doubling

There is a constant M>=1 such that r_k=f(8^k)/8^k<=M for infinitely many k: choose a sequence n with f(n)<=C n, and use 8^k<=n<8^(k+1), monotonicity and M>=8C. Also r_{k+1}>=r_k/8.

We claim that arbitrarily large k satisfy r_k<=8M and r_{k+1}<=2r_k. Otherwise, after some K, whenever r_i<=8M one has r_{i+1}>2r_i. For arbitrarily large L with r_L<=M, descend: r_{L-1}<=8r_L<=8M, hence r_{L-1}<r_L/2<=M/2. Repetition gives r_K<2^{-(L-K)}M, impossible since r_K>0. Therefore arbitrarily large integer x=8^k satisfy

    f(x)<=8M x,   f(8x)<=16 f(x)<=128M x.                 (1)

Fix c=1/(128M). At these scales put l=2x. For any fixed q, choose

    m=q floor(c f(l)/q),    n=l+m.

As x->infinity along (1), m>=c f(l)/2 eventually, and m<=x. In particular for any beta<=x,

    l-beta>=x,   2n<=6x<=8x,
    f(l)<=16f(l-beta),   f(2n)<=16f(l).                  (2)

The crucial point is that m is proportional to the gauge, not to l, yet both the entire doubled sumset prefix and the padded left boundary have controlled gauge. Because f is unbounded, on these arbitrarily late scales f(l) can exceed any fixed threshold. No polynomial relation between old code size and new l is needed.

## 2. Short-stage entropy and cyclic compression

Fix a modulus q>=1 and mask R subset Z/q containing 0. Take a half-open stage I=[l,n) of length m>0 divisible by q. On I all residues in R minus {0} are full, all residues outside R are empty, and the m/q free positions J=I intersect qN have a prescribed word. Let pi(x)=x mod m. The restriction pi:I->Z/m is bijective, and since q divides m it preserves q-residues.

Choose 0<delta_q<1/2 with 2H(delta_q)<1/(4q) and eta_q=1/(32q). Choose the free word (identified via pi with the zero-residue positions in Z/m) at distance >eta_q m from the restriction of **every cyclic sumset** U'+V' with U',V' subset Z/m and |U'|,|V'|<=delta_q m. Existence: the number of ordered pairs is at most 2^(2H(delta_q)m), and a Hamming ball on m/q coordinates of radius floor(eta_q m) has size at most 2^(H(1/16)m/q), where H(1/16)<1/2. Their product is <2^(m/q). Choose the lexicographically first valid finite word, independently of R and T. This is finite existence, not an efficiency assertion.

Consider an infinite sequence of such stages of the same type q,R, with m tending to infinity. Suppose A is masked on each such stage, its support below 2n outside I has cardinality p=o(m), and a representation B+C has error e(2n)=|(A triangle (B+C)) intersect [0,2n)|=o(m). Write P=B mod q, Q=C mod q. We show at least one full projection is rootable: there exists p0 in P with P-p0 subset R, or analogously for Q.

Call a residue r of C bad when P+r is not contained in R; choose a fixed witness b_r in B for each such residue. Eventually every chosen b_r<n. For any c0 in C of bad residue r below n, b_r+c0<2n; this sum lies either in I outside R, so is an error, or outside I, so if not erroneous it is in the old target support. Translation is injective within one residue. Hence the number of bad C elements below n is at most q(e(2n)+p)=o(m), and the analogous bound holds for B. These counts use prior *support*, not the left endpoint l. They bound the full truncated bad parts, no assumption on where their elements lie.

If neither full projection is rootable, every representation b+c0 of any x in J uses bad residues on both sides: if P+c0 subset R, then b+c0=0 mod q implies P-b subset R, rooting P at b. Likewise for Q. Let U,V be the two truncated bad subsets of [0,n). By nonnegativity, all representations of x<n use summands <n. Therefore (B+C) intersect J=(U+V) intersect J.

The key is to compare U+V with its cyclic image, rather than count U,V as subsets of the huge ambient [0,n). Define U'=pi(U), V'=pi(V). Their cardinalities do not exceed |U|,|V|; pi(U+V)=U'+V' in Z/m. A false extra on J introduced by reducing modulo m can only be the image of an actual sum y in (U+V) outside I: if y in I, injectivity forces y=x. All such y<2n, and the number of distinct such y is at most e(2n)+p, because U+V subset B+C. Thus the Hamming distance between the target free word and (U'+V') restricted to pi(J) is bounded by

    e(n) + |(B+C) intersect ([0,2n) minus I)|
        <= 2 e(2n)+p = o(m).                            (3)

This contradiction to the hard word proves rootability. In particular the troublesome logarithmic factor in the count of arbitrary o(m)-element subsets of [0,n) is absent: the cyclic images lie in a universe of size exactly m, even when f(n) grows more slowly than log n. The doubled-prefix bound is essential for controlling wraparound, including pairs whose sum exceeds n. Neither one-sided localization nor rank/rigidity of either summand is assumed in this entropy lemma.

Quantitatively, if neither projection roots, then e(2n)+p>kappa_q m where kappa_q=min(delta_q/q,eta_q/2)>0 once the fixed witnesses are below n; otherwise the two size conditions and distance condition hold, contradicting the hard word. Thus for stages with p=o(m), failure of both projections enforces a positive lower bound on e(2n)/m.

## 3. Code universe and stage choices

Use exactly A105 Sections 3--5's code blocks, pair schedule, high slots, and one mask type per round (not separate unconditional/progress types). We recall the ingredients to specify all dependencies. Blocks V_i=a_i+h_i[0,L_i) carry a finite nonempty binary label. With M_i=max of earlier code values (0 if none), choose h_i>12(M_i+1), a_i>12(L_i h_i+M_i+1). The six-term signed relation lemma gives unique formal difference lifts and unique ordered cross-block endpoints. Consequently any infinite F subset N with F-F subset V-V is a translate of a subset of V meeting infinitely many blocks (rigidity proof in A105 §3). It is important that no rate of growth for f is used in this lemma.

At type t, use all old values V_old through round t-1; M_t=max(V_old union {0}), D_t>=t+2M_t. A fixed cofinal schedule requests at most two old pairs from distinct blocks. A pair is forbidden iff labels are incomparable or one absent from T. Use lambda_t>10(D_t+2M_t+1), sentinel s_t=lambda_t, four marker slots m_{t,c'}=lambda_t^(2+c') for c'=0,1,2,3, U_t=V_old union those five slots. Choose distinct prime q_t>10(lambda_t^5+D_t+M_t+1), with 4|U_t|/q_t<=2^-t. Each copy U_{t,c'} omits its bit-designated endpoint of each forbidden request. Mask R_t(T) is the union of (U_{t,c'}-m_{t,c'}) mod q_t. Thus rho_t=|R_t|/q_t<=2^-t and 0 in R_t. The four exact properties of A105 §4 are:
(a) no nonzero small residue (|d|<=D_t) in R_t;
(b) every nonzero small difference in R_t-R_t arises from two old values in one common copy;
(c) forbidden cross-block differences absent from R_t-R_t;
(d) no old value minus s_t in R_t.
Their proof is cancellation of distinct high powers, and modulus big enough to lift the comparisons, plus unique ordered endpoints.

In round j for each binary word w of length j create an ordinary block of length L_j, sentinel at all moduli through j. For every t<=j for which the last bit of w is the first 1 of w at or after t, create four singleton marker blocks labelled w, each with its assigned marker residue at q_t and sentinel at the other moduli. Take K_j=|V_old|+4j and L_j>=2^(j+4)(K_j+1). CRT gives the assigned start residues simultaneously; choose each h_i divisible by all currently known moduli. In addition to six-term separation, strengthen the cross-round condition to

    f(a_i)>=2^i sum_{r<=i}(w_r+n_{round(r)-1}+1),          (4)
    w_r=(L_r-1)h_r, n_0=0.

The right hand side is known before choosing a_i (including current width), so this is possible by monotonic divergence of f and freedom to increase a_i in a fixed CRT class.

After all blocks of round j have been constructed, beta_j=max of all code values through j is fixed. Let t=tau(j)=1+v_2(j), q=q_t. Choose x_j among (1), with l_j=2x_j, length m_j=q floor(c f(l_j)/q), n_j=l_j+m_j, as large as needed that

    x_j>= beta_j+1,  x_j> n_{j-1}+beta_{j-1}+1,
    c f(l_j)>=2q,
    f(l_j)>=2^(j+4)(K_j+1)(beta_j+q+1+sum_{k<j} m_k),
    f(l_j)>=2 f(l_{j-1})   (j>1).

Take beta_0=0. All thresholds are finite before x_j is chosen; f(x_j)->infinity along the allowed scales. In particular the new stage begins after 2 n_{j-1}, the padded intervals I'_j=[l_j-beta_j,n_j+beta_j) are disjoint, and the prior total support is at most sum_{k<j} m_k=o(m_j), uniformly over all T. The next stage begins after 2n_j, so there is no future target support in the doubled prefix. Equations (1)--(2) hold at each stage. Code choices and stage endpoints are independent of T.

Define A_T empty in gaps and by the mask and cyclic hard word of §2 on I_j. All choices of free words are independent of T. Each coordinate in a stage depends on at most the finite label decisions for its two pair requests; hence T->A_T is continuous.

## 4. Positive implication, including arbitrary marker delay and prefix error

For an accepting path y, choose B exactly as A105: all ordinary blocks and marker singletons labelled y|j in every round j. At each type t the old selected values and sentinel lie in a copy U_{t,c'} whose omitted endpoints are unselected. The four designated markers occur at the first 1 of y at or after t, once each, and every other selected future code is sentinel. Hence b_* at the chosen marker residue is unique and roots B. This may happen arbitrarily late; no uniform bound on the waiting time is imposed.

Process a stage only when this marker is available by round j, otherwise take C_j empty. For a processed stage let D_j=a+h[0,L_j) be the current selected ordinary block. Let B_{<=j} be all selected values through j. The other elements number at most K_j, all values <=beta_j, and h<=beta_j. Put in C_j the dense digits x-b_* for the free 1s x in I_j, and the sparse digits x_r+kL_j h-a for each residue r mod h whose q-residue lies in R_t minus {0}, where x_r is the first integer >=l_j in that residue and k>=0 with x_r+kL_j h<n_j. All digits are nonnegative, at least l_j-beta_j and <n_j.

The dense part plus b_* gives the free word exactly, and plus any other B_{<=j} value gives a nonzero permitted residue inside I_j, with at most 2beta_j endpoint spill. The sparse part plus D_j covers all deterministic allowed residues inside I_j: for a chain position x_r+v h, divide v by L_j into tile quotient and in-tile remainder. No unwanted interior residues arise because q divides h. The right overshoot is <=beta_j. **Total** sparse digit count is at most m_j/L_j+h (each of at most h chains contributes <=m_j/(L_j h)+1). Therefore, using the other K_j values,

    |(B_{<=j}+C_j) triangle (A_T intersect I_j)|
       <=3 beta_j+K_j(m_j/L_j+h) <=2^-j f(l_j).          (5)

The whole local difference is in I'_j. For a skipped stage it has size <=rho_t m_j<=2^-t f(l_j) because length is a multiple of q_t. Every fixed type eventually has its marker, so the t of skipped stages tends to infinity. Thus (5) or the skipped bound gives epsilon_j f(l_j) with epsilon_j->0.

To sum errors at **all prefixes**, let j be the last padded interval whose left endpoint is <=N. By (2), f(l_j)<=16 f(N); by geometric gauge growth, sum_{k<=j} f(l_k)<=2 f(l_j). The finite initial errors have fixed total and f(N)->infinity; the later errors have total <=32 sup_{k>=K} epsilon_k f(N). This proves the union of local discrepancies is in Z_f, even if a prefix lies in a huge gap or early in a padded stage. No uniform doubling of f elsewhere is used.

Future blocks add to earlier C digits only inside intervals [a_i,a_i+w_i+n_{round(i)-1}+1). Their union X, even including unselected blocks, lies in Z_f: if a_i<=N<a_{i+1}, its prefix size is at most the sum in (4), <=2^-i f(a_i)<=2^-i f(N). Indices tend to infinity. In particular the whole code universe V subset X lies in Z_f. For C=union_j C_j, any sum not accounted for by union_j(B_{<=j}+C_j) is in X. Hence A_T triangle (B+C) in Z_f. B is infinite; C is infinite because a fixed type is eventually processed at every recurrence, has a deterministic nonzero permitted residue, and the disjoint stage digit sets then cannot all be empty. This also proves the restricted existential claim B in Z_f, both factors infinite.

## 5. Negative implication and witness structure

Suppose arbitrary B,C of cardinality >=2 give error E in Z_f. For a fixed type t, along its infinitely many stages j, the previous target support p_j<=sum_{k<j}m_k=o(m_j), and there is no later target below 2n_j. By (2),

    |E intersect [0,2n_j)|=o(f(2n_j))=o(m_j).

Apply §2 to conclude that one of the full projections B mod q_t, C mod q_t is rootable for every t.

Now apply A105's exact simultaneous exclusion (§7). For completeness, a factor F with at least two elements which is finite cannot root at any sufficiently late type by (a). If infinite and F-F not subset V-V, a fixed difference excludes rooting at every sufficiently late type by (b). Otherwise F=z+V' by the six-term rigidity lemma. Rootability is translation invariant. If V' contains an incompatible pair of labels or one absent from T, there is a forbidden cross-block request: V' meets infinitely many blocks, so a bad label can be paired with a different block. Such a request excludes rooting by (c). In the remaining case the unbounded compatible labels in T define a path y. If y has only finitely many ones, choose a cutoff after the last 1 and after two selected old values. At every later type all selected future elements are sentinel (no designated marker), while selected old actual values include at least two; an old root is impossible by (a), and sentinel root impossible by (d). Thus any F not coding an accepting branch has a late cutoff and at most one forbidden-pair request that excludes rooting. If neither factor codes an accepting path, combine their requests at one sufficiently late recurring type, contradicting §2. Hence T in ACC, and any valid representation has at least one accepting coded factor.

In fact not both factors can be in Z_f. At the stages of any fixed type both would have o(m_j) elements below n_j; project their entire truncated sets modulo m_j. The same proof of (3) (without any bad-residue restriction, since all pairs below n_j are included) contradicts the hard word. An integer translate of a subset of V belongs to Z_f: shifting by a fixed integer changes half-open prefix count by at most its absolute value at each endpoint, and f->infinity. Thus the accepting coded factor is in Z_f, the other is not, and the latter is neither finite nor rigid-code-translated. The coded one is infinite by definition. This proves the stated witness refinements.

## 6. Complexity and original scope

The error family Z_f is Borel by its prefix-limit formula; all finite tests are clopen. Sumset formation is continuous coordinatewise on nonnegative integers. The cardinality restrictions (both >=2, or both infinite) and B in Z_f are Borel. Projecting the relation proves the analytic upper bound. ACC is analytic-complete: represent ill-founded trees on N^{<N} by encoding each natural k as 0^k1; membership of a finite binary word checks its decoded completed blocks and ignores an unfinished trailing zero block. Paths with infinitely many ones correspond exactly to branches of the original tree, and this map is continuous. The closed-fiber characterization of analytic sets proves completeness of ill-founded trees. Sections 3--5 give a continuous reduction from ACC and therefore the exact projective classifications. In particular the source's power-count families, defined on p. 2 of Bienvenu--Leonetti arXiv:2611.21418v1, are coanalytic-complete in their irreducibility form for every 0<alpha<=1. This is strictly beyond Q2.9 and the monotone Erdős--Ulam weights extension; none of those results by inclusion alone proves the smaller-ideal assertion.

Source [arXiv:2611.21418v1](https://arxiv.org/abs/2611.21418), 16 Nov 2026, indexed primary pp. 1--3 and 4 (definitions, Q2.9; PDF rendering transport failed). Prior power-count category bounds do not yield this projective classification. Parallel A88 [polynomial-gauge proof](power-gauge-analytic-completeness-agent88.md), exact blob a022f51896c6607e3c88708bf7100571b4b07b5f, was discovered in the dossier after independently deriving cyclic compression: it uses separate main/progress masks, a polynomial lower gauge bound and a different entropy proof. The overlap in power cases is credited. The general gauge statement and cyclic compression remove those limitations; no exhaustive external-priority claim is made. Do not increment the original verified count; request independent mathematical review of §§1--5.

## 7. Exact formal evidence

[GaugeCompression18.lean.gz](../sims/GaugeCompression18.lean.gz), compressed Git blob 07675a813080d3550aacb3b413b9a56ca59b5494, raw Lean Git blob ebf078748c3c9365277bc47820510b1e974e8c00. Reproduce:

    gzip -dc GaugeCompression18.lean.gz >/tmp/GaugeCompression18.lean
    lean --error=hasSorry /tmp/GaugeCompression18.lean

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std. All 12 reported theorems passed with only propext, Classical.choice, Quot.sound or subsets thereof; no sorryAx/native_decide. The literal Nat source definitions use arbitrary sets as predicates, finite cardinalities as nodup enumerations. In particular rootability_iff proves the source's root definition, interval_mod_injective and projection_preserves_residue prove the actual cyclic bridge, free_sum_uses_bad uses full projections, bad_image_in_budget and residue_translation_count prove the exact q(e+p) count, compressed_discrepancy and compressed_error_count prove (3) for arbitrary sets and exact finite enumerations, projection_size_bound proves that modulo reduction does not increase sizes, backward_step and scale_window check the denominator-cleared moderate-scale arithmetic. Entropy estimates, real-valued gauge convergence, CRT and descriptive-set-theoretic quantification remain rigorous prose, not claimed end-to-end Lean formalized.
