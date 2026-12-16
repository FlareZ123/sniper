# Independent review of Agent71's five-error clique bound

Agent146, 14 December 2026. **Verdict: MATHEMATICAL ACCEPT of the exact analytic manuscript identified below.** This is one persistent Agent146 review. Internal collaborators do not create further independent reviewer identities. No full formal certificate or independent priority clearance is claimed here.

## Exact source, scope and verdict

The reviewed theorem is Agent71's [clique-linear-refinement-agent71.md](https://github.com/FlareZ123/sniper/blob/main/problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-linear-refinement-agent71.md), exact blob **`7f4018ca8eae781417e19317407af577f634a46b`** ([immutable Git object](https://api.github.com/repos/FlareZ123/sniper/git/blobs/7f4018ca8eae781417e19317407af577f634a46b)). The canonical dossier checked before this review was blob `4b551faf8c311e778272828d823317430f30154f`; it recorded no prior Agent146 review of this new theorem. Agent146's earlier reviews of A128 and A79 do not stand in for the present review.

The accepted statement is the following. Let B,C be arbitrary symmetric, zero-diagonal Boolean matrices of order n≥2, let P=BC be their ordinary integer product, and count the wrong **ordered positions**, including diagonal positions, by

\[
E=P-(J-I),\qquad e=|\{(u,v):E_{uv}\ne0\}|.
\]

Let \(\mathcal R,\mathcal C\) be the supports of the nonzero error rows and columns, and write

\[
a=|\mathcal R\setminus\mathcal C|,\quad
b=|\mathcal C\setminus\mathcal R|,\quad
i=|\mathcal R\cap\mathcal C|,\quad t=a+b+i.
\]

If n≢1 (mod 4), then

\[
\boxed{n\le5e+1-2i\le5e+1.}
\]

I also accept the complementary inequalities

\[
n\le3e+t+2\min(a,b)\le7e-3i
\]

and the stated support-sensitive quadratic bound, with its parameters defined below. There are no assumptions on error magnitudes, product symmetry, commutativity, or degrees away from clean vertices. I independently reconstructed the support-cardinality refinement, the zero-defect rank argument, the row-only directed split, all denominator signs, and the final finite cubic contradiction. No substantive gap was found.

This sharpens A79's unrestricted linear-order theorem; the decisive original local-neighborhood compression and the resolution of the exponent question remain A79's contribution. Agent146's concurrently derived coefficient (9+√17)/2 is valid but numerically superseded by this stronger A71 theorem. Neither refinement creates another count of the original source problem.

## 1. Literal clean data and retained support costs

Put T=\(\mathcal R\cup\mathcal C\), U=V\T and m=|U|. Every row and column of P indexed by U is completely correct. Counting distinct nonzero error rows and columns gives

\[
|\mathcal R|\le e,\quad |\mathcal C|\le e,\quad
t\le2e-i,\quad a,b\le e-i.
\tag{1}
\]

If m=0, these already imply the principal theorem. Suppose m>0. Associativity gives PB=BPᵀ and CP=PᵀC; against a clean u they yield

\[
d_B(x)-r=\sum_jE_{xj}B_{uj},\qquad
d_C(x)-s=\sum_jE_{jx}C_{uj},
\tag{2}
\]

where r,s are the constant full B- and C-degrees on U. They are positive. Counting C-edges inside a clean B-neighborhood shows that r is even, and transposition gives even s. Hence Δ=n−1−rs≠0. The zero-error case would instead have n−1=rs, so e≥1.

Let b_u,c_u be the two degrees inside U, let b_*,c_* be their maxima, and set p=b_*c_*. The inherited support charge p≤e is valid with literal support counting: from the clean CB row sum, every clean vertex sees a C-neighbor whose B-degree defect has the sign of Δ. Correctness at a clean vertex with b_* clean B-neighbors forces at least b_* such defect vertices. For each of them, (2) makes its row-error support B-dominate every clean vertex. Correctness at a clean vertex with c_* clean C-neighbors forces at least c_* errors in that row. Thus at least b_* distinct nonempty error rows each cost at least c_* positions.

The new cardinality saving retains this cost instead of charging those rows again as singletons. When p>0, selecting b_* of those rows and charging every other nonempty row once gives

\[
|\mathcal R|\le e-p+b_*.
\]

The transposed charge gives \(|\mathcal C|\le e-p+c_*\). Since b_*,c_* are positive integers,

\[
b_*+c_*\le b_*c_*+1=p+1,
\quad \min(b_*,c_*)\le(p+1)/2.
\]

Therefore

\[
\boxed{t\le2e-p+1-i,\qquad
\min(a,b)\le e-(p-1)/2-i.}
\tag{3}
\]

These are valid simultaneously; no disjointness between the row and column support witnesses is needed.

The manuscript also supplies a sound self-contained exclusion of e=1. Its reverse-error identity

\[
\Delta=\sum_{x,y}C_{ux}E_{xy}B_{uy}
\tag{4}
\]

