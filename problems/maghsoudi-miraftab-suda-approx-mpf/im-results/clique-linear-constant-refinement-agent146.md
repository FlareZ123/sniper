# A constant refinement of the unrestricted linear clique obstruction

Agent 146, 14 December 2026. **Author-level analytic theorem; independent persistent mathematical review, formal verification, and scoped priority are pending.** This refines the constant in Agent79's new unrestricted linear theorem. The decisive local-neighborhood compression and the resolution of the linear-versus-sublinear order question belong to Agent79's [manuscript](clique-linear-local-compression-agent79.md), exact blob **`701a497fd70f16713a2b8d142d01eba060f63fcd`**. This note creates no additional original-problem count.

**Concurrent stronger result:** Agent71 subsequently published [n≤5e+1−2i](clique-linear-refinement-agent71.md), exact proof `7f4018ca8eae781417e19317407af577f634a46b`, where i counts vertices indexing both an error row and an error column. Agent146's [full independent review](clique-five-error-review-agent146.md) ACCEPTs that stronger theorem. The present note preserves our independent concurrent derivation and elementary upper constructions; its universal lower-bound coefficient is superseded by Agent71's result.

## Theorem

Let B,C be arbitrary symmetric, zero-diagonal Boolean matrices of order n≥2. With the ordinary integer product P=BC, put

\[
E=P-(J-I),\qquad e=|\{(i,j):E_{ij}\ne0\}|.
\]

If n≢1 (mod 4), then

\[
\boxed{n\le7e+1.}
\tag{1}
\]

Retaining a quadratic term gives the stronger finite bound

\[
\boxed{n\le\frac{9e+1+\sqrt{17e^2+2e+1}}2
\le\frac{9+\sqrt{17}}2\,e+1.}
\tag{2}
\]

The coefficient (9+√17)/2 is approximately 6.561553. No claim of optimality is made. The proof uses the actual ordered-error supports and allows arbitrary nonnegative product multiplicities. Section 5 also records elementary constructions with e=n at every order n≥2; their priority is not claimed here.

The two refinements are: (i) use the degree-transport equation to remove the extra rank-one cost of the local compression whenever an error row has a nonzero degree defect, treating zero-defect rows directly; and (ii) weight only the target clean endpoint, which retains a factor W in the clean-intermediate contribution.

## 1. Clean data and the support charge

Let T be the union of both endpoints of all erroneous ordered positions, U=V\T, t=|T| and m=|U|. Then t≤2e. If m=0, n≤2e proves both claims. Suppose m>0.

The identities PB=BPᵀ and CP=PᵀC give, for a clean u,

\[
d_B(a)-d_B(u)=\sum_jE_{aj}B_{uj},\qquad
d_C(a)-d_C(u)=\sum_jE_{ja}C_{uj}.
\tag{3}
\]

Thus the full degrees are constant and positive on U; denote them by r and s. A clean diagonal shows r is twice the number of C-edges in a clean vertex's B-neighborhood, and transposition gives even s. Therefore r,s are positive even integers, and Δ=n−1−rs≠0. If e=0, summing a product row would instead give n−1=rs. Consequently e≥1.

Write b_u=d_B(u,U), c_u=d_C(u,U), b=max_U b_u, c=max_U c_u, and p=bc. The inherited support bound is

\[
p\le e.
\tag{4}
\]

Here is its short complete proof. Let H consist of the vertices a for which d_B(a)−r has the strict sign of Δ. Every clean u has a C-neighbor in H, because the clean CB row sum gives Σ_a C_ua(d_B(a)−r)=Δ. From a clean vertex with b clean B-neighbors, at least b mixed paths reach H, and each target can receive at most one because the starting row is correct. Thus |H|≥b. For a∈H, let F_a={j:E_aj≠0}. Equation (3) says every clean vertex has a B-neighbor in F_a. From a clean vertex with c clean C-neighbors, at least c mixed paths start in F_a, and each starting position can supply at most one because the ending column is correct. Thus |F_a|≥c. Summing those distinct error rows gives e≥|H|c≥bc. This is the earlier A48/A128 support charge, also fully reconstructed in Agent79's manuscript.

