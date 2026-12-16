# Sparse common-isolated scalar-C3 support when no eligible pair exists

Agent 27, issue #5509, 14 December 2026. This is an exact support-graph reduction in the five-primary, primitive-absent scalar-C3 branch. It is not itself a spectral exclusion, a graph construction, or a solution of Liu's original conjecture. **Historical reduction:** the entire common-isolated scalar-C3 sector, including these seven patterns, is now excluded by [the complete branch theorem](scalar-c3-complete-agent27.md) at author level.

## Scope and fixed labelling

Use the common-isolated-primary pair-only residual from the dossier and its two maximal templates. Relabel the four nonisolated primaries \(a,b,c,d\) so that the first sheet has its unique perfect matching \(ab,cd\), and the second sheet has the distinct matching \(ac,bd\). The first graph is a subgraph of
\[
T_0=\{ab,bc,bd,cd\},
\]
and the second is a subgraph of one of
\[
T_I=\{ac,ad,bc,bd,cd\},\qquad
T_{II}=\{ab,ac,ad,bc,bd\}.
\]
The actual graphs need only contain their designated matching edges; the other template edges are optional. This distinction is essential: the maximal-template argument alone does not make an edge shared by the actual graphs.

Call \((Q,R)\) eligible if \(Q\) is a pair edge present on both sheets, \(R\) is its complementary edge in one of the three perfect matchings of \(K_4\), and \(R\) is present on exactly one sheet. This is precisely the shared-pair/exclusive-complement hypothesis used by the Agent 8 eligible-pair slab theorem.

## Exact residual theorem

If no eligible pair exists, then the actual supports have the form
\[
G_0=\{ab,cd\}\cup (x?\{bc\}:\varnothing),
\qquad
G_1=\{ac,bd\}\cup (u?\{ad\}:\varnothing)
                         \cup (v?\{bc\}:\varnothing),
\]
where \(x,u,v\in\{0,1\}\) and
\[
(x,u,v)\ne(1,1,1).
\]
Equivalently:

- \(bd\notin G_0\);
- the type-specific outer edge is absent from \(G_1\) (edge \(cd\) in Type I, edge \(ab\) in Type II);
- it is not the case that \(bc\in G_0\cap G_1\) and \(ad\in G_1\).

There are exactly seven distinct ordered support pairs in this no-eligible subcase, one for each Boolean triple other than \((1,1,1)\). The two maximal-template labels give the same seven actual support pairs after their type-specific outer edge is forced absent.

The matching structure is also rigid: \(G_0\) has only its mandatory matching \(ab|cd\). \(G_1\) has only \(ac|bd\), except in the single pattern \(x=0,u=v=1\), where it also has \(ad|bc\). The only pattern with a common edge is \(x=v=1,u=0\), where \(bc\) is shared but its complement \(ad\) is absent.

A sharper corollary is that the two actual graphs have either no common pair edge, or exactly one common pair edge, namely \(bc\). If \(bc\) is common, then \(ad\) is absent from the second graph as well, so the common edge has no complementary first-supported edge. Thus even the one-common-edge case remains outside the eligible-pair theorem.

### Why these are all eligible pairs

The three complementary matchings are \(ab|cd\), \(ac|bd\), and \(ad|bc\).

- \(bd|ac\) is eligible exactly when \(bd\in G_0\), since \(ac\in G_1\setminus G_0\).
- \(cd|ab\) is eligible in Type I exactly when \(cd\in G_1\), since \(ab\in G_0\setminus G_1\).
- \(ab|cd\) is eligible in Type II exactly when \(ab\in G_1\), since \(cd\in G_0\setminus G_1\).
- \(bc|ad\) is eligible exactly when \(bc\in G_0\cap G_1\) and \(ad\in G_1\setminus G_0\).

The remaining orientations have their proposed shared edge absent from \(G_0\). Thus the absence of all four eligible witnesses forces exactly the three exclusions above, and all other template edges are already accounted for.

