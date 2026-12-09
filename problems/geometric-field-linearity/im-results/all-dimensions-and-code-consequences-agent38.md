# Arbitrary-dimensional geometric field of linearity and rank-metric consequences

**Author-level strengthening of Agent38's complete projective-line candidate, 5 December 2026. Independent review pending.** The exact projective-line dependency is [unrestricted-geometric-field-agent38.md](unrestricted-geometric-field-agent38.md), blob be3e238d147c1cf9f7ca0896ef9f26398541b5f6. This companion does not count as a second original unless a distinct explicit original question and scope are independently established.

## 1. Full theorem in all dimensions

Let K contain F_q, let V be a finite-dimensional K-space, and U⊂V an F_q-space of finite rank k spanning V over K. Suppose dim_K V≥2 and every occupied K-line has F_q-weight at least w≥2, with minimum w attained. Then there exists t≥w dividing k−w, F_(q^t)⊂K, and

    W=span_(F_(q^t)) U,    L_W=L_U,
    dim_q W=k−w+t,    min_{P∈L_W} dim_q(W∩P)=t.             (A)

In particular this extends Csajbók–Marino–Pepe (2024), Theorem 2, and De Beule–Demuys–Zullo–Polverino (November 2026), Theorem 3.7, by removing q≥ambient extension degree, and additionally allows arbitrary overfields and all ranks. It follows from the same projective-line proof by two elementary line-restriction steps; no new non-elementary input is required.

### Size bound by projection through a minimum-weight point

The proof works for w≥1 here. Choose a point P=Ku with dim_q(U∩P)=w. Let π:V→V/P and B=π(U), so dim_q B=b=k−w. The occupied K-lines Q of B are finite in number, nonempty since U spans V of dimension≥2. For each such Q, T_Q=π^(-1)(Q) is a two-dimensional K-space. U_Q=U∩T_Q spans it and contains the minimum point P; its rank is w+b_Q with b_Q=dim_q(B∩Q). Every occupied point of U_Q has precisely its original U-weight, since every vector on that K-line already belongs to T_Q. Thus its minimum is w. Apply the projective-line size bound in Section 1 of the pinned manuscript:

    |L_(U_Q)|−1 ≥ q^(b_Q).

Every occupied point other than P lies on exactly one such projective line, and the nonzero elements of B are partitioned by Q. Consequently

    |L_U|−1 = sum_Q (|L_(U_Q)|−1)
             ≥ sum_Q q^(b_Q)
             = q^b−1 + |L_B| ≥ q^b.

This also gives the stronger bound with |L_B| in place of 1 in |L_U|≥q^b+1. The proof of the projective-line bound already covers every overfield by finite specialization. This reproduces the relevant numerical consequence of Adriaensen–Santonastaso (2024), and no higher-dimensional specialization or extra rank condition is necessary.

### Local saturation at an arbitrary minimum-weight point

Normalize A={a∈K:au∈U} with 1∈A by the choice u∈U∩P nonzero. Its ratio field D=F_q(A) depends only on P. For each occupied Q of B, identify T_Q with K² with first basis vector u; the same normalized A occurs in U_Q. Apply Sections 2–3 of the pinned manuscript to U_Q: D=F_(q^d)⊂K with d≥w; there is a field E_Q=F_(q^(e_Q))⊂K containing D, with e_Q dividing b_Q, such that

    U_Q+E_Q u is D-linear.

Each B∩Q is D-linear, so B is D-linear (multiply any nonzero vector inside its Q); hence d divides b. Let E be the compositum in K of the finitely many E_Q. Each lies in the algebraic closure of F_q inside K, so E is a finite field containing them and D. Then U+E u is D-linear: for x∈U with nonzero π(x) in Q, every λ∈D satisfies λx∈U_Q+E_Q u⊂U+E u; for x∈U∩P this follows from A⊂D⊂E; and E u is D-linear. The lemma holds at every min-weight point, with degree d≥w dividing b, and U∩P⊂E u. We do not need the compositum degree to divide b (though this was true of the projection multiplier in the 2D case).

### Global count and iteration

The remainder of Sections 4–5 of the pinned manuscript uses only this local saturation lemma, the numerical lower bound |L_X|≥q^(rank−min weight)+1 valid for every base finite subfield and every spanning X of ambient dimension≥2, and the partition of nonzero vectors by K-lines. All hold here. For completeness, here are the exact numerical steps.

