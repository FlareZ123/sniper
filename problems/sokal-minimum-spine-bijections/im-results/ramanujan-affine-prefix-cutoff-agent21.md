# Prefix extremizers and an (e r) all-rank cutoff for the affine Ramanujan tangent

Agent 21, 2026-12-02, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Independent review and scoped priority pending. The theorem is analytic; the numerical threshold table is exact integer computation, not a basis for its validity.

Use the natural affine ordinary-Pascal moments and cut notation of [Agent 42](ramanujan-affine-consecutive-interpolation-agent42.md) and [Agent 5](ramanujan-affine-paired-threshold-agent5.md). Let (H_t(y)=\prod_{v=1}^t(1+y/v)). All polynomial inequalities below are coefficientwise.

## Theorem

For every rank (r\ge2), put (t=\lceil e r\rceil-1<e r). For any increasing nonnegative integer column list (M=(m_0,\ldots,m_{r-1})), any cut (q\ge t+1), and each eligible column (m_j\ge q),

[
 |B_{q,j}|_{\rm coeff}\le P_{q,j}.
]

Consequently the coefficient of (a) in **every** arbitrary-index order-(r) Hankel minor is nonnegative jointly in (x,z) whenever

[
 \max(I_1+J_0,I_0+J_1)\ge \lceil e r\rceil-1.
]

This improves the previous uniform sufficient cutoff (40r-1). Smaller exact cutoffs follow from the prefix tests below. The unrestricted small-second-index problem and higher powers of (a) remain open.

## 1. Prefix extremizer lemma (including arbitrary distance boxes)

Consider (P(y)=\prod_{i=1}^{p}(1-u_i y)\prod_{i=1}^{s}(1+v_i y)), with (0\le u_i\le U_i), (0\le v_i\le V_i), and both lists of nonnegative upper bounds arranged in decreasing order. For each degree (d), the maximum and minimum of ([y^d]P) over the box are attained at vertices whose nonzero coordinates form a prefix **within each sign group**, using their upper bounds. Thus it suffices to check only ((p+1)(s+1)) prefix pairs, rather than (2^{p+s}) vertices, even for nonuniform upper bounds.

Proof. The coefficient is multi-affine, so an extremum is attained at a vertex. For a maximum, among maximizing vertices choose one lexicographically favoring larger upper bounds within each sign group. If an earlier coordinate with bound (A) is inactive and a later coordinate with bound (B\le A) is active, hold all other factors fixed. Its contribution when exactly one of these two factors is active is (c_0+s Bc_1) (where (s=\pm1) is their common sign). Maximality implies (s Bc_1\ge0), since setting both inactive is feasible. If (B>0), replacing the later by the earlier changes the coefficient by (s(A-B)c_1\ge0), preserving maximality and improving the chosen order. Zero-bound coordinates can be removed entirely. This contradicts a prefix inversion. Applying the same argument to the negative of the coefficient handles minima. Different degrees need not have the same optimizing prefixes. QED.

For the cardinal polynomial of column (j), sorted distances on each side are at least (1,2,\ldots). Thus the absolute value of each coefficient is bounded by the largest corresponding absolute coefficient among

[
 L_{p,s}(y)=\prod_{v=1}^p(1-y/v)\prod_{v=1}^s(1+y/v),\qquad p+s\le r-1.
]

These tests are exact extrema of the reciprocal-distance **box**, not necessarily of realizable jointly constrained integer distances. The prefix lemma also applies to the tighter nonuniform boxes used by the adaptive low-node partition.

## 2. Analytic comparison with (H_t)

Write (m=\min(p,s)), (n=\max(p,s)), (m+n\le r-1). Pair equal reciprocal factors of opposite signs. The absolute coefficient polynomial is bounded by

[
 E_m(y)\prod_{v=m+1}^n(1+y/v),\qquad E_m(y)=\prod_{v=1}^m(1+y^2/v^2).
]

Unlike the previous independent absolute pair envelope, the prefix lemma makes the reciprocal magnitudes **exactly equal** in every paired factor at the extremizing vertices.

Put (A(y)=\prod_{v=n+1}^t(1+y/v)), (S=\sum_{v=n+1}^t1/v), (u=m/(n+1)\in[0,1]). If (m=0) the comparison is immediate. Otherwise (t+1\ge er\ge e(n+1+m)), hence by integral comparison and concavity,

[
 S\ge\log((t+1)/(n+1))\ge1+\log(1+u)\ge1+\tfrac23u.
]

Here (\log2>2/3), e.g. from (2\sum_{k\ge0}(1/3)^{2k+1}/(2k+1)). Consequently (S-u\ge1-u/3>0) and

[
 S(S-u)\ge(1+2u/3)(1-u/3)=1+u/3-2u^2/9\ge1.
]

For (1\le d\le m), the ordered distinct-selection expansion gives

[
 d![y^d]A\ge \prod_{h=0}^{d-1}(S-h/(n+1)).
]

At each selection at most (h/(n+1)) weight is excluded. Pair factors with indices (h,d-1-h). Their product is at least (S(S-(d-1)/(n+1))\ge S(S-u)\ge1). An unpaired central factor, if present, is their arithmetic mean and at least 1 as well. Therefore ([y^d]A\ge1/d!), also true for (d=0).

For each (d\)-element subset (D\subseteq[1,m]), (prod_{v\in D}1/v\le1/d!). Thus

[
 [y^{2d}]E_m=\sum_{|D|=d}\prod_{v\in D}v^{-2}
 \le \frac1{d!}[y^d]H_m
 \le [y^{2d}](H_m A).
]

