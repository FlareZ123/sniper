# Peak receiver Hall defects and AA loop pressure

Agent 101, 2026-12-14, Director issue #5356. **Author-level structural theorem.** A family of peak mixed receivers must provide distinct physical rows for the preferred AA loops of its colours. A Hall defect costs at least one unit of the joint AA/mixed slack per unmatched colour. This adds to the basic restoration bound; the version omitting the star also adds to the strengthened star-cap bound. The theorem applies beyond the three-restoration stratum, which is now separately [excluded completely](three-restoration-reduction-agent101.md). The forest C=2 branch remains open and the minimum-order interval is unchanged.

## 1. Quantities and reserved resources

Use the literal eleven-row, eight-colour setting of [the restoration theorem](restoration-rank-agent101.md). Write d for the symmetric AA degree array, u for the mixed histogram, H=d+u, and r_z(x) for the zero-based rank of physical row x in decreasing H_xz order. Let

    U_z(j)={x:u_xz>=j},
    B_z(j)=sum_{x in U_z(j)} r_z(x)-binom(|U_z(j)|,2).

The exact resource identity is

    P+X=sum_z [A_z+sum_{j>=1}B_z(j)],                    (1)

where A_z is the sum of selected positive AA slot costs and omitted negative AA slot magnitudes. An omitted loop at rank r has magnitude (1-r)_+. Put

    p_z=|U_z(1)|,
    f_z=|{x:u_xz=0,d_xz>0}|,
    Phi=sum_z [f_z(p_z-5)+binom(f_z,2)].                 (2)

The proof of P+X>=Phi spends only selected-positive AA costs and the first mixed layer B_z(1). Every omitted-negative loop and every layer B_z(j), j>=2, remains available.

Call a colour active here if m_z=max_x u_xz>=2. Its **peak receiver set** is

    V_z={x:u_xz=m_z}=U_z(m_z).                           (3)

It is a nonempty higher mixed layer. More generally, all the statements below work with any one chosen nonempty higher layer for each participating colour. Choosing the highest layer gives the smallest allowed row set and hence the strongest Hall defect from this construction.

## 2. A flexible loop request

For a participating colour z, reserve the layer B_z(m_z) and the omitted-negative loop penalties at rows in V_z. Define its reserved cost

    R_z=B_z(m_z)
        +sum_{x in V_z, AA(x,x)!=z}(1-r_z(x))_+.         (4)

**Lemma 1.** If no row in V_z has AA loop colour z, then R_z>=1. Always R_z>=0.

**Proof.** Let t=|V_z|. If colour-z rank zero lies in V_z, its absent loop contributes one. If it does not, V_z occupies t distinct positive ranks, so

    B_z(m_z)>=1+2+...+t-binom(t,2)=t>=1.

Every other reserved term is nonnegative. QED.

The unit coefficient is sharp. For a failed request, R_z=1 holds only in one of two ways: V_z is an initial rank segment containing rank zero, or V_z consists solely of the row at rank one. Conversely these rank configurations give R_z=1 when all the requested loops are absent. If R_z=0, V_z is an initial rank segment and the rank-zero row has AA loop colour z.

## 3. Hall defect bound

Let Z be any set of participating colours. Make the bipartite graph with colour vertices z in Z, row vertices x, and an edge z--x whenever x belongs to V_z. Let nu(Z) be the size of a maximum matching and

    delta(Z)=|Z|-nu(Z).

**Theorem 2.**

    P+X>=Phi+delta(Z).                                  (5)

**Proof.** Call a colour successful if some row in V_z actually has AA loop colour z. For each successful colour, choose one such row. Different colours must choose different rows because a physical AA loop has exactly one colour. These choices form a matching, so at most nu(Z) colours are successful. At least delta(Z) fail, and Lemma 1 gives

    sum_{z in Z} R_z>=delta(Z).

The reserved resources in (4) are disjoint between colours and disjoint from the restoration resources. Adding the two valid lower bounds proves (5). QED.

Equivalently, Hall's theorem identifies

    delta(Z)=max_{W subset Z} (|W|-|union_{z in W}V_z|).

Thus (5) is a directly checkable constraint on u and the restoration counts. At M=309 it yields

    C+D+Phi+delta(Z)<=12.                               (6)

This theorem is an alternative use of higher mixed layers and omitted loops. Its delta term must not automatically be added to the request pressure T(u) in [the physical-cell request theorem](receiver-request-pressure-agent101.md): those proofs may reserve the same layer or the same omitted loop.