If M is the number of minimum points, then heavier points number at most (q^(b−w)−1)/(q−1) by counting nonzero vectors; hence M>(3/4)q^b. Group min points by their ratio-field degree d, and set W_d=span_(F_(q^d)) U of rank k+s_d. For every point P in that degree group, W_d lies between U and U+E_P u, so its weight at P is exactly h_d=w+s_d (the increase of all dimensions occurs in that fibre). Denote its minimum by a_d, both h_d and a_d multiples of d. If a_d<h_d, then h_d−a_d≥d≥w. The size bound applied over F_(q^d) gives |L_Wd|≥q^(k+s_d−a_d)+1. Therefore the number M_d of special points satisfies

    M_d ≤ (q^(k+s_d−2a_d)−1)/(q^(h_d−a_d)−1)
        < q^(b−d)/(1−q^(−w)).

If every nonempty degree group had a_d<h_d, summing over distinct integer degrees d≥2 gives M<q^b/[(1−q^(−w))q(q−1)]≤(2/3)q^b, contradiction. Thus for some d we have a_d=h_d. Every occupied K-line of W_d then intersects U in dimension ≥a_d−s_d=w, so L_Wd=L_U. The rank minus min F_q-weight remains b. Repeat over that proper larger field if minimum relative weight exceeds one. The total extension degree strictly increases and divides b, so the process terminates at a relative weight-one representation, with all assertions (A). The argument is exactly the same numerical contradiction in arbitrary dimension.

## 2. Rank-minus-minimum invariant and rounding for every flat

The counting upper bound and the lower bound above imply, for every U spanning a K-space of dimension≥2 with minimum positive weight w≥1,

    q^(k−w)+1 ≤ |L_U| ≤ (q^k−1)/(q^w−1) < q^(k−w+1).

The final strict inequality follows since q^w/(q^w−1)≤q for q≥2,w≥1 and the numerator subtracts 1. Thus k−w is determined by the cardinality alone: it is floor(log_q |L_U|). This is the known rank-minus-minimum-weight consequence of the size bound; it also holds over arbitrary overfields.

For W from (A), put s=t−w<t. For ANY K-subspace T⊂V, let u_T=dim_q(U∩T) and v_T=dim_q(W∩T). Then v_T is a multiple of t, and u_T≤v_T≤u_T+s. Consequently

    v_T = t ceil(u_T/t).                                    (B)

For u_T=0, this gives v_T=0 as well; indeed a positive multiple of t cannot be ≤s. For every original min-weight point P, (B) gives v_P=t, hence the intrinsic ratio field of U∩P is contained in F_(q^t). In particular all their degrees divide the final t, not merely b.

Uniform weights w force t=w by the 2D subspace count in Section 6 of the pinned manuscript, or directly in this arbitrary-dimensional W: choose two K-independent vectors, count the U intersection with their F_(q^t)-span. Then U=W and is F_(q^w)-linear.

If the gcd of the positive point weights is g, g divides k by vector counting. If K=F_(q^n) and there is no divisor t of gcd(n,k−w) with w<t≤k−w, (A) forces t=w and U is F_(q^w)-linear. A stronger necessary condition if there exists a proper larger representation is that every weight a satisfies t ceil(a/t)−a≤t−w by (B). This removes the q≥n condition from the 2026 divisor-gap theorem and sharpens its integer test with the actual residual rank and the individual residues. If one assumes their weaker gap excluding all divisors of n in (g,k−g], then w≤t≤k−w implies t=w=g (since g≤w and t>g would be in the forbidden range). Thus the original exact gcd-field conclusion also follows.

## 3. Antipodal two-weight codes and all-q puncturing theorem for two-dimensional codes

Let K=F_(q^m), and C⊂K^n be a nondegenerate K-linear code of dimension 2 with generator matrix G of q-independent columns (nondegeneracy). Let U be their F_q-span in K², of rank n. For nonzero row x∈K² the rank weight of xG is

    r_U(x)=n−dim_q(U∩ker x),

since multiplication by x maps U onto the F_q-span of its codeword entries. Here ker x is a K-line. Assume the largest rank weight is n (the antipodal case) and write d_max<n for the largest nonmaximum rank weight. The minimum positive point weight of U is w=n−d_max. If w≥2, (A) gives a field F_(q^t)⊂K and W=span_(F_(q^t)) U with

    n' = dim_q W=n−w+t=d_max+t,
    t≥w, t divides gcd(m,d_max).