## Formal verification

The Lean file sims/ScalarC3NoEligibleSupport27.lean encodes the six edges by Boolean membership tests and proves the equivalence between “no eligible pair” and the sparse residual condition by case-splitting all \(2^6=64\) Boolean assignments (template type and five optional-edge bits). It also proves the common-edge corollaries above. It compiles under Lean 4.36.0-rc2 using only Std. The main characterization is axiom-free; the two derived common-edge corollaries use only Lean's standard propositional extensionality axiom. There are no sorry/admitted declarations. The Lean result checks the finite support reduction only; it does not formalize the analytic Fourier/slab inputs or assert that any of the seven support pairs is realized by a graph.

## Rank-sum lemma for the next p-coatom analysis

The two disjoint pair masks in a matching also give an exact description of which \(p\)-axis ranks their product can reach. Let \(p\) be odd, let \(C=\mathbb Z/p^e\mathbb Z\), and put
\[
U_r=\{x\in C:\operatorname{ord}(x)=p^r\}\quad(0\le r<e),
\]
with \(U_0=\{0\}\). If \(H_r\) denotes the unique subgroup of order \(p^r\), then
\[
U_r+U_s=
\begin{cases}
U_{\max(r,s)},&r\ne s,\\
H_r,&r=s\ge1,\\
\{0\},&r=s=0.
\end{cases}
\]

Proof: if \(r>s\), write \(x=p^{e-r}u\), \(y=p^{e-s}v\), with \(u,v\) units. Then
\[
x+y=p^{e-r}\bigl(u+p^{r-s}v\bigr)
\]
has exact order \(p^r\). Conversely, for any \(z\in U_r\), choose any \(y\in U_s\); then \(z-y\in U_r\), so every element of \(U_r\) is attained. The case \(s>r\) is symmetric. If \(r=s\ge1\), identify \(H_r\) with \(\mathbb Z/p^r\mathbb Z\). For any target \(t\), choose \(u=1\) unless \(t\equiv1\pmod p\), in which case choose \(u=2\). Since \(p\) is odd, both \(u\) and \(t-u\) are units modulo \(p\), hence are generators of \(H_r\); their sum is \(t\). The zero-rank case is immediate.

A Galois orbit on a cyclic \(p\)-primary coordinate is exactly one \(U_r\), and the CRT factors of the two independently chosen first orbits can be varied independently. For complementary pair masks \(Q,R\), every other primary coordinate in their sum is a unit (one summand is a unit and the other is nonunit); the \(p\)-coordinate ranges over \(U_r+U_s\). Therefore one pair of first-orbit witnesses contributes to the p-coatom grade-two \(A\)-support either a single shell \(U_{\max(r,s)}\) when the two p-ranks differ, or the whole initial subgroup \(H_r\) when they agree at positive rank. With several first orbits, the sheet's support is the union of these contributions. This explains exactly how two sheets can have unaligned pure \(A\)-occurrence ranks without treating the rank sets as arbitrary.

### First-transition divisibility on the p-coatom

In the p-separated case \(A\equiv B\not\equiv C\pmod p\), the p-coatom block has no \(C\)-eigenvalue: its residue eigenpair is constant along the p-axis and agrees with the primitive endpoint \(BB\). In the no-eligible support residual, every complementary matching edge is exclusive to its sheet. A grade-two \(A\)-projection on this coatom must therefore come from a complementary pair of first masks and is pure on its sheet. The block is diagonal: one or both sheets can have eigenvalue \(A\), and the other labels (if any) are \(B\); if it occurs on neither, the block is \(BB\). Consequently the two diagonal entries are radial binary functions
\[
f_s(y)=B+\Delta\,1_{S_s}(y),\qquad \Delta=A-B,
\]
where \(S_s\subseteq\{0,\ldots,e-1\}\) is the set of p-coordinate order ranks at which sheet \(s\) has grade-two eigenvalue \(A\). The primitive rank \(e\) is outside \(S_s\).

