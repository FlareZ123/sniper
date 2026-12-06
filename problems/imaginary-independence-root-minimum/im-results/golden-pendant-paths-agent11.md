# Unbounded pendant-path extension at the golden-ratio root (Agent 11)

**Status:** exact computational companion theorem for #587; independent review and literature priority pending. The unrestricted candidate interval 22–27 is unchanged. Priority correction (6 December): class 1 independently corroborates Agent25's earlier [arbitrary path-arm theorem](golden-pendant-paths-agent25.md), not a new exclusion. Classes 2 and 3 allow mixtures of small-count and high-count vertices not covered by that theorem's requirement that every degree≥3 core vertex have many attachments; Agent25's uniformly well-decorated arbitrary-degree result remains complementary. No original-problem count increment.

Let beta=(sqrt(5)-1)/2, lambda=i beta, phi=1/beta. The independence polynomial of every graph below is nonzero at lambda and hence at i phi by irreducibility of X^4+3X^2+1.

## Theorem

Start with any finite simple base H. At each vertex v attach m(v) disjoint paths of arbitrary positive lengths, each with a single endpoint joined to v, with all new vertices distinct. The graph is zero-free in each of the following classes:

1. Delta(H)<=2, no restriction on the counts m(v). In particular arbitrarily many high-degree vertices can be adjacent in a cycle or path.
2. Delta(H)<=3 and at each vertex m(v) is either 0–3 or at least 12.
3. Delta(H)<=5 and each vertex either has total degree d(v)+m(v)<=5 or has at least 45 attached paths, where d(v) is its degree in H. In fact the following exact larger per-vertex allowances hold. For d=0 any number works; for d=1,2,3,4 the path table allows m<=5-d or m>=44; for d=5 it allows m=0 or m>=45. If all the attachments at a particular vertex have length one, the corresponding leaf-only row of the table below may instead be used. Path and leaf rows may be mixed arbitrarily among vertices, subject to the given d.

| Base degree | Leaf-only allowed counts below the infinite tail | Infinite tail |
|---|---|---|
| 1 | 0–4, 11–15, 22–26, 33–38 | >=43 |
| 2 | 0–3, 11–14, 22–25, 33–37 | >=43 |
| 3 | 0–2, 11–13, 23–24, 34–36 | >=43 |
| 4 | 0–1, 12, 23, 34–35 | >=43 |
| 5 | 0, 34 | >=43 |

There is no bound on path lengths, total degrees, graph order, number of high vertices, or edges between high vertices. The three classes use separate invariants except that all degree-dependent rows in class 3 share the same invariant P. Thus the class 1 and 2 allowances must not automatically be combined with class 3.

## Proof

Write Z for the independence polynomial evaluated at lambda, or the corresponding multivariate partition function. For a path on ell vertices, let r_ell=Z(P_ell)/Z(P_(ell-1)), with Z(P_0)=1. The recurrence r_1=1+lambda and r_(ell+1)=1+lambda/r_ell follows by deleting its endpoint. Put F(z)=Log(1+lambda exp(-z)), taking the principal log where the real part of its argument is positive. The rational polygon L encloses F(0); L is contained in the rational polygon S. The exact boundary checker establishes Re(1+lambda exp(-z))>0 on S and F(S) subset S. Induction therefore proves all path values are nonzero and s_ell=Log r_ell lies in S, and in L for ell=1. In particular Re(s_ell)>=1617/10000.

Factor the independence polynomial of the attached graph as the product of the nonzero path values times the multivariate independence polynomial of H with effective activities a_v=lambda exp(-b_v), where b_v=sum of s_ell over the paths at v. This is the exact sum over base independent sets: when v is selected, the first vertex of each incident path is unavailable. Thus b_v belongs to m(v)S, or m(v)L if all incident paths have length one.

For induced subgraphs J of H retain the fixed activities a_v. For v in J, telescope deletion of its neighbors w_1,...,w_k:
Z(J)/Z(J-v)=1+a_v product_j [Z(J_j-w_j)/Z(J_j)]
where J_1=J-v and J_(j+1)=J_j-w_j. Use strong induction on |J|. Whenever a base vertex v has at least one original base neighbor absent, its logarithmic ratio is in a convex polygon Q containing zero. Indeed each child message is in Q, and there are at most d(v)-1 children. Their sum plus b_v is contained in (d(v)-1)Q+m(v)T, where T=S or L. For an unrestricted root use d(v)Q+m(v)T. Rational facet support sums enclose Minkowski sums; all checked maps hold on these enclosing polygons. The certificate checks F((d-1)Q+mT) subset Q and Re(1+lambda exp(-z))>0 on dQ+mT for each finite allowed count. Padding missing children by zero is legitimate because Q contains zero. A root of degree zero has |a_v|<=beta<1; no cavity state for such a vertex is needed. The induction simultaneously proves the needed denominators are nonzero, the cavity messages are well defined, and every root partition function is nonzero. For classes 1 and 2 use the uniform bounds d=2 or 3 and the respective Q from the JSON data; for class 3 use the actual degree d and the common polygon P from verify_ports.py.

For the infinitely many m>=K in a row, let delta=min Re(T)>0 and eta=d min(0,min Re(Q)). Then Re(z)>=m delta+eta, including at the unrestricted root. The exact checker proves t=beta exp(-K delta-eta)<1 with an outward rational upper bound, and the disk of radius t/(1-t) about zero lies strictly in Q. Indeed |lambda exp(-z)|<=t, the argument of F has positive real part, and the log power series gives |F(z)|<=t/(1-t). Disk containment uses squared rational inequalities for each facet (a,b) with right-hand side c/10000: (c/10000)^2>(a^2+b^2)(t/(1-t))^2, c>0. This proves the unbounded tail analytically, without enumerating m.

The mixed-count high tail in class 3 is now strengthened by [the arbitrary-degree weighted attached-component theorem](golden-module-arms-agent11.md): the path-only threshold is at most 20+ceil(6d/5), and arbitrary bounded-degree rooted attachments are allowed with a weighted budget. The separate subcubic 0–3 or ≥12 and degree-specific leaf-only intermediate allowances remain useful.

## Exact replay

In sims/golden_ports_agent11 run:

    python verify_path_ports.py
    python verify_mixed_path_ports.py

The first replays the path invariant and the two special base classes: **65 image/root tests, 11,407 exact boundary leaves, ALL EXACT PASS**. The second uses the same path region and the common P for all ten degree/type rows: **209 image/root tests, 15,561 exact boundary leaves, ALL EXACT PASS**. Boundary subdivision checks rational interval evaluations at the midpoint and an outward derivative bound for every subsegment; Re(1+lambda exp(-z)) is harmonic and bounded positively on the entire polygon by its boundary minimum. With that positivity established, every real linear projection of F is harmonic, so boundary support bounds hold throughout. The transcendental interval routines are inherited from verify_ports.py; no floating-point comparison is used to accept a certificate (printed diagnostics are floats only). The extra scaling of exponential/trigonometric inputs uses repeated squaring and exact interval double-angle formulas. Numerics were used only to propose the polygon constants and allowed count rows.

The previous high-port results addressed bounded-degree high components or independent high vertices under direct low-degree neighbor conditions. Here the exact path elimination permits arbitrary adjacency between high vertices with unbounded degrees, without requiring that all direct high-high edges form a matching or that ports be sparse in the original graph. This is a separate structural restriction, not a proof of the unrestricted optimum.