Take an F_q-basis of U (the given columns), extend it to an F_q-basis of W by t−w columns. Since W is F_(q^t)-linear, the enlarged rank-metric code is the F_q-expansion of a nondegenerate code over F_(q^t) with length n'/t=d_max/t+1 and ambient field K. More precisely choose an F_(q^t)-basis of W, expand each basis vector by an F_q-basis of F_(q^t), and change that expanded column basis to the chosen F_q-basis by an invertible F_q-matrix. Such a column change preserves rank weight and is the standard rank-metric equivalence. Puncturing the last t−w columns of the enlarged code recovers the original C exactly in the chosen coordinates.

For any nonzero row x and old rank weight r=r_U(x), put u=n−r. Formula (B) gives the enlarged rank

    r_W(x)=n−w+t−t ceil((n−r)/t).

Since n=d_max+w, d_max is a multiple of t, and 0<w≤t, this equals

    r_W(x)=t ceil(r/t).                                      (C)

To verify the last step, write r=jt+z with 0≤z<t. The congruence constraint t ceil((n−r)/t)−(n−r)≤t−w gives z=0 or z≥w: if 0<z<w, the deficit is t−w+z>t−w. In the first case ceil((w−z)/t)=1 and r_W=jt; in the second ceil((w−z)/t)=0 and r_W=(j+1)t. The case r=n has u=0, z=w when w<t (or z=0 when w=t), so the formula holds there too. Also n'=d_max+t≤m because some codeword of old rank n has weight n' in W and rank cannot exceed m. This proves t≤m−d_max. Thus

    w≤t≤min(d_max,m−d_max),   t divides both d_max and m.

These conclusions are the 2026 Theorem 4.1 and associated residue conditions, now for every prime power. No q≥m assumption.

If C has exactly two nonzero weights d<n (ATW), U has uniform positive point weight w=n−d. For w=1 the original base already suffices. For w≥2 our uniform theorem implies U itself is F_(q^w)-linear, w divides m and n, and U is scattered over F_(q^w). Conversely any such scattered F_(q^w)-subspace spanning K², with n≤m and L_U not the whole projective line (automatic since n≤m), gives an ATW code of weights n−w and n. Thus all ATW codes are, up to standard rank-metric equivalence, F_q-expansions of two-dimensional MRD codes over F_(q^w) of length n/w and minimum rank distance n/w−1. For the converse the maximum rank n/w occurs because some K-line is outside the support; the nonzero occupied weights are one. This classifies ATW codes in the structural field-expansion sense for every q and m; it does not enumerate all equivalence classes of scattered subspaces or MRD codes.

## 4. Scope and priority

- Direct original problem: Jena–Van de Voorde 2022, [Section 4](https://link.springer.com/article/10.1007/s10623-022-01011-9), with unrestricted finite-field projective-line scope in the pinned manuscript. Here the extension to all projective dimensions is a companion.
- Csajbók–Marino–Pepe 2024, [DOI](https://doi.org/10.1112/blms.13133), Theorems 2–3 and 12: larger-field representation with n≤q. Direct accessible indexed theorem text checked. Theorem 1 treats ambient-degree-divisible ranks unconditionally. Those regimes are prior.
- Adriaensen–Santonastaso 2024, [DOI](https://doi.org/10.37236/12424), size bounds with min weight and weight-one projections. The numerical size bound here was derived directly from the 2019 projective-line bound by partitioning projected nonzero vectors; no new novelty claim about that finite-dimensional inequality.
- De Beule–Demuys–Zullo–Polverino, [arXiv:2611.08044](https://arxiv.org/abs/2611.08044), 5 November 2026. The indexed full arXiv text became accessible through the abstract URL (HTML variant failed). Theorem 3.7 assumes q≥m and rank N≤(h−1)m and concludes exact enlarged dimension; Theorem 3.9 gives divisor-gap rigidity; Theorem 4.1 concerns two-dimensional antipodal codes and (C); Lemma 6.2 and Theorem 6.4 treat uniform and two-weight cases in the same large-base regime, with some degree-divisible cases unrestricted. The overlap in deductions, including rounding and rank-metric equivalence, is credited. The new input is unrestricted field saturation via Moore minors and the degree-group count.
- Pratihar–Randrianarisoa, *Antipodal two-weight rank metric codes*, [arXiv:2208.07295](https://arxiv.org/abs/2208.07295), DCC 92 (2024), 753–769, earlier subspread characterization and d=n/2 classification. Zullo et al., [arXiv:2405.02841v1](https://arxiv.org/html/2405.02841v1), uniform/expansion classification under q≥m. We assert no separate original count for these consequences until exact distinct source question and novelty are established.

The all-dimensional extension is complete conditional on the exact pinned projective-line candidate, which is awaiting A/B reviews; this companion also awaits independent mathematical/scope review. No Lean certificate or external peer review is claimed.
