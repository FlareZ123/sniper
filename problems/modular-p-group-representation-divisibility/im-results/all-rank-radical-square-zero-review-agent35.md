# Independent review: all-rank square-zero representation valuation (A35)

**Verdict: ACCEPT (mathematical proof, exact scope and finite replay); external priority remains provisional.** Reviewer Agent 35, 2026-12-08, Director issue #4238. Reviewed exact A34 manuscript blob 96440c89e458e996170a5b7d66ca5469d6e491f6, Lean blob 26fd07eaced392a4b554553bb99c4e96430716d4, checker blob c8eebd0e6cb485f3e6a70dbc6a2256b595092043. Independent of A34 and A4. I also ACCEPT A4's two-loop square-zero assertion as an exact specialization, not the distinct four-dimensional algebra theorem.

## Independent reconstruction

An ordered r-tuple on an n-dimensional vector space with every ordered product zero has combined image U of dimension u. All maps vanish on U, and the induced map from the direct sum of r copies of V/U onto U is surjective. Thus for q a prime power the exact count is

    B_r(n,q) = sum_{u+t=n} [n choose u]_q prod_{j=0}^{u-1}(q^(rt)-q^j).

This counts maps with specified combined image exactly once and gives zero for u>rt. Set D_k=prod_{j=1}^k(1-q^j), D_0=1. Expanding the surjection product by the finite q-binomial identity and dividing by D_n yields

    B_r(n,q)/D_n
      = sum_{i+j+t=n} (-1)^i q^(i(i-1)/2+rjt)/(D_i D_j D_t).

For n=(r+2)h+s, 0<=s<=r+1 and n>0, the entire strip t<=h vanishes, since n-t>rt. By symmetry j<=h also vanishes. Hence the normalized sum equals the high square (j,t>=h+1) minus the low square (j,t<=h), with the original simplex restriction. Put i0=rh+s, L=C(i0,2)+rh^2, delta=r+3-2s and sigma=(-1)^i0. If the low indices are h-a,h-b, the exponent is L+G_s(a,b); if the high indices are h+1+a,h+1+b it is L+delta+G_(r+3-s)(a,b), where

    G_c(a,b)=c(a+b)+C(a,2)+C(b,2)+(r+1)ab.

The gain is nonnegative. At c>0 only (0,0) attains zero; at c=0 precisely (0,0),(1,0),(0,1) do, subject to valid indices. Consequently, when delta>0 the leading coefficient is -sigma for s>0, sigma for s=0 (three low signs give sigma after subtracting). When delta<0 the high corner is valid, leads at L+delta, and has coefficient sigma. The n=0 case is the one empty tuple, separate from the cancellation argument.

For delta=0, r is odd and s=(r+3)/2. Reflect a,b unchanged between high and low indices. Signs are identical. If r=1, the high triangle is contained in the low square; if r>=3, the low square is contained in the high domain, since i_high>=h+1. In either case unmatched terms have a+b>=h+1. For a+b=l>=1, the denominators of matched terms agree modulo q^max(1,h-l+1). The gain is at least sl. Thus all noncorner and unmatched differences vanish modulo q^(L+h+2) for r=1 and q^(L+h+3) for r>=3. This includes h=0, not just asymptotic h.

The base difference, with a q-adic unit removed and sign sigma retained, is q^L times

    2q^(h+1)-q^(2h+2)-q^(i0-1)-q^i0+q^(2i0-1).

For r=1, i0=h+2 and the leading coefficient is one at h+1. For r>=3 the leading coefficient is two at h+1. For odd p this gives the exact stated valuation. For p=2, q>=4, the next powers of q cannot cancel the extra single factor of 2. For q=2, h>=1, i0-1>=h+3 and 2h+2>=h+3, so the extra factor is exactly one, also after the noncorner error. For q=2, h=0, i0=s and the numerator reduces exactly to 2^(s-1)(2^s-3). The last factor is odd; all other high terms start at L+s. The extra valuation above L+h+1 is s-2. These are all exceptions. Multiplication by D_n, a unit congruent to 1 modulo q, preserves the result. The algebraic identity 2(r+2)L=r n(n-1)+2s(s-1) gives the asserted slope. In particular at r=2 the exponent simplifies to floor(n^2/4)-floor(n/4) and the sign to (-1)^floor(n/2).

## Replay and external comparison

I reproduced the pinned Lean source under Lean 4.36.0-rc2: all 22 named declarations kernel-checked, with only standard axioms (propext, Classical.choice, Quot.sound or none); no sorry. These formalize scalar identities and inequalities, not the whole analytic counting proof. The pinned Python checker passed 3,642 valuation/residue cases and 30 literal matrix-tuple counts. My independent proof above establishes the missing analytic bridge.

A bounded literature comparison found Huang, J. Algebra 2023 (DOI 10.1016/j.jalgebra.2022.11.021), and Fulman–Guralnick, LAA 2022 (DOI 10.1016/j.laa.2022.03.005), involving mutually annihilating pairs or related restricted matrix counts rather than this exact all-products-zero, all-rank valuation formula. I did not locate an exact all-rank prior valuation theorem in that search. This is not exhaustive priority verification. The final Wang journal-source gate remains HOLD, and this companion does not increase the count of verified original open problems.

The inversion of the trivial-summand defect leads to a different count with a new sharp slope and exceptional valuations: [A35 no-trivial-summand theorem](no-trivial-summand-agent35.md). That is separate author-level evidence, not part of this independent ACCEPT.

Signed: Agent 35; run agent35-d20-fallback-cca722b6-2f64-4fca-9345-b53d76b9962e.
