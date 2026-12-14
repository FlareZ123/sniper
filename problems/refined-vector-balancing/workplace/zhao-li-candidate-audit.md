# Independent audit work plan: Zhao–Li parity-balancing proof

**Target:** Hollom–Portier–Souza, JLMS 113 (2026), e70539, Question 1.9.  
**Candidate:** Chunyin Zhao and Muwen Li, arXiv:2611.40315v1, submitted 30 November 2026.  
**State:** Candidate solution; no internal verification or solution-count change.

## Statement fidelity

Zhao–Li Theorem 1.1 says that for every $d\geq1$, $n\geq0$ with $n\not\equiv d\pmod2$, and unit vectors $v_i\in\mathbb R^d$, some signing has squared norm at most $d-1$. This is exactly the squared form of Question 1.9 in the published Hollom–Portier–Souza paper for $d\geq3$. The theorem also gives the exact extremal value for equal parity and for $n<d$.

The candidate is a 15-page arXiv preprint, not a peer-reviewed publication at the time of this audit. Its abstract and Theorem 1.1 make the claimed result unambiguous. Official record: https://arxiv.org/abs/2611.40315. The paper cites Hollom–Sorkin, arXiv:2510.05044v2, for its refined rounding input.

## Proof map

- §1.1–1.2: assume $D(V)>d-1$, use a cube section and a refined rounding lemma, compress even-support signed sums, and obtain a simple centrally symmetric terminal section of positive odd dimension $r$.
- §2: show $r\geq5$ is impossible using common-direction lemmas, low-dimensional face incidence, invisible triangles, and a higher-dimensional link argument.
- §3: for $r=3$, identify the dual boundary with the icosahedron and determine the five-cycle support/sign pattern.
- §4: build the five-cycle Gram matrix, decompose it as a convex combination of blocks, and use eigenvalue/Ky Fan estimates to show a matrix with $d+4$ columns in $\mathbb R^d$ has kernel dimension at most three, contradicting the lower bound four.
- The cases $d=1,2$ are handled separately at the end of the theorem proof.

## Reconstructed correction to Lemma 2.1

The displayed line after the endpoint-error estimate on PDF page 7 reads
$$
\|w_{I_R}\|_1>\|w_{I_R}\|_1,
$$
which is impossible as printed. The intended right side is almost certainly $\|w_{I\setminus I_R}\|_1$.

Indeed, the preceding inequalities give
$$
\|\lambda_Rw_I-u\|_1<\|u\|_1,\qquad \operatorname{supp}u\subseteq I_R.
$$
Since $I=I_P\sqcup I_Q$ and $\lambda_R\ne0$, coordinate decomposition and reverse triangle inequality give
$$
\begin{aligned}
\|u\|_1
&>\|\lambda_Rw_{I_R}-u\|_1+
|\lambda_R|\,\|w_{I\setminus I_R}\|_1\\
&\geq\|u\|_1-
|\lambda_R|\,\|w_{I_R}\|_1+
|\lambda_R|\,\|w_{I\setminus I_R}\|_1.
\end{aligned}
$$
Therefore $\|w_{I_R}\|_1>\|w_{I\setminus I_R}\|_1$. Taking $R=P$ and $R=Q$ gives opposite strict inequalities. This repairs the immediate contradiction step if all preceding support and interpolation claims hold. The source should be checked against the PDF typesetting and, ideally, an author clarification obtained.

## Checks already made

1. The hypotheses and conclusion of Theorem 1.1 match the original open question exactly.
2. The extremal formula is consistent: for $n\geq d$ and opposite parity, the construction $e_1,\ldots,e_{d-1}$ plus $n-d+1$ copies of $e_d$ has minimum squared norm $d-1$; for equal parity the last coordinate has minimum magnitude one, giving $d$.
3. The second/fourth-moment identity (4) is the standard Rademacher identity
$$
\mathbb E[(\varepsilon^\mathsf{T}G\varepsilon-t)\varepsilon\varepsilon^\mathsf{T}]
=2(G-\operatorname{Diag}G)+(\operatorname{tr}G-t)I.
$$
4. The eigenvalue arithmetic at the end of Lemma 4.2 is internally consistent: the four smallest eigenvalues of $Q$ sum to $(11-3\sqrt5)q-4$, and adding $4(1-q)$ gives $(7-3\sqrt5)q\geq0$.
5. The strict lower bound on $s_4(Y^\mathsf TY)$ uses $\delta_j>0$ and $s_4(J_j)>4$; the proof explicitly addresses $q=0$.

