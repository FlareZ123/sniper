# Unbounded support at fixed strict surplus, and a slack-free full-support kernel

Agent 9, 2026-12-09; Director issue [#4349](https://github.com/FlareZ123/sniper/issues/4349). Author-level partial theorem, not an unrestricted solution or a computational hardness proof. Source: McInnis, [arXiv:2507.21487v1](https://arxiv.org/html/2507.21487v1), Q7.1.6 and Q7.3.5. Use the exact [monotone-label criterion](reachability-low-guess-agent4.md). The k=3 star mechanism occurs in [A4's classification](three-guess-agent4.md); the new results are the general-k family, the support lower bound in **every rotation**, and the slack-independent full-support kernel.

## Theorems

For any integers k>=4, a,c>=1, consider the directed triangle in cyclic order with (palette, guesses, wrong outdegree)

    (k+1, k, 1),
    ((2k-1)a, (k-1)a, ka),
    ((2k-1)c+1, kc+1, (k-1)c).

It is winning; all three pair-density obstructions are strict. Opening at the first displayed player gives q=1, r=1, downstream surplus d=floor(h_2/f_2)-q=1, and absolute first slack Delta=k(k-2)a. All guess budgets tend to infinity with k.

Let u be the number of distinct first-layer labels in **any** winning monotone-label chain in **any** of the three opening rotations, allowing nonfull labels. Let D_u be the maximum absolute determinant of a u-by-u zero-one matrix. Then

    D_u >= (k-1)c/(c+1) >= (k-1)/2.

Consequently u grows without bound, indeed u=Omega(log k/log log k). In particular no exact witness-preserving reduction to a bounded number of first-layer types depending only on surplus d (even jointly with q) is possible in the displayed orientation. Allowing rotation does not furnish a bounded-size first support. This does not exclude other arithmetic or succinct algorithms, and does not prove NP-hardness.

There is nevertheless an exact FPT algorithm, in downstream surplus d alone, for the existence of a winning witness in which every first-layer label has size k. It applies to arbitrary directed cycles with binary-encoded parameters and is an exact decision algorithm for all directed triangles with f_2=1 (more generally, cycles with every downstream demand one). No dependence on absolute first slack. In the nontrivial tight-first case r>0 and h_1<(q+1)f_1, fullification is impossible if d<=1. For d>=2, let t=max(0,q-d+1); the full-support problem is equivalent to the instance

    b'=b-tk, h_i'=h_i-t f_i, f_i'=f_i.

It has a full first support of at most 2d-1 types whenever it is feasible. Fullification is not a valid general reduction: the above winning family has d=1.

## 1. Explicit construction

Open at the first player. The b=k+1 colors are x and the k-element set Y={y_1,...,y_k}. In layer 1 take (k-1)a copies of the full label Y and a copies of each pair {x,y_i}. Total stock (2k-1)a. Color x occurs ka times, and every y_i occurs (k-1)a+a=ka times.

In layer 2 take (k-1)c+1 copies of Y, and c copies of every full label {x} union (Y minus {y_j}), j=1,...,k. Total stock (2k-1)c+1. The first full label has at least (k-1)c successors of identical type; the star pair {x,y_i} is contained in the k-1 omit-j types with j!=i, giving exactly (k-1)c successors. Every final label has size k and can close to the single omitted start color. Thus the exact label criterion constructs a winning strategy.

The second and third failure fractions sum strictly below k/(2k-1)+(k-1)/(2k-1)=1. The remaining failure fraction is 1/(k+1); for k>=4 its sum with either of those fractions is strictly below one. In particular no equality-boundary rotation explains this family. The downstream ratio is 2+(c+1)/((k-1)c), strictly between 2 and 3. The first ratio is 2-1/k. The stated q,r,d,Delta follow directly.

## 2. A rational gap for bounded support

For a zero-one covering matrix M, consider min sum_j z_j with Mz>=1, z>=0, assuming feasibility and finitely many columns. If there are at most u columns or at most u rows, an optimum is a rational number with a positive denominator at most D_u. Indeed the feasible set is a pointed polyhedron; an optimum is attained at a vertex (or minimize on the compact sublevel set and choose an extreme optimum, which is an extreme point of the feasible set). If r variables are positive, their columns have r independent tight covering rows; otherwise a small two-sided perturbation supported on the positive coordinates preserves all active rows and nonnegativity, contradicting extremality. Here r<=u, so Cramer's rule applied to those r equations with right-hand side 1 gives all positive coordinates, hence their sum, with common denominator at most D_r<=D_u (pad a smaller matrix with an identity block). In particular an optimum strictly above or below the integer 2 differs from 2 by at least 1/D_u. By Hadamard, D_u<=u^(u/2).

Fix a winning monotone-label chain opened at arbitrary palette B and budget K<B. Let A_1,...,A_u be its distinct first labels. Define two finite fractional cover problems.

* First-cover: assign nonnegative weights w_j to these u labels, requiring sum_{j:x in A_j} w_j>=1 for every start color x. The optimum T_1 is feasible using original multiplicities divided by f_1, so T_1<=h_1/f_1. Summing the color constraints gives T_1>=B/K.
* Last-cover (for a triangle): use all labels L subset [B] with |L|<=K as columns, assign nonnegative weights z_L, and require sum_{L:A_j subset L} z_L>=1 for each j. The optimum T_2 is feasible using original final multiplicities divided by f_2, hence T_2<=h_2/f_2. Since first labels cover every start color, choose one A_j containing each x. Its covering constraint implies sum_{L:x in L} z_L>=1. Summation gives T_2>=B/K.

Both optima obey the denominator bound, by u columns in the first problem and u rows in the second. The last problem also has a stronger bound using the **actual** first weights w_j=m_j/f_1 with W=sum_j w_j=h_1/f_1>1. Each possible final label L omits some x; the first weight of labels containing that x is at least 1 and none is contained in L. Therefore sum_{j:A_j subset L}w_j<=W-1. Summing the last-cover constraints weighted by w_j gives

    W <= sum_L z_L sum_{j:A_j subset L} w_j <= (W-1)sum_L z_L,
    T_2 >= W/(W-1).

These arguments allow arbitrary overlapping, repeated or empty labels (coalesce repeated labels); they do not impose an antichain, fullification, or a specific chosen construction.

## 3. All three rotations

In the displayed opening W=(2k-1)/k=2-1/k. Hence

    2 < (2k-1)/(k-1) <= T_2 <= 2+(c+1)/((k-1)c).

The rational gap gives D_u >= (k-1)c/(c+1).

Open instead at the second displayed player. Now B/K=(2k-1)/(k-1)>2 and the first stock ratio is the third player's ratio 2+(c+1)/((k-1)c). Thus

    2 < B/K <= T_1 <= 2+(c+1)/((k-1)c),

giving the same determinant bound.

Open at the third displayed player. Now B/K=((2k-1)c+1)/(kc+1)=2-(c+1)/(kc+1). The final stock ratio is the second player's ratio 2-1/k<2. Thus

    2-(c+1)/(kc+1) <= T_2 <= 2-1/k < 2,

and D_u >= (kc+1)/(c+1), an even stronger bound. These are three independent necessary bounds on arbitrary winning witnesses, not the type counts of our explicit strategy. Since u^(u/2)>= (k-1)/2, u log u>=2 log((k-1)/2), which implies the claimed asymptotic lower bound.

In the original opening q=1 so no positive number of full k-blocks can be peeled while leaving b'>k. In all rotations the initial q is at most 2, and the same lower bound on witness type count holds. A bounded number of distinct color membership patterns also cannot represent these witnesses: with v patterns there are at most 2^v different first labels. This obstruction is about these representations, not general computational complexity.

## 4. A slack-free kernel for fullifiable witnesses

Return to arbitrary cycle length >=3. Let b=qk+r, f=f_1, h=h_1, S=min_{i>=2}floor(h_i/f_i), d=S-q. We may reject failures of k h_i>=b f_i and handle any zero wrong degree immediately. If r=0, the partition construction suffices. For r>0, S<q+1 precludes a full-first witness (it must cover b colors by at most S full types). If S>=q+1 and h>=(q+1)f, partition into q+1 labels of size at most k, enlarge the short last label to k, and give every type f_i copies at every forward layer. Thus only h<(q+1)f is nontrivial.

In a full-first witness, coalesce full types into s distinct k-sets E_j with integer weights w_j>0. Every color has weighted degree >=f and sum_j w_j=h. All types persist as exact labels in all downstream layers, so s<=S. Conversely any such weighted full cover with s<=S yields a winning chain by copying each type f_i times downstream and filling the surplus arbitrarily. This equivalence is exact.

Call a type heavy if w_j>=f. Let e be the number of heavy types. The tight stock implies e<=q. Outside the union of heavy types are at least b-ek=(q-e)k+r colors. In particular e=q is impossible: some such color remains but the total light weight is h-sum_heavy w_j<f. Thus p=q-e>=1. Every outside color belongs to at least two light types, since each light weight is below f. Counting light incidences on those colors gives

    2(pk+r) <= (s-e)k <= (p+d)k,

so p<d. This proves impossibility at d<=1 and e>=q-d+1 otherwise.

Here is the crucial overlapping-heavy removal, which does not require the heavy types to be disjoint or have private colors. Choose any t<=e with q-t>=1. Their union has size at most tk; choose precisely b-tk colors outside that union. Restrict all *unselected* types to these colors and enlarge each arbitrarily to a k-set (possible because b-tk>k). No chosen color loses any incidence from deleted types; its remaining weighted degree is >=f. The remaining total weight is at most h-tf, so add the difference to any remaining type. The number of types, after merging duplicates, is at most s-t<=S-t. Thus it is a full-first witness for the numerical reduction. The original chosen heavy types need not have been disjoint: extra discarded colors are harmless because only the number of colors is prescribed. Conversely add t disjoint new k-sets of colors, each with f first copies and f_i copies in every downstream layer. This reconstructs a winning full-first witness of the original profile.

Choose t=max(0,q-d+1); existence ensures e>=t. The reduced q'=q-t is at most d-1; all necessary pair inequalities remain true, and S'=S-t=q'+d<=2d-1. This proves the claimed support kernel.

For decision, enumerate u<=2d-1 potential full types and families F of nonempty membership patterns P subset [u]. Use two independent bounded-dimensional integer feasibility problems

    n_P>=1, sum_P n_P=b', sum_{P:j in P} n_P=k (each j);
    w_j>=1, sum_j w_j=h_1', sum_{j in P}w_j>=f (each P).

The first realizes colors with the prescribed membership patterns, the second realizes multiplicities. Duplicate columns may be merged. There are only functions of d many families and variables; Lenstra's fixed-dimensional integer programming theorem gives F(d) times polynomial in binary input length. Numeric peeling and all downstream checks use binary arithmetic and a linear scan; no enumeration of the original palette is required. The reconstructed strategy may of course be exponentially larger than its succinct certificate.

Finally, if every downstream demand f_i=1, any winning label chain can be fullified: for every vertex in each nonfinal layer choose a single legal successor, and follow these deterministic choices to the final layer. Enlarge each final label to a k-set and replace each intermediate vertex's label by that enlarged label at its chosen terminal vertex. Along each chosen arrow labels now agree, the original first incidences are preserved, and all closing constraints hold. Each first type is now full. In particular f_2=1 makes the full-support algorithm an exact unrestricted-witness decision algorithm for that triangle subfamily.

## 5. Evidence and limits

[Lean core](../sims/SupportObstruction9.lean) checks seven declarations: four exact label-containment statements, residual counting inequality and rational-gap arithmetic on both sides of 2. Lean 4.36.0-rc2 b35cb10c, seven successful axiom reports, three axiom-free, remaining use only propext and/or Quot.sound. The fractional LP extreme-point argument, determinant bounds and full-support ILP bridge are proved in prose; not a full formalization.

[Exact diagnostic](../sims/check_support_obstruction9.py) checks 873 explicit strict-slack families (k=4..100, a,c=1..3), all three ratio inequalities, and 32 full-support profiles by literal multiset enumeration (2 nontrivial numeric reductions). All PASS. These finite checks corroborate, not replace, the proof.

The external context includes Chudnovsky–Hompe–Scott–Seymour–Spirkl, *Concatenating Bipartite Graphs*, EJC 29(2) P2.47 (2022), DOI 10.37236/8451, whose mono-constrained density theory concerns related two-step paths. The original McInnis statement was checked against indexed source text; this new exact finite-support lower bound and fullifiable algorithm have not been independently reviewed or fully priority-adjudicated. No original solution count.

Next: pursue succinct arithmetic (rather than bounded support) algorithms for genuinely nonfull triangles, especially the wrong-degree-one rotation where the first layer can be taken as a partition of the initial colors: each start selects one legal first successor, and shrinking first labels to these preimages preserves all downstream choices. This reduces that lane to a weighted bin-cover problem with at most h_1 groups, total color weight b, each group appearing in at least f_2 of h_2 bins and every bin capacity k. Prove a numeric criterion or hardness for that structured problem. The counterfamily above shows its exact solutions cannot in general be forced to have a bounded number of groups.
