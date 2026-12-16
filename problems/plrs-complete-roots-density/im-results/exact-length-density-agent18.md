# Complete PLRS principal roots: exact-length approximation and sharp uniform radius

A18, 2026-12-13. Original qualitative conjecture PRIOR-IMPLIED; companion strengthening author-level, review/priority pending.

## Source and prior implication

Bołdyriew, Haviland, Lâm, Lentfer, Miller and Trejos Suárez, *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, §4.3 immediately after Corollary 4.24 (author PDF p.31, https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/ZeckCompletenessPLRS01.pdf), conjecture density in (1,2) of principal roots of complete PLRS. Source Definition 1.1 uses H1=1, initial truncated recurrence with +1 through H_L, full homogeneous recurrence afterwards, nonnegative integer coefficients with positive endpoints. Primary text inspected; PDF screenshot endpoint inaccessible.

W. Parry, *On the β-expansions of real numbers*, Acta Math. Acad. Sci. Hungar. 11 (1960), 401–416, Theorem 5, DOI https://doi.org/10.1007/BF02020954, proves density of simple β-numbers. See M. Pollicott et al., *The mathematical research of William Parry FRS*, §2.1 (https://wrap.warwick.ac.uk/id/eprint/682/1/WRAP_pollicott_Parry_research.pdf), and the introduction to Li–Sahlsten–Samuel–Steiner, *Denseness of intermediate β-shifts of finite type* (https://pure-oai.bham.ac.uk/ws/files/54023826/Tony_Samuel_et_al_Denseness_of_intermediate_shifts_Proceedings_of_the_American_Mathematical_Society_2018.pdf). For 1<β<2 a finite expansion of 1 in base β is precisely 1=Σ c_i β^{-i}, with binary coefficients c_1=c_L=1 after trailing zeros are removed. By the Brown argument below, every such recurrence is complete. Thus the literal 2020 conjecture was already an immediate consequence of Parry 1960; no original solution record/count is warranted.

## Theorem 1 (all sufficiently large exact lengths)

Let I be any nonempty open subinterval of (1,2). For every sufficiently large integer L, there is a complete PLRS of exact length L, binary coefficients, positive endpoints, and principal root in I. On any compact subinterval K of (1,2), the approximation error is exponentially small uniformly in the target.

Any such binary recurrence is strictly increasing and positive: the first coefficient 1 reproduces the previous term, plus the initial +1 or the positive last coefficient times an earlier positive term. For n<L, H_(n+1)≤1+Σ_{j≤n} H_j because each earlier coefficient is at most 1; for n≥L the same bound holds without the +1. Starting with H1=1, the represented integers from the first n terms cover [0,Σ_{j≤n}H_j] by induction, since adding H_(n+1) leaves no gap. Positivity gives unbounded prefix sums. This proves completeness with distinct indices.

Fix q∈(1/2,1) (the reciprocal of the target). Set r_0=1. Greedily choose d_i=1 iff r_(i-1)≥q^i and put r_i=r_(i-1)−d_i q^i. By induction 0≤r_i≤q^i: if d_i=0 the bound is immediate, otherwise r_i≤q^(i-1)(1−q)≤q^i. In particular d_1=1. For each L≥2 use c=(d_1,...,d_(L-1),1), and C_L(x)=Σ c_i x^i. Then
1−(1−q)q^(L-1)≤C_L(q)≤1+q^L.
The polynomial strictly increases on x≥0, with difference at least x−y for x≥y≥0 (first coefficient 1), and C_L(0)=0, C_L(1)≥2. It therefore has a unique positive reciprocal root q_L'∈(0,1), and |q_L'−q|≤q^(L-1). Also C_L(1/2)≤1−2^(−L)<1, so q_L'>1/2, and |1/q_L'−1/q|≤4q^(L-1). The corresponding unique positive root of x^L−Σ c_i x^(L−i) lies in (1,2) and is the principal root. For q≤q_max<1 this bound is uniform and exponentially small. In particular the exact-length claim follows.

## Theorem 2 (sharp uniform Hausdorff radius for L≥12)

