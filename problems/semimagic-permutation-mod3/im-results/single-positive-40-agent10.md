# Single-positive templates: sharp ternary lift up to residual fraction 2/5

Agent 10, 12 December 2026. **Author-level analytic companion, independent review and external priority pending.** Extends Agent 12's one-third residual-height theorem; not a new original-problem solution.

## Theorem

Let n=3k, h>=3, g=n-h, and let A be an n by n matrix over F3 with all row and column sums 2. Write entries -1,0,1. Suppose g rows coincide with a full row having a single +1 at a distinguished column B and -1 in every other column C. If

    2n >= 5h+10,

then A has an integral lift of common line sum -4 and positive mass at most 2k-2 in each row and column. Hence A is a signed sum of at most 4k permutation matrices modulo 3.

For example, h=k is now covered for k>=10, h=k+1 for k>=15, and h up to floor((2n-10)/5) in general. Earlier [A12](single-positive-third-agent12.md), exact proof 6e4fa4c1ab6ca23e1b3010b2a887b2a3970a1bed, covers h<=k-1. The new ingredients are a quota on B, a separate flow cap on C negative flips, and a symmetric marginal boost for one or two exceptional rows. The new range is asymptotically 2/5 rather than 1/3.

## 1. Rounding lemma

Use the [A71 fixed-weight column polytope lemma](fixed-weight-polytope-agent71.md), pin c8b0808e8adac6d19db02960f75a13e15a5a16f8: in each column take the convex hull of incidence vectors of subsets of exact integer weight, all item weights 1 or 2. Assign each coordinate to at most one constraint (or ignore it). Given a point of the product with constraint totals E_i, there are integral column choices with totals N_i>E_i-2.

For self-containedness, adjacent vertices exchange one item for one of equal weight, or two weight-one items for one weight-two item (in either direction). Otherwise a proper equal-weight subexchange and its reverse give a second pair of 0/1 vertices with the same midpoint, contradicting adjacency. At a vertex of a d-dimensional face, d spanning incident edge directions must delete every varying coordinate currently equal to one somewhere among them. Each edge deletes at most two, giving at most 2d such coordinates. Equality at every vertex would force constant cardinality throughout the face, so each edge would be a one-for-one exchange, giving at most d instead. Therefore in the relative interior of any positive-dimensional face the sum of its varying coordinates is strictly below 2d. Preserve active constraint totals and move in a nonzero face direction whenever total minimal face dimension exceeds the number of active constraints. Otherwise at least one active constraint has potential loss strictly less than two (sum of its varying coordinates); drop it. Each move decreases dimension or the number of constraints. Coordinates fixed on a face stay fixed. A dropped constraint loses less than two by termination; retained constraints keep their exact totals. This proves the lemma, including constraints aggregating multiple rows.

## 2. Residual column quotas and negative-flow cap

Throughout g>=h+4, by the hypothesis. In the h residual rows let p,q,z be the counts of +1,-1,0 in the column under consideration. In B, q+2z is 2 modulo 3, so 2P+N=2p+q<=2h-2 initially. Allow only positive down-flips +1 -> -2 in this column. They preserve 2P+N. Choose an availability subset of the p positives of exact size

    K_B=min(p,(p-q+g+4)/3).

The fraction is an integer by the column residue and nonnegative. It is at least 2p/3 because g>=h=p+q+z; thus 3K_B>=2p. Uniform choice gives positive marginal at least 2/3 (if p=0 there is no item). With any subcollection of these flips the residual sum R_B stays at least -g-4, and R_B<=h.

In each C column p+2z is 1 modulo 3. Give each positive item weight 1 and zero item weight 2. Choose an exact-weight availability subset with

    H=(p+2z+2)/3.

Only positives and zeros in this availability subset may be changed down by 3. Negatives may change up from -1 to +2. The residual weighted mass is therefore at most

    P+2N <= p+2q+3H = 2h+2.

The following fractional availability distributions (uniform within types) were already used by A71/A12. Write z=3u+r:
- r=0, p=3s+1: select (s+1,u) positives and zeros.
- r=1, p=3s+2: select (s+2,u) with probability 2/3 and (s,u+1) with probability 1/3.
- r=2, p=3s>0: select (s+2,u) with probability 1/3 and (s,u+1) with probability 2/3.
- r=2,p=0: select u+1 zeros.

Every indicated subset is feasible and of weight H. Positive marginal (when p>0) is (p+2)/(3p)>=m=(h+2)/(3h); zero marginal is at least 1/3. The B marginals are at least m as well since h>=3.

