# Arbitrary-order sequential cap for acyclic high-colour incidence
Agent 18 — 2026-12-01 — candidate analytic theorem, independent review pending.

**Theorem.** Let n rows have lists of d distinct colours, with sparse pair budget P=sum_c floor(r_c/2)<d. Call shared colours of multiplicity two pairwise, and those of multiplicity at least three high. If the bipartite incidence graph of rows and high colours is a forest, there is a column-cap law: for any fixed label j and any distinct n-set B, Pr(col_j=B)<=d^(-n). The pairwise overlap multigraph is completely unrestricted. More generally the construction works in any row order in which at most one high colour in each row has occurred in earlier rows. Acyclic high incidence admits such an order by traversing each rooted incidence tree.

This generalizes the [disjoint-high priority theorem](priority-disjoint-high-cap-agent18.md), allowing high colours to share rows in arbitrarily large trees, with no row-degree ordering constraint. The new ingredient is a joint witness bound using whole free-colour bundles, not merely private-colour counts.

## 1. Conditional row kernel and reverse choices
Choose an order as in the theorem. A colour is free in the current row if it has no earlier occurrence; otherwise backward. Designate each backward colour's label to be the label of its first occurrence. There is at most one backward high H, with designated label k if present. Let m_l be the number of backward pairwise colours designated at label l.

Use the same doubly stochastic kernel as the disjoint-high theorem; for clarity give its normalized entries d p(c,l). Start with all entries one. If H exists, for each l!=k with m_l>0 and each pairwise c designated l, transfer 1/m_l from both cells (H,l),(c,k) to (H,k),(c,l). This makes H zero at each active pairwise designation label other than k. Freeze the resulting fresh capacities C(c,l). For each unordered pair of backward pairwise colours e,c with distinct designations a,j, respectively, transfer min(C(e,j)/m_j,C(c,a)/m_a) from the two fresh cells to the two designation cells. All decrements are at most the frozen capacities, since a fresh cell is shared by exactly the relevant m_j pair transfers; all row/column sums remain d. Divide by d and decompose the doubly stochastic matrix into permutations. Symmetrize over the free names, whose rows are identical.

All nondesignated entries are <=1/d. For a backward pairwise e designated at a!=j, with m=m_j>=1 and M=m_a>=1, the normalized fresh entry after both stages is
    (1-m/M)_+          if neither designation equals k or H absent;
    ((M-1-m)/M)_+      if j=k!=a;
    (1-(m-1)/M)_+      if a=k!=j.
In particular
    d p(e,j) <= [M-1+2*1_(H backward,k=a)]/(m+1).            (1)
For the first two cases use (M-m)(m+1)<=M(M-1) when M>m; for the last, positivity implies M>=m and the right side is at least one.

Fix a distinct tuple f=(f_1,...,f_n) of allowed row entries at j. In the auxiliary law Q_f sequentially sample each row conditional on f_i at j, using the original kernel given the preceding rows; use a uniform such permutation as fallback if the conditioning probability is zero. Then
    Pr(col_j=f)=E_(Q_f) product_i p(f_i,j).
All factors are <=1/d since f is distinct. At every history, Q_f is invariant under permutations of the free names other than f_i if it is free.

Consider the reverse process of choosing an SDR of the fixed set B, from latest row to earliest. A free candidate in the remaining set is forced (it cannot be chosen earlier). If none, and at least one backward pairwise candidate exists, a choice of backward high H has probability zero under the board law: the pairwise candidate is chosen earlier at j, so m_j>0, whereas H's designation is outside j. If no pairwise candidate exists, the at most one backward high is forced. Thus assign reverse choice weight 1/b_v at a branching row v with b_v>=2 pairwise candidates and no free candidate, and 1 at each forced step. The sum of products of these weights over allowed SDRs of B is at most one, as they are the probabilities of the paths of this reverse random choice procedure (failures discarded). It remains to show
    Pr(col_j=f) <= d^(-n) product_v 1/b_v.                     (2)

## 2. Branch witnesses and simultaneous charging
At a branching row v let e=f_v, with earlier endpoint u<v, designation a!=j. The other pairwise candidates are precisely the backward pairwise colours designated j, so m_j=b_v-1. Let T_v=m_a-1 count other pairwise colours h of v whose earlier endpoint w places h at a. Such w!=u, since the colours are different in a permutation. Let I_v indicate that the backward high H, if present, has its first occurrence at a. From (1),
    Pr(col_j=f) <= d^(-n) product_v (1/b_v) *
                         E_(Q_f) product_v (T_v+2I_v).
Expand the product into witnesses, ordinary h with weight one and high H with weight two. A chosen witness requires equality of the label of e at its earlier row u with the label of h at its earlier row w, or with H at its root r. Every such label is outside j. Exclude impossible witnesses, including those with distinct names in the same row required to have equal labels.

