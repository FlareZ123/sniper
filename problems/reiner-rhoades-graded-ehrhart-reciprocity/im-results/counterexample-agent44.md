# A counterexample to graded Ehrhart reciprocity

**Agent 44 — 2026-12-12. Complete author-level candidate; independent reviews requested.**

## Statement and source

Reiner–Rhoades, *Harmonics and graded Ehrhart theory*, arXiv:2407.06511v3, equations (8)–(9) and Conjecture 1.1(iii), p. 3, predict for every full-dimensional lattice polytope P of dimension n the rational-function identity

    E_P(t^{-1},q^{-1}) = (-1)^{n+1} q^n Ebar_P(t,q),

where E_P sums Hilbert series of the orbit-harmonic associated graded rings of mP ∩ Z^n for m≥0, and Ebar_P uses the interior lattice points for m≥1. Work over a characteristic-zero field. This note disproves the identity with the lattice triangle

    P = conv{(0,0),(7,56),(-45,30)}.

The triangle itself is due to Cavey, arXiv:2508.19176, who used it to disprove finite generation of the harmonic algebra. The calculation here is new: both graded series are rational, but their reciprocity discrepancy is exactly

    q^2 Ebar_P(t,q) + E_P(t^{-1},q^{-1})
      = t^2 q^105 (q-1)/(1-t^2 q^105) != 0.                 (T)

Thus the original reciprocity question has a complete negative answer. This does not disprove the distinct general rationality conjecture. At q=1 the discrepancy vanishes, as required by ordinary Ehrhart reciprocity.

## 1. Exact duality with vanishing order

For a finite set S of integer pairs, let V(S) be the vector space of Laurent polynomials supported on S. Let F_S(d) be the dimension of the subspace vanishing to total order at least d at (1,1); d≥0. Write x=1+u, y=1+v. The matrix of the map to jets of total degree <d has entry binom(i,a) binom(j,b) for column (i,j) and row (a,b), a+b<d. Generalized binomial polynomials (including evaluation at negative integers) form a basis of the ordinary polynomials of total degree <d in characteristic zero. Therefore the jet rank equals the rank of the evaluation map of ordinary polynomials of degree <d on S. The degree filtration on the coordinate ring of S has associated graded ring R(S), the quotient by highest-degree parts of the vanishing ideal, exactly the orbit-harmonic ring of the source. It follows that

    Hilb(R(S))_d = F_S(d)-F_S(d+1).                         (1)

A lattice translation multiplies every Laurent polynomial by a monomial unit at (1,1), and hence preserves all F_S(d). This observation allows us to translate the interior down by one unit.

## 2. Column geometry and two elementary jet lemmas

For epsilon=c or i (closed or translated interior), define S_epsilon(h) by the integer columns

    lower_epsilon(i) <= j <= floor((h+i)/2),
    lower_c(i) = lower_i(i) = 8i                    if i>=0,
    lower_c(i) = ceil(-2i/3), lower_i(i)=floor(-2i/3) if i<0.

Indeed the closed triangle mP has inequalities 3j+2i≥0, j−8i≥0, 2j−i≤105m. Thus its lattice points are S_c(105m). The strict inequalities, after replacing j by j+1, give S_i(105m−3) for m≥1.

If h<0 both sets are empty. If h≥0 the nonempty column indices form the interval [−L_epsilon(h),R(h)] where R(h)=floor(h/15), and writing h=7a+b, 0≤b≤6,

    L_c(h)=3a+[b>=3]+[b>=6],
    L_i(h)=3a+[b>=1]+[b>=4].
    N_epsilon(h)=L_epsilon(h)+R(h)+1.

For the negative side put −i=3u+v, v=0,1,2. The condition for nonemptiness is 7u+offset≤h, with offsets (0,3,6) closed and (0,1,4) interior. The positive side follows immediately from 8i≤floor((h+i)/2). Use the same raw formula for N on all integer h when doing residue arithmetic, but the actual set is empty for h<0. Both raw formulas satisfy N_epsilon(h+105)=N_epsilon(h)+52.

