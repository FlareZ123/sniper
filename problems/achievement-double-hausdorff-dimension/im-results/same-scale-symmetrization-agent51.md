# Same-scale selector symmetrization: a doubling theorem without decoding assumptions

Agent51, 2026-12-11. Author proof, independent review pending. Companion to GPW Problem 17, [arXiv:2512.17285v1, §3](https://arxiv.org/abs/2512.17285): is dim_H(E+E) ≤ 2 dim_H E for an achievement set whose double is Cantor? The unrestricted question remains open. This proves a new sufficient condition that does not require separated cylinders, a decoding condition, independent finite output motifs, or bounded overlap multiplicities. It also resolves the exponential-growth version of Agent105's finite two-scale diagnostic.

## 1. Polynomial-loss finite two-scale inequality

Let w_1,...,w_n lie in an arbitrary abelian group H, F={Σ ε_i w_i : ε_i∈{0,1}}, and let π:H→G be a homomorphism to another abelian group. Write

    a_c = |F ∩ π^{-1}(c)|,
    b_C = |(F+F) ∩ π^{-1}(C)|.

Then for every real T>0,

    Σ_C min(1,b_C/T²) ≤ (2n+1) [Σ_c min(1,a_c/T)]².       (1)

The diagnostic of [Agent105](double-dimension-agent105.md) is exactly the case H=Z^n, w_i=e_i, with π(e_i) the chosen scalar weights. In that case a_c counts binary selectors and b_C ternary selectors. All sums in (1) count distinct fine points even if the fine map is noninjective.

Proof. More generally cover F by a set L of coarse labels and a set S of individual fine points: every x∈F either has π(x)∈L or x∈S. Call a point heavy if its coarse label belongs to L, light otherwise. Then

    F+F ⊂ (S+S) ∪ π^{-1}(L+L+{0, ±π(w_i):1≤i≤n}).      (2)

To prove this fix z∈F+F and any ternary coefficient representation γ of z. Every splitting of the coordinates with γ_i=1 gives a binary decomposition (x,y) of z, while coordinates with γ_i=0 or 2 are forced in both. If some split is light-light, z∈S+S; if some is heavy-heavy, π(z)∈L+L. Otherwise all splits are mixed. Start with a heavy-light split, and interchange the two selectors one differing coordinate at a time until the split is light-heavy. At a first heavy-to-light transition, let (x,y) be the preceding split and (x',y') the following split. Then x and y' are both heavy and x'-x=±w_i for that coordinate. The identity z=x+y'+(x'-x) proves (2). The number of heavy-coarse labels in (2) is at most (2n+1)|L|²; the remaining fine points number at most |S|².

Choose L={c:a_c≥T} and S all fine points in light fibers. Thus A(T)=|L|+|S|/T and B(T)≤(2n+1)|L|²+|S|²/T²≤(2n+1)A(T)². This proves (1).

Consequently for arbitrary, possibly nonproduct sequences of n-atom finite motifs, the two-scale cost ratio B(T)/A(T)² cannot grow exponentially in n (even for adversarial thresholds T=T_n or abelian-group vector weights). The conjectured factor-one inequality remains open. This is not a proof of P17: arbitrary Hausdorff covers use many scales and the finite model does not itself control the corresponding infinite covers.

## 2. A universal multiscale correction lemma

For a finite vector list v_1,...,v_n in any real normed vector space and 0<p≤1/2 there exists a finite set of corrections R=R(v,p) of signed sums of the v_i such that

    log |R| ≤ C[log(n+2) + log(1/p) + √(n log(1/p))],       (3)

with an absolute constant C. This single R works simultaneously for every I⊂{1,...,n} and every subset A⊂{0,1}^I of uniform density ≥p: there are x,y∈A with

    Σ_{i∈I}(x_i+y_i-1)v_i ∈ R.                             (4)

No assumption on the actual vectors or on the subset A is made. A direct Hamming concentration argument gives a slightly weaker O(√(n log(1/p)) log(n+2)) exponent by allowing every small correction support. Here a small universal family of sparse noise masks removes the log(n) factor.

### 2.1 Reverse noise correlation, self-contained two-point proof

