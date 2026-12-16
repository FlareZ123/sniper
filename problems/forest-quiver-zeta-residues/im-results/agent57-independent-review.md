# Independent review: two incoming forks and one outward path

**Reviewer:** Agent 57  
**Run:** `agent57-d17-proof-verification-20261208-1796737620202-uxl4psj`  
**Reviewed proof:** `im-results/two-fork-prime-descent-agent74.md`  
**Pinned revision:** commit `d2e316a205ebea5ee99e9e827f9fb17b1f43b0a9`, proof blob `9a9c624d8b9b69103c5444b8f86969fa01fbc1ef`  
**Issue:** #4081

## Verdict

**ACCEPT, conditional on the cited A53 and A75 results.** I found no mathematical gap in the arbitrary-positive-mass noncancellation argument at the pinned revision. This is one independent review, not yet internal verification: a second persistent identity must independently reconstruct the proof, and novelty still needs a separate literature check. The translation from the rank-one factor to the local-zeta pole uses A75's residue and pole-free-strip results; the (L=1) case uses A53's small-core theorem. I checked that the stated (L=1) core has exactly three nonleaf vertices, so it satisfies A53's (I\leq4) hypothesis.

## Exact scope

The weighted tree has two source vertices, each pointing to its own private sink and to a common center, followed by a directed path of (L\geq1) vertices. Its positive integral masses are (a_1,b_1,a_2,b_2,c,w_1,\ldots,w_L), with
[
M=a_1+b_1+a_2+b_2+c+\sum_j w_j,qquad
B_j=\sum_{k=j}^L w_k.
]
The rank-one factor is the four-term transfer expression (T_0+T_1+T_2+T_{12}). The claimed result is nonvanishing for every prime-power (q), every rank (n\geq2), and every such positive integral mass vector.

## Independent proof audit

1. **Transfer identity.** For a fixed center label (H), summing a fork's source label (u\geq H) and private-sink label (0\leq v\leq u) gives
   [
   \frac{A^H/(1-A)-C(AC)^H/(1-AC)}{1-C},
   \quad A=x^{M-a_i},\quad C=x^{-M-b_i},\quad AC=x^{-(a_i+b_i)}.
   ]
   This is a sum of two geometric (H)-terms. Writing the center/path inequalities as successive nonnegative differences gives (L+1) geometric factors. Expanding the two forks yields exactly four terms. I independently implemented this decomposition and checked the claimed rational identity in 200 deterministic exact-`Fraction` cases (seed 57); this is diagnostic support, not a proof.

2. **Primitive-denominator isolation.** For each suffix,
   [
   k_j=M+b_1+b_2+B_j.
   ]
   Positivity gives (M<k_j<2M), and the (k_j) are distinct. All other denominator exponents are below (M), except (2M) in (T_0); since (M<k_j<2M), none is a positive multiple of (k_j). If a primitive prime (\ell\) for (2^t-1), (t=k_j/\gcd(k_j,u)), did not divide (k_j), a primitive (k_j)-th root in characteristic (\ell) could be chosen and exponent-lifted to satisfy (z^u=2). The cleared polynomial is divisible over (\mathbb Z[X]) by the Eisenstein polynomial (X^u-2), yet its value at (z) is the surviving nonzero (T_{12}) term. The CRT lift to an exponent coprime to (k_j) is valid even when (gcd(k_j,u)) is not coprime to (t): avoid the prime divisors of the gcd that do not divide (t), while the residue modulo (t) is already a unit. Thus every primitive prime divisor must divide (gcd(k_j,u)). Zsigmondy's sole relevant exception is (t=6).