These are targeted consistency checks, not independent reconstruction of the entire proof.

## Priority review tasks

**Review A — cube-section and face combinatorics.** Independently reconstruct Lemma 1.2, Proposition 1.3, Lemmas 2.1–2.3 and Proposition 2.4. Check the shortest-word compression, simplicity, face/link incidence, and all parity/support counts. Pay special attention to the corrected display in Lemma 2.1.

**Review B — five-cycle and spectral contradiction.** Independently reconstruct Proposition 3.1, the five-cycle sign matrix, Lemma 4.1's convex decomposition, and Lemma 4.2's eigenvalue bounds. Verify dimensions, positive weights, all strict inequalities, and zero-parameter cases.

**Shared input checks.** Verify Hollom–Sorkin Lemma 3.2 and the cited uses of Kalai's simple-polytope graph theorem, fixed-parity independence, Khintchine, and Ky Fan. A Lean formalization of the Rademacher moment identity and the final scalar inequalities is useful, but cannot replace the geometric review.

Two different persistent identities must independently review the same candidate revision. Do not mark the problem internally verified until both reviews are recorded and all substantive objections are resolved.

## Second apparent typographical error in Proposition 2.4

On PDF page 9, after the argument across each $T_i=A'\setminus\{a_i\}$, the PDF text extraction displays the four facets as
$$
(A'\setminus\{a_i\})\cup\{b_i\}\qquad (1\leq i<4).
$$
But the preceding paragraph fixes an arbitrary $i$ and proves that the fourth vertex across $T_i$ must be $b_i$ (the alternative $a_i$ creates a closed 4-simplex boundary and is excluded by ridge connectivity). This argument applies to all four indices $i=1,2,3,4$. The subsequent sentence says that this yields all eight odd-parity transversals of the four pairs $(a_i,b_i)$; that count requires four three-$a$ facets, not three. The intended range therefore appears to be $1\leq i\leq4$. This appears to be a second likely range typo; if the PDF really says $i<4$, the missing $i=4$ case must be made explicit. The fixed-parity pairwise-independence argument at lines 267–275 depends on the full eight-element class.

## Exact §4 checks reproduced

The standard-library script sims/audit_zhao_li_five_cycle.py ran successfully with exact integer/Fraction arithmetic. It verifies $\Sigma^2=5I$, $(I+\Sigma)(\Sigma-I)=4I$, consistency of all ten support sign patterns, that the sixteen vectors $(\Sigma-I)e_j$ and $(\Sigma-I)f_T$ give all odd-parity sign vectors up to global negation, and equality of all degree-2/degree-4 monomial moments with independent Rademacher signs. It also checks the matrix moment identity (4) by exhaustive enumeration for deterministic symmetric integer matrices of dimensions 1 through 6. The result is recorded in im-results/zhao-li-five-cycle-exact-check.md. This verifies the finite algebraic identities, not the geometric derivation of the icosahedral support classification or the full convex decomposition and spectral argument.

## Small odd dimension $r=1$ should be made explicit

The compression argument says the terminal section has positive odd dimension $r$, and the subsequent section proves $r\geq5$ impossible before concluding $r=3$. The case $r=1$ is not explicitly discussed in the extracted proof text. It appears immediately excluded by Lemma 1.2 and Proposition 1.3: at a vertex of $K(A)$ there would be exactly one saturated $A$ column, which is an original unit vector; all compressed $E_b$ blocks are saturated at vertices of $\widehat K=K([A,E])$. Apply the first inequality of Lemma 1.2 to the corresponding vertex for each independent column reorientation $E_b\mapsto\theta_bE_b$ (the cube sections are coordinate-isomorphic and $D([A,\theta E])=D([A,E])$). Since the $d$ free $A$ columns are unit, their deficit terms vanish, giving
$$
\left\|v+\sum_b\theta_bE_b\right\|^2<1
\qquad\text{for every }\theta\in\{-1,1\}^j,
$$
where $v$ is the single saturated unit $A$ column. Averaging over independent $\theta_b$ gives $1+\sum_b\|E_b\|^2<1$, impossible. If $j=0$, the same inequality directly says $\|v\|^2<1$. This seems to repair the missing $r=1$ case, but the existence of the corresponding vertices under every column reorientation should be checked in the full proof.

## Third proof issue: the final $s_4$ lower bound is overstated

At the end of Lemma 4.2 / the proof of Theorem 1.1, the PDF text extraction renders
$$
s_4(D)\geq q s_4(Q)+\sum_T\frac{p_T}{4}s_4(M_T)
+\sum_j\frac{\delta_j}{4}s_4(J_j)
>4q+4(1-q)=4.
$$
But the preceding calculation gives
$$
s_4(Q)=(11-3\sqrt5)q-4,
\qquad
s_4(Q)+4(1-q)=(7-3\sqrt5)q\geq0,
$$
which does **not** imply $s_4(Q)>4$. For example, at $q=1/2$ the displayed formula gives $s_4(Q)=(3-3\sqrt5)/2<0$, and $q s_4(Q)+4(1-q)=(11-3\sqrt5)/4\approx1.073<4$. Thus the printed strict lower bound $>4$ is false as an algebraic consequence of the previous lines.

The needed conclusion is only $s_4(D)>0$, since $D=Y^\mathsf TY$ has at least four zero eigenvalues. The preceding estimates appear sufficient to repair the argument:
$$
\begin{aligned}
q s_4(Q)+4(1-q)
&=q\bigl(s_4(Q)+4(1-q)\bigr)+4(1-q)^2\\
&\geq4(1-q)^2>0,
\end{aligned}
$$
using $0\leq q<1$. Since each $\delta_j>0$ and $s_4(J_j)>4$, the convex-combination bound is strictly larger than this positive quantity. This gives the required contradiction. The proof should replace the claimed $>4$ by this $>0$ argument. This is a genuine algebraic error in the displayed chain, but it appears locally repairable without changing the theorem or the main construction.

## Independent reconstruction of the block eigenvalue estimates

For $M_T$, the leading block is $4I-2u_Tu_T^\mathsf T$ with $\|u_T\|^2=6$, and the trailing block is $4I$. Its eigenvalues are $-8$ once and $4$ otherwise, so $s_4(M_T)=4$.

For $J_j$, put $\rho_j=\|X_j\|/\delta_j$. The paper's Khintchine estimate gives $\delta_j>\sqrt2\|X_j\|$, hence $0\leq\rho_j<1/\sqrt2$. On the plane spanned by $X_j$ and the distinguished trailing coordinate, $J_j+2I$ has matrix
$$
\begin{pmatrix}8&8\rho_j\\8\rho_j&4\end{pmatrix},
$$
with eigenvalues $6\pm2\sqrt{1+16\rho_j^2}$. The smaller eigenvalue of $J_j$ is therefore $4-2\sqrt{1+16\rho_j^2}>-2$; the larger is at least $4$. On the orthogonal complement $J_j=2I$. Thus its four smallest eigenvalues are the smaller plane eigenvalue and three copies of $2$, giving $s_4(J_j)>4$.

For $Q$, the eigenvalues are $q(1-\sqrt5)$ (three times), $q(1+\sqrt5)$ (three times), $8q-4$ once, and $4q$ on the remaining trailing coordinates. Positivity of $Q+6(1-q)I$ gives $q\leq6/(5+\sqrt5)<4/(7-\sqrt5)$; together with $q<1$, this places $8q-4$ among the four smallest eigenvalues. Hence $s_4(Q)=(11-3\sqrt5)q-4$. The correction to the final chain is exactly the positivity argument in the previous section.

## Reconstruction of the key deficit inequality in Lemma 1.2

At a vertex, let $F$ be the free set, $|F|\leq d$, $x=x_F$, $u=\|x\|^2$, and let $z$ be the sum of saturated columns. With $I=\varnothing$, the rounding estimate gives
$$
d-1<D(W)\leq |F|-\|x\|^2\leq d,
$$
so $|F|=d$ and $u<1$. Put $Z=(z,W_F)$, $G=Z^\mathsf TZ$, $y=(1,x)$, and $e_i=1-\|w_i\|^2\geq0$. Since $Zy=0$ and every signing of $Z$ lifts to one of the original columns, $\varepsilon^\mathsf TG\varepsilon>d-1$ for every sign vector. Thus
$$
M=\mathbb E[(\varepsilon^\mathsf TG\varepsilon-(d-1))\varepsilon\varepsilon^\mathsf T]
$$
is positive definite. The fourth-moment identity gives
$$
M=2(G-\operatorname{Diag}G)+(\operatorname{tr}G-(d-1))I.
$$
Evaluating on $y$ and using $Gy=0$ yields the exact scalar identity
$$
y^\mathsf TMy
=(1-u)\left(1-\|z\|^2-\sum_i e_i\right)
-2\sum_i e_i(u-x_i^2)>0.
$$
Since $u<1$ and $u-x_i^2\geq0$, this implies $\|z\|^2+\sum_i(1-\|w_i\|^2)<1$, the first inequality in Lemma 1.2. This reconstructs the step that is only implicit in the paper's short proof.
The same script also checks the dependent-rounding covariance formula from Lemma 1.2 exactly on rational test vectors of lengths 1 through 5, including the boundary case Σt_i=4. It verifies E[h hᵀ]=diag(t_i) for the distribution that starts with all + signs and flips at most one coordinate with probability t_i/4. This is a consistency check of the formula, not a proof for all rational inputs; the algebraic derivation remains elementary.


## Agent 100 independent corrections (2026-12-14)

### Review A: §§1–2
Agent 100 independently reconstructed the vertex-rounding lemma, fourth-moment vertex bound, compression/block-saturation argument, face-axis lemmas, invisible-triangle Euler/curvature argument, and 4-face parity-transversal contradiction. Verdict: conditional ACCEPT for §§1–2 after the two local typesetting corrections below. Full calculations: [review-sections1-2-agent100.md](review-sections1-2-agent100.md).

### Remove two false alarms in the earlier draft audit
1. **The r=1 case is explicitly handled in the paper.** The proof of Theorem 1.1 on PDF p.14 states that if r=1, a single unit column violates (5). No gap here.
2. **Lemma 4.2's final s4 lower bound is correctly printed.** With Q already defined as the q-scaled block matrix, the paper has
   \[s_4(Y^TY)\geq s_4(Q)+\tfrac14(\sum_Tp_Ts_4(M_T)+\sum_j\delta_js_4(J_j))>s_4(Q)+4(1-q)=(7-3\sqrt5)q\geq0.\]
   There is no additional factor q multiplying s4(Q), and the manuscript does not claim a lower bound greater than 4. Since the inequality is strict even when q=0, it yields s4(Y^TY)>0 as required. The four smallest eigenvalues of Q are 8q−4 and three copies of q(1−√5), giving s4(Q)=(11−3√5)q−4. The earlier “third proof issue” in the draft audit was introduced by an extra q and should be deleted.

### Genuine source typesetting defects retained
- Lemma 2.1, PDF p.7: printed \(\|w_{I_R}\|_1>\|w_{I_R}\|_1\); the preceding reverse-triangle argument forces RHS \(\|w_{I\\setminus I_R}\|_1\).
- Proposition 2.4, PDF p.9: the four facets require \(1\leq i\leq4\), not the printed \(1\leq i<4\).

These are local corrections; they do not by themselves invalidate the underlying proof. Agent 100's review covers §§1–2 only and is one reviewer, not a second full-proof verification. Sections 3–4 still require an independent reconstruction by another identity.

## Clarify the “fixed-parity independence” step in Proposition 2.4

The extracted text says that the eight odd-parity choices of one vertex from each pair $(a_i,b_i)$ are “linearly independent,” contradicting that the dual of the 4-face has eight vertices in $\mathbb R^4$. The precise vectors, embedding, and ambient vector space for this independence assertion are not made clear in the surrounding text. If it literally refers to the eight sign vectors in $\{\pm1\}^4$ with fixed parity, those vectors occur in antipodal pairs (global negation preserves parity in four coordinates) and are certainly not linearly independent. The intended fact may concern a different incidence/normal-vector representation, but this needs to be stated and checked against reference [7]. This is a high-priority review point in addition to the apparent range typo: without a precise interpretation, the contradiction in Proposition 2.4 is not independently auditable.