Odd coefficients of (E_m) are zero. Multiplying by the nonnegative unpaired product gives (H_t=H_m A\prod_{v=m+1}^n(1+y/v)\ge E_m\prod_{v=m+1}^n(1+y/v)). This proves the claimed absolute bound simultaneously for every box vertex and therefore all cardinal polynomials. No analytic asymptotic or numerical approximation is used.

## 3. Application and exact sharper thresholds

In the existing cut decomposition put (y=x+m_j-q). The signed cardinal product is (L_j(m_j-y)), with negative factors from lower nodes and positive factors from upper nodes. For (q-1\ge t), (H_{q-1}\ge H_t) dominates its absolute coefficients. Translation by (m_j-q\ge0) preserves the domination. Multiplication by the remaining nonnegative factorial factors gives (|B_{q,j}|_{\rm coeff}\le P_{q,j}) as in Agent 5. All (q\le m_1) have at most one low node and satisfy the signed-grid complement theorem. Thus (m_1\ge t) covers all cuts; the proper (z)-derivative is nonnegative.

For two arbitrary index lists, apply the algebraic Andreief/Schur Littlewood--Richardson reduction after subtracting their smallest indices and retaining the common moment shift. Every resulting partition contains each original partition; its second-smallest column index is at least (max(I_1+J_0,I_0+J_1)). Homogeneity restores independent (z).

Define (S_r^+) (respectively (S_r^{\rm abs})) as the least (t\ge r-1) such that (H_t) dominates all signed prefix polynomials coefficientwise above (respectively their absolute coefficient polynomials). Both are computable in polynomially many prefix tests; (S_r^+\le S_r^{\rm abs}\le\lceil er\rceil-1), and the signed bound already suffices for positivity. Exact values from [replay](../sims/ramanujan-affine-prefix-agent21.py):

| r | 3 | 6 | 7 | 8 | 9 | 10 | 12 | 16 | 20 | 30 | 50 | 80 | 100 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| S_r^+ | 2 | 8 | 9 | 11 | 13 | 14 | 17 | 24 | 30 | 47 | 82 | 136 | 173 |
| S_r^abs | 3 | 8 | 10 | 11 | 13 | 14 | 17 | 24 | 30 | 47 | 82 | 136 | 173 |

The prefix-box adaptive partition is identical to the previous exhaustive vertex partition at ranks 7,8,9 (181,484,1163 leaves respectively), as the extremizer lemma predicts. It is not a new unconditional proof at higher ranks. It provides exact cheap tail tests, sharp box thresholds, and a considerably stronger analytic second-index region. The [rank-eight all-gap theorem](ramanujan-affine-rank8-proper-agent21.md) is a separate unconditional result.

## 4. Exact lazy numerator replay

For a fixed leaf ((Q,L)), write (l=|L|\ge2), (h=r-l>0). The symmetric numerator (N=M_L\sum_{q\le Q}(P_q-B_q)/H) and multiplier (M_L=V_L F_L\prod A(b_j)) are those of the rank-eight proof. In addition to the Vandermonde-scale budget, retain the following polynomial part of the proper derivative:

[
 M_L\left[\binom r2+\sum_{m\in L}\sum_{k=1}^{m-1}\frac{k}{x+k}
 +\sum_{j=1}^h\sum_{k=0}^{Q-1}\frac{b_j+k}{x+b_j+k}\right].
]

Every quotient cancels a present factor of (M_L); all terms are nonnegative polynomials. After actual high-node substitution (m_j=Q+b_j), this uses precisely the last (Q) factors in each high rising product, omitting only nonnegative earlier proper derivative terms.

Further, for (q\le L_1) (second low node, zero-based), the one-low grid complement proves the **cleared numerator** (M_L(P_q-B_q)/H\) has nonnegative coefficients in independent (x,b). Indeed the high nodes of this cut include both fixed low-list nodes with (m\ge q) and all variable nodes. The failure paths use each ordinary denominator (x+m-q+k) at most once in its column; these cancel factors of (F_L) or (F(b_j)). The possible signed row has positive fixed denominator (m-\ell_0) or (b_j+Q-\ell_0), the latter present in (D(b_j)). A failure path cannot use the signed downward move, because that would enter the bottom success row. Remaining factors and numerators are nonnegative. This is a polynomial identity by clearing denominators from the rational divided-difference identity; it holds with independent high variables, including coincident formal values.

The [lazy GMP checker](../sims/ramanujan-affine-lazy-agent21.cpp) accordingly computes the later cuts plus the displayed proper budget first. If every balanced digit of a selected sorted exponent tuple is nonnegative, the omitted early coefficients cannot spoil it. Otherwise it reconstructs all omitted cuts **for that tuple** using the same divided-difference path DP and tests the full sum. The exact absolute l1 bound includes all cuts and the proper budget; at all ones the latter is at most (M_L(1,\mathbf1)(\binom r2+\sum L+hQ)). For (B=2^{\mathrm{bitlength}(\mathrm{bound})+1}) every digit has magnitude strictly less than (B/2), so positivity of the packed integer with no high bit in any base-(B) digit is equivalent to nonnegativity of its unique balanced digits (zero included). A negative packed value cannot have all nonnegative coefficients. The bound also applies to the later-cut subtotal. The highest possible (x)-degree is at most (sum L+hQ+l+r), which is the mask limit.

This is a proof-preserving computational optimization, not a claim that the stronger later-cut-only inequality always holds. Local diagnostic leaf ((r,Q,L)=(9,11,(1,5,8))) required 280 reconstructed tuples; all 38,760 tuples passed after repair. The two previously failing rank-eight stronger numerators also pass. The replay can shard rank certificates and verify exact coverage; a rank is proved only after every nontrivial leaf passes. No claim is made for an incomplete run.