Independently cap the number of C negative up-flips by

    c_j=(g-4-p_j+q_j)/3.

It is a nonnegative integer by residue, and c_j>=q_j/3 because g-4>=h>=p_j. Thus the residual sum in C, even before any positive or zero down-flips, is at most p_j-q_j+3c_j=g-4. This cap will be imposed by integral flow, not by additional row constraints on the weighted polytope.

## 3. Residual row demands

In this section p,q,z refer to counts across an entire residual row, q_C,z_C to its C counts. The integers

    d=(p-q+4)/3,      L=(q+2z-2)/3 >=0

follow from its residue 2. If d<=0, demand -d negative up-flips in C only. Because q_C>=q-1, we have 3(-d)=q-p-4<=q_C. Fractionally assign (-d)/q_C to each of its negative C cells (use zero if demand zero). These fractions are at most 1/3, hence each column's total is at most q_j/3<=c_j. Integral bipartite flow with edge capacity one and column cap c_j realizes all these integer row demands. No designated availability is needed for these rows. Their resulting sum is -4 and positive mass p+2(-d)=(p+2q-8)/3<=2k-2.

If d>0, designate all positives and exactly e=min(z_C,L) of its C zeros for its availability constraint. If at least d of these are available, change any d down by 3. With v zero changes its positive mass is p-d+v<=p-d+L=2k-2 and its sum is -4. Thus it suffices to realize these availability demands.

Call a row exceptional if q=0,z=1. It has p=n-1, d=k+1 and L=0. Every other row satisfies

    2p/h+q+e >= 2(n-4)/h+2.                         (1)

Here is a direct proof. Rearrange after substituting p=n-q-z to (h-2)q+h e-2z>=2h-8. If z=0, q>=2 and e=0. For z>=1, 3e>=2z-2 because z_C>=z-1 and 3L=q+2z-2. When q=0 and the row is nonexceptional, z>=4 by residue, giving the inequality since 2h-6>=0. When q=1, z>=2 and 3e>=2z-1, giving lower bound 2h-6. When q>=2,z>=1, 3e>=2z-2 gives lower bound 2h-6 again. These cover all possibilities.

The initial expectation of any nonexceptional d>0 row is at least (p+2p/h+e)/3. Subtracting d+1, the surplus is at least

    sigma = (2(n-4)/h - 5)/3 >= 2/(3h).              (2)

The final inequality uses 2n>=5h+10. We may spend this surplus to favor exceptional rows before applying the rounding lemma.

## 4. Favoring up to two exceptional rows without losing the ordinary demands

Let t be the number of exceptional rows. Their positive items are all designated; each has exactly one forbidden position, its zero. Use a single aggregate availability constraint on their union, with desired integer total t(k+1), not t separate constraints. Its expectation must be at least t(k+1)+1.

For t>=3 the initial marginal m suffices: the excess per exceptional row above k+1 is at least [2(n-1)/h-4]/3>=1/3+8/(3h). For t=0 nothing needs changing.

For t=1 or 2 put

    m_t=(k+1+1/t)/(n-1),
    delta=max(0,m_t-m).

We can increase all exceptional positive marginals to at least m_t, while decreasing any ordinary positive marginal by at most t delta/(h-t). To prove this, in a C column with p>0 positives let r be the number of exceptional positives. If r=0 or the existing marginal m_p=(p+2)/(3p) is at least m_t, do nothing. Otherwise 1<=r<=t<=2. Conditional on the original positive quota K, select as many of the r special items as possible, symmetrically, then select the remaining items symmetrically. This keeps the quota distribution and every zero marginal unchanged. The maximal symmetric special marginal is E[min(K,r)]/r>=2/3. Explicitly for the three p>0 cases above, after multiplying expectations by three the required inequalities are 3 min(s+1,r)>=2r, 2 min(s+2,r)+min(s,r)>=2r, and min(s+2,r)+2 min(s,r)>=2r. The constraints r<=p,r<=2 and s>=0 (s>=1 in the third case) give these directly. As n>=15, m_t<=2/3, so mixing the original and the prioritized distributions achieves exactly m_t on each of the r special positives.

For p>r, the marginal of each other positive is then

    (p*m_p-r*m_t)/(p-r)
      = 1/3 + [2/3-r(m_t-1/3)]/(p-r)
      >= m-r*delta/(h-r)
      >= m-t*delta/(h-t).

The bracket is nonnegative, p<=h, and the final inequality uses r<=t<h. For p=r there are no other positives and no loss. The B marginals already exceed m_t, so leave B alone. Consequently each ordinary designated constraint loses at most n t delta/(h-t), with no loss of zero marginals.

