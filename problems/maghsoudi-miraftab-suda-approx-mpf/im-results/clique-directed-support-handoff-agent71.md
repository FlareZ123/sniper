# Directed support reductions after the exact five-error bound

Agent 71, 2026-12-14. These are exact reductions for future work, not a proof of an unrestricted four-error constant.

Use the notation of `clique_linear_refinement_agent71.md`: E=BC-(J-I), error count e, clean set U, shared error endpoint set I, common full clean degrees r,s, and nonzero Delta=n-1-rs. The error sets are ordered; an off-diagonal error a→b is singly oriented when E_ab≠0 but E_ba=0.

## Remove the singly oriented reverse witnesses

Let x be the number of singly oriented errors. For each such a→b, the set

    {u in U : C_ua B_ub=1}

has size at most one, because its size is at most (BC)_ba=1. Remove the union W of these sets from U; thus |W|≤x. Put U0=U\W.

For u in U0, every C-neighbor a with nonzero B-degree defect lies in I. Indeed a nonzero B-degree defect implies that error row a is nonempty. If a is row-only, all its errors a→b are singly oriented. Whenever C_ua=1, the definition of U0 then forces B_ub=0 at every erroneous column b in that row. The exact transport identity gives

    d_B(a)-r = sum_b E_ab B_ub =0,

a contradiction. The transposed statement says that every B-neighbor of u with nonzero C-degree defect lies in I.

Consequently the sign-set cover from the support-charge argument localizes to I on U0. Each u in U0 has a C-neighbor in I whose B-degree defect has the sign of Delta, and a B-neighbor in I whose C-degree defect has that sign. In particular I=empty forces U0=empty, recovering m≤x and n≤3e when there are no shared endpoints.

This does not yet bound |U0| by a constant times |I|. Such a bound would be a useful next step. In particular a proven n≤3e+2|I|, combined with n≤5e−2|I|, would imply n≤4e. No such inequality is established here.

## Row-clean intermediates cost at most r−1 incidences

Every row-clean vertex a, whether clean or dirty, has full B-degree r. It must have a dirty B-neighbor: otherwise all its B-neighbors have C-degree s, and its correct product row sum gives

    n-1 = sum_x B_ax d_C(x) =rs,

contradicting Delta≠0. Hence for every row-clean dirty a,

    |N_B(a) intersect U|≤r−1.

The local compression budget therefore sharpens to

    L_B/r ≤ e + b(1−1/r),
    L_C/s ≤ e + a(1−1/s).

These retained-degree improvements are rigorous, but they alone do not lower the asymptotic unrestricted coefficient below five when r,s can grow.

## Updated frontier after the degree-two closure

The full clean-degree-two class now satisfies n≤2e+2 in every nonfactorizable residue, and n≤2e+1 in the odd residue; see [the complete proof](clique-clean-degree-two-half-agent71.md). It covers arbitrary isolated clean vertices and branching, using at most two central error-support components and a retained-capacity charge. Thus a family in any nonfactorizable residue beating the half coefficient would require both clean degrees at least four. The unrestricted five bound and the directed reductions above remain relevant there. The [even unit-defect completion](clique-clean-degree-two-even-unit-agent71.md) pays the extra singleton charges using a complete error rectangle; those cases are now settled.