## 4. Safe addition to the star-cap bound

Let the star colour be 0, and set

    sigma=max_x u_x0-1,
    delta_* = delta({z!=0:max_x u_xz>=2}).

The strengthened restoration theorem proves P+X>=Phi+f_0+sigma. Its extra f_0+sigma charge uses only colour-0 resources and losses in the colour-0 restoration argument. All nonstar reserved resources (4) remain available. Therefore:

**Corollary 3.**

    P+X>=Phi+f_0+sigma+delta_*,
    C+D+Phi+f_0+sigma+delta_*<=12  at M=309.             (7)

Only the star-exempt defect delta_* can be added in (7) without a further overlap analysis. A defect involving the star may spend resources already used to obtain sigma.

Any hypothetical three-restoration case in the C>=2 branch has scalar type C, C=2, Phi=9, e_0 in {1,2}, f_0=0, sigma=1 and D=0, by the strengthened restoration theorem. Equation (7) forces

    delta_*=0.                                         (8)

Hence the nonstar peak receiver sets have a system of distinct row representatives. In fact equality in (7) forces every reserved R_z to vanish: each nonstar peak set is an initial rank segment in its own colour, and its rank-zero row carries that colour's AA loop. These root rows are all distinct. Any mixed histogram violating (8) is therefore excluded from this three-restoration stratum, regardless of how its AA block is completed.

## 5. Exact computation in the forest C=2 normal form

At C=2 there are no rescues. Every active receiving colour has one or two groups; at most two colours have two groups. Each singleton receiver group corresponds to a positive k_xz=u_xz-1. Thus:

- An unsplit colour has one peak row.
- A split colour with unequal group sizes has one peak row, the larger receiver.
- A split colour with equal group sizes has its two receivers as its peak set.

The [cyclic C=2 exclusion](c2-cyclic-exclusion-agent101.md) leaves receiver forests. Form a graph on physical receiver rows by representing a two-row peak set as an edge, and represent a one-row peak set as a mark of its colour at that row. Deleting any omitted colours, including the star for delta_*, preserves the forest property. There are at most two edge colours.

**Proposition 4.** In a connected component of this graph, let ell be the number of mark colours, counted with multiplicity. Its contribution to the Hall defect is

    max(ell-1,0).                                      (9)

**Proof.** If the component has v rows, its tree has v-1 edge colours. With ell=0 these edge colours have distinct representatives: root the tree anywhere and assign each edge to its endpoint farther from the root. All v-1 colours are matched. With ell>=1, choose one marked row as root and assign its mark colour to that root, then assign each tree edge to its endpoint farther from the root. This matches v colours, the maximum possible on v rows. There are v-1+ell colours in all, so exactly ell-1 are unmatched. This includes isolated rows and repeated marks at one row. QED.

This detects conflicts that are invisible to individual same-row singleton requests. For example, a tied split colour joining two rows, each marked by a different unique-peak colour, produces three colour requests on two rows. Neither row has two marks, yet the component has defect one.

In every C=2 receiver forest, delta(Z)<=2. Indeed, with c active colours and s split colours there are c+s<=10 receiver groups. At least eight physical receiving rows are required by the default-row bound. Merging initially distinct group rows therefore makes at most mu=c+s-r<=2 identifications. Before these identifications, select one peak group for each participating colour; all representatives are distinct. Each identification loses at most one matching representative, giving delta(Z)<=mu. The sharper formula (9), rather than this bound, is used to calculate the actual defect.

For a hypothetical type-C three-restoration case, (8)--(9) say that every connected component of the **nonstar** peak forest would contain at most one mark. The complete finite continuation excludes all such cases. For the remaining branches, the general defect formula and inequality (7) supply a necessary restriction without asserting that any pattern satisfying it has an AA completion.

## 6. Reproduction and limits

The standard-library checker `verify_peak_hall_agent101.py` exhausts the nonempty rank subsets of {0,...,10} for Lemma 1 and its equality cases. Independently, it computes maximum matchings for every forest on at most five labelled rows and zero, one, or two mark colours at each row, and checks formula (9). It also includes explicit tied-receiver examples where Hall pressure is stronger than the direct same-row singleton count. These exact finite checks support the local arithmetic and matching formula; the mathematical resource-allocation proof is above.

This note neither reruns a support-family census nor claims to enumerate all forest AA completions. It provides a new joint condition that can be imposed on literal mixed histograms and their AA restorations. Author-team review and finite scalar checks are distinct from independent review or an end-to-end Lean proof.