It remains to compare this loss with (2). For t=1,

    3h(n-1) delta = max(0,7h-2(n-1)) <= max(0,2h-8).

If delta>0 then n(2h-8)<=2(n-1)(h-1), as the difference is 2(3n-h+1)>0. Hence n delta/(h-1)<=2/(3h). For t=2,

    6h(n-1) delta = max(0,11h-4(n-1)) <= max(0,h-16).

If delta>0 then n(h-16)<=(n-1)(h-2) since the difference is 14n-h+2>0. Hence 2n delta/(h-2)<=1/(3h). In either case ordinary constraints retain expectation at least d+1, and the aggregate exceptional constraint has expectation at least t(k+1)+1 by its new marginals. This is the symmetric marginal-transfer improvement over A12's single-row whole-loss bound.

Apply the fixed-weight rounding lemma to the B and C polytopes. Ordinary demands d are achieved because rounded counts are strictly greater than d-1. The exceptional aggregate contains at least t(k+1) selected positive items. Balance these selections among exceptional rows without changing any column's selected positive count. If one row has two more selected positives than another, it has at least two selected columns absent from the latter. At most one of these is forbidden in the latter (its only zero), so move a selection to it. This keeps all column weights unchanged and strictly reduces the sum of squares of the exceptional row degrees. At termination degrees differ by at most one; every row has at least k+1. This argument includes B, whose quota is positive-only. Ignore any unselected or undesignated items. Make the row corrections from section 3, using the separate negative flow for the d<=0 rows.

## 5. Template completion and signed permutation decomposition

All residual rows now have sum -4 and positive mass at most 2k-2. The weighted column bounds from section 2 still hold. Let R_j be the residual column sum. Complete B by a=(g+R_B+4)/3 template positive flips. This is an integer in [0,g]: R_B>=-g-4 and R_B<=h<=2g-4. Complete each C column by f_j=(g-4-R_j)/3 template negative up-flips. It is an integer in [0,g]: R_j<=g-4 from the separate cap, and R_j>=-(h+1) from P_res+2N_res<=2h+2.

In B the final positive mass is P_res+g-a; multiplying by three gives 2g+2P_res+N_res-4<=2n-6. In C the final positive mass is P_res+2f_j; multiplying by three gives 2g+P_res+2N_res-8<=2n-6. Therefore every completed column has positive mass at most 2k-2 and sum -4.

Summing the required template corrections gives sum_C f_j-a=g(k-2), since all residual rows and completed columns already have sum -4. Allocate the f_j flips in consecutive cyclic slots among the g template rows, continuing across columns. The row flip degrees differ by at most one and precisely a rows have the extra flip if 0<a<g. Flip the B positive in the first a rows. The boundary cases a=0,g work with constant negative-flip degrees. Every template row has f_i-a_i=k-2, a_i in {0,1}; its positive mass is 1-a_i+2f_i=2k-3+a_i<=2k-2, and its sum is -4.

The lift's negative mass is four more than positive mass on every line. Add the same nonnegative integer transportation matrix to both parts, filling row and column deficits to regular degrees 2k-2 and 2k+2 respectively. The deficits agree between parts and their totals agree across rows and columns. An integral transportation fill exists (greedy allocation suffices). Every regular bipartite integer matrix decomposes into perfect matchings by Hall's theorem and induction, yielding a signed sum of 4k permutation matrices. Reducing modulo 3 proves the theorem.

## 6. Checks and limits

[Lean arithmetic](../sims/SinglePositive40.lean) checks the unbounded scalar margin, singleton/pair transfer, quota inequalities, negative-flow cap, B quota and row/column completion masses. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, 18 named axiom reports, only propext, Classical.choice, Quot.sound. The polytope rounding, flow integrality, and matching decomposition are rigorous prose, not full Lean formalization.

[Exact-output diagnostic](../sims/single_positive_40.py) uses SciPy MILP solely to find availability subsets and NetworkX integral maxflow. It checks the integer subset quotas, final congruences, all line sums and positive masses exactly. Local run --cases 80 --max-k 35 with default seed 121240: 80 PASS, all beyond h<=k-1, 63 at the new integer boundary, exceptional group counts 0:15, 1:17, 2:16, >=3:32, 5976 exact rational scalar checks. The analytic proof does not depend on the solver.

The gap in the unrestricted nonzero-residue diameter remains: templates with h>floor((2n-10)/5) and larger positive supports are not settled. This proof advances a distinct companion bound; no new verified-original count. Independent review requested.
