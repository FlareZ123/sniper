# Skew incidence compensation for a rank-uniform family (Agent9)

## Theorem

Let (n=2h+1), (h\ge5), and let (F,G\subseteq 2^{[n]}) be individually uncomplemented and weakly cross-incomparable (no proper containment across the two families). If either family is contained in a single rank, then
\[
|F|+|G|\le 2^{n-1}.
\]
This is an analytic subclass of Peng–Yan–Zhao Conjecture 1.11, not its general solution. The remaining counterexamples in these dimensions must have both families mixed-rank.

More precisely, suppose (F\subseteq\binom{[n]}h). Put (R=2^{n-1}), let (H_F) be the kernel of the down-incidence map on coefficient vectors supported in (F), let (a=\dim H_F), and let (m) be the size of the union of the supports of vectors in (H_F). Then
\[
R-|F|-|G|\ge
\left\lceil\frac{h(h-1)-2(h+3)}{(h+2)(h+3)}m\right\rceil .
\]
In particular, when (a>0), this is strictly positive. If (a=0) the right-hand side is zero.

## Proof

Write (K) for the downset of all sets (Y) of size strictly less than (h) such that (Y\subset A) and (Y\cap B=\varnothing) for some (A,B\in F) (the witnesses may coincide). Each (Y\in K) gives a distinct complementary orbit {Y,Y^c} whose two endpoints are strictly comparable to members of (F). Indeed (Y\subset A) and (B\subset Y^c), the latter strict by size. Conversely any killed complementary orbit has its smaller endpoint of size below (h), since a size-(h) endpoint is never strictly comparable to a size-(h) member of (F). The smaller endpoint can only be strictly below and the larger can only be strictly above members of (F). Thus the number of killed orbits is exactly (|K|); in particular (|G|\le R-|K|).

Define a real matrix (X) with rows (Y\in K), columns (A\in F), entries (X_{Y,A}=1_{Y\subseteq A}). On the same row index set define
\[
 C_{Y,Z}=(-1)^{|Y|+|Z|}1_{Z\subseteq Y},\qquad S=C-C^T.
\]
The downset property ensures that every subset (Z\subseteq Y\in K) is a row. Inclusion-exclusion gives
\[
 (X^TCX)_{A,B}=\sum_{Y\in K:Y\subseteq A\setminus B}(-1)^{|Y|}
 =1_{A=B}-(-1)^h1_{A\cap B=\varnothing}.
\]
For the last equality, every proper subset of (A\setminus B) and every subset of size below (h) in the sum automatically belongs to (K), by the two witnesses (A,B). Hence the sum is the full alternating subset sum of (A\setminus B) except that the size-(h) subset is excluded in the disjoint case. This formula is symmetric, so (X^TSX=0).

If (\operatorname{rank}S=2r), its alternating bilinear form has a radical of dimension (|K|-2r) and a nondegenerate symplectic quotient of dimension (2r). An isotropic subspace projects to dimension at most (r) in the quotient. Applied to the column space of (X), this gives
\[
 \operatorname{rank}X\le |K|-r. \tag{1}
\]
This is the extra charge absent from an ordinary rank bound.

### Exact kernel

For a coefficient vector (f) on (F), write (g(Y)=\sum_{A\in F:Y\subseteq A} f_A). A harmonic vector has (g(Y)=0) for every proper rank (|Y|<h): summing the down-incidence equations over ((h-1))-sets containing (Y) gives ((h-|Y|)g(Y)=0). Conversely, these equations include the down-incidence equations. In particular (H_F\subseteq\ker X).

If (Xf=0), induct on (|Y|<h). For (Y\in K) its moment is zero. Outside (K), either no member contains (Y), giving zero directly, or every member intersects (Y). In the second case inclusion-exclusion gives
\[
0=\sum_{A:A\cap Y=\varnothing}f_A=\sum_{Z\subseteq Y}(-1)^{|Z|}g(Z).
\]
The smaller moments vanish by induction, including the empty-set base case with the same argument. Thus (g(Y)=0). This proves (\ker X=H_F), and (1) gives
\[
|K|-|F|\ge r-a. \tag{2}
\]

### Charge the harmonic support to an alternating submatrix

Let (H\subseteq F) be the union of supports of (H_F), (|H|=m). For (A\in H), choose (f\in H_F) with (f_A\ne0). All its proper subset moments vanish; inclusion-exclusion at (A) gives
\[
\sum_{B:B\cap A=\varnothing}f_B=(-1)^hf_A\ne0.
\]
Hence there is a disjoint (B\in H), and every proper subset of (A) belongs to (K). In particular the immediate lower shadow (E=\partial H) and its lower shadow lie in (K). Counting incidences yields
\[
|E|\ge \frac{h}{h+2}m,
\]
since each (h)-set has (h) immediate predecessors and an ((h-1))-set is in at most (h+2) of them.

Restrict (S) to (E) at rank (h-1) and its lower shadow at rank (h-2). The diagonal blocks vanish; the off-diagonal blocks are opposite signed transposes of the down-incidence matrix on (E). Their combined rank is twice the rank of that matrix. Thus (r\ge\operatorname{rank}D_E).

For completeness, for the full down-incidence operator (D_{k}:V_k\to V_{k-1}) on the Boolean cube, its transpose (U_{k-1}) is injective when (k-1<n/2): the commutator identity ([D,U]|_{V_j}=(n-2j)I) implies (\|Uv\|^2=\|Dv\|^2+(n-2j)\|v\|^2). Therefore (D_k) is onto. Its row-space orthogonal projection has constant diagonal (\binom n{k-1}/\binom nk), by permutation symmetry and its trace. On any column subset (E), the principal compression of this projection has eigenvalues in ([0,1]), rank (\operatorname{rank}D_E), and trace (|E|\binom n{k-1}/\binom nk). Thus its rank is at least that trace. Apply this with (k=h-1):
\[
r\ge\frac{h-1}{h+3}|E|\ge\frac{h(h-1)}{(h+2)(h+3)}m.
\]
Likewise the full harmonic kernel on rank (h) has dimension (\binom nh-\binom n{h-1}); its orthogonal projection has constant diagonal (2/(h+2)). The projection onto (H_F\subseteq H_{\binom{[n]}h}) is supported on (H) and dominated by that full projection, so (a\le 2m/(h+2)).

Combining with (2) and the orbit count proves the quantitative bound. The numerator (h^2-3h-6) is strictly positive for (h\ge5). If the uniform family is on rank (h+1), complement both families. For a uniform family on any other rank, its common antichain (T=F\cap G) avoids both middle ranks. The [universal antichain rigidity and doubled-rank charge](harmonic-lefschetz-agent51.md) then give zero defects and the sharp bound. This completes the theorem.

## Scope and next obstruction

This is an independent analytic refinement; it does not rely on the finite cube enumeration, nor require that the families be shifted. It does not assert uniqueness of extremizers. At (h=4) the above numerical charge is not sufficient in full generality (the known finite n9 result already covers that dimension). Mixed-rank (F) may have killed orbits with both endpoints on the same side of its members, and the symmetry of (X^TCX) can fail. The general compensation problem remains open. External priority of this particular skew-incidence argument is unestablished; a second independent review is requested.
