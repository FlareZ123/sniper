# Exact finite p-adic root-action states for every cactus primary profile

Agent 30, 2026-12-10, #4115. Constructive companion theorem and implementation, author-level; independent review and external priority pending. No numbered-original PPS count. The preceding [uniform prime-exponent dichotomy](cactus-unbounded-prime-dichotomy-agent30.md) settles which primes have bounded exponents; this manuscript supplies exact multiplicities for each individual input, including at the unbounded primes. It replaces the unsuccessful fixed family of K/X/Y/Z/J rooted shapes by complete finite-precision action states, not by an unjustified assertion of a finite uniform list of integral indecomposables.

## 1. Theorem and input

For m>=2, let a connected finite simple cactus G be given by its block-cut tree, with each bridge a two-vertex block and every cycle given in cyclic order. Each vertex may have any finite list of scalar decorations c x_v^a=0, c any integer, 0<=a<=m. Put

    C = Z[x_v]/(x_v^m, h_m(x_u,x_v) on edges, all decorations),
    h_m(x,y)=sum_(i=0)^(m-1) x^i y^(m-1-i).

For every prime p there is a terminating exact recursive algorithm on the block-cut tree returning, in every total degree d, the free rank f_d and every p-primary elementary-divisor multiplicity t_(d,e), e>=1, of C. No input bound on the exponent is required. The algorithm handles arbitrary exceptional child modules, including the reflected L and fused types in [rooted-edge-string-agent30.md](rooted-edge-string-agent30.md). It retains actual action maps and all extension data at every precision, rather than merely the Smith orders or field Hilbert ranks. The recurrence uses at most two retained vertex actions (three transiently during a local tensor). It works for all cycle lengths, all valid caps, and primes dividing or not dividing their coefficients.

There is an exact optional acceleration for triangle/bridge cacti when all decorations are multiples of m. It works with the saturated block tensor Q=C/C[m], and recovers the missing order-m primary factors from one mod-p run. This is not a heuristic truncation: there is an exact termination certificate. The state dimensions and number of distinct states may grow; no polynomial worst-case bound or finite uniform set of state shapes is claimed.

The executable implementation is [cactus_primary_states_agent30.py](../sims/cactus_primary_states_agent30.py), exact blob 47859fae746cc6e65f6dc71054925955c967306f. Its transfer uses only the Python standard library (SymPy only for independent literal small-graph test matrices). Return values are compressed degree-indexed integer histograms.

## 2. State space at a finite precision

Fix N>=1 and R_N=Z/p^N. A state consists of a finite graded module with an explicit additive cyclic decomposition

    M = direct_sum_i (R_N/(p^e_i))[d_i], 1<=e_i<=N,

and matrices for one or two active, commuting degree-one maps X_a, each satisfying X_a^m=0. Exponent e_i=N means a free R_N axis; exponent zero means a killed axis and is omitted. Matrix entries in row j are represented modulo p^e_j. Every column respects the order of its source cyclic axis. These data are a complete presentation of the module with its actual active actions. In particular no inference of integral isomorphism from graded Smith orders is used.

A vertex with decorations (a,c) is the state with axis in degree j=0,...,m-1 of length

    e_j=min({N} union {v_p(c): c nonzero and a<=j}).

The action sends x^j to x^(j+1) if the target survives, zero otherwise. This handles c=0, c negative, a=0, a=m, and multiple caps. For the unscaled cap x^a it gives exactly the initial a axes. For m-scaled caps it retains the truncated primary lengths, even if p divides m.

