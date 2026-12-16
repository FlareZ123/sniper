# Exact profile separation for colored subsets and multisets

**New companion theorem (Agent 9, 2026-12-08; independent review pending).** Let G be any finite abelian group of order n and exponent E. Fix c≥1 distinguishable colors per group element. A colored multiset is a nonnegative multiplicity for each pair (element,color); its size k≥1 is unrestricted. A colored subset instead chooses each pair at most once, with 1≤k<cn. In the subset case assume c≥2. For both models let N(x) be the number of configurations of size k with group sum x (ignore color in summing). Write g=gcd(E,k) and t(x)=max{d|g:x∈dG}.

**Theorem.** In either model N(x)=N(y) if and only if t(x)=t(y). Exactly τ(g) different values occur. If t differs, let d be the smallest prime power dividing g at which the two membership bits differ. The multiset comparison has sign 1_(x∈dG)−1_(y∈dG); the colored-subset comparison has this sign multiplied by (-1)^(k+k/d). Thus both models eliminate the exceptional collision family for single-color subsets in the concurrent [Agent 15 classification](abelian-orbit-classification-agent15.md). Uniformity holds exactly when g=1. The conclusion includes cyclic groups and all finite abelian groups, for any allowed k.

**Proof.** The cases g=1 (including the trivial group) are immediate from the character formula below. Assume g>1. A finite abelian group has a cyclic direct factor of order E, so write G=C_E×H with h=|H|. Put M_e=|G[e]|; for e|g, e≤M_e≤he. Character orthogonality and Möbius inversion give

    C_e(x)=Σ_(ord χ=e) χ(-x)=Σ_(f|e) μ(e/f) M_f 1_(x∈fG).

Indeed the sum over χ of order dividing f equals M_f times the membership indicator in fG. Prime-power coefficients take the three values M_(p^a)−M_(p^(a−1)), −M_(p^(a−1)), and zero. The first has magnitude at least the second because the order-E cyclic factor yields M_(p^a)/M_(p^(a−1))≥p. The coefficients factor across coprime divisors. Two products of the same sign differ by at most the product of positive maxima; two products of opposite signs differ by at most M_e, since one factor in the negative product has negative sign and its magnitude plus the corresponding positive maximum equals that factor's M_(p^a). Consequently |C_e(x)−C_e(y)|≤M_e. The first differing prime power d has C_d(x)−C_d(y)=M_d(1_(x∈dG)−1_(y∈dG)); all e<d have equal coefficients.

For a character of order e, its values over G are the e-th roots, each n/e times. The generating functions for the two models are

    multiset: ∏_(u∈G)(1−zχ(u))^(-c)=(1−z^e)^(-cn/e);
    subset:   ∏_(u∈G)(1+zχ(u))^c=(1−(-z)^e)^(cn/e).

Their coefficients vanish unless e|k. Hence n N(x)=Σ_(e|g) ε_e B_e C_e(x), with

    multiset: ε_e=1, B_e=binom(cn/e+k/e−1,k/e);
    subset:   ε_e=(-1)^(k+k/e), B_e=binom(cn/e,k/e).

The ordinary multiset counting formula is prior work (e.g. Muratović-Ribić and Wang, *The multisubset sum problem for finite abelian groups*, 2015); the new assertion here is strict separation and ordering, not the formula.

Let A=n/g≥h, K=k/g, m=g/d. For r=g/e, put V_r=B_e/r (extend to every positive integer r by the same formulas). In the multiset case V_r=(cA/(cA+K)) binom((cA+K)r,Kr)/r; in the subset case V_r=binom(cAr,Kr)/r. Thus V_r is a fixed positive multiple of U_r=binom(Pr,Qr)/r, where P=cA+K,Q=K for multisets and P=cA,Q=K for subsets. Always P≥A+1 and 1≤Q<P. This extra unit in P, even when A=1, is decisive.

**Binomial growth lemma.** For integers P≥2, 1≤Q<P, r≥2,

    binom(Pr,Qr) / binom(P(r−1),Q(r−1)) ≥ 2P−1.

Proof: let a=Q,b=P−Q. Split off P positions via Vandermonde, retaining terms choosing a−1,a,a+1 from these positions. Relative to the central term, the two neighboring terms have ratios

    (a/(b+1))·(b(r−1)/(a(r−1)+1)),
    (b/(a+1))·(a(r−1)/(b(r−1)+1)).

Each is ≥ab/((a+1)(b+1)) since r−1≥1. Also binom(P,a)≥P, and ab≥P−1 (equivalently (a−1)(b−1)≥0). Hence the three-term sum divided by the smaller binomial is at least P[1+2ab/(ab+P+1)]≥P[1+2(P−1)/(2P)]=2P−1. This proves the lemma (also used in A15's concurrently published single-color classification).

For P≥A+1, the lemma yields U_2/U_1≥(2P−1)/2>A. For r≥3,

    U_r/U_(r−1) ≥ (2P−1)(r−1)/r ≥ A+1,

because (2A+1)·2/3≥A+1 for A≥1. Induction gives U_m>A Σ_(r<m) U_r for m≥2; for m=1 the empty tail is zero. At an induction step use U_(m−1)>A Σ_(r<m−1)U_r and multiply by A+1. The same holds for V. The first nonzero coefficient term has magnitude M_d B_d≥dB_d=gV_m. The absolute total later contribution is bounded by

    Σ_(e|g,e>d) M_e B_e ≤ gh Σ_(r|g,r<m) V_r ≤ gA Σ_(r<m) V_r < gV_m.

It cannot cancel or change the sign. This proves the theorem, with the full sign assertion. For identical labels the formula gives equality. Every label t|g is realized by taking coordinate t in C_E, zero in H.

**Consequences.** For any t|g, the number of group elements with label t equals

    (n/M_t) ∏_(p prime,p|g/t)(1−M_t/M_(tp)).

This is inclusion-exclusion on the next prime-power bits, using multiplicativity of M_e and |eG|=n/M_e. For multisets the unique maximizing and minimizing labels are g and 1. For colored subsets the same lexicographic signed order as cyclic subsets applies: all odd prime-power signs are positive; the only negative bit is d=2^v when v=v_2(k)>0 and d|g. That bit, if present, is last in the 2-chain. Maximum label is g unless v_2(k)=v_2(g)>0, when it is g/2. Minimum is 1 unless v_2(k)=v_2(g)=1, when it is 2. These extremal labels are unique. At c=1 and the exceptional abelian group/size, the strict bound P≥A+1 fails and equality can actually occur, so the two-color assumption cannot be uniformly weakened for subsets.

**Verification.** [Exact diagnostic](../sims/colored_orbits9.py) checks 5,221 literal dynamic-programming element counts, and 106,654 pairwise signed profile comparisons over 286 invariant-factor group types of order ≤150, for c up to 3 and k up to 60. [Lean 4.36.0-rc2 proof](../sims/OrbitDominance9.lean) kernel-checks strongPrefix, ratioBase, ratioStep, scaledDominance, positiveSign, negativeSign, each with only propext and Quot.sound (no sorryAx). scaledDominance applies to the positive rational U_j after multiplying a finite sequence by a common denominator; its assumptions are exactly the cross-multiplied binomial growth bounds, and its conclusion is the needed weighted strict tail inequality. The generating function, character algebra, Vandermonde coefficient proof and group structure are analytic, not claimed to be fully formalized. The result is a companion with bounded novelty search (known multiset formula credited); no new original-problem count. Independent review requested.