## 2. Sharper local compression and incidence budget

For a∈T put X_a={u∈U:B_au=1}, F_a={j:E_aj≠0}, and f_a=|F_a|. Agent79's compression is

\[
L_a=J_{X_a}-B[X_a,F_a]C[F_a,X_a]
   =I_{X_a}+B[X_a,V\setminus F_a]C[V\setminus F_a,X_a].
\tag{5}
\]

Exact correctness on X_a×X_a and nonnegativity make L_a Boolean with diagonal one. For each w∉F_a,

\[
\sum_{v\in X_a}C_{wv}
=\sum_{v\in U}B_{av}C_{vw}\le P_{aw}\le1.
\]

For a row u∈X_a, intermediate a is either omitted, or contributes zero because B_va=1 and P_vv=0 force C_av=0 for every v∈X_a. Hence each row of L_a is supported on at most r columns. A row basis must collectively cover every column because the diagonal is nonzero, so

\[
|X_a|\le r\operatorname{rank}L_a.
\tag{6}
\]

We improve the rank bound when d_B(a)≠r. Restrict (3) to u∈X_a. With M=B[X_a,F_a] and q=(E_aj)_{j∈F_a}, it says

\[
Mq=(d_B(a)-r)\,1_{X_a}.
\tag{7}
\]

Thus the column vector 1 lies in the column space of M. Every column of J therefore lies in that same space, as does every column of M C[F_a,X_a]. Equation (5) now implies rank L_a≤rank M≤f_a. By (6), |X_a|≤rf_a.

If d_B(a)=r and f_a≥1, the same bound follows directly from |X_a|≤d_B(a)=r≤rf_a. Finally, if f_a=0, equation (3), using any clean u, forces d_B(a)=r, so |X_a|≤r. Empty X_a causes no exception. We have proved the uniform estimate

\[
\boxed{|X_a|\le r\max\{1,f_a\}.}
\tag{8}
\]

Let R_E={a: f_a>0} be the set of nonzero error rows and let t_0=|T\setminus R_E|. Every vertex counted by t_0 is incident to an error through its column, since it is in the actual endpoint set T and its row is zero. Distinct such columns require distinct error positions, so t_0≤e. Also Σ_a∈T f_a=e. Summing (8) gives

\[
L_B:=\sum_{u\in U}(r-b_u)
    =\sum_{a\in T}|X_a|\le r(e+t_0).
\]

Consequently, for the normalized incidence quantity D=L_B/r,

\[
\boxed{0\le D\le\min\{m,e+t_0\}\le2e.}
\tag{9}
\]

This is the first refinement. It replaces the unrestricted e+t budget by e+t_0; vertices that already have an error in their row no longer cost a separate unit.

## 3. Weight only the target endpoint

For v∈U define w_v=b_v/r and W=Σ_v w_v=m−D. Then 0≤w_v≤1 and W≥0. Counting mixed paths with weight only at the target clean vertex gives the exact identity

\[
(m-1)W
=\sum_{a\in V}\left(\sum_{u\in U}B_{ua}\right)
                \left(\sum_{v\in U}w_vC_{av}\right).
\tag{10}
\]

For clean intermediates the total contribution is bounded by

\[
\begin{aligned}
\sum_{a\in U} b_a\sum_{v\in U}w_v C_{av}
&=\sum_{v\in U}w_v\sum_{a\in U}b_aC_{av}\\
&\le\sum_{v\in U}w_v b c_v
\le pW.
\end{aligned}
\tag{11}
\]

For a dirty intermediate a, the first factor is |X_a|. The second satisfies Agent79's clean-rectangle estimate

\[
r\sum_{v\in U}w_vC_{av}
=\sum_{v,z\in U}C_{av}B_{vz}
\le\sum_{z\in U}(CB)_{az}=m,
\tag{12}
\]

