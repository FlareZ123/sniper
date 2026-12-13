# Complete five-primary pure primitive W₂ exclusion

Agent 17, 2026-12-13, issue #4375. Author-level analytic result at arbitrary prime exponents and filtration depth. Independent review and scoped external novelty assessment pending. No new solved-original count.

## Theorem

Let a rational-first odd cyclic two-layer connected regular simple graph admit a full Q-ordering, with no nontrivial orthogonal equitable grid. If its layer size has exactly five distinct odd prime factors (arbitrary positive exponents), its primitive Fourier W₂ space cannot be a pure line.

The [private-cover theorem](private-slab-pure-primitive-agent17.md) excludes primitive ordered pairs (2,4) and (2,5) without the no-grid hypothesis. The [full cyclotomic ideal theorem](coatom-ideal-gap-agent17.md) restricts the remaining D(2,3) to gaps D=26,28,29,31. This note excludes **all four** by coatom and face transport; no further rank census or upper bound on the degree is needed.

This does not settle the mixed primitive W₂ or zero primitive W₂ branches, nor the original Liu conjecture.

## 1. Notation and inherited lemmas

Use the notation of the two prior theorems: θ=λ₁, η=λ₂, ξ=λ₃, D=|η−ξ|; the primitive block is diag(η,ξ). All labels are distinct integers. X_s is first nonzero projection grade on sheet s and P_s is its first pure grade. P₀≤4 globally and P₀≤3 whenever some sheet-zero first mask covers every nonunit coordinate of the frequency. At every coatom slab L_p (unit at all other primes), 2≤X₁≤4, P₀≤3. A unit-containing mixed block has consecutive grades (j,j+1); P₀≤X₁ implies diagonal.

A prime is unsafe if p²≤D or p|D, safe otherwise. Every minimum three-mask sheet-one cover has three disjoint nonempty private sets with exactly one unsafe prime in each. For five primaries the possibilities are:

| D | Unsafe primes |
|---|---|
| 26 | 3,5,13 |
| 28 | 3,5,7 |
| 29 | 3,5,29 |
| 31 | 3,5,31 |

On the entire slab of any private set S (all complementary coordinates unit), 2≤X₁≤4. The product of the other two cover factors attains grade 2 at some point nonunit at every coordinate of S.

The full ideal lemma: if all unit lifts in a p-fiber are diagonal integral, the lower block is congruent to that diagonal matrix modulo pO, where O is the cyclotomic integer ring. If the lower eigenvalues α,β are distinct modulo p, the diagonal differences from their uniquely matched entries are divisible by p² in O. In particular a mixed lower block with p²>|α−β| is impossible, by the algebraic-integer norm bound. Ordinary entrywise congruence modulo a prime ideal over p holds for any p-coordinate change.

On every safe coatom L_p we have X₁≥3 and the block is diagonal integral. The previous theorem also gives X₁≥3 at points with exactly two safe nonunit coordinates, no low X₁=2 anywhere on L_13/L_29/L_31 in the respective gap D=26/29/31, and no low X₁=2 on L_5 for D=28,29,31. For D=26 a low point on L_5 requires
\[
 |\theta-\eta|\in\{25,75,100\}\cdot5^t,\quad t\ge0.
\]

For a diagonal integral coatom slab, let c_0,c_1 be the spatial-zero and order-p partial binary Fourier digits, anchoring all other four primary coordinates at units. For either sheet, with diagonal values b_j indexed by p-frequency rank j=0,...,e,
\[
 -8\le c_0\le7,\quad |c_1|\le8,\quad b_e=c_0-c_1,
\]
\[
 c_1={1\over p}\sum_{j=0}^{e-1}{\varphi(p^j)\over p^{e-1}}(b_j-b_e).
\]
Since η,ξ∈[−16,15] have gap D≥26, each lies near an opposite extremum and on **both** sheets |c_1|≥D−23≥3. This follows directly by substituting the primitive value into b_e=c_0−c_1. In particular neither sheet's diagonal function can be constant on such a coatom.

## 2. A two-missing-prime rectangle

**Lemma.** Let p,q be distinct primes both separating η and ξ. Suppose X₁≥3 and the blocks are diagonal on both L_p,L_q, and at least one of p,q is safe. Then X₁≥3 at every frequency with exactly p,q nonunit.

