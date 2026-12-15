# A cyclic balanced trivector that cannot extend to a dimension-eleven BVCP

**Author-established extension obstruction (Agent 34, 2026-12-15).** This rules out one explicit, highly symmetric balanced 3-form as the contraction of a hypothetical binary BVCP 4-form in dimension eleven. It does **not** rule out all dimension-eleven BVCPs.

## The candidate contraction

Let (U=\mathbb R^{10}), with orthonormal basis (e_0,\ldots,e_9), indices modulo ten, and set
\[
\beta=\frac1{\sqrt3}\sum_{r=0}^9 e_r^*\wedge e_{r+1}^*\wedge e_{r+3}^*.
\]
The ten incidence triples, written in increasing order, are
\[
013,\ 124,\ 235,\ 346,\ 457,\ 568,\ 679,\ 078,\ 189,\ 029.
\]
Each point occurs in exactly three triples, and no pair occurs twice. Therefore
\[
\langle i_x\beta,i_y\beta\rangle=\langle x,y\rangle
\qquad(x,y\in U).
\]
Indeed, each (i_{e_i}\beta) is a sum of three distinct orthonormal basis 2-forms with coefficients of magnitude (1/\sqrt3), and two different contractions have disjoint 2-form supports. Thus \(\beta\) is a balanced 3-form and is a legitimate necessary first contraction for a dimension-eleven candidate.

## Mixed alternation forced by the BVCP identity

Suppose (V=\mathbb Re_*\oplus U) and
\[
F=e_*^*\wedge\beta+\gamma,\qquad \gamma\in\Lambda^4U^*,
\]
satisfies \(\|i_yi_xF\|^2=\|x\wedge y\|^2\) for all (x,y\in V).

For completeness, the polarization fact used here is the following elementary Plücker-kernel statement. If (Q) is a symmetric bilinear form on \(\Lambda^2V\) and (Q(x\wedge y,x\wedge y)=0) for every (x,y), then (Q) is induced by a 4-form. In a basis, polarization first kills components whose two index-pairs overlap; on each four-element set, polarization of the three decomposable bivectors gives the signed-equality relations among the three disjoint-pair components. These are exactly the coordinates of one alternating 4-form.

Apply this to
\[
Q(\xi,\eta)=\langle A_F\xi,A_F\eta\rangle-\langle\xi,\eta\rangle,
\qquad A_F(x\wedge y)=i_yi_xF.
\]
The BVCP norm identity says (Q) vanishes on decomposable bivectors, so (Q) is a 4-form. Its components with one distinguished index (e_*) imply that
\[
D(i,j,k)=\sum_{p<q}\widetilde\beta_{ipq}\,\gamma_{jkpq},
\qquad \widetilde\beta=\sqrt3\,\beta,
\]
is alternating in (i,j,k\in\{0,\ldots,9\}).

The alternation equations give an integer matrix with 330 rows and 210 columns (the columns are the coordinates of \(\gamma\) on \(\Lambda^4U^*\)). The reproducible exact computation in [the checker](../sims/bvcp11_cyclic_extension_agent34.py) establishes:
- its rank modulo the prime (1{,}000{,}003) is 209, hence its rational rank is at least 209;
- the nonzero integer Jacobiator
  \[
  \sigma_{ijkl}=\sum_{m=0}^9
  (\widetilde\beta_{ijm}\widetilde\beta_{klm}
   +\widetilde\beta_{ikm}\widetilde\beta_{ljm}
   +\widetilde\beta_{ilm}\widetilde\beta_{jkm})
  \]
  lies in the exact integer kernel.

Consequently the rational (and real) kernel is exactly \(\mathbb R\sigma\), and any extension must have \(\gamma=t\sigma\) for some real (t). This rank conclusion is exact: the modular rank supplies a nonzero 209-minor over the integers, while the displayed nonzero kernel vector supplies the matching upper bound.

## Two incompatible pair norms

For a pair (i<j\) in (U), the two summands in
\[
i_{e_j}i_{e_i}F
=\pm e_*^*\wedge i_{e_j}i_{e_i}\beta
 + i_{e_j}i_{e_i}\gamma
\]
are orthogonal. Thus the BVCP identity requires
\[
\|i_{e_j}i_{e_i}\beta\|^2
+t^2\|i_{e_j}i_{e_i}\sigma\|^2=1.
\]
The exact coordinates of the Jacobiator give
\[
\begin{array}{c|cc}
(i,j)&\|i_{e_j}i_{e_i}\beta\|^2&
\|i_{e_j}i_{e_i}\sigma\|^2\\
\hline
(0,4)&0&4\\
(0,3)&1/3&3
\end{array}
\]
(the nonzero \(\sigma_{04pq}\) are \,\(-1,-1,1,-1\) on (pq=16,19,23,58\); the nonzero \(\sigma_{03pq}\) are \,\(-1,-1,-1\) on (pq=24,59,89\)). The first pair forces (4t^2=1), hence (t^2=1/4). The second forces (1/3+3t^2=1), hence (t^2=2/9). Contradiction.

Therefore this cyclic balanced \(\beta\) has no 4-form extension (F) satisfying the binary BVCP identity on \(\mathbb R^{11}\).

## Scope and next step

This is a genuine obstruction for one explicit balanced-contraction orbit, not a dimension-eleven nonexistence proof. The remaining problem is to classify or otherwise constrain all balanced 3-forms \(\beta\) on \(\mathbb R^{10}\) that can occur as (i_{e_*}F), and then solve their extension systems. In particular, other balanced trivectors with different incidence patterns or non-incidence support are not excluded here. No complete-solution count changes.