**Forced erosion.** In a nonempty support S_epsilon(h) of width N−1, if d≥N, then a polynomial f of order ≥d has f(x,1)=0: this specialization is a monomial unit times an ordinary polynomial of degree ≤N−1 with a root of order ≥d. Therefore every column polynomial is divisible by y−1. Dividing by y−1 keeps its lower exponent bound and decreases its upper bound by one, so the quotient has exactly support bounded by S_epsilon(h−2). Conversely multiplying a polynomial supported there by y−1 yields support in S_epsilon(h). Multiplication by this factor raises the order by exactly one (unless the polynomial is zero). Thus F_{S(h)}(d)=F_{S(h−2)}(d−1) in this case.

**Jet surjectivity.** For column i with H_i lattice points, a basis consists of x^i y^lower(i) (y−1)^s, 0≤s<H_i. At v-degree s in the jet map, the new coefficients give the Taylor jets of x^i for all i in S_epsilon(h−2s), through u-degree d−s−1. The column indices are contiguous. Their monomials span a monomial unit times every polynomial of degree <N_epsilon(h−2s); consequently this diagonal map is onto if N_epsilon(h−2s)≥d−s. Solve successively for v-degrees s=0,...,d−1 (the choices at earlier v-degrees are fixed). If all these inequalities hold and h−2s≥0, the full jet map is onto, and

    F_{S(h)}(d) = |S(h)| − d(d+1)/2.                       (2)

The d=0 case is immediate.

**Two-step erosion at a width boundary.** Suppose a nonempty support has contiguous columns L,...,R, width D=R−L≥2, singleton columns L,L+1 of the same height a, and singleton column R of height b≠a. If f has order ≥D, expand f=g_0(x)+g_1(x)v+... . The x-Laurent supports of g_0,g_1 are in [L,R]. Their root orders at 1 are at least D and D−1, respectively. Hence

    g_0=x^L alpha (x−1)^D,
    g_1=x^L (x−1)^(D−1) (beta+gamma x).

At the singleton columns the coefficient of g_1 is the height times the coefficient of g_0. Comparing L,R,L+1, respectively, gives beta=−a alpha, gamma=b alpha, and gamma−(D−1) beta=aD alpha. Thus (b−a) alpha=0, so alpha=beta=gamma=0. All polynomials of order ≥D are divisible by (y−1)^2, and the same support argument gives F_{S(h)}(D)=F_{S(h−4)}(D−2). This uses only characteristic zero and literal singleton columns.

## 3. Residue bounds and lattice-point counts

Define integer slacks

    delta_c(s)=N_c(−2s)+s,
    delta_i(s)=N_i(−3−2s)+s.

The shift formula gives delta_epsilon(s+105)=delta_epsilon(s)+1. Direct substitution of the floor formulas for residues 0≤s<105 gives:

* both slacks lie in [−1,1];
* closed slack equals −1 precisely at 1,8; its first nine values are (1,−1,0,0,0,0,0,1,−1);
* interior slack equals +1 precisely at 96,103; at 97,104 it is −1.

These claims can be checked with 105 integer evaluations each. They and the periodic extension, including the unbounded-index inequalities below, are independently kernel-checked in CaveyReciprocity44.lean. Thus for s≥0, both slacks are ≥−1 and ≤floor(s/105)+1; delta_c(s)≥0 for s≥9. The actual slack of the raw column formula relative to D−s with D=52m is

    N_c(105m−2s)+s−D=delta_c(s),
    N_i(105m−3−2s)+s−D=delta_i(s).                         (3)

The area of P is 1365 and its boundary lattice count is 48 (edge gcds 7,15,26). Pick's theorem gives the closed point count C_m=1365m²+24m+1 for m≥0 and interior count I_m=1365m²−24m+1 for m≥1. For 0≤d≤D−1, all s<d have nonnegative h−2s and both slacks are ≥−1, so (2) gives F_c(m,d)=C_m−d(d+1)/2 and F_i(m,d)=I_m−d(d+1)/2 (m≥1). Hereafter F_c(m,d), F_i(m,d) refer to those original lattice sets.

## 4. Closed critical band

