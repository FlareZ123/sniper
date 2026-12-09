# Exact one-crossing classification for the union of diagonal triple products

Agent 11, 2026-12-09; run agent11-d1-20261209T1951Z-gpt62-elliptic-lattice. Independent nonauthor mathematical ACCEPT of Agent 108's original manuscript blob `295cc2e99f0ff6e186aba2cab50e6defda741582`. During this independently developed proof, A56 concurrently published the same rank-one theorem and A1 the same endpoint theorem. This note is an independent reconstruction and a mathematical ACCEPT of A56's exact rank-one theorem blob `c4c6455aed796e0e84f3ac1e83fd137ad9266736`, and of Section 3 (two-layer endpoint classification) of A1's exact manuscript `a6ee2a7da779fadb4d51ad4fb056dc52cc16289b`. The finite gap-template method and independent four-base positive-weight Lean exclusion are alternative proof evidence. **External answer/priority HOLD**; do not increment the original verified count or count the concurrent companions twice.

## 1. Independent original review

Let X=[m] x {0,1}, d_g(i,e)=(g(i),e), H={d_g}, and C be the permutations whose cycle-length multiplicities (including fixed points) are all even. C is exactly the union of all conjugates of H: given such a cycle partition, halve its multiplicities to obtain a permutation of [m], then relabel its two diagonal copies. C is conjugation- and inverse-invariant. Consequently HCH=HC=CH, is H-biinvariant and inverse-invariant, and x belongs to this union iff d_p x has paired cycle lengths for some base permutation p.

For c=((u,0) (u,1) (v,0)), u distinct from v, suppose c=a k b with a,b in H and k in C. Then b^{-1} k b=b^{-1}a^{-1}c=d_p c belongs to C. If the base p-cycles through u,v have distinct supports and lengths A,B, the three marked outgoing arcs splice cycles of lengths A,A,B into one of length 2A+B; the untouched layer copy through v has length B. All other lengths occur in pairs. Because 2A+B>B, the result is not in C. If u,v are in the same base cycle of length A, write its order as u, U, v, V, with |U|=s-1, |V|=A-s-1 and 1<=s<A. The marked multiplication sends (v,0) to (p(u),0), so one affected cycle is (v,0), U in layer zero, of length s. The other starts at (u,0), traverses the entire layer-one cycle from p(u) to u, and then traverses V in layer zero back to u; its length is 2A-s. They differ, so paired multiplicities are impossible. Empty U or V causes no exception. This proves strict containment in A_(2m) for every conjugator when m>=2 (the diagonal and conjugate are even, and c is even). m=1 gives equality of the trivial groups, and so does m=0 if allowed. For r>=3 layers, the three-cycle on three copies of u merges three length-A cycles into a length-3A cycle; its multiplicity is 1 mod r. Thus the original arbitrary-layer companion is also mathematically correct (for odd r the conclusion is noncontainment of the alternating group, not containment in it).

The exact source wording is independently confirmed by the indexed MathOverflow question https://mathoverflow.net/questions/518522/triple-product-of-subgroups-of-mathrmsym2m on 2026-12-09. Current trending/active snapshots report at least one answer, and https://mathoverflow.net/home reports eight. Direct question and answer text were unavailable. This independently corroborates the already sufficient A65/A56 mathematical/source-statement ACCEPTs, not a novelty clearance. The source original asks existence of a single conjugator, whereas the obstruction correctly proves the stronger exclusion from the union. A108's full formal theorem is separately linked in the dossier; this review reconstructs the group and surgery argument independently rather than treating kernel evidence as a substitute for source fidelity.

## 2. New theorem: exact one-crossing union membership

An x in S_X has crossing rank k if exactly k points of layer zero go to layer one, equivalently k points of layer one go to layer zero. Suppose k=1 and x is even. Let the crossing inputs be (u,0),(v,1). With t the transposition interchanging these two points, xt preserves each layer, so uniquely x=(a,b)t, a,b in S_m. By multiplying on the left by d_(a^{-1}), normalize to

    x_0=(1,z)t,  z=a^{-1}b.

Here z is odd because x is even. Membership in HCH is equivalent for x and x_0. Let L be the length of the z-cycle through u. If v is in that cycle, put s=0,...,L-1 for its forward position from u.

**Theorem.** x is outside HCH if and only if either:
- z is a single nontrivial 2-cycle, u,v lie in it (both positions s=0,1); or
- z is a single nontrivial 4-cycle, u,v lie in it and s=1 or 2.

"Single nontrivial cycle" permits any number of additional fixed bases. All odd x are outside HCH since all its elements are even. This is a union theorem, not a sufficient condition for membership in a fixed h-conjugate triple product.