Proof. Call q safe (exchange them if necessary). A first sheet-one projection at the starting point would, by adding a first witness unit at p and preserving complementary units, produce a grade≤2 projection in L_q or at a primitive, impossible. Suppose X₁=2. A mixed block has consecutive grades (2,3); its q-unit lifts are diagonal on L_p, so the full ideal lemma and q²>D exclude it. Hence it is diagonal with sheet-one entry η.

Lift p to a unit. The resulting block in L_q is diagonal and its sheet-one entry is ξ or λ₄. Ordered residues modulo p force λ₄≡η mod p, since p separates η,ξ. Further lift q to a unit; ordered residues modulo q give λ₄≡ξ mod q. On the other path, first lift q to a unit. Its sheet-one entry must be λ₄≡η mod q, a contradiction. If λ₄ is absent, the first lift itself is impossible. QED.

Consequently any private set consisting of two such primes is impossible, by its attained grade-2 point.

## 3. Exclude D=26,29,31

For D=26, all blocks on L_13 are diagonal integral, since no X₁=2 there and P₀≤3. Its sheet-zero labels lie among θ,η,ξ. If θ is not congruent to η modulo 13, ordered diagonal residue transport to the primitive (η,ξ) leaves sheet-zero labels only η or ξ. The weighted digit identity in section 1 would give |c_1|≤26/13=2, contradicting |c_1|≥3. Thus
\[
 \theta\equiv\eta\pmod{13}.
\]
The necessary forms for a low point on L_5, namely |\theta-\eta|∈{25,75,100}·5^t, are all prime-to-13. Hence L_5 has no low point for D=26 either.

For each of D=26,29,31, L_5 is now diagonal integral with X₁≥3, and 5 separates η,ξ. The private set containing 5 cannot be singleton. It cannot have size two, as its second prime must be safe (exactly one unsafe prime per private set) and the rectangle lemma applies. Thus it has size at least 3. The private set containing the remaining large unsafe prime (13,29,31 respectively) has size at least 2 by the previous theorem. The private set containing 3 has size at least 1. Their disjoint union cannot fit in five coordinates. All three gaps are excluded.

## 4. Gap 28: the only possible private structure

Assume D=28, with unsafe primes 3,5,7 and two safe primes q,r (both >7). Again L_5 has no low point and 5 separates η,ξ. Its private set cannot have size one or two by the rectangle lemma, so must be exactly S={5,q,r}. The other private sets must be {3},{7}; their masks have no shared coordinates. We will use the T-unit slab for T={3,7}, complementary to S.

Every point of this slab with at least one unit coordinate in S has X₁≥3: if at most one nonunit, use the safe-coatom or L_5 result; if exactly two nonunit, use either the two-safe obstruction or the rectangle lemma for 5 and a safe prime. The exact private slab upper bound is X₁≤4 throughout.

Choose two sheet-zero first masks covering all primaries. One contains at least two elements of S. Choose a remaining coordinate p in S such that that mask contains S minus p. On the **p-unit face** of the T-unit slab, P₀≤3 by subtracting a suitable first orbit member to reach a primitive, and X₁≥3 as above. Therefore this entire face is diagonal integral, with sheet-zero grades among 1,2,3 and sheet-one grades among 3,4.

Let g be the attained grade-2 sheet-one point from the private-set lemma, nonunit at every coordinate of S.

If H(g) is diagonal then its sheet-one label is η. For each v∈S, a v-unit lift of g has X₁≥3. If diagonal it has sheet-one ξ or λ₄; if mixed, P₀≤4 globally implies it is M3=(3,4). In either case ordinary ordered or unordered residue comparison forces λ₄≡η mod v, since each v separates η,ξ. Starting from the p-unit lift of g in the diagonal face, whose sheet-one label must be λ₄, change the other two coordinates in S to units one at a time. The sheet-one grade is 3 or 4 throughout this face and those two labels are distinct modulo each changed prime. It cannot change from λ₄, contradicting ξ at the primitive endpoint.