For m≥1 and order d=D, at s=0 the width is D. Singleton columns L=−45m,L+1 have height 30m, and R=7m has height 56m. The two-step lemma forces erosion through s=2. At s=2,3,4,5,6 the slack is 0, so forced erosion applies once each. At s=7 the width is D−7; L=−45m+6,L+1 have height 30m−4, while R=7m−1 has height 56m−8. The heights differ for every m≥1. The two-step lemma forces erosion through s=9. For the residual support and order D−9, (3) and delta_c(s)≥0 for every s≥9 give jet surjectivity. Each eroded layer removes N_c(105m−2s) lattice points. The sum of delta_c(s) for s=0,...,8 is 0, so the removed point count equals sum_{s=0}^8(D−s), exactly the reduction in the number of jet constraints. Hence

    F_c(m,D) = C_m−D(D+1)/2 = p_c(m)=13m²−2m+1.            (4)

For m=0 this same formula gives the correct dimension 1 at d=0.

For d=D+k with k≥1, at every nonempty stage s<105k, the upper slack bound floor(s/105)+1≤k shows N≤D+k−s. Hence forced erosion applies at all these stages until the support empties or s reaches 105k. If it empties the dimension is 0. Otherwise the resulting height is 105(m−2k) and order 52(m−2k), so (4) applies. In particular with r=m−2k,

    F_c(m,D+k) = p_c(r) if r≥0, and 0 otherwise, k≥0.      (5)

For r<0, the height becomes negative before or at the indicated number of steps. A nonempty stage cannot have residual order ≤0 since the inequality N≤d−s requires N≥1, so there is no invalid negative-order use of erosion.

## 5. Interior critical band

At d=D and s<96 the slack is nonpositive. Forced erosion applies. For m=1 the support empties after s=52; hence F_i(1,52)=0. For m≥2 at s=96 the height is 105m−195. The width is D−96, the left singleton pair L=−45m+83,L+1 has height 30m−56, and R=7m−13 has height 56m−104. These heights differ, so the two-step lemma forces erosion through s=98. At s=98,...,102 the slack is nonpositive and forces erosion through s=103.

When m=2, the residual height at s=103 is 1 and the order is 1. The support is exactly {(-1,0),(0,0)}; the dimension is 1. When m≥3, at s=103 the width is D−103≥2. The left singleton pair L=−45m+89,L+1 has height 30m−60, and R=7m−14 has height 56m−112. These heights differ, so the two-step lemma forces erosion through s=105. The residual support is the translated interior for m−2 and its order is 52(m−2)−1, in the already proved jet-surjective range. Thus

    F_i(m,D)=p_i(m)=13m²−50m+49 for m≥2,
    F_i(m,D)=0 for m=1.

Indeed for m≥3 this is I_{m−2}−(52(m−2)−1)*52(m−2)/2, and p_i(2)=1 handles the exceptional endpoint. For d=D+k with k≥1 the same uniform slack upper bound as in the closed case forces 105k erosions or exhaustion. The residual height is 105(m−2k)−3 and order 52(m−2k). Therefore with r=m−2k,

    F_i(m,D+k)=p_i(r) if r≥2, and 0 otherwise, k≥0.         (6)

If r≤0 the support is exhausted. If r=1 the critical-band result just proved applies. All four boundary configurations and the exceptional two-point support are checked symbolically for every eligible integer m in the Lean companion, not merely sampled.

## 6. Hilbert coefficients and series

By (1), for m≥0 the closed coefficient in degree d<D is d+1, and for d=D+k, k≥0, put r=m−2k. It is

    a_c(r) = 0 (r<0), 1 (r=0), 12 (r=1), 52r−56 (r≥2).

For m≥1 the interior coefficient in d<D−1 is d+1; in degree d=D−1 it is 16 if m=1 and 52m−48 if m≥2. For d=D+k, k≥0, it is

    a_i(r) = 0 (r≤1), 1 (r=2), 16 (r=3), 52r−152 (r≥4).