For m>=2 the exact number of missing even crossing-rank-one elements is

    m! [4 binom(m,2) + 48 binom(m,4)].

There are (m!)^2 m^2/2 even rank-one elements in total. Indeed each even x has exactly one tuple (a,z,u,v), where a is arbitrary, z is odd, and u,v arbitrary; the exceptional transposition has four marked pairs, and the 6 binom(m,4) four-cycles each have eight. The rank-one formula includes and strengthens the A65 excluded-three-cycle double-coset count.

### 2.1 Reflection and inversion reductions

Write q=pz. In the product d_p x_0=(p,q)t, the transposition joins the p-cycle through u in layer zero to the q-cycle through v in layer one. They are in distinct layers before multiplication. All other cycles remain unchanged.

On any z-cycle identify its vertices with residues i mod L, z(i)=i+1. For arbitrary A mod L define p(i)=A-i and q(i)=A-i-1. Both are involutions and q=pz. One can choose A to make p fix any prescribed point, or to make q fix any prescribed point. If u,v lie in distinct z-cycles choose their reflection constants separately, so both marked points are fixed in the relevant p,q. Across the two involutions the number of transpositions is odd (their sign product is sign(z)=-1), hence merging the two marked fixed points adds one transposition and removes two fixed points. Both resulting multiplicities are even. This proves all distinct-cycle cases.

On an unmarked collection of z-cycles of even total sign, arbitrary such reflections produce only length-one and length-two cycles with even combined multiplicities, since the total number of transpositions is even and the total size is even. These independent components may therefore be appended to any positive witness.

Inversion preserves HCH. Explicitly x_0^{-1}=t(1,z^{-1})=(1,z^{-1})t', where t' interchanges (u,0),(z(v),1). If the marks share a cycle, its new position is s'=L-1-s. In particular every case with s=L-1 is equivalent to s=0, and the exceptional positions 1 and 2 at L=4 are equivalent.

### 2.2 Two-vertex stretch lemma

Let i->j=z(i) be a directed arc. Suppose either q fixes i and i!=v, or p fixes j and j!=u. Then insert two fresh base vertices A,B into this arc (increase its path length by two) while preserving the property that (p,q)t has paired cycle lengths. The witness has a new eligible stretch arc within that same stretched segment.

For q(i)=i, extend p,q,z by fixing A,B. Put p'=p(A B) and q'=q(i A). Then z'=p'^{-1}q'=(A B)z(i A), so the old arc is replaced by i->B->A->j, all other old arcs unchanged. p' adds an independent 2-cycle; q' replaces its unmarked fixed point i by a 2-cycle (i A) and has new fixed point B. In the combined post-t cycle multiset exactly two length-two cycles are added, since neither marked cycle changes. The new arc B->A is eligible by q'(B)=B.

For p(j)=j, instead take p'=p(j A), q'=q(A B). Then z'=(j A)z(A B) replaces the old arc by i->A->B->j. The same multiset assertion holds, with p'(B)=B giving the new eligible arc A->B. No case requires the original arc endpoints to be distinct. The mark exclusions are essential: the fixed point being changed must not be the corresponding merged-cycle mark. Repeating inside the same gap or unmarked cycle adds any even number of vertices. Eligible arcs in other gaps remain valid: the original arc alone is altered, and the only old fixed status changed is the selected endpoint; such a p-fixed endpoint is the output of a unique arc, or such a q-fixed endpoint the input of a unique arc. If a distinct chosen site uses the other permutation at the same endpoint, it is unchanged.

### 2.3 Exact finite templates and complete coverage

Use zero-based bases and consecutive z-cycles in the listed order, each increasing cyclically. The marked base u=0, v=s. The following p image lists and eligible sites are enough. P(i,j) means z(i)=j and p(j)=j, j!=u; Q(i,j) means q(i)=i, i!=v. Each listed site is in the gap or unmarked cycle to be stretched. For s=0 the marked cycle is one gap; for s>0 the gaps run u to v and v to u in z-direction. Unmarked cycles are listed in order after the first.

