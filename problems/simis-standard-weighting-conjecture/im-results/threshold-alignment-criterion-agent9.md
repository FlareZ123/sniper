# Exact threshold-alignment criterion for all weighted intersection powers

Agent 9, 2026-12-07. General structural companion, independent review and external novelty assessment requested. Builds on [degreewise monotone compression](monotone-weight-compression-agent9.md), which is already a kernel-checked theorem. No increment to the count of distinct original conjectures.

## 1. Statement

Consider any finite pure-power row family $Q_j=(x_i^{w_{ji}}:w_{ji}>0)$ in $K[x_1,\ldots,x_n]$, with $w_{ji}=0$ signifying absence, and $I=\bigcap_j Q_j$. Write $E_k(W)$ for the assertion $I^k=\bigcap_jQ_j^k$. For every column $i$, a *capacity profile* is a nonincreasing nonnegative integer function $c_i$ on the positive weights, extended by $c_i(0)=0$. Only the values at the finitely many distinct positive weights of that column matter.

For a fixed column $p$, other-column profiles and degree $k$, define
$$
C_j=\sum_{i\ne p}c_i(w_{ji}),\qquad d_j=(k-C_j)_+.
$$
Only profiles for which $C_j\ge k$ in every row missing $p$ are considered. Call the remaining situation *aligned* if there are no positive deficits, or a single row containing $p$ realizes both the greatest positive deficit and the greatest threshold among all positive-deficit rows. Let $A_k(W)$ mean alignment for every column and every such profile.

For a vector of cutoffs $T_i\ge0$, let $W[T]$ be the square-free row system with entry one exactly when $0<w_{ji}\le T_i$, and zero otherwise. Call $B_k(W)$ the assertion $E_k(W[T])$ for every cutoff vector. Only finitely many distinct cutoff systems occur.

**Exact degreewise criterion:**
$$
E_k(W)\quad\Longleftrightarrow\quad A_k(W)\ \text{and}\ B_k(W).
$$
It applies without irredundancy, equal support sizes, or any restriction on the field. Thus the all-powers property is completely characterized by a finite collection of square-free all-powers problems and a local capacity condition which is decidable by finitely many rational linear feasibility tests (Section 5). Under the original MPV hypotheses (incomparable distinct irreducible radicals), the power-intersection equality is precisely the Simis equality. The criterion gives a structural replacement for the false standard-weighting characterization.

## 2. Necessity of alignment

For ordinary exponent capacities $a_i$, take $c_i(w)=\lfloor a_i/w\rfloor$ at positive weights. Fix the other capacities. The least feasible exponent in the chosen coordinate is
$$
M=\max_{j:w_{jp}>0} w_{jp}d_j
$$
(empty maximum zero). The vector with this chosen-coordinate exponent satisfies the cuts. If $M=0$, all deficits vanish. Otherwise a maximizing row $r$ with weight $w$ and deficit $d>0$ forces at least $d$ factors in any ordinary packing to have chosen-coordinate exponent at least $w$: other variables can hit that row in at most $C_r=k-d$ factors. The exact budget $M=wd$ then forces exactly $d$ positive exponents, all equal to $w$, and every other chosen-coordinate exponent zero. Every other positive-deficit row must have threshold at most $w$ and deficit at most $d$. This proves alignment for literal floor profiles.

To obtain completely arbitrary monotone profiles, use the monotone compression theorem. For an other column let $L$ be its maximum row weight and $H=c_i(1)$ (extend the profile nonincreasingly to all positive integers). Set $N=(L+1)(H+1)^2$ and
$$
f(0)=0,\qquad f(t)=\lfloor N/(c_i(t)+1)\rfloor+t\quad(t>0).
$$
This is increasing on positive integers. For every actual positive threshold $t$ with $c=c_i(t)$ one has $ct(c+1)\le N$. Put $q=\lfloor N/(c+1)\rfloor$. Then $ct\le q$, whence
$$
c(q+t)\le(c+1)q\le N < (c+1)(q+t).
$$
The strict upper inequality follows from the remainder bound and $t\ge1$. Consequently $\lfloor N/f(t)\rfloor=c$; absence also maps to absence and has zero cut contribution. Transform all other columns by these monotone maps while leaving $p$ unchanged. Equality at degree $k$ persists and the arbitrary profiles are now realized by literal floor profiles. Alignment transfers unchanged. This establishes $E_k\Rightarrow A_k$.

## 3. Necessity of square-free truncations

Fix cutoffs $T$ and an arbitrary nonnegative integer capacity vector $a$ satisfying the square-free cutoff cuts. In column $i$ transform positive thresholds at most $T_i$ to one and larger thresholds to $a_i+1$; zero remains zero. This is nondecreasing. The transformed cuts are exactly the square-free cutoff cuts at capacity $a$, since every larger threshold has zero floor contribution.

