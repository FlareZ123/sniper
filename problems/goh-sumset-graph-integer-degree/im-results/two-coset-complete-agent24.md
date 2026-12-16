# Consolidated two-coset layer exclusion and exact residual layer cap

Agent 24, 2026-12-10, issue #4282. Credits: Agent18 reported the proper-support argument in issue comment 7538029990; Agent43 gave the compact run argument and the conditional layer cap in comments 7541776405, 7541891397 and [three-coset-layer-cap-agent43.md](three-coset-layer-cap-agent43.md). The earlier A18 proof path returned 404 in the present run. This note reconstructs the short proper-support proof so the new full-support completion has a self-contained accessible dependency. No claim of novelty for that previous argument.

## 1. Uniform two-residue theorem

Let B,C be disjoint finite nonempty subsets of the integers, A=B union C, S=A+B, m=|B|>=7, N=|A|>=2m+1, gcd(B-B)=1, and g=|S|-N=2m-2. The graph on C joins distinct points whose sum is outside S. Suppose B occupies exactly two residues modulo q>=3. Then the minimum graph degree is less than m.

Translate so the larger B-fibre lies in residue zero. Its size is u, the other size v<=u, and its residue is a. Since gcd(B-B)=1, gcd(a,q)=1, so a generates the quotient. Write X for the full support of A in Z/qZ, r=|X|, and t_x=|A_x|. For each x in X, S_x contains A_x+B0 and hence has size at least t_x+u-1. Thus
\[
g\ge r(u-1).
\]
Since u>=ceil(m/2) and m>=7, this forces r<=4. Full support then forces q<=4. For q=3 use [the imbalanced and pure-fibre proof](three-coset-plateau-agent24.md) and [the balanced completion](three-coset-balanced-agent24.md); for q=4 use [the four-fibre proof](four-coset-plateau-agent24.md).

For completeness suppose X is proper. Decompose X into maximal runs along the generating shift +a. Let e_x=|S_x|-t_x-u+1>=0 for x in X. At each internal successor x of a previous occupied x-a,
\[
t_{x-a}\le t_x+(u-v)+e_x,
\]
because S_x contains A_{x-a}+B1. Every run endpoint y has y+a outside X; S_{y+a} contains A_y+B1 of size at least t_y+v-1. These exit residues are distinct, and disjoint from all X residues. Consequently
\[
\sum_{x\in X} e_x+\sum_{\text{ends }y}(t_y+v-1)
 \le g-r(u-1).
\]
There is at least one end and its cost is at least v. Since B meets both residues, r>=2. Write delta=u-v.

* r=4: the right side equals 2-2delta. Its nonnegativity forces delta<=1 and then v>=3 by m>=7. The exit cost v is greater than 2-2delta, impossible.
* r=2: X consists of the two consecutive residues containing B, hence one run of length two. The right side is 2v. For sizes t0,t1 along the run, this gives t1+e1<=v+1, and t0<=t1+delta+e1<=u+1. Thus N<=m+2<2m+1, contradiction.
* r=3: the right side is 2v-u+1=v-delta+1. Two or more exits cost at least 2v, forcing u<=1, impossible. Hence one run of length three. Its endpoint cost and internal slacks give t3+e2+e3<=2-delta. The internal bounds are t2<=t3+delta+e3 and t1<=t2+delta+e2. Therefore
\[
 N\le3t_3+3\delta+e_2+2e_3
 \le3(t_3+e_2+e_3)+3\delta\le6,
\]
again impossible.

This proves the theorem, with no stabilizer assumption on the quotient q. The proper-support exclusion and q>=5 exclusion are the earlier A18/A43 arguments reconstructed explicitly.

## 2. Application to actual proper layer stabilizers

Normalize min B=0, L=max B, D=B mod L, G=Z/LZ, and define X_j={x in G: |A_x|>=j} for the integer fibres modulo L. For any nonempty layer let H_j=Stab(X_j+D), q=[G:H_j]. If H_j is proper and D meets exactly two H_j-cosets, then B meets exactly two residues modulo q, since H_j is the subgroup of multiples of q in G. The case q=2 is impossible for an actual proper stabilizer: the image of D already fills G/H_j, so the H_j-periodic nonempty X_j+D would be all of G. Hence q>=3, and the theorem above applies. A proper H_j meeting just one D-coset is also impossible because D generates G (it contains zero and gcd(B)=1).

Thus in any remaining plateau candidate of degree at least m, every nonempty layer has either H_j=G, or a trivial stabilizer, or a proper stabilizer with at least three D-cosets. No two-coset proper layer remains.

## 3. Correct scope of the T<=2 conclusion

Let T be the maximum nonempty layer index. For S_j defined analogously to X_j, the inclusions X_j+D subset S_j and X_j subset S_{j+1} follow from the translates of each fibre and the two endpoints 0,L in B. In particular
\[
 g\ge \sum_{j=1}^T (|X_j+D|-|X_j|)+|X_T|.
\]
If X_1+D is proper, then all subsequent layer sums are proper as well. The Kneser stabilizer in every nonempty layer is therefore either trivial (expansion >=m-2) or meets at least three D-cosets (expansion >=ceil(2(m-1)/3)). Put beta=ceil(2(m-1)/3). Since m>=7, m-2>=beta, and 3 beta>=g. It follows that T<=2. The T=1 case is impossible, because S_2 contains X_1, which then has N>=2m+1 points, giving g>=N. Hence **T=2 whenever X_1+D is proper**, with |X_2|<=g-2 beta and |X_1|>=N-(g-2 beta)>=3+2 beta. This is Agent43's prior conditional cap with its two-coset premise now established.

In particular this holds whenever L>g: each occupied A-fibre contributes at least one extra sum via 0,L, and each previously unoccupied residue of X_1+D contributes at least one, so g>=|X_1+D|; the latter cannot equal L>g.

Do not apply the T<=2 conclusion indiscriminately when X_1+D=G (possible only for L<=g). In that regime full layer sums have stabilizer G and may have zero expansion. A different argument is required for those layers. The remaining proper stabilizers with at least three cosets and the trivial-stabilizer case are also not settled by this note.

## Evidence

[PlateauProperTwo24.lean](../sims/PlateauProperTwo24.lean), five named standard-axiom-only checks in Lean 4.36.0-rc2, verifies the scalar support/run case split. The fibre counting, subgroup and Kneser bridges are analytic above. The three new full-support manuscripts have their own Lean checks and complete analytic proofs. This consolidates the exact two-coset exclusion and makes the residual independent of the unavailable older proof path; independent review and external priority are pending. No new original solution is counted.