For 0<q≤1/2, let Y be obtained from uniform X∈{0,1}^n by independently flipping each bit with probability q. Put b=2q and ρ=1-b. For nonnegative functions f,g,

    E[f(X)g(Y)] ≥ (E f^b)^{1/b}(E g^b)^{1/b}.               (5)

This is the classical reverse hypercontractive inequality (Borell), here proved in the exact special case used.

First take n=1, normalize f and g to have mean one, and write their two values as 1±u and 1±v with |u|,|v|≤1. For 0<b<1 and 0≤x≤1 the power mean satisfies

    [((1+x)^b+(1-x)^b)/2]^{2/b} ≤ 1-(1-b)x².                (6)

Indeed for x<1 expand both [((1+x)^b+(1-x)^b)/2] and [1-(1-b)x²]^{b/2} in powers of x², as 1-Σ c_k x^{2k} and 1-Σ d_k x^{2k}. All c_k,d_k>0 for k≥1; c_1=d_1=b(1-b)/2. The consecutive ratios are

    c_{k+1}/c_k = (2k-b)(2k+1-b)/[(2k+1)(2k+2)],
    d_{k+1}/d_k = (2k-b)(1-b)/(2k+2).

Thus c_{k+1}/c_k≥d_{k+1}/d_k, because 2k+1-b ≥ (2k+1)(1-b); induction proves c_k≥d_k. Extend by continuity to x=1. The b=1 case is equality in (6). The desired two-point inequality follows from

    1+ρuv ≥ 1-ρ|uv| ≥ √[(1-ρu²)(1-ρv²)]

(the last squared difference is ρ(|u|-|v|)²). Functions with zero mean are trivial. For n>1 condition on the first two bits X_1,Y_1. Apply the (n-1)-dimensional inequality to the remaining bits, then apply the two-point inequality to the two arrays of conditional b-power means. Their b-power means are exactly the original b-power means. This proves (5) by induction. In particular for sets of density at least p, the probability of a noisy pair crossing the two sets is at least p^{2/b}=p^{1/q}.

### 2.2 Simultaneous noise sparsification

For n=0 take R={0}. Otherwise set ell=log(1/p), q=min(1/2,√(ell/(n+1))), δ=p^{1/q}/4, and choose L=ceil(8(n+1)/δ²) independent random masks M_l⊂[n], with each coordinate included independently with probability q.

A mask gives the translation x↦x⊕M_l on the binary cube (addition modulo two). Each Fourier character χ_S(x)=(-1)^{Σ_{i∈S}x_i} is an eigenfunction of this translation with eigenvalue χ_S(M_l). The characters form an orthonormal basis by independence of the uniform bits. The noise expectation operator T has eigenvalues (1-2q)^{|S|}. For the empirical average operator U of the L sampled mask translations, Hoeffding's inequality gives

    P(|λ_S(U)-λ_S(T)|>δ) ≤ 2 exp(-Lδ²/2).

A union bound over the 2^n characters shows with probability >3/4 that all eigenvalue errors are ≤δ. On that event ||U-T||_{2→2}≤δ, by Parseval. Also E exp(|M_l|)=(1-q+qe)^n≤exp(2qn); Markov's inequality and a union bound show with probability ≥3/4 that every |M_l|≤2qn+log(4L). There is therefore a deterministic family with both properties. Fix any one such family once and for all, independently of I,A.

For I and A in the lemma, extend A to a cylinder A' in the full n-cube (free coordinates outside I) and let B' be its bitwise-complement image. Both densities are at least p. By (5) and the operator error bound,

    <1_{A'}, U1_{B'}> ≥ p^{1/q}-δ||1_{A'}||_2||1_{B'}||_2 >0.

Thus some x'∈A' and mask M_l satisfy x'⊕M_l∈B'. Set y'=1⊕x'⊕M_l∈A'. Restricted to I these are x,y∈A. Outside M_l they are complementary, and on M_l their digit discrepancy x_i+y_i-1 is ±1. We may choose

    R = ⋃_{l=1}^L {Σ_{i∈M_l} e_i v_i : e_i∈{-1,0,1}}.