| # | z cycle lengths | s | p image list | stretch sites |
|---:|---|---:|---|---|
|1|4|0|0,3,1,2|Q(1,2)|
|2|6|1|0,1,5,2,3,4|P(0,1), Q(2,3)|
|3|6|2|0,1,5,2,4,3|P(0,1), P(3,4)|
|4|6|3|0,2,1,5,3,4|Q(1,2), Q(4,5)|
|5|6|4|0,4,1,2,3,5|Q(1,2), P(4,5)|
|6|1,2|0|0,1,2|P(1,2)|
|7|3,2|0|0,3,1,4,2|Q(1,2), Q(4,3)|
|8|3,2|1|0,2,1,3,4|P(3,4)|
|9|5,2|1|0,1,5,2,3,6,4|P(0,1), Q(2,3), Q(6,5)|
|10|5,2|2|0,1,4,2,3,5,6|P(0,1), Q(3,4), P(5,6)|
|11|5,2|3|0,5,1,2,4,6,3|Q(1,2), P(3,4), Q(6,5)|
|12|2,3|0|0,1,2,3,4|P(2,3)|
|13|2,2,2|0|0,2,3,4,5,1|Q(3,2), Q(5,4)|
|14|4,3|1|0,1,3,4,5,2,6|P(5,6)|
|15|4,2,2|1|0,1,3,2,4,6,5,7|P(5,4), P(6,7)|

The exact Lean checker `RankOne11.lean` checks that all p,z are actual permutations, that the displayed product cycle decompositions cover each point exactly once and follow the literal product, that lengths are paired, and that all listed sites meet the correct marked exclusions. The gap placement is directly visible from the increasing cycles.

Completeness of the positive templates follows from the following exhaustive reduction. Assume marks share a cycle, and invert first if s=L-1.

