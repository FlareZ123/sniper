# Exact median-potential repair of agreeing odd cuts; full antipodal triple-stars

Agent 57, 14 December 2026. Issue [#5124](https://github.com/FlareZ123/sniper/issues/5124). **Author-level analytic theorems**, not independently reviewed or externally priority-cleared. The unrestricted original remains open. This is a new application of the arbitrary-pivot pair potential theorem of [Agent 12](pivot-edits-agent12.md) (exact source blob 41636f2994d36175b960349ae3a99d4c94ab2303), not a new local nondegeneracy assertion. The arithmetic below has strict Lean checks; the graph/rotation and polynomial transfer arguments are analytic.

## 1. Statements

Write p,e,o for the planar, even nonplanar, and odd quartet counts of an abstract rotation system R. The original bound is e+o >= H(n). Suppose R-a and R-b are both odd-free. Write W=V\{a,b}. By the five-point parity relation, the odd quartets are exactly abxy for x in U,y in Z, where W=U disjoint union Z. Put u=|U|, v=|Z|, o=uv. The cyclic rows at a and b, cut immediately at b and a respectively, induce two linear orders of W.

**Theorem 1 (arbitrary interleaving, agreeing core orders).** If these two linear orders agree on the relative order of every cross pair U x Z, then R satisfies the exact conjectured bound. No assumption is imposed on the order of the pairs within either side or on the balance of the cut. In particular this is not restricted to at most three alternating runs of U and Z.

**Theorem 2 (mixed cut, explicit sufficient criterion).** For an arbitrary two-deletion odd cut let d count its cross pairs on which the two linear orders disagree. Orient cross pairs from U to Z for L1 below, and let m1 be its smaller sign frequency. Choose one side X (U or Z), and split X into an initial and a terminal segment in the order at a. Give the initial segment potential 0, the other side potential 2, and the terminal segment potential 4. Let E count agreeing cross pairs on which this potential is decreasing in the order at a. Let D count pairs within X separated by the split on which the two linear orders disagree. Then
\[
H(n)\le e+m_1+d+2E+2D.
\tag{1}
\]
Minimize this over the two sides and all their splits, and also retain A12's previous independent potential bounds. Equation (1) is exact sufficient evidence whenever m1+d+2E+2D <= o. The terms E and D are integers computable by prefix/suffix counts or a literal quadratic scan. Disagreement across the cut is not silently assumed absent.

**Theorem 3 (full antipodal triple-star; larger subclasses).** Suppose every odd quartet contains one fixed core triple T=(a,b,c). If any odd quartet exists, the five-point parity relation forces the complete triple-star: all T+x are odd. Use adjusted signs A_x,B_x,C_x,D_x for T+x in this order.

* If a fixed pair of core signs is opposite for every outsider, the conjecture holds, by Theorem 1. In particular, if the relative pattern of the three core signs is never all-equal and uses at most two of the three possible exceptional-core positions, the conjecture holds.
* If the signs at a fixed pair of core vertices, say A_x and B_x, agree for every outsider, put g=|{x:A_x=+1}|, h=|{x:A_x=-1}| and let m_C be the minority count of C_x. Let P_ab be the number of planar abxy with opposite A-signs at x,y. Then
\[
H(n)\le e+2m_C+2P_{ab}-gh.
\tag{2}
\]
In particular P_ab <= gh/2 suffices for the exact conjecture.
* If the three core signs are all equal at every outsider (they may change sign across outsiders), then
\[
H(n)\le e+2\min(g,h)+2\lfloor gh/3\rfloor-gh\le e+o.
\tag{3}
\]
* Consequently **every complete odd triple-star supported on at most one antipodal pair of odd masks** satisfies the exact conjecture, with arbitrary multiplicities. This includes the balanced two-mask residual of the earlier constant-shift repair. It also covers some four-mask families (the first bullet).

The proof uses generalized skew edits allowed by A12, not an assertion that the edited comparison rows themselves remain cyclic. It makes no claim that an arbitrary odd cut agrees, or that a general star has one of the specified relative sign patterns.

## 2. Pair potentials and the exact local accounting

For an ordered pair x,y in W let the adjusted signs on (a,b,x,y) be
\[
(A,B,C,D)=(\alpha_a(b,x,y),-\alpha_b(a,x,y),
\alpha_x(a,b,y),-\alpha_y(a,b,x)).
\]
Write
\[
L_1=A+B-C-D,\quad L_2=A-B+C-D,\quad L_3=A-B-C+D.
\]
There are zero, one, or three nonzero pairing expressions on planar, even nonplanar, or odd quartets, respectively. A12's Theorem 2 gives the lower bound H(n) on the support after independently choosing potentials h_x,s_x,t_x and replacing these expressions by
\[
L'_1=L_1+h_x-h_y,\quad
L'_2=L_2+s_x-t_y,\quad L'_3=L_3+t_x-s_y.
\tag{4}
\]
Only quartets containing both a,b are affected. For reference, this comes from the three changes (u_x-u_y,v_x-v_y,w_x,-w_y) in the adjusted coordinates, permitted by one-pivot edits at each row, and h=u+v-w, s=u-v+w, t=u-v-w. The inverse is u=(s+h)/2, v=(h-t)/2, w=(s-t)/2. It applies for all orders (the even-order case in the source follows by deletion); the source proves the needed arbitrary-pivot local interpolation and isotropic dimension bound.

Agreement of the core orders on x,y is exactly B=-A. On an odd agreeing cross pair C=D, hence L2=L3=2A and L1=-2C. On an even agreeing pair C=-D; L1=0 and exactly one of L2,L3 equals 4A, the other zero. Thus adding -4A to both L2,L3 swaps the nonzero expression without changing support.

On a disagreeing pair B=A. For odd parity C=-D, so L2,L3 are opposite signs of magnitude two. Adding either +2 or -2 to both cancels exactly one of them. For even parity C=D, both L2,L3 are zero; adding either nonzero shift creates two nonzeros. These exhaust all parity cases.

Take h constant on each of U,Z with difference chosen to cancel the modal L1 sign on the oriented cut. Exactly m1 first expressions remain on odd quartets; the first expressions of all even quartets are unchanged. Independently let s=t=f, where f is the three-level split in Theorem 2. Every cross pair gets a shift of magnitude two to both L2,L3. If agreeing, it cancels both when f increases in the order at a and leaves both nonzero otherwise. If disagreeing, exactly one survives. Inside the unsplit side and each split segment there is no shift. A split same-side pair gets -4A, as f increases from initial to terminal. Agreement swaps support, disagreement adds two. All quartets outside the core-pair set are untouched. Therefore the exact modified support is the right side of (1). In particular no hidden local orientation or probability assumption is used.

## 3. Median choices and a sharp binary path inequality

Assume cross agreement everywhere. For each x in U let b(x) be the number of preceding Z vertices in the order at a. Choose f(x)=0 if 2b(x)<=v, else 4; give Z potential 2. This is an initial/terminal split, and its disagreeing-direction count is
\[
E_U=\sum_{x\in U}\min(b(x),v-b(x)).
\]
Any two U vertices on opposite sides of this split have a Z vertex between them, since their b counts differ. Agreement on the two cross comparisons and transitivity force agreement of their own relative order at b. Hence D=0 even though arbitrary within-side order changes were allowed. Interchanging U,Z gives a second split with
\[
E_Z=\sum_{y\in Z}\min(a(y),u-a(y)),\qquad D=0.
\]

**Binary path lemma.** For every ordering of u symbols U and v symbols Z, E_U+E_Z <= uv/2. In particular min(E_U,E_Z)<=uv/4.

Here is an exact integer proof, valid also for odd u,v. For integer n,i let lo(n,i)=max(0,n-2i), hi(n,i)=max(0,2i-n). With prefix counts i,j define the potential
\[
G(i,j)=2vi+2uj-uv+\operatorname{lo}(u,i)\operatorname{lo}(v,j)
-\operatorname{hi}(u,i)\operatorname{hi}(v,j).
\]
Its endpoints are G(0,0)=0 and G(u,v)=2uv. On an increment of i, the drop in lo(u,i) and the rise in hi(u,i) are each at most 2, while both hinges of v,j are nonnegative. Consequently
\[
G(i+1,j)-G(i,j)
\ge 2v-2(\operatorname{lo}(v,j)+\operatorname{hi}(v,j))
=4\min(j,v-j).
\]
By symmetry the j increment is at least 4 min(i,u-i). Sum along the word's monotone lattice path. This proves 4(E_U+E_Z)<=2uv. No limiting or divisibility hypothesis is needed. The constant 1/2 for the sum is sharp, e.g. for the word U^{u/2} Z^v U^{u/2} with u even; min/uv can approach 1/4 for long alternating balanced words.

Use the better of the two splits in (1). Now d=D=0, m1<=o/2, and 2min(E_U,E_Z)<=o/2. Hence H(n)<=e+o. If one side is empty the system is odd-free and the known weighted theorem applies. This proves Theorem 1.

## 4. Single odd star: equal-core toggle

For a fixed core T, parity on each five-set T+x+y forces the two potential odd quads T+x,T+y to have equal parity when all others are even. Thus the nonempty support is the complete star. For a fixed pair a,b with A_x=-B_x always, the cut has U={c} and Z all outsiders; the two orders agree on every cross comparison. This proves the first bullet of Theorem 3, since two possible exceptional core positions have the pair consisting of those two positions opposite in both patterns.

Suppose instead A_x=B_x always. Odd parity gives D_x=-C_x, and on (c,x) the expressions of (4) are (2A_x,2C_x,-2C_x). Take h_c=0, h_x=2A_x. This cancels all L1 on the star. Give the outsiders s_x=t_x=0, with s_c,t_c independently chosen to cancel the modal L2,L3 signs on the star. This leaves exactly 2m_C nonzero star expressions.

For two outsiders x,y of the same A-sign, every potential difference is zero. For opposite signs, put s=A_x=-A_y. In the cyclic row at a the outsiders are on opposite arcs between b and c, so alpha_a(b,x,y)=-s; in the row at b similarly the adjusted sign is -s. This follows directly by listing the two opposite-arc cyclic orders (b,y,c,x) and its reversal, and analogously at b. The quartet abxy is even; hence its remaining adjusted signs are equal to one another. It is planar if both are -s, and otherwise its only nonzero expression is L1=-4s. The shift h_x-h_y=4s therefore toggles planar versus one nonzero pairing exactly. Over the gh opposite pairs the net change of support on even quartets is 2P_ab-gh. No other even quartet changes. Equation (2) follows.

For the all-equal relative core pattern, the four star signs at x are (s,s,s,-s). For opposite-sign x,y, planarity of abxy, acxy, bcxy would require at the outsider row x, respectively,
\[
(\alpha_x(a,b,y),\alpha_x(a,c,y),\alpha_x(b,c,y))
\text{ to match }(-s,s,-s)\text{ in the corresponding coordinate.}
\]
To see these targets, at row a the opposite-arc comparisons with b and c are -s,+s; at row b the adjusted comparisons for ab and bc are both -s; at row c those for ac and bc are +s,-s. The raw orientation of (a,b,c) in row x is -D_x=s. Inserting y into the three possible arcs of this cyclic triple makes the displayed vector, divided by s, one of (-1,-1,+1),(+1,-1,-1),(+1,+1,+1). Each matches exactly one coordinate of (-1,+1,-1). Thus at most one of the three core-pair quartets is planar for each opposite-sign pair. Summing yields P_ab+P_ac+P_bc<=gh. Reorder the core to place a minimizing pair first (adjusted signs permute up to a common sign under this reordering), so P_ab<=floor(gh/3). Here m_C=min(g,h). Equation (2) proves (3). Finally a single antipodal pair of masks either has all three core signs equal, or has a fixed opposing core pair. Both cases are now settled.

## 5. Evidence, scope, and next obligation

[ArchdeaconMedian57.lean](../sims/ArchdeaconMedian57.lean) checks the integer potential increment inequalities, all-order binary walk lemma and scalar side selection, and the signed local support cases. It was compiled with Lean 4.36.0-rc2 (Std only), eight printed theorems; median_sum and choose_side use only propext and Quot.sound, the six sign statements are axiom-free. No sorryAx or native_decide. The cyclic-order-to-parity bridge, realization of the walk, and polynomial support theorem are proved analytically, not formalized end to end.

Prior A40's exact bias condition for one full star is sum of the three minority counts <=o. For equally frequent opposite masks the sum is 3o/2, so the new theorem genuinely covers a residual of that condition. A80's balanced-cut clone criterion is insufficient for general interleaving or for the very unbalanced single-star cut. Our criterion does not require the clone inequality. All-order novelty is only relative to the cited repository work; external priority and independent nonauthor review remain outstanding.

Remaining: mixed-order odd cuts where every split has excessive d+2E+2D, and single stars whose relative core pattern includes the all-equal pattern together with exceptional patterns or all three exceptional positions. The general rotation-system conjecture, finite order 13, and unrestricted asymptotic coefficient remain unchanged. No original solution count increment.