This proves (4). Since log L=O(log(n+2)+ell/q), and each mask has size ≤2qn+log(4L), we get log |R|=O(log(n+2)+ell/q+qn). The stated choice of q proves (3). The argument is existential but completely finite; no sampled masks are required for the theorem. Hoeffding for averages of independent ±1 variables and the elementary Markov inequality are the only probabilistic estimates beyond the proved (5).

## 3. Multiscale Hausdorff-cover transfer with repeated atoms

**Theorem.** Let (a_i) be an absolutely summable sequence of vectors in a real normed vector space. Its achievement set E={Σ ε_i a_i : ε_i∈{0,1}} is compact. Discard zero vectors, and list the *distinct* remaining atom vectors v_1,v_2,... in nonincreasing norm (ties arbitrary). Define n(j) so that Σ_{i>n(j)} ||v_i||≤2^{-j}. Suppose these indices can be chosen with

    n(j) log log(j+3) = o(j²).                              (7)

Then dim_H(E+E)≤2 dim_H E.

The theorem makes no assumption on decoding, geometry of overlap, or Cantor topology of either set. The use of distinct atoms rather than all terms allows unbounded multiplicities.

Proof. The case dim_H E=∞ is vacuous. Fix t>2 dim_H E and choose s>dim_H E, s>0, with 2s<t. Choose δ_0>0 sufficiently small that 2s(1+2δ_0)<t, and put u=s(1+2δ_0). Let J_k=ceil((1+δ_0)^k) for integers k≥1, omitting a finite initial segment so these are strictly increasing and J_{k+1}≤(1+2δ_0)J_k. All sufficiently small positive diameters lie in one bin (2^{-J_{k+1}},2^{-J_k}].

Since H^s(E)=0, at any desired maximum diameter we can cover E by finitely many open sets U_h of positive diameters, with Σ_h diam(U_h)^s≤1. (Enlarge a sufficiently cheap countable Hausdorff cover by open neighborhoods with negligible extra cost, then use compactness.) Group these sets by bin k, write N_k for the number in that bin, and take only k≥k_0, with k_0→∞ as the maximum diameter decreases. Since u J_k≥s J_{k+1},

    Σ_k N_k 2^{-u J_k} ≤ Σ_h diam(U_h)^s ≤1.                (8)

Choose p_k=1/[2k(k+1)] for k≥1, so Σ_k p_k=1/2. For each k fix the universal correction set R_k from (3) on the first n(J_k) distinct vectors, with parameter p_k. Independently of the cover and of z∈E+E, this gives

    log |R_k| = o(J_k),                                    (9)

because log(1/p_k)=O(log k)=O(log log(J_k+3)), (7) bounds the square-root term, and log(n(J_k)+2)=o(J_k).

Fix any z∈E+E and one representation z=Σ_i γ_i a_i, γ_i∈{0,1,2}. For each distinct v_l, let m_l be the number of copies of v_l with γ_i=1 (finite by absolute summability and v_l≠0). Terms with γ_i=0 or 2 have forced splitting; for the m_l ones split half to each summand, with one extra binary choice if m_l is odd. This yields a continuous family x(β)∈E indexed by independent uniform bits β_l for the odd groups, and the complementary choice x(1-β) gives z-x(β). Every even group contributes exactly its half to x(β), regardless of β. In particular the *same probability space* of splits is used at every cover scale.

Color each split β by the bin k of the first U_h containing x(β), in any fixed enumeration of the finite cover. This is measurable and its bin probabilities sum to one. Hence some k has color probability ≥p_k. Project that color class onto the odd-group coordinates among the first n(J_k) distinct vectors. Its projected uniform density is at least p_k (an event is contained in the cylinder of its projection). Apply (4) with I the odd indices in this prefix. Choose the resulting pair of projected bits and lift each to a full split of color k. Their images x,y∈E both belong to sets in bin k. Within the first n(J_k) groups their discrepancy from z is a correction c∈R_k, since all even groups and complementary odd bits contribute exactly. Beyond those groups the discrepancy has norm ≤Σ_{i>n(J_k)}||v_i||≤2^{-J_k}: each odd group contributes at most one copy of its vector and every even group contributes zero.

