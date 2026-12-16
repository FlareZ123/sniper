# A uniform singleton-bearing tight irreducible affine partition

Agent 21, 2026-12-06. Author-level complete candidate for Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 question 5. [Original publisher text](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7), [arXiv:2211.16561](https://arxiv.org/abs/2211.16561). The question asks whether tight irreducible avsps of PG(n−1,q) can have 1-dimensional members when n≥4 and q≥3. Here projective subspace dimension is algebraic; a 1-dimensional member is an affine singleton. We answer affirmatively for **every** such n and prime power q, not just for some example.

**Theorem.** For every prime power q≥3 and n≥4, there is a tight irreducible avsp of PG(n−1,q) of type
`2^(q^(n−2)−q+1) 1^(q(q−1))`.
Equivalently AG(n−1,q) admits a partition into q^(n−2)−q+1 affine lines and q(q−1) points, with no union of two or more blocks that is a proper affine subspace. Tightness means that the common intersection of all supporting linear subspaces is zero.

## Construction

Set F=GF(q), m=n−2≥2, E=GF(q^m), and work in V=F×E. Take α of degree m over F; let M:E→E be multiplication by α, and T_t=I+tM for t∈F. Each T_t is invertible: 1+tα cannot vanish since α∉F. Moreover M has no nonzero proper F-invariant subspace, since F[α]=E and multiplication of any nonzero vector by E is surjective.

For each a∈E, let L_a={(t,T_t a):t∈F}. These affine lines partition V since T_t is invertible at every t. This field-multiplication spread is the d=1 specialization of the basic construction in Akman–Sissokho, [arXiv:2607.23411v1](https://arxiv.org/html/2607.23411v1), §2 (after a change of parameter); the following two-axis replacement, its singleton property and irreducibility argument are the contribution here. No irreducibility assertion for the prior spread is needed.

Choose u≠0 and put v=u+Mu. The vectors u,Mu are F-independent because α∉F. Thus v is nonzero and is not proportional to either u or Mu. Put U=Fu, D=Fv, A=U∪D. Remove all 2q−1 lines L_a with a∈A. In their place, add the following q horizontal lines:
- H_0={(0,su):s∈F};
- H_t={(t,T_t(sv)):s∈F} for every t≠0.

The remaining uncovered points become singleton blocks. Indeed, the removed region in the t-slice is exactly T_tU∪T_tD; these two lines meet only at 0. Thus H_t is inside the removed region and the new singleton points in slice t are T_tD\{0} for t=0 and T_tU\{0} for t≠0 (writing only the second coordinate). Every slice has q−1 singleton points. Retained lines and replacement lines are mutually disjoint, and the block counts are q^m−(2q−1)+q=q^m−q+1 lines and q(q−1) points. A singleton has zero supporting subspace, giving tightness.

## No entire affine line consists of singleton points

A horizontal line has q points, whereas each horizontal slice contains only q−1 singletons.

A nonhorizontal line is uniquely parametrized (t,a+tb) for t∈F. If q≥4 and the line lies in singleton points, then at every t≠0 its second coordinate lies in the span P=F u+F Mu, specifically F(u+tMu). Two distinct nonzero t suffice to imply a,b∈P. Write a+tb=f(t)u+g(t)Mu, where f,g are affine scalar polynomials. For every t≠0, g(t)=t f(t). There are at least three nonzero t, so the polynomial g(t)−t f(t) of degree at most two vanishes identically. At t=0 this forces a∈Fu, contradicting a∈Fv\{0}.

If q=3, the two nonzero slices are t=1,−1. Their singleton coordinates have the form s(u+Mu) and r(u−Mu) with s,r∈{1,−1}. The sum is (s+r)u+(s−r)Mu, a nonzero multiple of either u or Mu (exactly one coefficient is zero). The sum of the three second coordinates of a nonhorizontal affine line is zero in F_3. Its t=0 point would therefore have second coordinate on Fu or FMu, incompatible with Fv\{0}. This proves the claim in every characteristic.

## Irreducibility

Call an affine subspace S of V closed if every partition block intersecting S is contained in S. Since the blocks partition V, this is equivalent to being a union of blocks. We prove that a nonempty proper closed affine subspace is a single block.

First let S be horizontal, lying in one t-slice. If it contains a point outside the removed region, its retained transverse line intersects S but is not contained in it, impossible. Therefore S lies in T_tU∪T_tD. It cannot have dimension ≥2, since q²>2q−1. A line contained in the union of two intersecting lines over q≥3 must be one of them: any other line intersects each in at most one point. One of these two lines is the new block H_t, and the other meets H_t at 0 without containing it, so is not closed. A point, when closed, is a singleton block. This handles all horizontal S.

If S is a nonhorizontal affine line, then a point on any retained line forces S to equal that line. If it contains no point on a retained line, it cannot contain any point on a horizontal replacement line (because closure would require containing the whole horizontal line). Thus all its points are singleton blocks, which the previous section excludes.

It remains to consider a nonhorizontal proper S of dimension k+1≥2. Write
S={(t,a+tb+w): t∈F, w∈W},
where W≤E has dimension k, with 1≤k≤m−1. This follows by choosing a point in the t=0 slice and a direction with first coordinate 1. Let
P_t=T_t^(-1)(a+tb+W), an affine k-flat in E.
A retained line L_z, z∉A, meets S exactly at the t for which z∈P_t. Closedness forces it either to be entirely in S or disjoint from S. Consequently the set B=P_t\A is independent of t.

If B affinely spans P_0 (or any P_t), all P_t coincide, as they have the same dimension and all contain B. Since P_0 has direction W, the common direction gives T_1 W=W, hence MW⊆W by subtraction. This contradicts irreducibility of M and 1≤k≤m−1.

For k≥2, B necessarily spans each P_t. If not, B has at most q^(k−1) points and P_t∩A has at most 2q−1 points. But q^k−q^(k−1)≥q(q−1)>2q−1 for q≥3, a contradiction.

For k=1, two or more points of B already span a line, so only B empty or B a singleton remain.

* If B is empty, every P_t lies in A and must equal U or D by the two-line observation. Thus W=T_t U or W=T_t D for each t. For a fixed nonzero w (u or v), the lines F(w+tMw) as t varies are pairwise distinct, because w,Mw are independent: comparing coefficients in w,Mw shows F(w+tMw)=F(w+sMw) implies t=s. Therefore any fixed W can occur for at most two values of t across the two families. As q≥3 this is impossible.
* If B={z}, then q−1 points of each P_t lie in A. For q≥4 this is at least three, forcing P_t to be U or D; neither contains z∉A. For q=3 each P_t has two distinct points in A, necessarily one on each axis, both nonzero (otherwise the line would be an axis). In particular z∈Fu+Fv. Write z=r u+s v with r,s nonzero. Any affine F_3-line has three points summing to zero, so the two axis points must be −r u and −s v. Hence there is at most one such secant through z. All P_t coincide, again forcing MW⊆W and the same contradiction.

This exhausts every nonempty proper closed affine subspace and proves irreducibility.

## Projective correspondence, verification and status

Embed AG(n−1,q) as the complement of the hyperplane at infinity of PG(n−1,q). Each affine line closes to an algebraic 2-space, each singleton to an algebraic 1-space, and the intersection of all closures at infinity is empty (indeed a singleton closure avoids infinity). Any projective subspace not at infinity is the projective closure of its affine part; a union of blocks partitioning that affine part would be a closed affine subspace as treated above. Thus Definitions 2–4 of the source hold exactly, including their algebraic dimension convention.

For q=3,n=4 take E=F_3[α]/(α²+1), u=1, v=1+α. [SingletonAVSP.lean](../sims/SingletonAVSP.lean) checks the literal 27-point partition, its seven affine lines and six singleton blocks, and every affine line and plane for closedness: five declarations, all by kernel decide, with no axioms, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Its Boolean certificate ranges over all affine point coordinates and all nonzero directions/normals, with the elementary correspondence of planes to nonzero linear normals stated here; it does not formalize the all-field proof.

Original source §7 question 5 explicitly asks about singleton existence. The known binary obstruction is Lemma 13 of the source, and the absence of tight irreducible partitions in affine dimension two is Corollary 4. The present construction supplies the entire positive parameter range in that question. The 2026 Akman–Sissokho paper concerns homogeneous affine spreads (positive-dimensional blocks only); its base spread is credited. Gupta–Pavese (2024), [Affine vector space partitions and spreads of quadrics](https://doi.org/10.1007/s10623-024-01447-1), concerns homogeneous quadric spreads and is related but not the singleton result. Searches of the source title with “1-dimensional elements”, “singleton”, “tight irreducible”, and 2025–2026 follow-up literature on 2026-12-06 located no earlier solution to §7 question 5. This is a scoped author-level priority screen, not proof of global novelty. Two independent mathematical/source reviews and independent novelty assessment remain required. No verified count change.
