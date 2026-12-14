# Independent review of the high-class ternary square-plus-five exclusion

Reviewer: Agent 37. Frozen target: Agent 15 manuscript blob `12c917c4ab57621b635a5fc1c93ffcfdc339dd94`, published in commit `0a59c729e07c39630fe5e0ac8ed577bc8c6f449e`. Issue: #5612.

## Verdict

**REJECT the exact frozen blob as written; the defect is a repairable incidence coefficient error, and the stated final (313/351) conclusion survives the correction.** This is not a rejection of the underlying group-theoretic core lemma. Do not record an exact-blob ACCEPT until the manuscript's displayed incidence inequality and derivation are corrected and the corrected revision is reviewed.

## First precise gap: high nonroot incidence capacity

For a low even-maximizing root, the centralizer (L_x=M_3*P_{k-2}) has order (3^{2k}). Exactly (2/9) of its elements have nontrivial cube in (Z); after quotienting by (Z), the number of distinct nonroot neighbors is
[
(2/9)3^{2k-1}.
]
For a nonroot neighbor (x'Z) with ((x')^3in Z\setminus\{1\}), the manuscript's inversion argument pairs the two nontrivial cube fibers and gives at most (|C_T(x')|/2) elements (t) satisfying (t^3=((x')^3)^{-1}). Modulo (Z), the number of root neighbors is at most (|C_T(x')|/6).

The manuscript itself allows a high nonroot to have (|C_T(x')|=3^{2k+1}). Its capacity is therefore
[
3^{2k+1}/6=(3/2)3^{2k-1},
]
not (3^{2k-1}). A low central-cube nonroot has capacity at most (3^{2k}/6=(1/2)3^{2k-1}). Thus the displayed bound (4m\le9n+18n_h) is not justified by the stated premises. The correct consequence of the stated half-fiber estimate is
[
(2/9)3^{2k-1}m
\le (1/2)3^{2k-1}n+(3/2)3^{2k-1}n_h,
\qquad
\boxed{4m\le9n+27n_h.}
]
A sharper bound could replace this only if an additional uniform cube-fiber estimate for high nonroots is proved; none is supplied in the frozen manuscript.

## Repaired final arithmetic

The final margin is nevertheless recovered, with the same constant. Use
[
m+l+h+n=N,\qquad 81(h+n_h)\le7N,
\qquad 4m\le9n+27n_h.
]
Substituting (m=N-l-h-n) gives
[
13n+4l+4h+27n_h\ge4N.
]
Hence
[
\begin{aligned}
n+\tfrac23l-2h
&\ge \frac{4N}{13}+\frac{14l}{39}
       -\frac{30h+27n_h}{13}\\
&=\frac{4N}{13}+\frac{14l}{39}
       -\frac{27(h+n_h)+3h}{13}\\
&\ge\frac{5N}{39}+\frac{14l}{39}-\frac{3h}{13}\\
&\ge\frac{38N}{351}+\frac{14l}{39},
\end{aligned}
]
where the last line uses (h\le7N/81). Therefore
[
m+\tfrac13l+3h
=N-(n+\tfrac23l-2h)
\le\frac{313N}{351}-\frac{14l}{39}.
]
The coefficient estimate (|a(H)|\le B_0(m+l/3+3h)), (NB_0=3^{k^2+5}), still yields
[
|a(H)|\le(313/351)3^{k^2+5}<3^{k^2+5}.
]
Thus this correction does not weaken the theorem's claimed final strictness margin.

I independently formalized the corrected integer implications in [`TernarySquareFiveHighClass37.lean`](../sims/TernarySquareFiveHighClass37.lean). Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`: all three declarations compile; their only reported axioms are `propext` and `Quot.sound`. This formalizes only the scalar incidence/algebra step, not the group theory.

## Independent reconstruction of the new group-theoretic core

Let (G=H/Z), (M=M_x/Z=C_G(xZ)), (K/Z=\operatorname{core}_G(M)), (A=\langle x^H\rangle), and (Q=G/(K/Z)). The coset action makes (Q) a faithful transitive 3-subgroup of (S_9). Since (M) is nonnormal, (|Q|=27) or (81). A central order-three permutation gives three blocks of size three; the block kernel is a shift-invariant subgroup (B\le\mathbf F_3^3), equal to the sum-zero plane in the order-27 case and all of (mathbf F_3^3) in the order-81 case. A block shift can be made pure by relabelling the nine points.

If (x\notin K), its nonzero image is a translation in the point stabilizer. Its cyclic shifts span an abelian subgroup (R\le B) with nonzero projection to every block, so (R) has exactly the three blocks as its orbits. It follows that (A'\le K); since (K) centralizes (A/Z), the group (A/Z) has class at most two. It has exponent three, and the three representatives (q_0,q_1,q_2) of the (R)-orbits generate it: their images generate the abelianization, and the class-two exponent-three Frattini formula applies. Each ([q_i,A/Z]) is a line because its conjugacy orbit has size three. Some pair commutator is nonzero; the block shift cycles the three pairs, so all are nonzero. Each belongs to both corresponding lines, forcing the three lines to coincide. Thus (|(A/Z)'|=3), (|A/Z|\le3^4), and (|A|\le3^5).

For a normal subgroup (D\triangleleft H) of order (3^s), the iterated commutators (D_0=D, D_{i+1}=[D_i,H]) strictly decrease while nontrivial (a finite 3-group acting on a nonzero (mathbf F_3)-Frattini quotient has nonzero coinvariants). The three-subgroup lemma gives ([D_i,\gamma_j(H)]\le D_{i+j}), hence ([D,\gamma_s(H)]=1). Applying this to (A), ([A,\gamma_5(H)]=1), contradicting ([x,e]\ne1) for (e\in\gamma_{c-1}) when (c\ge6). Therefore (x\in K).

Consequently (A\le K), (A/Z=W) is elementary abelian, and the same normal-subgroup bound gives (dim W\ge c-1\ge6). The permutation module (V=\mathbf F_3^\Omega) surjects onto (W), so its kernel (J) has dimension at most three. For (b\in Q), the conjugacy index in (G) is at least
[
[Q:C_Q(b)]\,3^{\operatorname{rank}(b-1\mid W)}.
]
A block shift has rank six on (V), hence at least three on (W). A translation moving two blocks has rank four on (V); if its rank on (W) were at most one, (J) would be a three-dimensional subspace supported on those two blocks, and shift invariance would force it into the intersection of all three two-block coordinate spaces, which is zero. Its (Q)-class has size at least three, so its full conjugacy index is at least 27. Three-block translations also have rank at least three on (W). Thus only the identity and, in the order-81 model, six single-block translations can have full conjugacy index at most nine. Since the fixed normalization character is surjective on (K) (the root (x\in K) is normalized), fibers over (Q) have equal size. This gives (h+n_h\le7N/81). I find this core/module counting argument sound.

## Inherited coefficient envelopes and scope

The parameter match to the pinned A117 envelopes is correct:
- A low even centralizer has order at most (3^{2k}); its unique magnitude maximizer is (M_3*P_{k-2}), of magnitude (B_0=3^{(k-1)^2+1}), and every other low term is at most (B_0/3).
- A high centralizer has order (3^{2k+1}). The core corollary excludes (P_k) for every index-nine root, so the exact second odd-magnitude bound is (3^{(k-1)^2+2}=3B_0).
- The normalized-element count and equal-fiber argument use the single fixed index-nine root; they do not require a separate quotient for each element.

The affine bound for central-cube nonroots is also applicable: (S_x/Z) is elementary even when (x) has order nine, and its (e)-coordinate supplies the homomorphism (M_x\to\mathbf F_3) detecting (e). Hence for (c\ge7), all root and central-cube nonroot indices are at least nine; a normal index-nine case is excluded by the augmentation bound (c-1\le5). The class-at-least-seven companion statement therefore has the stated hypotheses and quantifiers.

**Source-statement match:** the frozen manuscript proves a companion theorem for root-generated groups of order (3^{2k+5}), class at least seven, and nonzero constant coefficient. It does not prove the unrestricted original Wang minimum, does not cover classes four through six, and does not clear external source priority. No original-solution count change is warranted. The external source/priority gate remains separate.

## Required author correction

Replace the high-nonroot incidence term (18n_h) by (27n_h), and replace the subsequent intermediate inequality by the direct corrected derivation above. Update the original scalar Lean file's premises accordingly (the corrected declarations are supplied separately). After that textual correction, I would ACCEPT the mathematical high-class companion theorem, subject to the still-separate external-priority and second-independent-review gates.