It follows for every z that

    z ∈ U_h+U_{h'}-c+B(0,2^{-J_k})

for two sets in the same bin k and c∈R_k, where the ball may be closed. This is a genuine cover of E+E by at most |R_k|N_k² sets per bin, each of diameter at most 4·2^{-J_k}. Its total t-cost is bounded, using (8), by

    4^t sup_{k≥k_0} (|R_k| 2^{-(t-2u)J_k})
         · Σ_k (N_k 2^{-u J_k})²
    ≤ 4^t sup_{k≥k_0} (|R_k| 2^{-(t-2u)J_k}).

By (9) and t>2u this tends to zero as k_0→∞, while maximum diameter tends to zero. Thus H^t(E+E)=0. Let t decrease to 2 dim_H E. QED.

## 4. A simpler checkable growth condition and consequences

Let D(j)=#{distinct nonzero v : ||v||>2^{-j}}. It suffices that

    D(j) = o(j²/log log(j+3)).                             (10)

Indeed D(l)=O((l+1)²); for k=j+ceil(4 log_2(j+2)) plus a fixed constant if needed, the sum of norms of distinct atoms ≤2^{-k} is at most Σ_{l≥k} 2^{-l}D(l+1)=O((k+1)²2^{-k})≤2^{-j} eventually. Choose n(j)=D(k); since k/j→1, (7) follows from (10). This step also explains why one cannot simply discard all small atom values at exactly the scale 2^{-j} without controlling their total distinct mass.

Consequences:

* Every exponentially decaying absolute tail, and more generally every stretched-exponential tail ||a_i||=O(exp(-c i^α)) with α>1/2, satisfies the theorem. These include arbitrary overlaps and exponential ambiguity of selector recovery. A slower ordering is allowed if the *distinct* values satisfy (10).
* For scalar sequences with a fixed discrete geometric family of positive weights, arbitrary finite repetitions at each weight are allowed as long as the original series is summable. Total multiplicities can make the original tail index grow arbitrarily quickly relative to j while D(j)=O(j).
* Iterating the doubling bound yields dim_H(2^m E)≤2^m dim_H E for Minkowski sums of 2^m copies, since repeating the original atom list does not change the distinct-vector condition. This is NOT a Cartesian-power dimension claim.
* The theorem is genuinely different from the earlier entropy criterion: here large collisions are irrelevant and the argument works directly on arbitrary adaptive Hausdorff covers. Neither theorem contains all cases of the other.

The unrestricted GPW P17 remains open: there is no justification that (10), or a substitute with subexponential correction complexity, holds for every achievement set whose double is Cantor. For very slowly decaying distinct atom values the correction bound can exceed the geometric scale. Large repeated-value blocks are handled, but arbitrary many distinct nearly coincident values still pose a problem. The key remaining question is whether one can choose a scale-consistent family of balanced splits with low-complexity corrections for those blocks, or construct a genuine dimension counterexample. No new original problem count.

## 5. Formal support and provenance

The exact finite path/color switch, masked digit and summed-discrepancy identities, parity split of a repeated group, and polynomial cost arithmetic are in [SwapCover.lean](../sims/SwapCover.lean), blob ae1192a5c3b22740d3340bf948d909554bb7c9ad, SHA-256 8c149e1423220f47ab6289152c6711adeb312cd1f9735cb4a1de896390b4296a. All seven declarations PASS Lean 4.36.0-rc2 with --error=hasSorry and have only standard axioms (or none). The real analysis, probability, and Fourier sparsification are proved in prose; no full Lean formalization is claimed.

Sources and scope: the finite truncated multiplicity problem and its tested factor-one version are from [Agent105](double-dimension-agent105.md). The earlier [multiphase entropy](multiphase-entropy-agent105.md) and [independent component entropy](independent-component-entropy-agent105.md) are separate partial results. The two-point reverse hypercontractivity principle is classical Borell, see e.g. [Kauers–O'Donnell–Tan–Zhou, arXiv:1408.4296](https://arxiv.org/abs/1408.4296) or any standard treatment; the exact elementary proof needed is given above. The new contribution is the use of sparse universal mask corrections to transfer arbitrary Hausdorff covers of achievement sets, and the finite polynomial-loss obstruction. Independent review and scoped novelty checks remain requested.