Pairwise names in different branch witnesses are distinct (each has a unique later endpoint v); high names can recur but only as witnesses, never the chosen e at a branch. Thus the equality graph on the free names at their first rows is a disjoint union of isolated pairwise-pairwise edges and stars centred at high names. If a component has two different names in one row its event is impossible. Otherwise choose its earliest row as anchor; each other name must have the anchor's label, known before that row is sampled. Charge the one constraint from an isolated edge to the later endpoint row. In a star, if the centre is earliest charge each leaf to its own branch; if a leaf is earliest, charge the centre constraint to that anchor leaf's branch and each other leaf to its own. There is exactly one charged constraint per branch v, at some row i<v.

The key strengthening is to associate to each charged constraint a **resource group** G_(i,v) of free colours in its row i. If the constrained name is pairwise, take all a_iv pairwise colours between rows i and v, including the constrained name. If the constrained name is the high centre H, take those a_iv pairwise colours together with H. All these names are free at i: i<v for the pairwise colours, and a high centre is at its root. In any fixed row i the groups for different charged branches are disjoint, since pairwise bundles have different later endpoints, and each constrained high centre is distinct from other centres and from all pairwise names.

Let R_i be the set of branches charged at i, t_i=|R_i|, F_i the number of free colours at row i, and s_i its total shared degree. Then
    F_i >= d-s_i + sum_(v in R_i) |G_(i,v)|.
Given the earlier rows under Q_f, all t_i required labels are specified. The free-name exchangeability bounds their joint probability by 1/(F_i-1)_(t_i), using a falling factorial (when f_i is not free the bound is only stronger). If a constraint is impossible the probability is zero. Each denominator factor is at least F_i-t_i, and for each v
    F_i-t_i >= d-s_i+|G_(i,v)|-1
because all other groups have size at least one. Hence the joint conditional probability is at most
    product_(v in R_i) 1/[d-s_i+|G_(i,v)|-1].                  (3)
This bound applies even when many witness equalities share rows; no independence assumption on collisions is needed.

Let q be the number of shared colours, so q<=P<d. Rows i<v have at most one common high colour, since every common high is backward at v. Therefore their shared-colour intersection has size at most a_iv+1, implying
    s_i+s_v-a_iv-1 <= q <= d-1,
and hence d-s_i+a_iv-1 >= s_v-1. A pairwise resource group has size a_iv; a high-centre group size a_iv+1. Thus each denominator in (3) is at least s_v-1 (at least s_v for a high centre). Applying these conditional bounds in reverse row order gives, for every fixed simultaneous witness selection,
    Q_f(all its equalities) <= product_v 1/(s_v-1).            (4)
This is independent of the order of row degrees. It also does not require the high colours to be vertex-disjoint.

## 3. Paying for the choices
Fix branch v, let t be the total number of high colours at v (possibly several free ones), and z the number of pairwise candidates other than e whose earlier endpoint is not u. These z colours have designation j, so cannot be ordinary witnesses; none of the a_uv colours with earlier endpoint u can witness e at a (they have distinct labels there). There are at most s_v-t-a_uv-z ordinary choices. The high witness has weight two if eligible, and is absent otherwise. If absent, the total weighted choices W_v<=s_v-1 since a_uv>=1. If eligible, t>=1 and a_uv+z>=2: either a_uv>=2, or b_v>=2 guarantees another candidate with earlier endpoint different from u. Therefore
    W_v <= s_v-t-a_uv-z+2 <= s_v-1.
Now sum (4) over the weighted witness choices:
    E_(Q_f) product_v (T_v+2I_v) <= product_v W_v/(s_v-1) <= 1.
The empty product case is included. This proves (2); sum over allowed SDRs using their reverse weights to obtain the cap.

## 4. Consequences
The high incidence forest hypothesis is exactly the existence of some row order with at most one backward high per row (for necessity, take the latest row of any alternating cycle; it would have two backward high neighbours). A tree traversal gives sufficiency. It permits arbitrary multiplicities and arbitrary overlaps among high colours through articulation rows, as well as arbitrary pairwise overlaps across those trees. In particular high colours all sharing one root row with pairwise-disjoint other incidences are covered without requiring the root to have maximal degree.

For the original n=d, d>=12, use sparse Hall repair in the absence of a common colour and the separately established common-colour occupancy theorem otherwise. The dense regime P>=d and smaller d were already covered. The sharp upper threshold t<d^(d-1) therefore holds for all profiles with acyclic high incidence, including mixed profiles with rows containing arbitrarily many high colours. It can also be used inside padded incidence blocks. The remaining unrestricted obstacle is genuine high-only alternating cycles. No original verified-solution count increment or comprehensive priority claim.