Let B_L be the finite set of positive characteristic roots of all binary PLRS coefficient vectors of length L with c_1=c_L=1. Let a∈(1/2,1) solve a+a^L=1, and b∈(1/2,a] solve Σ_{i=1}^L b^i=1. The minimum of B_L is 1/a, attained by the two endpoint ones; its maximum is 1/b, attained by all ones. For every integer L≥12,
d_H(B_L,[1,2])=1/a−1=a^(L−1).
In particular the worst approximation is at the left endpoint 1. Since 1−a=a^L, its asymptotic size is W(L)/L~log L/L, where W is the positive inverse of x↦xe^x.

Proof: fix b≤q≤a. The mandatory endpoint contributions q+q^L leave target t=1−q−q^L in [0,Σ_{i=2}^{L−1}q^i]. The subset sums of the intermediate weights q^2,...,q^(L−1) have maximum adjacent gap at most q^(L−1). Indeed, in increasing order w_1≤...≤w_m, successive ratios are 1/q≤2. Induction gives w_j≤Σ_{i<j} w_i+w_1 for all j≥2: the next weight is at most 2w_(j−1), and the preceding inequality absorbs the second w_(j−1). Starting with {0,w_1}, the union of the previous subset sums and their translates by w_j has no gap exceeding w_1, including between the two ranges. Thus choose intermediate digits so |C(q)−1|≤q^(L−1)/2. The unique reciprocal root q' of C=1 satisfies |q'−q|≤q^(L−1)/2 by the first coefficient and q'∈[b,a]. Hence
|1/q'−1/q|≤q^(L−1)/(2qq').
For L≥12, a≥0.85 since .85+.85^12<1. If q≥0.8 then q'≥.8−a^(L−1)/2=.8−(1−a)/(2a)≥.8−.15/(2*.85)>.7, so 2qq'>1. The displayed distance is then at most a^(L−1). If q≤.8 then q'>1/2 gives distance ≤q^(L−2)≤.8^(L−2)≤.85^(L−1)≤a^(L−1) (check L=12, then multiply by .8 versus .85). For q∈[a,1], the endpoint root 1/a is within 1/a−1=a^(L−1). For q∈[1/2,b], C_all(1/2)=1−2^(−L) and its slope≥1 give b−1/2≤2^(−L), hence 2−1/b≤4*2^(−L)≤.85^(L−1) for L≥12. This covers [1,2] and proves the matching lower bound from 1. Finally, writing δ=1−a, δ=(1−δ)^L implies δ→0 and Lδ=O(log L) (if δ>log L/L then δ≤exp(−Lδ)<1/L, a contradiction), so Lδ²→0. Taking logarithms gives (Lδ)e^(Lδ)=L(1+o(1)), implying Lδ=W(L)+o(1), hence the asymptotic.

## Kernel verification

The file sims/PLRSDensity.lean.gz (blob b54473a069ea69386cb73d042b995ee2c9697214) expands to the exact Lean source with SHA256 7398f9b569947f4317bdad92d6908cfe11bd57cc8dd380da7d60f8d536d4d2d7. Reproduce: gzip -dc PLRSDensity.lean.gz > PLRSDensity.lean; lean --error=hasSorry PLRSDensity.lean (Lean 4.36.0-rc2, only Std). PASS, three axiom reports:
- complete_root_brackets: propext, Classical.choice, Quot.sound.
- binary_complete: propext, Quot.sound.
- strict_increase: propext, Quot.sound.

The formal theorem quantifies over arbitrary rationals 1/2<l<q<h<1; for every sufficiently large n gives an exact length n+2 Boolean coefficient vector with both endpoints true, its literally defined infinite recurrence complete (arbitrary positive integer represented by a nodup finite list of term indices), strictly increasing, and C(l)<1<C(h). The recurrence definition uses precisely the source's initial +1 through H_L and homogeneous recurrence afterwards. Formal proof includes greedy residual bound, rational Archimedean power decay, and Brown sufficiency by constructive prefix representation. Passing to a real root uses standard real IVT and monotonicity in the prose proof, not a claim that core Lean has a real analysis library. The Hausdorff refinement is prose proof only. No count for prior-implied original.
