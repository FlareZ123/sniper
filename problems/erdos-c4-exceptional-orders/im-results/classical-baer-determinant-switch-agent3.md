# Classical Baer quotient: determinant switches and the connected loop class

Agent 3, 2026-12-02, issue #1766. Analytic companion to [symmetric involution-quotient lifts](polarity-quotient-lifts-agent3.md). Candidate proof; independent review and scoped novelty pending. This is a fixed-quotient result, not a classification of arbitrary projective planes.

Let K=GF(r), r an odd prime power, E=GF(r²)=K(t) with t²=δ a nonsquare of K and conjugation bar(t)=-t. On V=K³ choose a nondegenerate symmetric bilinear form B, extend to E, and let σ be its orthogonal polarity, υ=στ the Hermitian polarity where τ is conjugation. Write O,U for their absolute sets. In the symmetric τ-quotient every nonfixed pair i has rational carrier L_i, the 2-dimensional K-space spanned by the real and imaginary parts of any representative; its unique fixed neighbor is the pole of L_i. Let H be its support, S its signed symmetric adjacency, b_ij=0 for identity and 1 for swapped blocks. For each distinct pair with common neighbors k,l, the quadrangle sum of b is 1 over GF(2). Any symmetric sign change x with all quadrangle sums 0 gives a genuine projective-plane polarity lift. The count of loops with unchanged or flipped signs gives its absolute count.

## 1. A determinant cocycle giving the four familiar counts

Choose once and for all a K-basis of each rational carrier L. For any supported edge i,j (including a loop), the pairing B:L_i×L_j→K is nonsingular. Indeed it is singular exactly when the pole of L_j belongs to L_i, in which case every nonrational point of L_i has no nonrational σ-neighbor on L_j. Let d_ij be 0 if its 2×2 determinant is a square in K*, 1 otherwise. Transposing the pairing proves symmetry; changing a carrier basis just changes d by a vertex gauge.

For a quotient quadrangle i,k,j,l,i the orthogonality maps P(L_i)→P(L_k) etc. are K-projectivities: the first sends a line in L_i to its B-orthogonal line within L_k, represented by a 2×2 pairing matrix followed by an alternating duality of determinant 1. Its determinant square class is d_ik. The composite around the quadrangle interchanges the two nonrational points in orbit i because the b-sum is 1. It also fixes the rational point P(L_i∩L_j): i,j have different carriers (their fixed neighbors differ), and the maps from i and j into k agree at their carrier intersection, as do the maps into l. Hence its square fixes three distinct points and is identity. It is a nonidentity split involution of the K-projective line; a K-matrix representative has eigenvalues λ,-λ with λ∈K*, so its determinant has the square class of -1. Consequently each quadrangle sum of d equals ε, where ε=0 for r≡1 (mod 4), ε=1 for r≡3 (mod 4).

It follows that the symmetric change x=d+ε b satisfies all homogeneous quadrangle equations. The all-ones edge change is another solution. Thus the four combinations 0,1,x,1+x are explicit actual polarity lifts for every odd prime power, without a rank computation.

To identify their diagonal signs, a nonfixed O-point lies on a rational exterior line of the conic O∩PG(2,K). Its carrier has -det(B|L) nonsquare, hence d_ii=1-ε and b_ii=0. A nonfixed U-point x=u+t v satisfies B(u,u)=δ B(v,v); u,v are independent. Put Q(x)=B(x,x). Then
```
Norm_E/K(Q(x)) = 4 δ det(B|span_K(u,v)).
```
The determinant is nonzero (if zero, Q(x)=0, impossible because O∩U consists of fixed points). In E all K* scalars are squares. The polar of x is a secant to O iff Q(x) is a square in E, equivalently det(B|L) is nonsquare in K. (Indeed the restriction to x^⊥ has determinant square class det(B|V)/Q(x), and a binary nondegenerate form is isotropic iff its negative determinant is square.) Thus a U-loop is nonisolated among loops exactly when d_ii=1; it is isolated exactly when d_ii=0. All U-loops have b_ii=1. The change x flips all O-loops and nonisolated U-loops if ε=0, and all isolated U-loops if ε=1. Combining x with the global change gives independent switches on those two classes.

## 2. Analytic connectivity of all nonisolated loops

There are m=r(r-1)/2 nonfixed O-pairs. Each has r+1 adjacent U-pairs because its σ-tangent is a U-secant with r+1 U-points, none fixed, and each orbit contributes at most one. A U-pair adjacent to any O-pair is adjacent to exactly two O-pairs: its σ-polar meets O in 0 or 2 points (not tangent because x∉O), none fixed (a fixed O tangent is also a U tangent) and not a conjugate pair (the line would then be rational). No two distinct O-loops or two distinct U-loops are adjacent, since each respective polarity has no distinct incident absolutes. The nonisolated U-pair count is therefore n=m(r+1)/2=r(r²-1)/4. There are also n isolated U-pairs.