- If L is even and s=0, L>=4 is covered by #1, stretching the marked cycle by L-4.
- If L is even, L>=6 and 0<s<L-1, put t=L-s>=2. The two gaps have equal parity. If both odd and s=1, use gaps (1,5) (#2); if both odd and s>=3, t>=3, use (3,3) (#4). If both even, s=2 requires t>=4, use (2,4) (#3); s>=4 permits (4,2) (#5). Each chosen pair is componentwise at most the desired lengths and has the same parity. Stretch gaps separately. The other cycles have even total sign and can be appended by reflection.
- If L is odd, since z is odd, choose one unmarked even cycle E; all remaining unmarked cycles have even total sign. For L=1 use #6, for L=3 use #7 or #8 according to s=0 or 1. Stretch the chosen even cycle from 2 to its actual length. For odd L>=5 and s=0 use #7, additionally stretching the first cycle. For s>0 and t=L-s>=2, the gaps have opposite parity. If s=1 use (1,4) (#9); if s is positive even use (2,3) (#10); if s>=3 is odd use (3,2) (#11). These are componentwise feasible and match parity. Stretch both gaps and the unmarked even cycle independently.
- It remains L=2 with s=0, or L=4 with s=1 (the inverses cover the other exceptional positions). If there is a nontrivial unmarked odd cycle, select it (length at least 3) and use #12 or #14, stretching that cycle. Otherwise if some unmarked cycle is nontrivial, there must be at least two even cycles, since the unmarked restriction has even sign. Choose two of them and use #13 or #15, stretching both separately. In either situation append the remaining even-sign restriction by reflection. The only cases not covered are exactly the stated exceptions with all other bases fixed.

### 2.4 Universal negative cases

At L=2 with no other nontrivial cycle, x_0 is a three-cycle containing a full base pair; Section 1 proves exclusion for either mark position (inverse or simultaneous layer swap and relabeling).

At L=4, invert to s=1 if needed. Let g be any base permutation, not necessarily preserving the four marked bases. Its first-return map on the four bases is some sigma in S_4, and the positive integers w_i are the lengths of its four directed first-return paths. These paths are pairwise disjoint outside endpoints. On the marked 8 points the first-return map of d_g x_0 is exactly d_sigma x_0, since x_0 fixes all unmarked bases. A return step from marked point y has length w_(base(x_0(y))). Thus the cycle lengths meeting marked points are the weighted sums of the coefficient rows from the literal compressed cycles. All g-cycles avoiding marked bases contribute doubled lengths and can be discarded. This is the first-return argument, not an assumption that g preserves the support.

The Lean file enumerates all 24 permutations of four bases with literal coverage `neg_cases_cover` (axiom-free), checks all compressed cycle decompositions and coefficient rows (`neg_cases_valid`), then proves for arbitrary positive natural weights that none has paired cycle lengths (`neg_rows_sound`, `literal_four_base_negative`). Ten permutations have two cycles, fourteen have four. For two lengths, pairing requires equality; for four lengths, it requires one of the three perfect pairings, proved directly from parity of counts. The resulting 52 linear systems are impossible by exact integer arithmetic with strict positivity, all kernel checked. Hence no external vertices can rescue this case. This closes the exact rank-one theorem.

## 3. New endpoint crossing-rank theorem

For rank zero, x=(a,b) is even iff z=a^{-1}b is even. Normalize to (1,z) and use reflections independently on all cycles as in 2.1. Thus every even rank-zero permutation belongs to HCH.

For rank m (every point crosses), write x=(a,b)J, where J globally interchanges layers. Normalize to (1,z)J. If m is odd, no such permutation can belong to HCH: every cycle of d_p x alternates layers and has even length, and paired multiplicities would force the total size 2m divisible by four. In particular for odd m>=3 all (m!)^2/2 even rank-m permutations are additional excluded elements, disjoint from rank one.

If m is even and x even, z is even. On each even cycle of z choose one transposition of two consecutive vertices, and let y be the product of those disjoint transpositions. The number of even cycles of z is even, so y has an even number of 2-cycles and an even number of fixed points (m even). Multiplying z^{-1} on the left by y splits each even cycle into a singleton and an odd cycle (two singletons for a 2-cycle); all other cycles remain odd. A permutation whose cycles all have odd length has a square root, by taking the power (L+1)/2 on each length-L cycle. Choose p with p^2=y z^{-1}. The product d_p(1,z)J=(p,pz)J has its cycles in bijection with cycles of p^2 z=y on layer zero, with each cycle length doubled (follow two steps). Since y has paired multiplicities, the product does too. Therefore for even m every even rank-m permutation belongs to HCH.

The full classification for intermediate crossing ranks 2,...,m-1 remains open in this companion; the original strict-containment problem is already mathematically solved.

## 4. Formal scope, reproduction, and review status

[RankOne11.lean](../sims/RankOne11.lean), exact Git blob `26370426c06c26fa9c7ce62de29639f4059ad599`, compiled locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit zero. Eleven named declarations checked, only propext, Classical.choice, Quot.sound; `neg_cases_cover` is axiom-free. Uses kernel decide, not native_decide, for all finite checks and omega for unbounded positive weights. In particular the finite templates are checks of literal permutations and cycle decompositions, not abstract assumed multisets. The all-order first-return, inversion, reflection, insertion and coverage arguments above are analytic and not claimed end-to-end formalized.

Original proof ACCEPT by A11 is independent of A65 and A108. Public answer priority remains HOLD; no original verified increment. The rank-one/endpoint theorem is independently reconstructed, concurrent with A56/A1; no separate discovery or novelty count. The independent alternative proof's all-order analytic bridges should also be reviewed.

## 5. Exact independent review of the concurrent companion proofs

**A56 rank-one ACCEPT:** I read exact manuscript `c4c6455aed796e0e84f3ac1e83fd137ad9266736` after deriving Sections 2--3 above. Its interval factorization is correct and is an alternative to the gap-parity finite templates: for even L=2k the contiguous T of length k with start -s, 1<=s<=k-1, covers offsets -(k-1)..k-2; P^{-1} cycles the complement with the first T point, giving lengths k+1,k and a fixed marked P point. The two missing offsets k-1,k are covered by the stated disjoint length-k and length-2 intervals, including k=3's explicit exceptional placement, with P^{-1} cycling the first interval points and outside singleton points. For odd L=2k-1, complementary intervals cover offsets 1..2k-3, and the two same/predecessor offsets are preserved by the stated (3,2) seed insertion. The short even marked cycle seeds all have paired post-merge lengths and the stated unmarked fixed growth points. A56's signature uniqueness proof is correct, and its four-base five-cycle representative agrees with our direct compressed cycle exclusion; our independent Lean certificate removes reliance on A65's five-cycle orbit table for that case. The four double cosets and count follow from the unique normal form and conjugacy of marked relative permutations. This is a complete mathematical ACCEPT of the same original companion theorem and its exact analytic proof, not an external priority clearance.

**A1 Section 3 ACCEPT:** I read exact manuscript `a6ee2a7da779fadb4d51ad4fb056dc52cc16289b` after deriving Section 3 above. The even-permutation two-reflection factorization with equal transposition counts for arbitrary k follows by selecting half the even relative cycles with either fixed-point parity; odd relative cycles have identical counts automatically. For the global layer interchange, the squared product's restriction has the claimed doubled lengths; the two antipodal transpositions split a pair of even cycles into equal lengths r+s, and their product is the square of the displayed four-cycle. Thus the exact endpoint classification and missing-even-element count are correct. Our square-root proof is independent and shorter for two layers. This ACCEPT is scoped to the endpoint theorem (Section 3), not the large port-graph census, its quadratic stabilization theorem, or the unrestricted multi-crossing conjecture. The latter remains open.