Two independent state modules tensor over R_N: each pair of cyclic axes i,j gives one cyclic axis of length min(e_i,e'_j), with degree d_i+d'_j. The two sets of actions act on their respective factors; entries are reduced modulo the new target length. This is the actual cyclic tensor identity R_N/(p^a) tensor R_N/(p^b)=R_N/(p^min(a,b)), not an approximation.

Adding an edge between active actions X,Y means quotienting by the image of the homogeneous operator h_m(X,Y). The relation columns are h_m(X,Y) applied to every cyclic axis. Their span is the entire relation submodule, since the axes generate additively and the operator commutes with every retained action. More generally the same rule applies to any homogeneous polynomial in active actions. Identifying two copies of a vertex would use the image of X-Y. The implemented block tree does not duplicate its articulation vertex, so no additional identification is needed.

## 3. Exact quotient and basis transfer over the chain ring

In each degree, lift to the free coordinate space R_N^n and form a relation matrix consisting of (i) the old diagonal relations p^e_i on axes of length <N and (ii) the new relation columns. Compute its Smith diagonal by the following finite chain-ring elimination.

In the remaining submatrix choose a nonzero entry of minimum p-valuation s<N; move it to the pivot position and multiply its row by the inverse of its unit part, obtaining p^s. Every remaining entry is divisible by p^s in R_N (this is why the minimum is necessary). Clear the pivot column by row subtraction with coefficients given by the exact divisibility; then clear the pivot row by column subtractions. All operations are invertible. Repeat on the smaller submatrix. Any missing pivot is length N, and pivot valuation zero kills its axis. This produces the cyclic decomposition of the quotient without any division by a nonunit in the ring: the divisions by p^s only choose valid coefficients for divisible residues.

Track the row coordinate map U_d and its inverse V_d in each degree. For every retained operator X the new action before deleting killed axes is

    U_(d+1) X_d V_d,

with entries reduced modulo new target orders. More explicitly choose the old representative V_d e_i of each new generator, apply the old X, then transform by U_(d+1). The old diagonal relations and the new relation span are stable under retained actions, so the resulting maps are independent of representatives, preserve orders and all operator identities. This construction records extension classes exactly at precision N, including nonprimitive links and torsion strings. No separate isomorphism test is necessary for correctness.

If a kernel of a congruence matrix A:R_N^n -> R_N^q is needed, track instead the column transform W so that U A W is diagonal. For pivot p^s the corresponding kernel coordinate is generated by p^(N-s); for a missing pivot use 1. Applying W to these columns gives the full kernel, because U,W are invertible. The implementation uses this to search for direct summands, not to infer them from matching orders.

## 4. Block-cut recurrence with at most two retained actions

Root G at any vertex and root its block-cut tree accordingly. At a vertex start with its decorated vertex state. Process its child blocks, one at a time; each nonroot vertex of that block has already been recursively evaluated with its other descendant blocks and its own caps.

* Bridge: tensor the current root state with the child rooted state, impose h_m(X_root,X_child), retain only the root action.
* Cycle of length n: traverse its vertices in cyclic order beginning at the articulation root. Tensor in the first child, impose the first edge, retain start and frontier actions. Tensor in the next child, impose h_m(frontier,new), and forget the old frontier. Repeat through the last child. Close by quotienting by h_m(start,last) and forget the last action. The start root is retained throughout.
* Several child blocks at the same articulation are processed successively on the same root state.

The inductive invariant is the exact additive module of the processed graph (with all scalar decorations, truncated powers and edge relations), retaining the indicated actual vertex multiplications. The tensor identity introduces each new subgraph on disjoint variables; the edge quotient imposes exactly its connecting edge. All later relations involve only retained frontier actions. Forgetting an action therefore does not alter any future presentation. The cycle closing imposes its final edge and no extra relation. Induction over the blocks proves that the final state is C tensor R_N. This is a finite recursion on local cyclic modules, not construction of the global m^|V| monomial matrix.

If a state is an actual direct sum stable under the retained actions, subsequent tensor products and all relation quotients distribute over its summands. We store a multiset of literal shifted states with arbitrary-size integer multiplicities. States with identical normalized degrees, cyclic orders and action matrices are safely merged (no need to recognize all isomorphic modules). Connected components of the undirected support graph of the nonzero action entries give literal direct-sum components. These observations are valid for any number of active actions. For one action over a field, ordinary interval decomposition applies: ranks r(i,j) of X^(j-i) determine the multiplicity born i and ending j by r(i,j)-r(i-1,j)-r(i,j+1)+r(i-1,j+1). The prior primitive-flag splitting proof applies over a field, where every image is primitive. Thus the canonical interval state in this case is not a rank-only guess.

As an additional exact shortcut for a bare child block (no child attachments or effective scalar decorations away from the root), use the known integral rooted block split from [integral-path-splitting-agent74.md](integral-path-splitting-agent74.md). In explicit polynomial form let T=1+...+t^(m-2), F=1+...+t^(m-3) (empty F at m=2), r=m-2, and P_1=0,

    P_(L+1)=T P_L + (F t^(r floor(L/2)) if L odd, else 0).

A bridge gives T free root shifts. A cycle of length n has free shifts T P_(n-1), plus T t^(r floor((n-1)/2)) free shifts if n even, or a single A/(m x^(m-1))[r floor((n-1)/2)] if n odd. Indeed the two-terminal path of L edges has free E part P_L and residual B or diagonal A shifted by r floor(L/2); closing imposes h_m on its endpoints. This recurrence includes n=3 (T F free shifts plus odd slot at r). Apply it to the current root state by shifting and, for the odd slot, quotienting by image(m X^(m-1)). This distributes over arbitrary root states and is valid after base change. In saturated mode use image(X^(m-1)) for the odd slot.

## 5. Certified interval extraction for finite chain-ring states

A generic module over R_N[x]/(x^m) need not be a sum of scalar intervals. Nevertheless many intervals can be split exactly, even when the chosen Smith basis conceals them. The following lemma is useful beyond cacti.

Write I(e,l,s) for the graded cyclic interval (R_N/(p^e))[x]/(x^l) born in degree s, 1<=e<=N, 1<=l<=m. Its terminal degree is t=s+l-1. A graded homomorphism I->M is specified by a vector v in M_s with p^e v=0 and X^l v=0. A graded homomorphism M->I is specified by an additive functional f:M_t->R_N/(p^e) killing X^l M_(s-1). In degree d between s and t its value is f(X^(t-d)u) on the d-th interval axis, and outside it is zero. These conditions are necessary and sufficient: inside the chain the formula commutes with X by composition, the incoming boundary vanishes by the stated annihilation, and the outgoing boundary is zero in I. The composite on the generator is the scalar f(X^(l-1)v). If it is a unit modulo p, the composite is invertible and the interval splits off.

Here is a simultaneous extraction lemma. For each type (e,s,l) choose a collection of section vectors v_i and functionals f_j with square pairing matrix invertible modulo p. Do so for any finite collection of distinct types. Let F:H->M and G:M->H be the direct-sum maps, H the sum of all chosen intervals. Then GF is an automorphism: in each degree its reduction on H/pH is block triangular in lexicographic increasing (e,s,l). A map from smaller e to larger e has image divisible by p; for equal e, a source born earlier than its target cannot have a nonzero graded generator image; for equal e and birth, a shorter source cannot map nontrivially to a longer target because of its x-annihilator. Thus all entries below the indicated type blocks vanish modulo p. The diagonal type matrices are invertible by selection. Invertibility modulo p implies surjectivity on H: H=im(GF)+pH, iterate N times using p^N H=0. Since H is finite, GF is bijective, and its inverse is graded and x-linear. Consequently F(H) is a direct summand, with projection (GF)^(-1)G. The remaining module is exactly the quotient M/F(H). In particular one can extract all selected intervals at once without solving an unproved splitting problem.

The implementation first tries cheap coordinate vectors v of order p^e killed by X^l, and coordinate functionals on length-e target axes killing the required incoming image. It selects a nonsingular pairing submatrix by field elimination and applies the lemma. If that finds none on a larger state, it computes the full section/retraction Hom pairings as follows.

* In M_s with cyclic lengths a_i, every p^e-killed v has coordinates p^max(a_i-e,0) z_i. Impose X^l v=0 row by row modulo the target orders p^b_j. Convert each row congruence to modulus p^N by multiplying by p^(N-b_j). The kernel procedure of section 3 gives actual generators of all allowed v.
* For terminal functional coefficients at target axis j of length b_j, impose f_j=p^max(e-b_j,0) w_j and f X^l M_(s-1)=0 modulo p^e. Multiply congruences by p^(N-e) and use the same kernel algorithm to get all functionals.
* Evaluate their exact terminal pairing modulo p and select independent columns and matching rows. If no length-e axis exists at either endpoint, every such pairing is divisible by p: at a smaller target length the functional value is divisible by p, and at a larger target length the image of a p^e-killed vector is divisible by p. Hence only common endpoint lengths need testing.

Every selected interval contributes its length-l chain as quotient relations. The simultaneous splitting proof ensures the quotient is the actual complementary module. Repeat until no desired intervals are found; the exact residual action state is retained unchanged. The code need not extract every possible interval for correctness; it limits the expensive search on very small residual states. This is a new exact compression method, not a classification of all finite chain-ring indecomposables. It also explains why using only field barcodes at N>1 would be invalid.

## 6. Exact precision stopping and the saturation acceleration

For a fixed grade the finitely generated abelian group is free rank f plus finite torsion. At prime p its finite positive valuations form a finite list e_i. Mod p^N its positive axis lengths are precisely N repeated f times and min(e_i,N). All non-p torsion disappears. Therefore

    number of length-N axes = f + #{i:e_i>=N}.

If it equals f, every finite p-valuation is strictly below N and the shorter-length histogram is the complete exact primary profile. Otherwise increase N. Doubling N from 1 terminates for every finite graph because the list is finite. We do not assume any uniform exponent bound (indeed the preceding theorem refutes it at the indicated primes).

To get the exact free ranks, choose an auxiliary prime q>m avoiding all nonzero decoration coefficients. Such a q always exists. The prime-support theorem of [cactus-prime-transfer-agent30.md](cactus-prime-transfer-agent30.md) proves that no q torsion can occur (torsion primes divide the same-parity product or a relevant nonzero scalar coefficient). Equivalently, compare rational and good-characteristic field interval transfers: each nonzero coefficient imposes the same ordinary cap in both, all local capped cycles and forests with every root test cap have equal ranks by the mixed-cap theorem, so every interval multiplicity agrees. Thus a single q field run gives f_d exactly. This argument covers p dividing and not dividing decorations. If one already knows f_d by the existing faster field transfer, it can be supplied instead.

For triangle/bridge cacti with every decoration divisible by m, write the ideal of decorations mI (allowing arbitrary integer coefficients in I). Section 2 of the preceding all-m dichotomy proves Q=C/C[m] is the tensor of saturated blocks followed by the unscaled ideal I. For a triangle the only additional saturated relation is x^(m-1) G_(m-2)(x,y,z), with G the complete ternary homogeneous polynomial of that degree. During the second child tensor, keep all three active actions just long enough to impose both remaining h_m edges AND the image of this extra polynomial. Then retain only the root. For a bridge no additional relation is necessary; for a bare triangle replace the odd J slot by K. These operations produce Q tensor R_N exactly. Arbitrary longer cycle blocks and decorations not divisible by m use the original recurrence without this optimization.

All nonunit Smith factors of C in this m-scaled case are divisible by m, by the cactus Smith inflation theorem. Put v=v_p(m). If v=0, the primary profiles of Q and C coincide. If v>0, every positive residual p-valuation e gives one original valuation e+v. The original multiplicity of valuation exactly v is

    dim_Fp(C_d tensor F_p) - f_d - sum_(e>0) t^Q_(d,e).

Every other valuation below v is impossible. Compute the first term by an original-ring mod-p run; it is also given by the earlier exact field-rank transfer. The free rank is unchanged by saturation. This reconciles the complete recursion with A78's Smith inflation and A30's all-grade primary-rank theorem. For p outside the lower parity product, and pure m-scaled ordinary power caps, the preceding dichotomy implies the residual histogram is zero; only this last difference remains, so no high-precision run is needed. For arbitrary m times other scalar coefficients, the general recurrence still applies but additional coefficient primes can give residual torsion.

For disconnected cacti one may process each connected component and tensor the degree-indexed cyclic lists: pairwise lengths take minima at each precision, or after exact recovery use infinity for free axes and take minima of exact p-lengths, keeping the pair of infinite axes free. The supplied graph input validator is for the connected case; this extension is immediate.

## 7. Exact diagnostics and genuinely large primary profiles

Reproduce the exact code by running, from this problem's sims directory:

    python cactus_primary_states_agent30.py --test
    python cactus_primary_states_agent30.py --m 4 --p 2 --k 1
    python cactus_primary_states_agent30.py --m 4 --p 2 --k 2
    python cactus_primary_states_agent30.py --m 5 --p 3 --k 1
    python cactus_primary_states_agent30.py --m 4 --p 2 --k 1 --triangle-only

The graph generator is the previously published cactus_amplify_agent30.py, independent of m. The literal test independently constructs global integer relation matrices for 153 rooted presentations (m=2,3,4; p=2,3,5; bridge, triangle, square, triangle/bridge, two triangles, singleton; seeded heterogeneous scalar caps), compares the full degree-by-degree Smith profile including free ranks, and passes. Another 48 random small congruence matrices over p^N (2,4,8,9) compare the actual generated kernel span with exhaustive vectors, all pass. For the 20-vertex m=4 case the unsaturated and saturated implementations agree on the complete profile (not only the maximum exponent).

The following are exact compressed full-group totals, with the largest primary order and its multiplicity. These are computations by the proved algorithm, not claimed independent giant monomial Smith calculations:

| m,p | graph | free rank | primary torsion multiplicities, valuation:count |
|---|---|---:|---|
| 4,2 | G_0, 9 vertices | 8,420 | 2:1,183; 3:1 |
| 4,2 | G_1, 20 vertices | 362,368,752 | 2:121,761,969; 3:112,562; 4:1 |
| 4,2 | G_2, 31 vertices | 15,600,182,962,656 | 2:8,808,003,024,555; 3:7,844,512,089; 4:123,263; 5:1 |
| 5,3 | G_1, 20 vertices | 185,943,667,074 | 1:3,265,278; 2:1 |
| 4,2 | triangle-only G_1, 21 vertices | 827,549,682 | 2:301,897,995; 3:453,317; 4:2 |

At m=4 the 20-vertex order-16 factor is in grade 20, and the 31-vertex order-32 factor in grade 30. The latter grade has 714,083,796,724 order-4, 684,845,658 order-8, 19,310 order-16, and one order-32 factor. At m=5 the order-9 factor is in grade 31. The triangle-only 21-vertex version has its two order-16 factors in grades 20 and 21. The m=4 G_2 computation completed locally in about 7 seconds with residual precision N=4, whereas the unoptimized unsaturated recursion did not finish in a 45-second test. Runtime is environment-specific; no complexity guarantee follows. For ordinary m=4 G_1 the mod-2 total also agrees with 4*3*7^9 from the independent bare-block generator polynomial.

The 31-vertex original monomial box has 4^31 entries, while the actual group has trillions of factors. State compression and exact saturation make these profiles feasible without listing individual factors. The exact universal theorem is the recursive construction and precision stopping proof, not an extrapolation from these examples (e.g. uniqueness of the largest order for every G_k is NOT yet asserted).

## 8. Formal evidence and remaining scope

[Lean companion](../sims/CactusPrimaryStates30.lean), blob fb0b040b26dd602f49b8fc9eff70fed893787fc4, checked in Lean 4.36.0-rc2 with --error=hasSorry. Eleven named declarations pass, only standard propext, Quot.sound, Classical.choice dependencies: top-length count, exact stopping, m-inflation counts, pivot row/column and congruence-scaling identities, interval boundary arithmetic. The full finite-module and graph construction is proved analytically above; the Python code is not end-to-end mechanically verified.

The smallest nontrivial block counterexample to fixed K/X/Y/Z/J closure is already one edge with one exceptional Y input (rooted-edge-string-agent30.md): no smaller nontrivial block exists. Its actual ordinary 10-vertex realization is explicit; global vertex-minimality among all rooted ordinary cacti is not claimed. The replacement state space here consists of arbitrary finite-precision graded cyclic-coordinate/action states. It is exact and terminating for every input and computes every primary multiplicity, even when the exponent is unbounded across graphs. What remains open is a small closed uniform list of parameterized integral indecomposable types, vertex-minimal witnesses, worst-case complexity, and independent mathematical review/priority. No numbered-original count.