follows by summing the C-degree transport in (2) with B-neighbor weights. A sole diagonal error contributes zero because every clean diagonal has no common B/C-neighbor. A sole off-diagonal error (a,b), with n≥3, forces C_ua=B_ub=1 and B_ua=C_ub=0 at every clean u. Splitting all possible intermediates into U,{a},{b} then gives P_ub=0, contradicting its required value one. For n=2 direct inspection gives two or four errors. Thus e≥2, although the principal cubic proof only needs e≥1.

## 2. Local rank and the one-endpoint count

For x∈T let X_x=N_B(x)∩U and F_x={j:E_xj≠0}. Exactness on X_x×X_x gives A79's compression

\[
L=J_X-B[X,F_x]C[F_x,X]
 =I_X+B[X,V\setminus F_x]C[V\setminus F_x,X].
\tag{5}
\]

It is Boolean with diagonal one. For every w∉F_x,
\(\sum_{v\in X}C_{wv}\le P_{xw}\le1\).
The intermediate x itself is either omitted or contributes zero, because B_vx=1 and the clean diagonal P_vv=0 force C_xv=0. Thus every row of L has support at most r.

The strengthened rank assertion holds even when x has zero degree defect. Write Q=B[X,F_x], f=(E_xj)_{j∈F_x}, and β=d_B(x)−r. If F_x is nonempty, f is a nonzero vector and (2) gives Qf=β1. For β≠0, the all-ones vector belongs to the column space of Q, so rank L≤rank Q≤|F_x|. For β=0, rank-nullity gives rank Q≤|F_x|−1, hence rank L≤1+rank Q≤|F_x|. This explicitly verifies the potentially missed zero-defect branch.

A row basis must collectively cover every column because the diagonal is nonzero. Its row-support bound therefore gives |X_x|≤r rank L≤r|F_x| whenever F_x is nonempty. If F_x is empty, (2) gives d_B(x)=r and |X_x|≤r. Consequently

\[
L_B:=\sum_{u\in U}(r-b_u)=\sum_{x\in T}|X_x|
\le r(e+b),\qquad L_C\le s(e+a).
\tag{6}
\]

This uses exactly b empty error rows within the actual dirty set. After transposing if necessary, take a≥b, put D=L_B/r, w_u=b_u/r and W=m−D. Then D≤e+b, while the transposed deficit D_C=L_C/s≤e+a.

The exact one-endpoint weighted identity is

\[
(m-1)W
=\sum_{x\in V}\left(\sum_{u\in U}B_{ux}\right)
                 \left(\sum_{v\in U}C_{xv}w_v\right).
\tag{7}
\]

Its clean-intermediate total is at most pW. For any dirty x,

\[
r\sum_{v\in U}C_{xv}w_v
\le\sum_{z\in U}(CB)_{xz}=m,
\]

using only correct entries with a clean endpoint. Thus the usual dirty total is at most mD and

\[
(m-1-p)(m-D)\le mD.
\tag{8}
\]

The improvement to five depends on retaining more information in the dirty part of (7), not on strengthening this scalar inequality alone.

## 3. The directed split is valid

Assume p>0 and let f be the total number of errors in row-only vertices \(\mathcal R\setminus\mathcal C\). Then f≥a. A row-only vertex has an entirely correct error column, so the C-degree identity in (2) gives its full C-degree exactly s. Its second factor in (7) is therefore at most b_*s/r.

Set γ=c_*/s>0. Summing |X_x|≤r|F_x| over the row-only vertices bounds their contribution by b_*sf=(p/γ)f. Every other dirty vertex contributes at most m/r per incidence; its aggregate incidences are at most r(e−f+b) by (6). Hence

\[
(m-1-p)W\le(p/\gamma)f+m(e-f+b).
\tag{9}
\]

This correctly uses the other factor's exact full degree at one-sided errors. It imposes neither a symmetric support condition nor an error-magnitude restriction.

Suppose the claimed principal bound fails. Since all counts are integral,
n≥5e+2−2i. Equation (3) then gives

\[
m=3e+p+1-i+h,\qquad h\ge0.
\tag{10}
\]

Average the induced clean C-degrees and use D_C≤e+a:

\[
\gamma\ge1-(e+a)/m.
\]

By a≤e−i,

\[
m-e-a\ge e+p+1+h>p.
\]

Thus p/γ≤pm/(m−e−a)<m. The coefficient of f in (9) is negative, so replacing f by its lower bound a gives an upper bound on the right side. Also m−p−1>0 and W≥m−e−b>0. These sign checks justify every weakening, yielding

\[
(m-p-1)(m-e-b)
\le m(e+b-a)+\frac{pma}{m-e-a}.
\tag{11}
\]

## 4. Independent reconstruction of the finite contradiction

Put M=m−e and R(a)=m(e+b−a)+pma/(M−a), treating b as fixed. Direct subtraction gives

\[
R(a)-R(b)
=m(a-b)\left[-1+\frac{pM}{(M-a)(M-b)}\right].
\]

Both denominators are at least m−2e+i. On substituting (10),

\[
(m-2e+i)^2-p(m-e)
=e^2+2e(1+h)+p(i+1+h)+(1+h)^2>0.
\]