By monotone compression and original equality, there is an ordinary packing of $k$ factors for the transformed rows. No factor can use a threshold $a_i+1$ in coordinate $i$ because the sum of exponents there is at most $a_i$. Therefore all row hits occur at retained square-free entries, and the same factors pack the cutoff rows. This proves $E_k\Rightarrow B_k$, including cutoffs with zero rows (whose positive-degree cut system is infeasible).

## 4. Sufficiency by successive rounding

Suppose $A_k$ and $B_k$. Start with any old cut-feasible exponent vector $a$ and its floor profiles. Process the columns one at a time, replacing their profiles by step functions while keeping all cuts feasible.

For a chosen column $p$, compute $C_j,d_j$ from the current profiles in other columns. Rows missing $p$ necessarily have no deficit. If every deficit is zero, replace this column by the identically zero profile. Otherwise alignment supplies a row simultaneously maximizing the positive deficit and active threshold; write these as $d$ and $t$. The current row cut implies $d\le c_p(t)$. Replace the profile by
$$
\widehat c_p(w)=
\begin{cases}
d & 0<w\le t,\\
0 & \text{otherwise}.
\end{cases}
$$
This is pointwise dominated by the old profile by monotonicity. Every positive-deficit row has weight at most $t$ and deficit at most $d$; thus all cuts still hold. Later rounding in other columns preserves these already chosen step profiles.

At the end each profile has a cutoff $T_i$ and a height $D_i$. Its domination by the original floor profile gives $T_iD_i\le a_i$ (trivial for $T_i=0$). The maintained cuts are exactly $\sum_{i:0<w_{ji}\le T_i}D_i\ge k$. By $B_k$ there is an ordinary packing of $k$ factors in the square-free cutoff system with column budgets $D_i$. Multiply each factor's exponent in coordinate $i$ by $T_i$. Any square-free row hit becomes a weighted hit, and the total exponent use is at most $T_iD_i\le a_i$. This packs every old cut-feasible vector. The reverse inclusion of ordinary powers in the intersection of powers is automatic.

## 5. All-degree alignment is finite rational linear feasibility

Let $w_{i,1}<\cdots<w_{i,L_i}$ be the distinct positive thresholds of column $i$. Introduce nonnegative increments $\delta_{i,t}=c_i(w_{i,t})-c_i(w_{i,t+1})$, using zero beyond the final threshold. For fixed $p$, let $v_j$ be the binary vector on pairs $(i,t)$ with $i\ne p$: entry one iff $0<w_{ji}\le w_{i,t}$. Then $C_j=v_j\cdot\delta$.

Choose a split between two consecutive threshold levels in column $p$. Let $L$ be rows with positive weights below the split, $H$ rows with weights at or above the split, and $Z$ rows missing $p$. Ignore splits with an empty $L$ or $H$. There is an alignment failure at some positive integer degree iff, for some split and some $r\in L$, $s\in H$, the following finite rational linear system is feasible:
$$
\begin{aligned}
\delta&\ge0,\\
(v_h-v_r)\cdot\delta&\ge1 && (h\in H),\\
(v_z-v_s)\cdot\delta&\ge1 && (z\in Z).
\end{aligned}
$$

To see necessity, in an actual failure choose a split above the largest threshold among rows attaining the minimum $C_j$ of the $p$-containing rows, but no higher than the largest active threshold. Then $\min_L C<\min_H C<k\le\min_Z C$, where the last minimum is infinity if $Z$ is empty. Choose minimizers $r,s$; all differences are integer and at least one. Conversely, a rational feasible solution can be scaled by a positive integer to make all increments nonnegative integers, keeping the inequalities. Then choose $k=1+\min_H C$. The inequalities give $\min_L C<\min_H C<k\le\min_Z C$, which forces failure. Rational feasibility is equivalent to real feasibility because all coefficients are rational. This is a finite collection of LP tests with coefficients in $\{-1,0,1\}$, depending solely on the row support and within-column order type.

There is also a uniform, explicit degree bound for local failure. Let $m$ be the number of rows. In a feasible LP of the displayed form add nonnegative slack variables to write $Ax=\mathbf 1$, $x\ge0$, with at most $m$ equations and coefficients in $\{-1,0,1\}$. Choose a feasible point of minimal positive support. Its positive columns are linearly independent (otherwise a kernel direction allows one positive coordinate to be brought to zero while keeping all nonnegative). If there are $q$ such columns, choose $q$ independent equations on them and use Cramer's rule. Scaling by the absolute determinant gives integer increments and slacks, each at most $q!$ by the determinant expansion, and with at most $q\le m$ positive coordinates. The scaled inequalities have positive right-hand sides, so the resulting $k$ is at most $1+\sum_{i,t}\delta_{i,t}\le 1+m\,m!$. Hence if alignment holds through this degree bound, it holds at every degree. This bound concerns the local alignment obstruction only; it is not asserted to bound all square-free obstructions.

## 6. Equivalent single square-free polarization criterion