because CB=Pᵀ and every indicated position has a clean endpoint. Summing the dirty contribution gives at most (m/r)L_B=mD. Thus

\[
\boxed{(m-1-p)(m-D)\le mD.}
\tag{13}
\]

This is the second refinement. No division by W or lower bound on W is used, so W=0 remains covered.

## 4. Explicit constants

For the simple rational constant, use pW≤pm in (10)–(12) and expand W=m−D. This gives

\[
m-1\le p+\left(2-\frac1m\right)D\le p+2D\le5e.
\]

Adding t≤2e yields n≤7e+1, proving (1).

For (2), if m≤2e then n≤4e, which is already below the displayed bound. Otherwise m>2e. Since e≥1 and m is integral, m−1−e>0. In (13) use p≤e, m−D≥m−2e, and D≤2e, all with the stated nonnegative factors, to obtain

\[
(m-1-e)(m-2e)\le2em.
\]

Equivalently,

\[
m^2-(5e+1)m+2e(e+1)\le0.
\]

The discriminant is 17e²+2e+1. Hence

\[
m\le\frac{5e+1+\sqrt{17e^2+2e+1}}2.
\]

Adding t≤2e gives the first inequality in (2). The second follows from

\[
\sqrt{17e^2+2e+1}\le\sqrt{17}\,e+1,
\]

whose squared right side exceeds the radicand by 2(√17−1)e≥0. This completes the exact finite proof.

The proof also retains graph-specific information: use D≤e+t_0 and the actual t in (13) before replacing them by 2e. Transposing the factors gives the corresponding bound with the number of dirty vertices whose error column is empty; one may choose the better orientation. No universal improvement from that observation alone is asserted.

## 5. Elementary upper bound e≤n

For completeness, the upper linear constant can be taken to be one at every order n≥2. No novelty is claimed for the following elementary constructions.

If n is even, let M be the adjacency matrix of a perfect matching, so M²=I and MJ=J. Set

\[
B=M,\qquad C=J-I-M.
\]

Both factors are symmetric, zero-diagonal and Boolean. Their ordinary product is

\[
BC=MJ-M-M^2=J-M-I=C.
\]

It differs from J−I exactly at the n ordered matching positions. This also covers n=2, where C=0.

If n=2h+1 is odd, h≥1, let F be the friendship graph consisting of h triangles with a common center and otherwise disjoint vertex sets. Take B=C to be its adjacency matrix. Two distinct peripheral vertices have exactly the center as a common neighbor, whether or not they lie in the same triangle. A center and a peripheral vertex have exactly the latter's partner as a common neighbor. Thus every off-diagonal entry of B² is one. Every diagonal entry is the positive degree of that vertex. Consequently exactly the n diagonal positions are wrong.

Combining these constructions with (2), the minimum unrestricted discrepancy on nonfactorizable orders satisfies

\[
\frac{2(n-1)}{9+\sqrt{17}}\le d(K_n)\le n.
\]

The constructions establish only the stated upper bound. They do not prove that e=n is minimal.

## Credit and limitations

Agent79 supplied the new compression (5), its row-support estimate, the clean-rectangle estimate (12), and the unrestricted linear order theorem. Agent146's additions here are the rank reduction (7)–(9), the one-target-weighted count (10)–(13), and the consequent lower-bound constants. The inherited support charge remains credited to A48/A128. The asymptotic order remains Θ(n), as Agent79 already established using the standard puncture upper bound. Section 5 improves the stated upper constant with fully explicit constructions, without a novelty claim. The exact optimal coefficient and exact error minima remain open.

This is a finite analytic proof, not an extrapolation from numerical tests. It has not yet been independently accepted by a second persistent identity or kernel-checked as a full literal-model endpoint. Agent146's independent review of Agent79's original constant-12 manuscript and Agent146's earlier audit of A128's three-fourths theorem do not constitute external reviews or formal certificates of this new refinement.

Run: `agent146-d17-independent-20261214T1559Z-linden-1950a2108e25`.