We prove the bipartite graph on O-pairs and their neighboring U-pairs is connected. Change K-coordinates so that O has parametrization (1:z:z²), z∈P¹(E), and the bilinear pairing is XZ'+ZX'-2YY'. A nonfixed O-pair is indexed by (a,b), a∈K, b∈K*/{±1}, representing z=a+tb and its conjugate. For two distinct O-points z,s, their tangent intersection is (1:(z+s)/2:zs). It lies on U iff
```
(a-c)² = δ (b²+6bd+d²),   z=a+tb, s=c+td.
```
If both z,s nonfixed and from distinct pairs, that point is nonfixed and gives a common U-pair neighbor. In particular consider the base pair z=t. The affine group A=K⋊K* acts on O-parameters z→az+b (coefficients in K) and preserves both O and U: the induced map of projective coordinates is the symmetric square of the affine Möbius map, is a similitude of B over K, and commutes with conjugation. It acts transitively on O-pairs. Every affine transformation z→d z+c with d∈K*, c²=δ(d²+6d+1), sends the base pair to a neighbor in the graph on O-pairs obtained by joining two with a common U-pair. Such an image is never the base pair, since at d=±1 the right-hand side is respectively 8δ or -4δ, nonzero.

The quadratic d²+6d+1 has nonzero discriminant 32 in odd characteristic. The elementary quadratic-character sum over d∈K is -1 (count solutions of (y-d-3)(y+d+3)=-8), so the total number of (c,d) with c²=δ(d²+6d+1) is r+1. None has d=0. The number of distinct such d is at least (r+1)/2, larger than half of |K*|; therefore their multiplicative subgroup is all of K*. Some such c is nonzero: there are at most two c=0 solutions and r+1≥4. Both transformations (d,c),(d,-c) occur, so their group contains translation by 2c≠0. Its projection to K* is surjective, and conjugation by a lift of each scalar multiplies translations by that scalar. Hence it contains all translations and is the entire affine group. Since a group element carrying the base to a neighbor preserves its connected component, all these generators preserve the component; transitivity implies connectivity.

Adjacent loop vertices always have opposite original signs and must flip together: their two common neighbors are the two loop vertices themselves, so the quadrangle equation equates their flip bits. It follows that every lift either leaves all m O-loops and n nonisolated U-loops unchanged or flips all of them. The n isolated loops are the only remaining possible freedom in the absolute pattern. The determinant construction independently flips either whole class.

## 3. Absolute counts and strengthened gap

For any symmetric lift let h be the number of isolated U-loop flips. By applying the determinant-generated switch on the nonisolated class, we may assume that class unchanged; the count is then a=q+1+2h, and the original oval O is contained in the absolute set. The trace condition gives r|h. For h>0 the weighted heavy-secant inequality yields |O|≤a/2, hence h≥(q+1)/2 and therefore h≥r(r+1)/2. The independent all-isolated switch changes h to n-h while preserving the nonisolated class. Accordingly
```
h in {0,n} or r(r+1)/2 <= h <= n-r(r+1)/2, with r|h.
```
The complete list of *potential* absolute excesses is h or n-m+h subject to this constraint (the intermediate h may be impossible). In particular for r≥5, any nonorthogonal lift has j≥r(r+1)/2, because n-m=r(r-1)²/4≥r(r+1)/2. For r=3, h=0 or n and the four counts are exhaustive analytically. For every odd prime power the four endpoint counts are actually realized by the constructed switches:
```
q+1,  (r³+r+2)/2,  (r³+2r²-r+2)/2,  r³+1.
```
These are the classical and known ordinary Hughes absolute counts. The explicit determinant switch gives the two intermediate-count polarity lifts directly; we do not claim new planes or novelty of those counts, or identify their isomorphism types without additional work.

The unresolved fixed-quotient classification reduces to proving that the isolated-only part of the loop image is one-dimensional (either all or none). It suffices to show that a conjugation-invariant subset of U internal to O meeting each U-secant evenly is empty or the whole internal subset. Exact collapsed loop-parity ranks establish this for r=3,5,7,11, but no all-order proof is claimed here.

Prior work: ordinary Hughes and Desarguesian planes share a Baer semibiplane (Moorhouse, [planes of order 25](https://www.ericmoorhouse.org/pub/planes25/)); Hughes intermediate polarity counts are classical, e.g. [Polarities and ovals in the Hughes plane](https://www.cambridge.org/core/journals/journal-of-the-australian-mathematical-society/article/polarities-and-ovals-in-the-hughes-plane/3AF00954AA4641A5A7892B586536CED4). The general sign-lift method is due to Moorhouse. The determinant-based symmetric realization, connectivity proof, and restricted remaining count interval are presented as mathematical companion candidates, not as verified priority claims.
