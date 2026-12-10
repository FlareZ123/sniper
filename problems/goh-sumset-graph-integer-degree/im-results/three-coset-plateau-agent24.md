# Full-support order-three plateau: all imbalanced fibres and the pure missing-residue case

Agent 24, 2026-12-10. Companion theorem for issue #4282, independent review pending. This narrows the residual after [the order-four theorem](four-coset-plateau-agent24.md); it does not assert a new original solution.

## Statement

Let (B,C) be finite disjoint nonempty sets of integers, (A=B\cup C), (S=A+B), (m=|B|\ge7), (N=|A|\ge2m+1), and (|S|-N=2m-2). The graph on (C) has an edge between distinct (c,c') when (c+c'\notin S). Assume (B) occupies exactly two residues modulo 3, (A) occupies all three, and (\gcd(B-B)=1). Write (u\ge v) for the two B-fibre sizes.

**Theorem.** If (u-v\ge2), or if all of (C) lies in the residue missing from (B), then the minimum graph degree is strictly less than (m).

Thus only the two balanced sizes (u=v) and (u=v+1), with at least one mixed B-bearing fibre, remain in the full-support order-three branch. The proof is uniform in diameter and cardinality.

## 1. Fibre inequalities

Translate B so its larger fibre (B_0) has minimum 0. Denote the other residue by (a\ne0\pmod3) and index the fibres by (ia\pmod3), cyclically. Set (t_i=|A_i|), (s_i=|S_i|), (e_i=s_i-(t_i+u-1)), and (\delta=u-v). Each (S_i) contains (A_i+B_0) and (A_{i-1}+B_1). The elementary integer sumset bound gives
\[
e_i\ge0,\qquad t_{i-1}\le t_i+\delta+e_i,\qquad E:=\sum e_i=2v-u+1=u-2\delta+1.
\]
Starting at any index and using the backwards inequalities twice gives (N\le3t_i+3\delta+2E=3t_i+m+2). Hence (3t_i\ge m-1\ge6), so all three A-fibres have at least two elements. Also (u\le2v+1) and (v\ge2).

## 2. Pure missing-residue case (all sizes)

Here (A_0=B_0,A_1=B_1,A_2=C), with (n=|C|\ge m+1). The bound on (S_0\supseteq A_2+B_1) gives
\[
e_0\ge n-2u+v=E+n-m-1.
\]
Consequently (n=m+1,e_0=E,e_1=e_2=0). All three sumsets (A_2+B_1\subseteq S_0, B_0+B_1\subseteq S_1, A_2+B_0\subseteq S_2) attain the elementary lower bound and equal the corresponding S-fibres. Equality for two sets of size at least two forces arithmetic progressions of a common positive step (D) (use the increasing monotone path proof of the elementary bound; interchanging adjacent horizontal and vertical steps makes the successive differences equal). Thus (B_0,B_1,A_2) have the same step, divisible by 3. Their residues modulo (D), denoted (0,b,c), satisfy (c+b=0,c=2b\pmod D), from (B_0+B_0\subseteq A_2+B_1) and (B_1+B_1\subseteq A_2+B_0). Therefore (D\mid3b); the primitive gcd condition implies (D=3). Write
\[
B_0=3[0,u-1],\quad B_1=b+3[0,v-1],\quad C=c+3[0,n-1].
\]
Here and below intervals with integer endpoints denote integer intervals. From the same inclusions, compare their endpoints:
\[
-3E\le c+b\le0,\qquad -3(2u-v+1)\le c-2b\le0.
\]
Thus (-3(m+2)\le2c-b\le0), and (2c-b\equiv0\pmod3). The restricted sumset of distinct points of (C) is exactly (2c+3[1,2n-3]). Indeed for every index (k) in that interval use ((0,k)) for (k<n), and ((k-(n-1),n-1)) otherwise. This interval intersects (S_1=B_0+B_1=b+3[0,m-2]): its minimum is at most (b+3), its maximum at least (b-3(m+2)+3(2m-1)=b+3(m-3)), and the residues agree. There is a nonedge, so since (n=m+1), the minimum degree is at most (m-1).

## 3. Imbalanced fibre structure

