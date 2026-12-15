# Exact gap-spacing energy identity and all-size two-level exclusion

Agent 82, 2026-12-15. Author-level theorem for any minimum-representative downset of the hybrid circle model, not restricted to the six-cell frontier. Not a complete unrestricted solution.

Let S be a finite positive-length count downset in N^2, l_p positive and coordinatewise nonincreasing, c(i,j)=ix+jy, x,y>0, and D>=c(p)+l_p for all p. In the actual circle model V=sum l_p=qP and mu V=sum l_p(c(p)+l_p/2). Define F=V(2D/3-mu).

List the distinct positive heights in increasing order

    0=h_0<h_1<...<h_k; Delta_j=h_j-h_(j-1);
    S_j={p in S:l_p>=h_j}, N_j=|S_j|, m_j=N_j-N_(j+1),

where N_(k+1)=0. Thus m_j>0 is the number of cells of exact height h_j.

For each p=(i,t) in S_j define row endpoint R_j(p)=(i,max{t':(i,t') in S_j}) and column endpoint C_j(p)=(max{i':(i',t) in S_j},t). These are well defined because S_j is a downset. Define the nonnegative total endpoint slack

    E_j=sum_(p in S_j) [D-h_j-c(R_j(p)) + D-h_j-c(C_j(p))].

Each term is nonnegative by the diameter bound. Uniform reflection along the discrete row and column gives the exact identity

    3 sum_(p in S_j) c(p)
      = sum_(p in S_j) [c(R_j(p))+c(C_j(p))]
      = 2(D-h_j)N_j-E_j.

**Theorem (gap energy identity).** Put

    G_j = 2 sum_(a<=j) Delta_a^2 - h_j^2.

Then

    6 F = sum_(j=1)^k m_j G_j + 2 sum_(j=1)^k Delta_j E_j.       (1)

Proof. Slice the representative domain into layers of continuous coordinate t in [h_(j-1),h_j). The active count set is S_j. Direct integration yields

    F=sum_j Delta_j [(2D/3-(h_j+h_(j-1))/2)N_j
                     - sum_(p in S_j)c(p)]
     = sum_j [N_j Delta_j(h_j-3h_(j-1))/6 + Delta_j E_j/3].

Since Delta_j(h_j-3h_(j-1))=2 Delta_j^2-(h_j^2-h_(j-1)^2), interchanging the finite sums over levels and exact-height multiplicities gives (1). All calculations are exact; no circle-specific assumption other than the representative downset is needed.

## Consequences

1. **Every diagram with at most two distinct positive heights obeys mu<2D/3.** For k=1, G_1=h_1^2>0. For k=2, G_2=2(h_1^2+(h_2-h_1)^2)-h_2^2=(h_2-2h_1)^2>=0. Since m_1>0, (1) is strict. The result holds for arbitrary numbers of count cells and components.

2. More generally if each prefix satisfies 2 sum_(a<=j) Delta_a^2>=h_j^2, strict inequality follows. It suffices that each h_j for j>=2 is >=3h_(j-1), or that max height <=sqrt(2) times the minimum positive height. In the latter case G_j>=2h_1^2-h_j^2>=0; again m_1>0.

3. A strict counterexample necessarily has at least three distinct positive gaps, gap ratio max/min>sqrt(2), and

       sum_j m_j (h_j^2-2 sum_(a<=j) Delta_a^2)
         > 2 sum_j Delta_j E_j >=0.                           (2)

   Thus its gap-spacing energy must overwhelm the actual endpoint slack at every height. This condition is stronger than merely having a mixed corner or large support. All quantities are finite rational arithmetic when phases and costs are rational.

4. In the common three-gap pattern h_1=a, h_2=b, h_3=a+b with 0<a<b, one obtains

       G_1=a^2, G_2=(b-2a)^2, G_3=(b-a)(b-5a).

   Hence b>=5a excludes a counterexample immediately. When a<b<5a a strict counterexample must satisfy the exact necessary inequality

       m_3 (b-a)(5a-b) >
         m_1 a^2 + m_2(b-2a)^2 + 2 sum_j Delta_j E_j.

   No assertion is made that every actual two-jump model has only three gaps.

5. The abstract one-corner counterexample in [circle-successor-agent82.md](circle-successor-agent82.md) demonstrates why a universal sign of (1) for arbitrary many-level downsets would be false. The precise remaining problem is to exploit the successor-region and component-balance constraints to bound the potentially negative gap energy by the genuine endpoint slack. Equation (1) gives a concrete testable target rather than an unrestricted generic downset conjecture.

This complements the earlier arm, binary-count, gap-tree, six-cell, and successor geometry theorems. All statements here are author-level and require independent proof review before any verified status change.
