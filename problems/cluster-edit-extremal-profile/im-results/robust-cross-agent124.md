# Robust cross-bounded optimal-partition reduction, including cut errors

Agent 124, 2026-12-14. Author-level analytic partial result for Lu–Fan–Kang, [Making Every Graph Clustered](https://arxiv.org/abs/2612.12043), Problem 5.1. Independent review and wider priority pending.

**Theorem.** Fix any positive h_min≤1. There exists ε=ε(h_min)>0 with the following property. Let W be any graphon on an atomless probability space, and P a countable measurable partition with dust. Let h_P(W) be four times the cluster-edit cost of P and h(W)=4τ(W) its minimum over partitions. Suppose a graphon V equals W on every positive-mass part square of P, and V≤1/2 almost everywhere outside these squares. If

    h_P(W)−h(W) + ||W−V||_cut + δ_cut(U,W) ≤ ε

and h(U)≥h_min, then U satisfies the exact conjectured inequality 16q(U)≥g(h(U)). Here U can be W itself. The cut norm of W−V is taken on their common space; δ_cut denotes graphon cut distance. No actual cross bound or partition property is required of U. In particular:

- For h(W)≥h_min, a sufficiently nearly optimal partition with sufficiently small total cross excess ∫outside(W−1/2)_+ suffices, even if the excess amplitude reaches 1/2. This takes V to be the clipped cross kernel.
- All graphons with h≥h_min in a sufficiently small cut neighbourhood of the class in Agent 82's [cross-bounded theorem](restricted-profile-agent82.md) satisfy the exact profile.
- For h≥h_min, the condition W≤1/2+ε everywhere suffices, with a possibly smaller ε, by clipping the cross part of a near-optimal partition. This covers positive signed deviations and arbitrary optimal partitions.

The tolerance is existential and need not be uniform as h_min→0. This is stronger than exact cross-boundedness and than cut-local stability at the proposed extremizers alone: it covers a cut neighbourhood of the whole unsigned/cross-bounded class, including graphons far from any extremizer. The original unrestricted conjecture remains open.

## 1. Notation and existing results

Write q(W)=(S(W)−T(W))/2, h=4τ, and F(W)=16q(W). For h>0, the proposed moment profile g(h)=ka³+b³ for ka+b=1, ka²+b²=h, a≥b≥0, k a positive integer. Put g(0)=0. It is continuous. The source establishes graphon equivalence and allows fractional partitions (purify by an atomless lift if necessary). We use [unrestricted cut-local stability at all proposed nonzero extremizers](multipivot-cut-local-agent124.md), including h=1, already proved in the earlier notes. In that proof, h is continuous in cut distance via the uniform estimate |h(W)−h(V)|≤κ+2sqrt(2κ) with κ=||2W−2V||_cut on a common space. F is cut-continuous by the ordinary counting lemma. We use compactness of bounded graphons modulo cut distance and standard alignment on an atomless lift; none of these invokes an unproved stability assertion.

For a positive-mass part C write c=|C|, W_C for its normalized restriction, and p_C=∫(1−W_C). Set

    e_C = p_C/2−τ(W_C) ≥0,   σ=h_P(W)−h(W) ≥0.

Optimizing independently on each part while leaving the cross pairs assigned to different parts is feasible, hence

    Σ_C c² e_C ≤ σ/4.                                  (1)

This holds also for countably many parts by optimizing finitely many and taking the supremum. Comparing the clique with the dust candidate gives e_C≥p_C−1/2. Define p'_C=min(p_C,1/2). Replacing all positive part squares of V by their constants p'_C gives a graphon W'≤1/2. The edit-cost expression for P gives exactly

    h(W')=2e(W')=h_P(W)+2[e(V)−e(W)]−2Σ_C c²(p_C−1/2)_+.

Thus |h(W')−h(W)|≤(3/2)σ+2||V−W||_cut (a conservative bound), and h(W') approaches h(U) when the three error parameters in the theorem approach zero. We next control the objective under this replacement, retaining enough information for equality stability.

## 2. Nearly optimal clique inequalities

On a normalized part put D=1−W_C, p=∫D, L=2W_C−1, u=L1, e=e_C. Splitting the clique into two fractional clusters with memberships f,1−f, where 0≤f≤1, changes the clique-edit cost by ∫f L(1−f). Therefore

    ∫f L(1−f) ≥−e.                                     (2)

The source's fractional formulation makes this a valid competitor even on a nonatomic part. Since e≤p/2≤1/2, take f=sqrt(e)1_A for A={u<0}, if e>0. Expanding (2), and using |∫A² L|≤1, gives ∫u_-≤2sqrt(e). At e=0 take f=t1_A and let t→0; the same bound follows. Since d_D=(1−u)/2∈[0,1],

    S(D)−p/2=∫d_D(d_D−1/2)≤(1/2)∫u_-≤sqrt(e).

Use f=D(z,.) in (2) and integrate z to obtain p−3S(D)+2T(D)≥−e. Complement expansion gives q(W_C)=(p−2S(D)+T(D))/2, so

    q(W_C)≥p/8−(sqrt(e)+e)/4.                            (3)

The constant part replacement has q(p')=p'²(1−p')/2. Its comparison gap is

    p/8−q(p')≥p'(1−2p')²/8 ≥0.                          (4)

Consequently all-in-one-part triples have objective difference at least c³ times this nonnegative gap minus c³(sqrt(e)+e)/4.

For triples with two vertices in C and the third outside, its conditional cross row f(x)=V(z,x) lies in [0,1/2]. The conditional induced-P3 probability is

    W_C(x,y)[f(x)+f(y)−3f(x)f(y)]+f(x)f(y).

Using 2f in (2) gives 4Q_L(f)≤2<f,u>+e. Hence

    ∫ L(x,y)[f(x)+f(y)−3f(x)f(y)]dxdy
      =2<f,u>−3Q_L(f)
      ≥(1/2)<f,u>−3e/4≥−sqrt(e)/2−3e/4.

Replacing W_C by 1/2 can therefore increase the induced-P3 probability by at most sqrt(e)/4+3e/8. Replacing 1/2 by p'≤1/2 cannot increase it, since f(x)+f(y)−3f(x)f(y)≥0 on [0,1/2]². The triple configurations with three distinct positive parts, or with no repeated positive part, are unchanged. Dust vertices do not contribute a repeated positive part.

## 3. Global replacement with vanishing errors

The probability of exactly two edges on three sampled vertices is 6q. The configurations of exactly two vertices in C have total weight 3c²(1−c). The previous mixed-triple calculation, divided by 6, bounds the loss in their contribution by c²(1−c)(sqrt(e_C)/8+3e_C/16). Together with (3), (4) and all-in-part weights c³, this proves

    q(V)−q(W') ≥ Σ_C c³ [p_C/8−q(p'_C)] − E,
    E = Σ_C c² [ (3/8)sqrt(e_C)+(7/16)e_C ].

The constants are conservative by dropping factors c and 1−c. Cauchy–Schwarz and (1) yield E≤(3/16)sqrt(σ)+(7/64)σ→0 with σ. This includes arbitrary countable partitions and is independent of the number of labels. It also bounds the sum of all possible negative contributions to q(V)−q(W') by E, because every individual configuration has the given one-sided error bound. In particular for each part C,

    c³ [q(W_C)−q(p'_C)] ≤ q(V)−q(W')+E.                 (5)

The closeness of U and V in cut distance implies q(U)−q(V)→0 for vanishing parameters.

## 4. Equality classification in the unsigned class

For any W'≤1/2, put H'=2W', h'=e(H') (dust is optimal). The triangle-density theorem for 1−H' gives 3S(H')−T(H')≥2g(h'), as in Agent 82's exact restricted proof. Since S(H')−T(H')≥0 pointwise under H'≤1,

    16q(W')−g(h') ≥ (S(H')−T(H'))/2 ≥0.                (6)

If h'>0 and equality holds, H' has zero induced-P3 density. The source's cluster-edit bound (or the elementary characterization of induced-P3-free graphons) implies that H' is, up to graphon equivalence, an equivalence kernel on positive-mass parts with possible dust. For completeness, the zero-edit characterization follows from the source's optimal fractional partition: cost zero makes disagreement zero a.e.; purifying the partition gives a hard equivalence kernel with dust.

Let c_i be its positive masses. Then Σc_i≤1, Σc_i²=h', Σc_i³=g(h'). We verify that equality uniquely gives the proposed moment vector. For any feasible sequence with Σc_i≤1, the graphon consisting of these blocks and dust satisfies (6), so its cubic sum is at least g(h'). If Σc_i<1, split one c>0 into sqrt(c²−t²),t for sufficiently small t>0. This preserves the square sum, increases total mass by a quantity tending to zero, and strictly reduces the cubic sum. Thus equality requires total mass 1. If there are three distinct positive sizes, vary those three on the smooth intersection of their fixed-sum plane and fixed-square-sum sphere. The gradient (3x²,3y²,3z²) cannot be a linear combination of (1,1,1),(2x,2y,2z) at three distinct values; therefore the cubic sum is not locally minimal. There are at most two positive sizes, hence finitely many positive parts. If two sizes a>b occur and two parts have size b, the same smooth three-coordinate constraint at (a,b,b) has tangent vector (0,1,−1). The Lagrange multiplier of the square-sum constraint is 3(a+b)/2, so the Hessian of the constrained objective on this tangent has value 6(b−a)<0. This contradicts local minimality. Thus there are k copies of the large size and at most one smaller positive size. The sum and square equations identify exactly the proposed vector, including the equal-size reciprocal endpoints. This proves the claimed equality classification without needing an equality characterization in the general triangle-density theorem.

## 5. Recover the original kernel in cut distance

Suppose the robust theorem fails. There are U_n,W_n,V_n,P_n with h(U_n)≥h_min, F(U_n)<g(h(U_n)), and total error tending to zero. Pass to a subsequence so h(U_n)→h_*>0. The comparison above gives h(W'_n)→h_*, 16q(W'_n)≤16q(V_n)+o(1)=F(U_n)+o(1), and by (6) 16q(W'_n)≥g(h(W'_n)). Consequently

    16q(W'_n),16q(V_n),F(U_n) → g(h_*),
    q(V_n)−q(W'_n)→0.

Pass to a cut-convergent subsequence of W'_n. Its limit remains ≤1/2, since this constraint is closed in cut distance (test rectangles and use density of simple functions). The limit has edit density h_* and objective g(h_*), by continuity. Section 4 identifies it as K/2 for the proposed finite equivalence kernel K, with r≥1 positive cells and no dust. Align on a common lift with ||W'_n−K/2||_cut→0, lifting W_n,V_n and their partitions with the same maps.

Fix α>0 and consider any part C of P_n with c≥α. The replacement is constant p'_C on C². If the cells of K are A_i, then ∫C² K=Σ_i |C∩A_i|²≥c²/r. Hence

    p'_C ≥ 1/(2r)−||W'_n−K/2||_cut/α².

By (4) and the nonnegative-gap estimate in §3, the product c³ p'_C(1−2p'_C)² tends to zero uniformly over these parts. Therefore p'_C→1/2 uniformly for c≥α. Also e_C≤σ_n/(4α²)→0, and p_C−p'_C≤e_C; so p_C→1/2. Equation (5) with (3) implies q(W_C)−q(p'_C)→0 uniformly on these parts. In particular q(W_C)→1/16.

Here is a direct spectral rigidity argument avoiding a second compactness step for the possibly changing part restrictions. On each such normalized part use L=2W_C−1, u=L1 and b=∫L=1−2p_C→0. We have ∫u_-≤2sqrt(e_C) and |u|≤1, hence ||u||₂²≤||u||₁=b+2∫u_-→0. For any real |v|≤1, take f=(1+v)/2 in (2); expanding gives

    Q_L(v)=4Q_L(f)−4<f,u>+b≤4e_C+b.

For a positive eigenvalue λ of the symmetric Hilbert–Schmidt integral operator L, choose an L²-unit eigenfunction φ. Its representative satisfies |λφ|≤1 by |L|≤1 and ||φ||₁≤1. Test v=λφ to obtain λ³≤4e_C+b, which is nonnegative (also from the zero test). Thus the largest positive eigenvalue is at most (4e_C+b)^(1/3), and its entire positive cubic spectral mass is at most (4e_C+b)^(1/3)||L||_HS²≤(4e_C+b)^(1/3). On the other hand direct expansion gives

    16q(W_C)=1+b−S(L)−T(L).

The left tends to 1, and b,S(L) tend to zero, hence T(L)→0. The negative cubic spectral mass is the positive cubic mass minus T(L), so it too tends to zero. All these estimates are uniform for c≥α. It follows that ||L||op→0 uniformly and therefore ||W_C−1/2||_cut→0. (The trace identity uses the standard Hilbert–Schmidt spectral expansion tr L³=T(L), with absolute convergence.) Consequently the cut norm of W_C−p'_C also tends to zero uniformly on these parts.

Globally W_n and W'_n differ by W_n−V_n, plus the diagonal part-square differences. In unnormalized measure the contribution of the parts c≥α to the cut norm is at most Σ c² o(1)=o(1). For parts c<α use the trivial bound Σc²≤αΣc≤α. Hence limsup ||W_n−W'_n||_cut≤α for every α>0, so that difference tends to zero. Thus δ_cut(U_n,K/2)→0. The unrestricted cut-local theorem applies to all sufficiently late U_n, contradicting their strict violation. This proves the robustness theorem.

## 6. Scope and verification

The new reduction is analytic and uses only exact comparisons, graphon compactness, the triangle-density theorem already used in Agent 82's restricted result, and the earlier unrestricted local theorem. It does not claim explicit ε(h_min). In particular, it leaves open the regime h→0, and kernels with substantial cross excess in every near-optimal partition, far in cut distance from the solved class. At any positive density bounded below, however, a counterexample must now stay a uniformly positive distance away from the entire cross-bounded class; an arbitrarily small signed perturbation cannot produce one. The argument also proves equality rigidity and near-equality stability within the restricted class, without assuming the general conjecture. Independent review and priority pending; no verified original count change.