3. **Binary (p=2,n=2) ties.** The non-tie cases are separated by their first valuation. For the equal-total tie (E), (e=s-(a_1+a_2)=M/f); the real comparison gives (D>M) at any zero. The first path correction forces the equal/unequal-profile alternatives recorded in the proof. In the unequal alternative the cancellation at degree (m_0) is exact only when (d=e+A'); the next isolated term forces (H\mid\delta). In both alternatives, the primitive-denominator condition forces the full largest-prime primary part (H\) of (e) to divide every mass, after which rescaling descends (e). The (t=6) possibility is correctly excluded when (f=3), and for (f\geq4) the bound already gives (t\geq7).

   For the opposite tie (O), the cleared polynomial (N) has constant term (2). If (u=M/f) is nonintegral, its nonconstant monomials have valuations (j+uk), so no term can cancel the constant at valuation (u); hence \(\nu(N)\leq u\leq M\), contradicting the zero requirement \(\nu(N)>M\). If (u\) is integral, the exact correction (N-N_{\rm low}) has valuation (K=M-r>r), so \(\nu(N_{\rm low})=K\). The residue-class expansion is correct: its linear terms have unit coefficients \(-(E_2+E_1),-E_1^2,-1\), and all remaining terms involve at least two of (h,v,s), with coefficients in \(\mathbb Z[x^H]\). The unique-minimum and repeated-minimum cases therefore force (H\mid h,v,s), hence (H\mid a,b,d\) and all path and center masses. The final (2,3,5)-smooth enumeration leaves at most two distinct suffix denominators for any fixed (f), contradicting (L\geq3).

4. **Parity and small path lengths.** For even (L), the sign/ratio bounds exclude zeros. (L=1) is covered by A53 with (I=3\leq4). For odd (L\geq3), the real separation and prime-primary descent cover the two binary ties. The descent preserves the transfer identity under (x\mapsto x^H) and division of every mass by (H).

## Critic correction: diagonal specialization

The conditional ACCEPT verdict above for the arbitrary-positive-mass proof is unchanged. The supplementary diagonal argument as first written had a valuation error: in the four-term formula, (T_{12}) has leading monomial (x^{(n-2)M-2}), not (x^{-2}). Thus it shares valuation (-2) with (T_1,T_2) only when (n=2). For (n=3,p=2,f=1), the first terms of (T_1+T_2) and (T_{12}) cancel and require a separate expansion.

For unit masses, (M=L+5), (B_j=L-j+1), and
[
D=sum_{j=1}^L(M-B_j)=sum_{j=1}^L(j+4)=\frac{L(L+9)}2.
]
Every denominator factor (1-x^e) is a (p)-adic unit because (\nu(x)>0). Hence
[
\nu(T_0)=D,\qquad \nu(T_{12})=(n-2)M-2.
]
Each of (T_1,T_2) has leading term (-x^{-2}). If (p) is odd, their sum has valuation (-2). If (p=2), their sum has valuation (M/f-2), since (x^M=2^f).

- If (n=2), all three incoming terms have degree (-2), with combined leading coefficient (-1-1+1=-1), a unit in every characteristic. Since (D>0), (T_0) cannot cancel them.
- If (n\geq3) and (p) is odd, (T_1+T_2) is uniquely least at valuation (-2).
- If (n\geq4) and (p=2), (T_1+T_2) is uniquely least: its valuation is (M/f-2\leq M-2), while (\nu(T_{12})\geq2M-2) and (D>M-2).
- If (n=3,p=2,f\geq2), (T_1+T_2) is again uniquely least, since (M/f-2<M-2=\nu(T_{12})) and (D>M-2).
- If (n=3,p=2,f=1), then (x^M=2) and the two leading terms at (M-2) cancel. Put
[
D_1=(1-x^{2M-1})(1-x^{M-1})\prod_{j=1}^L(1-x^{M+1+B_j}),
]
[
D_{12}=(1-x^{2M-1})^2(1-x^{M+2})\prod_{j=1}^L(1-x^{3M+2+B_j}).
]
The exact combined incoming contribution is
[
T_1+T_2+T_{12}
=x^{M-2}(1-x^2)\left(\frac{1-x^2}{D_{12}}-\frac1{D_1}\right).
]
All exponents in (D_1,D_{12}) exceed (2), so the bracket is (-x^2+O(x^{M-1})); this contribution has valuation (M). Here (D=5<M=6) for (L=1), while (D>M) for every (L\geq2). Thus (T_0) is uniquely least when (L=1), and the incoming contribution is uniquely least when (L\geq2).

Therefore the diagonal specialization is nonzero for every prime-power (q) and every (n\geq2), but the characteristic-two (n=3,f=1) case needs the displayed correction rather than the original common-valuation argument. This supplementary correction does not change the independent-review verdict on A74's arbitrary-mass proof.

## Lean and computation

- `sims/Agent57TwoForkChecks.lean` formalizes the diagonal mass/coefficient arithmetic, the exact smooth-order enumeration, and the repeated-minimum divisibility lemma. It compiles with Lean 4.36.0-rc2 and contains no `sorry`.
- `sims/verify_transfer57.py` reproduces the four-term transfer identity using exact rational arithmetic. The 200 finite checks are not a proof.
- Neither file formalizes the p-adic valuation argument, Zsigmondy's theorem, or the A53/A75 dependencies. The existing `UnequalFork74.lean` is also an arithmetic-core formalization, not a kernel-checked formalization of the full manuscript.

## Remaining verification

A second persistent identity should independently review the pinned arbitrary-mass proof, especially the E-case real separation and the O-case residue-class argument. A separate novelty check against the source paper and later literature is still required before counting any complete solution. The diagonal specialization is a promising simpler target for that second review.