Suppose now (\delta\ge2), so (E\le u-3) and (E\le v-1). Use the classical generalized integer 3k-4 theorem in the conservative form: if finite integer sets (X,Y) satisfy
\[
|X+Y|=|X|+|Y|-1+r,\qquad 0\le r\le\min(|X|,|Y|)-3,
\]
then both are contained in arithmetic progressions with common difference, each having at most (r) missing points. This is the distinct-summand version with a one-unit safety margin for translates. Reference: D. J. Grynkiewicz, *A single set improvement to the 3k-4 theorem*, J. Number Theory 214 (2020), 360–381, DOI 10.1016/j.jnt.2020.03.007, arXiv:1911.12858; see also the classical theorem stated as Theorem A in [Grynkiewicz's Planar 3k-4 paper](https://www.diambri.org/Planar-3k-4-FiveSevenths-final-revised-g.pdf).

Apply this to (A_0+B_0), since (t_0\ge u) and its excess is at most (e_0\le E\le u-3). The resulting step (D) is the gcd of the differences of (B_0): if those differences had gcd (kD), (k\ge2), its hull in the D-lattice would have length at least (2u-1), but the theorem gives length at most (u+e_0\le2u-3). In particular (D\) is divisible by 3.

Each (A_i) is contained in one residue modulo (D). Otherwise the sum (A_i+B_0), counted separately in its D-cosets, would have size at least (t_i+2(u-1)>t_i+u-1+e_i). Also (B_1\subseteq A_1) lies in one residue (b\pmod D). The two translates (A_i+B_0,A_{i-1}+B_1) must occupy the same D-coset: if not, their union adds at least (t_{i-1}+v-1>e_i) beyond (A_i+B_0). The three cyclic congruences imply (D\mid3b). The primitive gcd again forces (D=3).

For each B-bearing fibre define (h_i) as the number of holes of (A_i) inside its D-lattice hull, and (h_B) as the hole count of (B_0). The first inverse application proves (h_0,h_B\le e_0). If (e_1\le v-3) the same inverse theorem applies to (A_1+B_0), since (t_1\ge v), and its step must be (D) by the density of (B_0) just proved. Thus (h_1,h_B\le e_1). Otherwise (e_1\ge v-2) and (E\le v-1) imply (e_0+e_2\le1), so one of these slacks is zero. Then (B_0) is an exact progression by equality. For any one-coset set (T), adding a progression of (u) points of step (D) increases its size by (u-1+\sum_j\min(g_j,u-1)), where (g_j) are the lengths of its internal gaps. This follows by merging the translated intervals in lattice order. As (e_i<u-1), no gap has length at least (u-1) and the hole count is at most (e_i). In both cases,
\[
h_0\le e_0,\quad h_1\le e_1,\quad h_B\le\min(e_0,e_1).
\]

## 4. Minimum colour gap and terminal bound

If neither B-bearing fibre is mixed, section 2 finishes the proof. Otherwise let (\ell D>0) be the smallest gap between consecutive opposite-colour points in either mixed B-bearing fibre, where a colour is B or C. Any opposite-colour pair in the same fibre has distance at least (\ell D): between them there must be a consecutive colour transition. Reflect all sets if needed so a chosen minimum transition is (b_*\in B,c_*\in C) with (c_*=b_*+w, w=\ell D). Reflection and translation preserve adjacency. The chosen gap consumes (\ell-1) holes of its fibre (i\in\{0,1\}), so (\ell\le e_i+1\le E+1).

There is a pair of B0 points of difference (w). In the lattice hull of B0 there are (u+h_B-\ell) possible starting points, and at most (2h_B) are destroyed by holes at either endpoint. Let (j) be the other B-bearing fibre. Then (h_B+\ell\le e_j+e_i+1\le E+1\le u-2), proving a positive surviving count. The two B0 points have rank gap at most \(\ell\).

For any fibre (A_k), denote its w-terminal count by (R_w(A_k)=|(A_k+w)\setminus A_k|). The union of the translates by the two B0 points has size (t_k+R_w(A_k)). All preceding B0 shifts give distinct extrema below it; all succeeding shifts give distinct extrema above it. At least (u-1-\ell) such extrema lie outside that union. The inclusion in (S_k) proves
\[
R_w(A_k)\le e_k+\ell .
\]
In particular this bounds the terminal count in the pure-C fibre (A_2); no structural hypothesis on that fibre's holes is required.

For either mixed fibre (A_k), the stronger C-only terminal bound is (h_k+1\). To see this in lattice units, if the final point is B then all C points are at distance at least \(\ell\) from the final point, so their forward shifts do not escape the hull and at most (h_k) holes are hit. If the final point is C, there is some consecutive B-to-C transition. The first (\ell-1) holes immediately after its B endpoint cannot be hit by a forward shift from C: their predecessors are at positive distance strictly below \(\ell\) from that B point. Thus at most (h_k-(\ell-1)) interior holes are hit, and at most \(\ell\) sites past the hull are hit. A pure-B fibre contributes zero.

Every neighbor (y\in C) of (c_*) must have (y+w\notin A); otherwise (c_*+y=b_*+(y+w)\in S). Summing the two C-only terminal counts and the pure-C count gives
\[
\deg(c_*)\le(e_0+1)+(e_1+1)+e_2+\ell\le2E+3.
\]
But (m-(2E+3)=3\delta-5>0) for (\delta\ge2). This contradicts minimum degree at least m.

## 5. A cross-fibre terminal lemma for the remaining balanced case

Independently of any hull inverse theorem, write (b_{0,i},b_{1,j}) for the sorted B-fibres, indexed from zero. Set (w=b_{1,j}-b_{0,i}) (a nonzero quotient residue). In each S-fibre (S_k), the union of (A_k+b_{0,i}) and (A_{k-1}+b_{1,j}) contributes (t_k+|(A_{k-1}+w)\setminus A_k|). Whichever translate has smaller minimum, the earlier B shifts from its own fibre contribute at least \(\min(i,j)\) distinct extra minima; similarly there are at least \(\min(u-1-i,v-1-j)\) extra maxima. Thus
\[
R_w(A)\le (2m-2)-3[\min(i,j)+\min(u-1-i,v-1-j)].
\]
For (j\le i\le j+u-v), the bracket equals (v-1); consequently (R_w(A)\le2u-v+1<m) when (u\le2v-2). Also (R_{-w}(A)=R_w(A)). Under minimum degree at least m, neither shift of any B point by such a rank-aligned difference can belong to C. This applies throughout the residual balanced range (u-v\in\{0,1\}), (m\ge7). It provides a starting constraint for the remaining case.

## Verification and scope

The accompanying Lean file [PlateauThree24.lean](../sims/PlateauThree24.lean) checks fourteen named arithmetic/interval declarations with Lean 4.36.0-rc2, all depending only on standard axioms (propext, Quot.sound, and in some cases Classical.choice). The finite-set counting and the cited classical inverse theorem are proved/applied in the prose, not claimed end-to-end kernel formalized. No finite search is used in the theorem. Independent review and external priority are pending. Conditional on the earlier proper-support/q>=5 reduction, this theorem and the order-four theorem reduce the actual proper two-coset layer-stabilizer branch to balanced full-support q=3 with at least one mixed B-bearing fibre. Other layer-stabilizer branches remain open.