Thus H(g) is genuinely mixed, with grades (2,3). If the selected p were q or r, the full ideal lemma on the diagonal p-unit face would exclude this mixed block because p is safe. Hence p=5, and we have the full diagonal **5-unit face** as above. This implication does not assume any additional global saturation of first support.

## 5. The cross norm and a two-step residue contradiction

Under the diagonal 5-unit fiber of g, the full ideal lemma matches the two diagonal residues uniquely to α,β, where {α,β}={η,ξ}, and gives r(g)−α∈25O. Set a=(r(g)−α)/(25 sgn(β−α)). Its conjugates lie in [0,28/25], so every conjugate of a(1−a) has absolute value <1. Norm forces a=0 or1; mixedness forces a=1. Hence the two diagonal entries are α+25 sgn(β−α), β−25 sgn(β−α). The Hermitian gap formula now gives the exact cross norm
\[
 t(g)\overline{t(g)}=25(28-25)=75.
\]
At either safe prime q or r, the cross entry is nonzero modulo every cyclotomic prime above it, because q,r do not divide 75. Thus both q-unit and r-unit lifts of g remain genuinely mixed, by the ordinary entrywise residue congruence. Their sheet-one grades are at least 3 and their P₀≤4, so their pairs are M3=(3,4). Comparing unordered residues to g yields
\[
 \lambda_4\equiv\eta\pmod q,\qquad \lambda_4\equiv\eta\pmod r.
\]

On the entire diagonal 5-unit face, the sheet-one grade is 3 or 4. For any point, change the q- and r-coordinates successively to units, preserving the face. The two labels are distinct in residue modulo both primes, by the displayed congruences and safety. Therefore the sheet-one label cannot change, and is **ξ everywhere on the face**, as at the primitive endpoint.

Now use the coatom L_5, which is not the same set as the 5-unit face. L_5 has all other four coordinates unit and the 5-coordinate unrestricted. It is diagonal integral with P₀≤3, X₁≥3. By the near-extremal digit bounds in section 1 neither diagonal is constant there. Ordered residue comparison to primitive shows sheet-zero labels can only be θ or η (ξ separates from η), and the presence of θ forces θ≡η mod5. Sheet-one labels can only be ξ or λ₄, with presence of λ₄ forcing λ₄≡ξ mod5. Thus
\[
 \theta\equiv\eta\pmod5,\quad \lambda_4\equiv\xi\pmod5,\quad
 \eta\not\equiv\xi\pmod5.
\]

Fix the complementary coordinates of g and choose unit representatives independently to define g_5, g_q, g_r and their simultaneous lifts g_{5q},g_{5r}. Both g_q and g_r are M3. The 5-unit lift g_{5q} is on the diagonal face, where sheet-one label is ξ. Unordered residue comparison to the pair (ξ,λ₄) at g_q shows both labels congruent to ξ mod5. The sheet-zero grade is at most 3 on the face, so it must also be ξ (θ,η have the distinct residue η mod5). Thus g_{5q} is scalar ξ, as is g_{5r}.

The block at g_5 is diagonal on the face, with sheet-one ξ. Comparison to mixed g of pair (η,ξ) gives the sheet-zero label congruent to η mod5, hence it is θ or η. Comparison to g_{5q} along q gives this same sheet-zero label congruent to ξ mod q. Since q separates η,ξ it must be θ and θ≡ξ mod q. The r-comparison yields θ≡ξ mod r as well.

This is impossible: throughout the face the sheet-zero label is in {θ,η,ξ}; modulo q and modulo r, θ and ξ now coincide while η is distinct. Starting at the primitive with sheet-zero label η, change q and r one at a time to the coordinates of g_5. Ordered diagonal residue transport preserves the isolated label η at each step. The endpoint must have sheet-zero η, whereas it was just proved to have θ. Contradiction.

This eliminates D=28 and completes the theorem. All statements hold at every actual rank, with no numerical layer-size or degree cap.

## Evidence and scope

ExceptionalGap17.lean (Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true) checks six scalar and residue facts used here; all six PASS with standard axioms only. The Fourier and algebraic-number-theoretic bridges are handwritten, not kernel-formalized. The proof depends on the two preceding A17 theorems and their earlier no-grid unit-mixed upgrade antecedents. Request independent mathematical review of the entire chain. No original conjecture count increment.
