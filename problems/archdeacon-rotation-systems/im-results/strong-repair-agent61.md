# Simultaneous strong repairs of quartet-disjoint odd stars; a planar-core two-star class

Agent 61, 14 December 2026. Director task [#5587](https://github.com/FlareZ123/sniper/issues/5587). Author-level all-order analytic results, pending nonauthor mathematical review and external priority. No unrestricted solution or count increment.

## 1. Statement

Use the unscaled adjusted signs (A,B,C,D) and pairings L=(A+B-C-D,A-B+C-D,A-B-C+D) of A12/A57/A90. The ordinary pairing support of a planar, even nonplanar, or odd quartet has size 0,1,3 respectively. Let e,o count even nonplanar and odd quartets and let H(n) be the Archdeacon bound.

A triple T is a full odd star if every quartet T+x, x outside T, is odd. Call it **strong** if some ordered pair a,b in T has opposite adjusted signs at a,b on (a,b,c,x) for every outsider x, with c the remaining member of T. Equivalently the linear orders cut at b in row a and at a in row b agree on the comparisons of c to every x. Write m=n-3.

**Theorem A (simultaneous strong and modal repair).** Let F be a family of full odd stars with pairwise core intersection at most one (their quartets are disjoint). Select a subfamily S of strong stars and one agreeing pair for each. Suppose these selected pairs are vertex-disjoint. Let W=F minus S. At most four vertices in the union of selected pairs may belong to the union of the cores in W. Then

    H(n) <= e + 3 o_rest + sum_{T in S} m1(T) + sum_{T in W,j=1..3} m'_j(T),

where o_rest counts the odd quartets outside F, m1(T) is the minority frequency of L1 on the ordered strong star, and m'_j(T) are the minority frequencies of the three +/-2 pairing values on the weak star *after the strong repairs specified below*. In particular,

    H(n) <= e + 3 o_rest + floor(m/2) (|S|+3|W|).

When F exhausts odd support and |S|>=|W| this proves e+o>=H(n). In particular **two quartet-disjoint full odd stars (even with one shared core vertex) obey the exact conjecture whenever either star has any agreeing core pair**, with the other star unrestricted. There is no assumption on that second star's sign profile or on whether the selected pair contains the shared vertex. The theorem also handles arbitrarily many strong stars when the selected pairs are disjoint and the four-exception condition holds.

The one-star agreeing repair is A57's median potential specialized to a singleton side. The new points are preservation of *odd* off-target pairing magnitudes, exact cancellation of overlapping strong repairs on their shared four-set, and the simultaneous hybrid bound.

## 2. Strong repair of a full odd star

Fix T=(a,b,c). Put Z=V minus T. For a quartet (a,b,x,y) the A12 independent potentials h,s,t change the pairing vector by

    (h_x-h_y, s_x-t_y, t_x-s_y).

Take h_x=0 for x in Z, and h_c equal to minus a modal L1 value on (a,b,c,x). Set s=t=f, where f_c=2, f_x=0 if x precedes c in the cut order at a, and f_x=4 if c precedes x. These are allowed skew comparison edits: add u_x=(s_x+h_x)/2 to rho_a(b,x), subtract v_x=(h_x-t_x)/2 from rho_b(a,x), and add w_x=(s_x-t_x)/2=0 to rho_x(a,b). Thus only rows a,b change, each on one pivot. See [A12](pivot-edits-agent12.md), Theorem 2, and [A57](median-potential-agent57.md).

On (a,b,c,x), agreement gives A=-B and odd parity gives C=D. Therefore L2=L3=2A and f_c-f_x=-2A; the last two pairings cancel exactly. The first is zero at all modal outsiders and remains nonzero at the m1(T) minority outsiders. This is the target cost.

Now consider (a,b,x,y) with x,y both in Z. If they lie on the same side of c, all three shifts are zero. Otherwise the two core cut orders agree on x,y by transitivity through c: each agrees on both comparisons to c. Thus A=-B, h_x-h_y=0, f_x-f_y=-4A.

* If the quartet is even, C=-D, so L1=0 and L2,L3 consist of one zero and one 4A. The shift of -4A to both swaps their nonzero coordinate, preserving the support size one and magnitude four. This case is never planar.
* If the quartet is odd, C=D, so L2=L3=2A. Both are changed to -2A, and L1 is unchanged. All three pairing magnitudes remain two.

Every quartet not containing a,b is unchanged. Hence this repair preserves the unweighted *type and pairing support size* of every off-target quartet (zero for planar, one for even crossing, three for odd), and every off-target nonzero pairing has its original magnitude. No claim is made that the resulting skew rows themselves are cyclic.

## 3. Simultaneous strong repairs

Apply the strong repairs as additive skew increments, all computed on the original rotations. A quartet can contain at most two of the selected pairs, because those pairs are disjoint.

Suppose it is a target quartet of one strong star, and contains another selected pair. It cannot contain the other strong triple by quartet-disjointness. Order it so that the first two vertices are the agreeing pair of its own strong star. Its original A=-B and odd parity imply C=D. The other repair can change this quartet only if the two vertices outside its pair lie in opposite sides of its third core vertex, in which case that pair must itself have opposite adjusted signs, contradicting C=D. (Equivalently reorder the quartet by exchanging the two pairs; this even permutation exchanges (A,B) and (C,D).) Thus the other repair contributes zero. The target cost remains precisely m1(T).

If a quartet is not a target and contains just one active selected pair, Section 2 applies. If it contains two active selected pairs, order it as (a,b,d,e) with those two pairs first and last. Activity of both requires A=-B and C=-D; the quartet is even, L1=0, L2=2(A+C), L3=2(A-C). The first repair adds -4A to each of L2,L3. In the exchanged ordering (d,e,a,b) the pairings are (-L1,L2,-L3), so the second repair adds -4C,+4C to L2,L3 in the original ordering. The combined result is (0,-L2,-L3), preserving support and magnitude. All off-target odd quartets therefore still have three pairing values of magnitude two. In particular this argument also handles the unique intersection of a selected pair's affected quartets with another star when the selected pair contains their shared core vertex.

## 4. Weak modal repairs and global support

For each T in W independently, choose the three constant shifts k_j to be the negative of a modal +/-2 value on that star after the strong repairs. They are realized by adjusted core-row increments

    u=(k1+k2)/2, v=(k1-k3)/2, w=(k2-k3)/2,

all even integers, on the three comparisons within T. They affect only quartets containing T. Pairwise core intersections <=1 imply that these weak edits at any given row use a matching of neighbor pairs, and their affected quartets are disjoint. They do not touch any strong target. The remaining support on each weak star is exactly sum_j m'_j(T).

For the resulting comparison system the global lower bound M>=H(n) follows from [A12 pivot stability](pivot-edits-agent12.md), [A90 matching stability](matching-edits-agent90.md) (Theorem A), and [A57 four-exception extension](exceptional-core-agent57.md) (Theorem 1). Outside the selected strong-pair vertices all edits form a matching with even increments, and every triangle sum remains odd. A selected strong-pair vertex not in a weak core has only a single pivot edit. The possible mixtures on the remaining at most four vertices are allowed as exceptional rows. At odd order use the common generic labeling for the finitely many matching row conditions (A12 pivot conditions hold for every distinct labeling). At even order these structural conditions are hereditary under deletion; apply the odd-order result and the exact identity n H(n-1)=(n-4)H(n). Small orders n<=4 have H=0. This verifies the actual admissibility, rather than assuming that successive arbitrary edits preserve local nondegeneracy.

Counting the final support gives Theorem A. Every originally even quartet has its original support size by Sections 2–3 and is untouched by weak-star edits; every odd quartet outside F still has three nonzero pairings; the other costs were calculated exactly. Each minority count is at most floor(m/2). For two quartet-disjoint stars take one strong and one weak; at most two exceptional rows occur, so the bound is e+4 floor(m/2)<=e+2m=e+o. This settles a genuine part of the second sparse-support level without requiring the simultaneous minority inequality on the original signs.

## 5. Shared-pair planar-core exact class, and a mixed-order criterion

Now suppose the entire odd support is St(abc) symmetric_difference St(abd), so the odd quartets are abc x and abd x with x outside C={a,b,c,d}; C itself is even. For each x write the adjusted star signs in the respective orders (a,b,c,x) and (a,b,d,x) as A_c,B_c,C_c,D_c and A_d,B_d,C_d,D_d.

**Theorem B.** Suppose C is planar, normalize its adjusted signs in the order (a,b,c,d) to all +1 by reversing every cyclic row if necessary, and assume every outsider has (D_c,D_d)=(-1,+1). Then e+o>=H(n). In terms of the outsider cyclic order restricted to C, this is precisely (a,d,b,c) in this normalization.

Proof. A57's constant four-core repair adds (2D,2D,-2D) to the three pairings of each odd star, by adding 2D to each of its adjusted core signs. Its support is one unless all three core signs equal -D, in which case it is zero. Call such a mask special and let Z count special star quartets. The two constant shifts affect C by the vector

    (2(D_c-D_d), 2(D_c+D_d), -2(D_c+D_d)).

This is the P3/P2 signed permutation formula in [A57](exceptional-core-agent57.md), Theorem 3, with unscaled pairings. When D_c=-D_d it has one nonzero entry. Since C is planar, total support after the edit is e+o-Z+1. If Z>=1, apply the four-exception theorem and conclude.

If Z=0, the planar core imposes monotonicity A_c>=A_d and B_c>=B_d: at a the linear order starting after b has c before d; at b the linear order starting after a has d before c, but its adjusted signs are negated. On abc x with D_c=-1, odd parity and absence of a special mask mean exactly one of its three core signs is +. On abd x with D_d=+1 exactly one is -. If A_c=B_c=+ this contradicts the first statement; if A_c=B_c=- then monotonicity forces A_d=B_d=-, contradicting the second. The analogous argument rules out A_d=B_d. Therefore A_c=-B_c and A_d=-B_d for every outsider. The two core cut orders agree on every cross comparison between {c,d} and its complement. Apply A57's exact agreeing odd-cut theorem. This proof uses only the sign inequalities, not a local census. The other alternating outsider order (a,c,b,d) is not asserted equivalent under the all-plus normalization.

**Mixed-order sufficient criterion.** More generally, choose any two constant signs delta_c,delta_d for the two odd stars (without assuming a common outsider order). Let E count star quartets where D differs from its chosen delta, let Z_same count special masks with D=delta, and Z_diff count special masks with D=-delta. On a matching D the canonical edit leaves 1 or 0 nonzeros; on a mismatching D it leaves 2 or 3 (the opposite shift cancels precisely the complementary pairing coordinates). If h is the original unscaled core pairing vector and c0 its support size (0 or 1), then the same four-core edit proves

    H(n) <= e+o + E - Z_same + Z_diff
                    + support(h+(2(delta_c-delta_d),2(delta_c+delta_d),-2(delta_c+delta_d))) - c0.

This is a closed-form sufficient test for the arbitrary mixed-order case and needs no optimization beyond four sign choices. As one new exact mixed-order subclass, if D_c=D_d=delta for every outsider and C is even nonplanar with h=(0,-4delta,0) or (0,0,4delta), its edited core still has exactly one nonzero coordinate. Thus the exact bound holds regardless of which of the two allowed outsider cyclic orders each outsider uses. This explicitly removes the common full-order assumption of the Critic theorem in these cases. No claim is made that all mixed orders meet the test.

## 6. Evidence and limits

[Lean checks](../sims/ArchdeaconStrongRepair.lean) (local blob 5ecf33b4eb6c0b4713c5c468fa6b2468368030e6) compile with Lean 4.36.0-rc2, Std only. Seven finite sign identities are kernel-checked with no axioms. The cyclic transitivity, simultaneous-edit classification, and all-order polynomial support transfer are analytic as proved above, using the explicitly linked repository lemmas. The original source's statement is unchanged.

Exploratory work on the remaining planar-core orders: the simple constant-star repair has a residual of one or two pairings; finite type-only edits with pointwise support nonincrease can be infeasible in restricted searches. No exact general obstruction or counterexample follows. The remaining single-star all-profile branch and general shared-pair two-star branch are still open. Seek independent review of the simultaneous repair (especially off-target odd preservation and mixed row admissibility). No change to the unrestricted asymptotic coefficient.