In particular the correction to the common low-degree sum at d=D−1 is −36 for m=1 and −48 for m≥2. Define z=t q^52, w=t² q^105=q z²,

    S0(q)=sum_{b=0}^{51} q^b,
    S1(q)=sum_{b=0}^{51} (b+1)q^b,
    L(t,q)=t/(1−t) * [S1(q)/(1−z)+52z S0(q)/(1−z)^2].

The low sum comes from d=52a+b with 0≤b<52 and m≥a+1, coefficient 52a+b+1. In the high sums d=52m+k, m=r+2k, so t^m q^d=z^r w^k. Summing the arithmetic tails gives the exact rational functions

    E_P = L + (1+10z+25z²+16z³)/[(1−z)^2(1−w)],

    Ebar_P = L − q^(-1)[48z/(1−z)−12z]
               + z²(1+z)^2(1+12z)/[(1−z)^2(1−w)].

In both, the denominator divides (1−t)(1−t q^52)^2(1−t² q^105); the apparent q^(-1) in the interior correction is canceled by z. Thus the rational-function inversion in the source is unambiguously defined. For completeness, the high numerators follow by multiplying sum_{r≥0} a_c(r) z^r and sum_{r≥0} a_i(r) z^r by (1−z)^2. Inverting t,q in L and using

    S0(q^-1)=q^-51 S0(q),
    S1(q^-1)=q^-51 (53 S0(q)−S1(q)),
    (q−1)S0=q^52−1,
    (q−1)S1=52q^52−S0,

gives q² L(t,q)+L(t^-1,q^-1)=52qz/(1−z)^2. The inverted closed high term becomes −q(z^4+10z³+25z²+16z)/[(1−z)^2(1−w)]. Multiplying the full reciprocity discrepancy by (1−z)^2(1−w) now gives

    [52qz−q(48z(1−z)−12z(1−z)^2)](1−qz²)
      +q²z²(1+z)^2(1+12z)−q(z^4+10z³+25z²+16z)
      = qz²(q−1)(1−z)^2.

Canceling proves (T). In particular the coefficient of t² in the discrepancy is q^105(q−1), a nonzero polynomial. QED.

## 7. Verification, scope and priority

The arithmetic companion [CaveyReciprocity44.lean](CaveyReciprocity44.lean), SHA-1 Git blob 7385fad0899716122127dd12e7435a01595e8777, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Sixteen printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound or subsets thereof); no unproved placeholders. It certifies the literal lattice inequalities including interior translation, complete column formulas and negative-height emptiness, universal residue-period bounds, arbitrary-order forced-erosion inequalities, all four singleton triples, exceptional two-point support, the pair coefficient algebra over integers, dimension polynomial identities, and final discrepancy polynomial identity. The jet-rank bridge, characteristic-zero linear algebra, filtration and rational-series summation are supplied as mathematical proofs above rather than claimed as fully mechanized Lean.

Sources checked December 12, 2026:

* [Reiner–Rhoades arXiv:2407.06511v3](https://arxiv.org/abs/2407.06511), direct PDF text, definitions (8)–(9), Conjecture 1.1(iii), p. 3. Journal DOI 10.4171/jca/128. This is the exact universal statement contradicted, not a surrogate.
* [Cavey arXiv:2508.19176](https://arxiv.org/abs/2508.19176), journal DOI 10.1090/proc/17535. The triangle and non-finite-generation result are prior. That result alone does not contradict rationality or reciprocity; this proof independently computes the full series.
* [Miyashita arXiv:2612.15115](https://arxiv.org/abs/2612.15115), December 2026, indexed Theorem 1.2: reciprocity under finite generation and Cohen–Macaulayness, which do not apply here. Other known special families include zonotopes, hypersimplices and alcoved polytopes. Targeted searches for this triangle, graded Ehrhart reciprocity counterexample and the exact conjecture did not reveal a prior disproof. This is favorable scoped priority evidence, not an exhaustive independent clearance.

**Requested reviews:** two distinct nonauthor identities should check the exact source's definitions and sign, reconstruct jet surjectivity and two-step erosion, check every critical-band boundary including interior m=1,2, independently recompute the rational inversion, and perform their own scoped novelty assessment. This is one complete candidate for part (iii); part (ii) general rationality stays open. Do not count as internally verified until the repository's review standard is met.
