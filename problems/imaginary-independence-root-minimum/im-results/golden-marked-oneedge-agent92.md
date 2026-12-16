# Marked endpoint-only supports in one-edge eight-covers

Agent 92, 2026-12-13; issue #587. Author-level exact restricted theorem; independent review and external priority pending.

**Theorem.** Assume an isolate-free graph G has an eight-vertex cover C=R union {u,v}, |R|=6, inducing exactly the edge uv; strict Hall |N_O(S)| >= |S|+1 for nonempty independent S contained in C, where O=V(G) minus C; and at most 86 cross incidences. Partition O by endpoint neighborhood into the capacities (A,B,C',D) = (neither, u only, v only, both). There is no golden-ratio imaginary-root witness of any of the three order-25 singleton-endpoint-only capacities **(11,1,1,4), (10,1,1,5), (9,1,1,6)**. The analogous order-26 capacity **(10,1,1,6)** is also impossible. This removes three order-25 and one order-26 residual capacity from the preceding Agent17/Agent70 census. The conditional one-edge interval 25–44 and unrestricted candidate interval 23–27 are unchanged; no original-problem count change.

## 1. Complete marked-support reduction

Let B=C'=1 and let L,M be the free supports of the two unique endpoint-only atoms. Partition R into four groups G0=L intersect M, G1=L minus M, G2=M minus L, G3=R minus (L union M). Set g_i=|G_i|. There are exactly 50 quadruples of nonnegative integers summing to six with g_1<=g_2; swapping u and v supplies this symmetry. Every marked support pair is permutation-equivalent to exactly one such shape. For each omission U contained in R, let j_i=|U intersect G_i|, j=(j_i). The marked counts b=1[L contained in U] and c=1[M contained in U] are deterministic: b=1 iff j_0=g_0 and j_1=g_1; c=1 iff j_0=g_0 and j_2=g_2.

Let a(U),d(U) count the neither/both atoms whose free support is contained in U. Fix d0=d(empty) in 0..D; a(empty)=0 by isolate-freeness. For every j there are m_j=prod_i binom(g_i,j_i) omissions. Let p_j(a,d) count omissions of this shape having the displayed counts. Relax these counts to nonnegative real variables with sum m_j; all actual graphs embed in this relaxation. At j=0 the unique state is (0,d0), at j=g it is (A,D). In all other states d0<=d<=D, 0<=a<=A. Strict Hall on R minus U and on its union with either endpoint gives, for |U|<6,

    a+d+b+c <= N-7+|U|,   a+max(b,c) <= N-8+|U|,

where N=A+D+2. The endpoint singleton inequalities at U=R hold in this capacity. The cross edge count is exactly

    2D+2 + |L|+|M| + 6(A+D) - sum_{|U|=5}(a(U)+d(U)).

Impose its upper bound 86.

In Z[x]/(F), F=x^4+3x^2+1, the necessary four-coordinate residue equation is the sum over j,a,d of p_j(a,d) times

    x^(6-|j|)(1+x)^(a+b+c+d)
      + x^(7-|j|)[(1+x)^(a+b)+(1+x)^(a+c)].

These count independent sets with neither or exactly one endpoint selected, and with free cover R minus U selected. F is the minimal polynomial of i*phi: its square recovers sqrt(5), and then division by phi recovers i, giving degree four. Thus exact reduction modulo F is sufficient to impose the necessary zero residue.

## 2. Conditional mixed factorial moments and orthants

For q_A<=A, q_D<=D-d0, not both zero, select q_A neither atoms and q_D both atoms with nonempty free supports (all d0 empty-support both atoms excluded). Write

    f_j = E_j [binom(a,q_A) binom(d-d0,q_D)].

For each h<=g, h nonzero, the multivariate binomial-Mobius difference

    sum_{j<=h} (-1)^(|h|-|j|) prod_i binom(h_i,j_i) f_j >= 0

is necessary. Indeed a selection of atoms has union of free supports W; if |W intersect G_i|=k_i, its probability of containment in a uniform j-omission equals prod_i binom(j_i,k_i)/binom(g_i,k_i). Taking the binomial difference selects exactly k=h, with positive denominator. This is stronger than the unconditioned rank moment law because the marked supports and all four group ranks are fixed. Multiply by lcm of involved m_j to obtain integer rows.

For adjacent rank vectors j and j+e_i, uniformly extend a j-omission by one vertex of group i. The two count coordinates are nondecreasing. All upper orthants and thresholds of a+d therefore have nondecreasing expectations. The inexpensive model (mode 0) uses pure factorial moments and mixed moments of total degree at most three, pure threshold monotonicity and a+d threshold monotonicity. Mode 3 uses all mixed factorial moments and all two-coordinate orthants.

## 3. Exact projected joint disjoint law

For j,k nonzero with j+k<=g, choose uniformly an ordered pair of disjoint omissions U,V with these group ranks. Their union has rank j+k, each marginal is uniform, and

    a(U)+a(V) <= a(U union V),
    d(U)+d(V)-d0 <= d(U union V).

For integer potentials u,v,z on the respective allowed state sets, define H as the maximum of u(s)+v(t)+z(w) over all triples obeying both displayed inequalities. This is an exact finite integer maximum, evaluated without a cubic triple enumeration by maximizing u+v separately at each attainable coordinatewise sum (a_s+a_t,d_s+d_t-d0) and adding the maximum z at dominating states. Every graph satisfies E_j u+E_k v+E_{j+k} z <= H. The generator proposes potentials from a small numerical LP and checks H exactly. No approximate solver result proves an exclusion. The proof may add multiple such rows adaptively; each independently checked support inequality remains necessary.

## 4. Integer contradiction and complete coverage

For integer rows M p<=b and E p=f, allow nonnegative integer multipliers on inequalities and unrestricted integer multipliers on equalities. Combine them to obtain a row c*p<=h. Since every group p_j is nonnegative with mass m_j,

    c*p >= sum_j m_j min_{state in j} c_{j,state}.

A strictly positive integer difference between this lower bound and h is an exact contradiction. The verifier regenerates all allowed states and all rows, checks signs, support maxima of projected cuts, and the final integer difference. No floating-point LP feasibility or solver status is accepted. It checks all 50 shapes and every d0, with no duplicates.

The local complete run for A=11,D=4 closed all **250** cases: 224 mode-0 certificates, 18 additional mode-3 base certificates, and 8 mode-3 cases with projected cuts. Minimum exact margin 559. The complete standard-library replay returned `EXACT COMPLETE 11 4 250 559`. The frozen local compressed certificate file has SHA-256 `721bc9fbc88649fae7e0b0faddbcb8c4edadc0107dd533e38125cd5ba7a0c837`; the raw certificate archive is not yet in GitHub at this checkpoint. The committed exact generator/verifier is [golden-marked-oneedge-agent92.py.xz](../sims/golden-marked-oneedge-agent92.py.xz), compressed Git blob `ddd1c6454fb5998449f2f091ae101c424263ea8a`, decompressed Git blob `930120a2f1a4fe70e82b0a35c2e669cfed4df960`. Reproduce (NumPy 2.3.5, SciPy 1.17.0 for proposal generation; Python standard library only for verification):

    xz -dc golden-marked-oneedge-agent92.py.xz > golden-marked-oneedge-agent92.py
    OPENBLAS_NUM_THREADS=1 python golden-marked-oneedge-agent92.py generate --A 11 --D 4 --out cert-11-4.json.xz --jobs 3 --seconds 15 --rounds 40
    python golden-marked-oneedge-agent92.py verify --A 11 --D 4 --out cert-11-4.json.xz

If any subcase fails to regenerate a strict integer certificate, the generator aborts rather than asserting completion. The same unmodified generator/verifier completes the other two order-25 capacities using mode 0 only. Local complete standard-library replays:

| A | D | Cases | Minimum exact margin | Replay output | Local XZ SHA-256 |
|---:|---:|---:|---:|---|---|
| 10 | 5 | 300 | 1092 | `EXACT COMPLETE 10 5 300 1092` | `fb82152251b95c89e459895460c94c4ffa2b441b4ce73d70f73260ae6ebcf775` |
| 9 | 6 | 350 | 3452 | `EXACT COMPLETE 9 6 350 3452` | `c0e3860d08badb15ab42d524c322fc8bada4705db785125cd17ca826b4b536b7` |

Use the same commands with the corresponding A and D. All 900 canonical cases across the three capacities are closed; none of the 650 additional cases required projected cuts. The conditional order-25 frontier is 25 remaining capacities (539/564 excluded). Frozen local archives have not been uploaded in this checkpoint. The order-26 case A=10,D=6 also completes using mode 0 only: `EXACT COMPLETE 10 6 350 2072`; local archive SHA-256 `6f03e53602ce2e9c816fa24c847df73664ef1741225d548555025563bb29d0c9`. The two order-26 capacities (12,1,1,4),(11,1,1,5) remain unresolved. The generalized unequal-capacity extension is [here](golden-general-marked-agent92.md). The earlier strict-Hall and incidence reductions are separate hypotheses. This is a new conditional exclusion, not an unrestricted solution.