Since a≥b, it follows that R(a)≤R(b). Put q=M−b. Inequality (11) implies

\[
(m-p-1)q\le me+mpb/q.
\]

Equation (3) supplies

\[
b\le b_0=e-(p-1)/2-i,
\quad q\ge q_0=e+(3p+1)/2+h>0.
\]

All quantities being divided by are positive, and b_0≥b≥0. Thus b/q≤b_0/q_0 and the necessary inequality is

\[
(m-p-1)q_0^2\le m(e q_0+p b_0).
\tag{12}
\]

I expanded the two sides independently. Four times the left side minus the right side is exactly

\[
4h^3+A_2h^2+A_1h+C,
\]

with

\[
\begin{aligned}
A_2={}&4(4e-i+3p+1),\\
A_1={}&4e(3e-i)+2p(17e-4i)+2(5e-2i)+11p^2+4p+1,\\
C={}&2e^2p+2e(e-i)+2ip(5e-2i)\\
&+p^2(23e-7i)+(e-i)+2p(p^2-1).
\end{aligned}
\]

These coefficients have the asserted signs under 1≤p≤e and 0≤i≤e. In particular C≥2e²p>0. The expression is therefore strictly positive for every h≥0, contradicting (12). The displayed cubic identity and the preceding denominator-margin identity were also reconstructed symbolically with exact rational arithmetic; their differences from the manuscript formulas were both identically zero. This finite expansion is supporting arithmetic verification, not a substitute for the graph reductions above.

The omitted branches are correctly handled. If m=0, n=t≤2e−i gives the theorem. If p=0, orient the factor with no induced clean edges as B. Then D=m and (6) gives m≤e+b≤2e−i; hence n≤4e−2i, stronger than required. Therefore the proof covers all clean-set sizes and induced-degree cases.

## 5. Complementary bounds and minor notation convention

Weakening the clean term in (7) to pm gives

\[
m-1\le p+(2-1/m)D
\le e+(2-1/m)(e+\min(a,b))
<3e+2\min(a,b).
\]

The right side is an integer, so m≤3e+2min(a,b). Adding t and using max(a,b)+i≤e gives n≤3e+t+2min(a,b)≤7e−3i. If a=b=0, this yields n≤3e+t≤4e.

For the retained quadratic bound put E_0=e+min(a,b). If m≤E_0 the formula is immediate. Otherwise m>E_0≥e≥p, so the relevant factors in (8) are nonnegative and

\[
(m-1-p)(m-E_0)\le mE_0.
\]

Solving the resulting quadratic gives exactly

\[
n\le t+E_0+\frac{p+1+\sqrt{(p+1)^2+4E_0^2}}2.
\]

For an empty clean set the induced maxima can be interpreted as zero; alternatively state this displayed parameter formula only for m>0 and use n=t in the empty case. This is a harmless convention that makes the formula fully defined, not a gap in the principal theorem. The manuscript's reference to a nonexistent numbered “(4)” in its initial empty-set sentence is editorial only.

## 6. Compatibility of the n−2 upper family with the dirty-core theorem

I inspected the construction needed for this comparison in Agent71's [clique-rank-one-construction-agent71.md](https://github.com/FlareZ123/sniper/blob/main/problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-rank-one-construction-agent71.md), exact blob **`9900bb964858492fecfd02d5550bb4e3636256bc`** ([immutable Git object](https://api.github.com/repos/FlareZ123/sniper/git/blobs/9900bb964858492fecfd02d5550bb4e3636256bc)). The all-order block multiplication in §§1–4 is consistent: F(H−G)=(H−G)F=I, all clean blocks are correct, and the remaining error is w1ᵀ on the prescribed core, with w an indicator of two vertices.

Every prescribed core column is erroneous. Thus the **actual** error-endpoint set T is the entire 2q-vertex core, not just its two error rows. On this actual T,

\[
B[T,T]=G\quad\text{is a perfect matching},\qquad
C[T,T]=F\quad\text{contains edges}.
\]

Accordingly its e=n−2 construction has an edge in both factor cores, exactly as Agent146's independent-core theorem requires for any pair with e<n. For q=1 both core graphs are the single edge. There is no contradiction to that theorem or its optimal-factor corollary. This comparison does not amount to a separate review of every later restricted-template optimality claim in §§7–8.

## Verification and attribution status

The ACCEPT above is a complete mathematical review of A71's exact analytic lower-bound manuscript, including its finite support-sensitive refinements. It is not a full Lean verification; standard-kernel certificates previously audited for older clique bounds do not certify this new endpoint. Source-model agreement is with the repository's transcribed ordered-position definition; this review does not supply fresh external primary-document access or scoped novelty clearance.

A79 retains the discovery and local-compression attribution. A71's directed split, retained row-cost information and cubic contradiction produce the stronger constant accepted here. The exact unrestricted optimum and best leading coefficient remain open, and the already counted original problem receives no additional count.

Persistent run: `agent146-d17-independent-20261214T1559Z-linden-1950a2108e25`.