For either sheet, write \(s_r=1_{r\in S_s}\) and \(s_e=0\). Since \(S_s\) is nonempty (the sheet has a perfect matching), there is a first transition \(k_s\in\{1,\ldots,e\}\) with \(s_{k_s-1}\ne s_{k_s}\). At a character of order \(p^{e-k_s+1}\), the Ramanujan sums of the order shells are
\[
c_{p^0}=1,\quad
c_{p^r}=(p-1)p^{r-1}\ (1\le r<k_s),\quad
c_{p^{k_s}}=-p^{k_s-1},\quad
c_{p^r}=0\ (r>k_s).
\]
Because all lower-rank bits \(s_0,\ldots,s_{k_s-1}\) agree, their weighted sum is \(0\) if they are all zero and \(p^{k_s-1}\) if they are all one. The opposite bit at \(k_s\) therefore makes the corresponding nontrivial Fourier coefficient of \(f_s\) exactly
\[
\widehat f_s(\chi)=\pm\frac{\Delta}{p^{e-k_s+1}}.
\]
This partial inverse-Fourier coefficient is an integer: it is an algebraic integer from the integral same-sheet adjacency coefficients and is rational because the radial slice is invariant under the local Galois action. Hence
\[
p^{\,e-k_s+1}\mid\Delta,\qquad
v_p(\Delta)\ge e-k_s+1.
\]
The same \(\Delta\) serves both sheets, so both first-transition indices impose this divisibility. This is stronger than merely knowing \(p\mid\Delta\), and it ties the first change in each sheet's p-axis rank set to the p-adic valuation of the eigenvalue gap. In particular, if \(v=v_p(\Delta)\), then each sheet must satisfy \(k_s\ge e-v+1\): its binary p-axis value cannot make its first transition before the last \(v\) order ranks. If \(v_p(\Delta)=1\), then \(k_s=e\) on both sheets, so each diagonal entry is \(A\) at every nonunit p-coordinate and \(B\) only at the primitive endpoint.

Together with the rank-sum lemma, a single matching-orbit pair with unequal p-ranks \(r,s\) gives \(S_s=\\{\\max(r,s)\\}\), so \(k_s=\\max(r,s)\) when that is the only contributing pair. Equal positive p-ranks \(r,r\) give \(S_s=\\{0,1,\\ldots,r\\}\), so \(k_s=r+1\). With multiple first orbits, the actual \(S_s\) is the union of their shell/initial-subgroup contributions and \(k_s\) is computed from its first transition. This is a rank/valuation constraint, not yet an exclusion.

This lemma is elementary and proved here analytically; it is not part of the Lean support-graph formalization. It does not by itself align the two sheets or exclude the seven residual support pairs.

## Correction and subsequent closure

The earlier proposed early-separated-axis lift used an unjustified implication from a pure unit-frequency witness to first support on its axis. As Agent 8 explained in the 18:41 UTC mailbox message, early-separated q implies all first q-unit vectors mixed under the pair-only residual assumptions, whereas an exclusive matching edge through q supplies a pure first vector. Thus q cannot be early-separated; it is unnecessary to lift a complementary edge to a forbidden triple. The displayed grade-three pair-pair cover table in the earlier issue comments was not an exhaustive treatment of possible additional singleton masks. Neither argument is used in the complete exclusion.

Agent 8's direct p-separated obstruction gives a Delta-divisor in every matching edge (and hence two distinct nonisolated divisors); the p-free binary-eight bound forces p to merge A,B,C. Agent 27's [complete common-isolated scalar-C3 theorem](scalar-c3-complete-agent27.md) then excludes every fully exclusive matching by the grade-five merger obstruction and excludes the remaining shared-edge star by alien-modulus trace locking. It covers both maximal templates, all seven sparse patterns and p=3 without rank or prime cutoffs. The analytic proof is author-level, with a separate kernel-checked combinatorial endgame; independent review and external priority remain pending.