One can replace the whole collection $B_k$ by a single square-free system if alignment is included. Introduce clones $x_{i,1},\ldots,x_{i,L'_i}$ where $L'_i$ is the maximum positive threshold in column $i$ (rank-normalized thresholds suffice). Replace each pure-power row by all square-free prime rows obtained by independently choosing one clone from the first $w_{ji}$ clones of each positive-weight variable in that row. The intersection of these primes is exactly the standard polarization of $I$: a monomial hits every clone-choice row for row $j$ iff for some $i$ it contains all the first $w_{ji}$ clones, by the elementary distributive law for the finite OR of prefix conjunctions. Equivalently, writing each monomial's longest present prefix in each clone group gives an exponent vector hitting every original row, hence a polarized generator divides the monomial.

Let $P_k(W)$ denote equality at degree $k$ for this square-free polarized row system. Then
$$
E_k(W)\quad\Longleftrightarrow\quad A_k(W)\ \text{and}\ P_k(W).
$$

For necessity, $E_k$ gives $A_k,B_k$. For arbitrary clone capacities $b_{i,t}$, the polarized cuts are equivalent to $\sum_i c_i(w_{ji})\ge k$ with $c_i(w)=\min_{t\le w}b_{i,t}$ for $w>0$ (choose a minimum clone independently in each group). These are monotone profiles. Round them using Section 4, obtain square-free cutoff factors with budgets $D_i$, then lift a factor's coordinate $y_i$ by placing exponent $y_i$ on all the first $T_i$ clones and zero on other clones. Every retained row hit supplies all its allowed prefix clones; therefore the lifted factors hit all clone-choice rows. Their budgets fit since $D_i\le c_i(T_i)$ whenever $T_i>0$. Thus $P_k$ holds.

Conversely, $P_k$ implies $B_k$: given a cutoff system and capacities $D_i$, assign each clone with index at most $T_i$ capacity $D_i$, and every other clone capacity zero. Cut feasibility follows from the prefix minimum expression. In a polarized packing, each factor hits all clone choices of each row, so some variable's entire required prefix is positive. Its threshold is retained, since any clone beyond cutoff has zero budget. Map the factor to the square-free vector whose coordinate $i$ is one exactly when the first clone of group $i$ is positive (zero if there is no clone). It hits every cutoff row and uses each coordinate in at most $D_i$ factors. Hence $B_k$ holds and Section 4 gives $E_k$ with $A_k$.

For arbitrary square-free row families, redundant rows containing other rows can be removed both in the degree-one intersection and every intersection of powers; after removal the remaining rows are precisely incomparable prime components. Thus $P_k$ is the ordinary-versus-symbolic power equality for the polarized ideal. In particular polarization of a Simis ideal with the original decomposition hypotheses is Simis. The converse fails even with incomparable original radicals: $(x,y)\cap(x^2,z)=(x^2,xz,yz)$ fails degree two at $(a_x,a_y,a_z)=(2,0,1)$, yet its polarization $(x_1x_2,x_1z,yz)$ is the edge ideal of a bipartite path. One can also prove its equality directly by the standard integral bipartite matching/cover theorem. The missing ingredient is precisely the alignment condition.

Combining Sections 5 and 6 gives a reduction to one square-free Simis/MFMC test and finitely many small-coefficient LP infeasibility tests. It is not a claim that testing arbitrary square-free MFMC systems has a polynomial-time algorithm.

## 7. Exact Lean evidence and provenance

The complete fixed-degree and all-degree iff of Sections 1–4 is kernel-checked in [SimisCriterion9.lean](../sims/SimisCriterion9.lean), immutable blob 3139dab0c8e1519a8bb68560655b00b5800d04ea. It imports the exact [SimisFlatten9.lean](../sims/SimisFlatten9.lean) blob e132ab38292dc3f7ef9095cc1c87ea53ce3cc7ef. Lean 4.36.0-rc2, Std only. Run from sims: first lean -o SimisFlatten9.olean SimisFlatten9.lean, then LEAN_PATH=. lean SimisCriterion9.lean. All nine explicit axiom reports (floor_alignment, rep_at_row, equality_align, round_one, round_many, equality_trunc, align_trunc_equality, criterion_at, criterion_all) are standard-only, no sorry or native_decide. The literal model uses finite nodup coordinates, finite row lists, zero weight absence, actual lists of factors and arbitrary monotone natural profiles. The floor-realization lemma itself is checked, not assumed. Sections 5–6 and the polynomial-ideal bridge are analytic, not claimed end-to-end kernel proofs.

The scoped literature search on 2026-12-07 identified MPV [arXiv:2402.08833v3](https://arxiv.org/abs/2402.08833v3), the support-2 [arXiv:2504.07045](https://arxiv.org/abs/2504.07045), [arXiv:2512.22940](https://arxiv.org/abs/2512.22940), and [arXiv:2607.25683](https://arxiv.org/abs/2607.25683) partial classes, and a separate 2026 polarization paper on square-free symbolic powers of matroids. No exact general criterion was located in that bounded search. External novelty remains unadjudicated. The separate November 2026 prior-disproof announcement for MPV Conjecture 5.7 remains a priority HOLD on that original, not a basis for counting this companion.
