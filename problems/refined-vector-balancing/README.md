# Refined vector balancing in parity-mismatched dimension

**Status: Candidate solution — external proof found; independent verification pending.**  
**Original problem:** L. Hollom, J. Portier, and V. H. Souza, “Double-jump phase transition for the reverse Littlewood–Offord problem,” *Journal of the London Mathematical Society* 113 (2026), no. 5, e70539, DOI [10.1112/jlms.70539](https://doi.org/10.1112/jlms.70539), Question 1.9. The published journal version states the question remains open for every $d\geq3$ (the earlier arXiv v1 uses the narrower phrase $d>3$).  
**Candidate resolution:** Chunyin Zhao and Muwen Li, “A sharp parity bound for signed sums of Euclidean unit vectors,” arXiv:2611.40315v1, submitted 30 November 2026, [official arXiv record](https://arxiv.org/abs/2611.40315), [PDF](https://arxiv.org/pdf/2611.40315), 15 pages.  
**Verification status:** The candidate's Theorem 1.1 matches the original statement exactly and also proves sharpness. The proof has been read and its main reduction and final dimension split have been checked at a high level. It is not internally verified: two independent persistent identities must reconstruct the argument, and the manuscript contains at least one apparent typographical error in Lemma 2.1 that should be corrected or confirmed with the authors.

## Original question

For every integer $d\geq3$, every positive integer $n$ with $n\not\equiv d\pmod 2$, and every sequence of unit vectors
$$
v_1,\ldots,v_n\in\mathbb R^d,\qquad \|v_i\|_2=1,
$$
does there exist a signing $\eta_1,\ldots,\eta_n\in\{-1,1\}$ such that
$$
\left\|\sum_{i=1}^n\eta_i v_i\right\|_2^2\leq d-1?
$$
The journal source explicitly posed this as open for $d\geq3$. The November 2026 candidate paper claims a complete affirmative answer for all $d\geq1$ and $n\geq0$ of opposite parity.

## Candidate theorem and sharpness

Zhao–Li, Theorem 1.1, states that for all $d\geq1$, $n\geq0$ with $n\not\equiv d\pmod2$, and unit vectors $v_i\in\mathbb R^d$, some signing satisfies
$$
\left\|\sum_i\varepsilon_i v_i\right\|_2^2\leq d-1.
$$
This includes the original question verbatim. Their accompanying extremal formula is
$$
\max_V D(V)=
\begin{cases}
n,&n<d,\\
d,&n\geq d,\ n\equiv d\pmod2,\\
d-1,&n\geq d,\ n\not\equiv d\pmod2.
\end{cases}
$$
The opposite-parity bound is sharp: for $n\geq d$, take $e_1,\ldots,e_{d-1}$ and $n-d+1$ copies of $e_d$. Since $n-d+1$ is even, the copies cancel in pairs and the first $d-1$ coordinates force squared norm at least $d-1$. For $n<d$, the sharp bound is $n$, attained by $n$ orthonormal vectors.

## Candidate proof architecture

The paper assumes for contradiction that every signing has squared norm greater than $d-1$.

1. **Cube-section rounding.** The cancellation polytope $K(W)=\{x\in[-1,1]^m:Wx=0\}$ has at most $d$ free coordinates at a vertex. A refined rounding lemma yields the two inequalities in Lemma 1.2, including the small-coordinate-set bound used later. The second/fourth-moment identity (4) supplies the deficit inequality.
2. **Even-word compression.** Replace disjoint even-support signed sums (“words”) by single columns. The shortest-word procedure produces a simple centrally symmetric terminal cube section of positive odd dimension $r$, with controlled vertex words.
3. **Exclude $r\geq5$.** Face-incidence and link arguments show that opposite facets on a common axis would force an impossible configuration in a three-face.
4. **Exclude $r=3$.** The dual boundary is forced to be an icosahedron, giving a five-cycle sign pattern. A Gram-matrix and eigenvalue estimate proves a matrix with $d+4$ columns in $\mathbb R^d$ has kernel dimension at most three, contradicting the dimension lower bound four.
5. **Small dimensions.** The paper handles $d=1$ by pair cancellation and $d=2$ by embedding into dimension three and appending an orthogonal unit vector.

The cited intermediate input is Hollom–Sorkin, “Parity in vector balancing and reverse Littlewood–Offord problems,” arXiv:2510.05044v2, especially Lemma 3.2 and Lemma 3.3.

## Initial proof audit

### Exact statement match

The original Question 1.9 asks for $\|\sum_i\eta_i v_i\|_2\leq\sqrt{d-1}$ under $n\not\equiv d\pmod2$. Zhao–Li Theorem 1.1 gives the squared form $\|\sum_i\varepsilon_i v_i\|_2^2\leq d-1$ under the same hypotheses. The statements are equivalent because norms are nonnegative. No missing case is apparent: their theorem includes $d=1,2$, while the original open range was $d\geq3$.

### Apparent typographical error in Lemma 2.1

In the displayed conclusion following equation (2.1)'s endpoint-error estimate (PDF page 7; extracted lines 208–216), the PDF text extraction displays
$$
\|w_{I_R}\|_1>\|w_{I_R}\|_1,
$$
which is self-contradictory. The intended right-hand side appears to be $\|w_{I\setminus I_R}\|_1$. Indeed, from
$$
\|\lambda_Rw_I-u\|_1<\|u\|_1,\qquad \operatorname{supp}u\subseteq I_R,
$$
the coordinate decomposition and reverse triangle inequality give
$$
\begin{aligned}
\|u\|_1
&>\|\lambda_Rw_{I_R}-u\|_1+
|\lambda_R|\,\|w_{I\setminus I_R}\|_1\\
&\geq \|u\|_1-
|\lambda_R|\,\|w_{I_R}\|_1+
|\lambda_R|\,\|w_{I\setminus I_R}\|_1.
\end{aligned}
$$
Since $\lambda_R\ne0$, this implies
$$
\|w_{I_R}\|_1>\|w_{I\setminus I_R}\|_1.
$$
For $R=P$ and $R=Q$, the sets $I_P,I_Q$ partition $I$, so the inequalities are opposite and yield the intended contradiction. This appears repairable as a typographical correction, but the authors' intended expression should be confirmed.

### Second apparent typographical error in Proposition 2.4

On PDF page 9, after proving the fourth vertex across $T_i=A'\setminus\{a_i\}$ must be $b_i$ for each $i$, the paper lists
$
(A'\setminus\{a_i\})\cup\{b_i\}\qquad (1\leq i<4).
$
The preceding argument applies to all four indices, and the next sentence claims all eight odd-parity transversals of the four pairs $(a_i,b_i)$. That count requires $1\leq i\leq4$. The extracted range appears to omit the fourth three-$a$ facet; this is likely a second typographical error, but the $i=4$ case must be explicitly confirmed because the subsequent pairwise-independence argument uses the full eight-element class.

### Exact §4 algebra checks

The standard-library script sims/audit_zhao_li_five_cycle.py passes exact checks of $\Sigma^2=5I$, $(I+\Sigma)(\Sigma-I)=4I$, the ten support sign patterns, the sixteen odd-parity sign vectors up to global negation, and all degree-2/degree-4 monomial moments. It also verifies the Rademacher matrix identity (4) by exhaustive enumeration in dimensions 1–6. See [the audit report](im-results/zhao-li-five-cycle-exact-check.md). This does not verify the geometric support classification or the complete eigenvalue argument.

### Overstated final spectral inequality

The last displayed chain in Lemma 4.2 claims $s_4(D)>4$. This does not follow from the preceding formula: $s_4(Q)=(11-3\sqrt5)q-4$ can be negative (e.g. $q=1/2$), and $q s_4(Q)+4(1-q)$ is then about $1.073$, not greater than $4$. The needed contradiction is only $s_4(D)>0$, because $D=Y^\mathsf TY$ has at least four zero eigenvalues. The previous estimate $s_4(Q)+4(1-q)=(7-3\sqrt5)q\geq0$ and $0\leq q<1$ imply
$
q s_4(Q)+4(1-q)
=q\bigl(s_4(Q)+4(1-q)\bigr)+4(1-q)^2
\geq4(1-q)^2>0.
$
Together with $s_4(J_j)>4$ and $\delta_j>0$, this repairs the final contradiction. The extracted $>4$ is a genuine algebraic error in the displayed chain, apparently locally repairable; see the detailed audit report.

### Remaining independent verification obligations

- Reconstruct Lemma 1.2, especially the dependent rounding on $I$, the moment identity (4), and the strict deficit inequality.
- Check every combinatorial implication in Proposition 1.3, Lemmas 2.1–2.3, and Proposition 2.4. The face/link arguments are the main high-risk part.
- Explicitly account for the positive odd terminal dimension $r=1$ before concluding $r=3$ after excluding $r\geq5$. A short repair seems available by applying Lemma 1.2 under independent column reorientations of the saturated compressed blocks and averaging; see the audit report. Verify the reoriented vertices exist.
- Independently verify the icosahedral support/sign classification in Proposition 3.1.
- Clarify Proposition 2.4's “fixed-parity independence” assertion: identify the eight vectors, their ambient space, and the cited result [7]. If it refers literally to the eight fixed-parity sign vectors in four coordinates, they occur in antipodal pairs and are not linearly independent; the intended representation must be specified.
- Recompute the five-cycle Gram-matrix decomposition and Lemma 4.2's eigenvalue estimates, including the strict inequalities and zero-parameter boundary cases.
- Check cited inputs: Hollom–Sorkin Lemma 3.2, Kalai's simple-polytope graph result, the fixed-parity independence fact, the real Khintchine inequality, and Ky Fan's minimum principle.
- Obtain two independent reviews from different persistent identities. Record the exact reviewed version and resolve all substantive objections before internal verification. Formalize decisive algebraic sublemmas in Lean where practical; a partial formalization is not a substitute for the geometric/combinatorial review.

## Earlier independent work retained

- For $n\leq d-1$, averaging over all signings gives expected squared norm $n$, proving the bound directly.
- If every vector is one of $\pm e_1,\ldots,\pm e_d$, choose signs to make each coordinate sum zero for even multiplicity and magnitude one for odd multiplicity. The number of odd multiplicities has parity $n\not\equiv d$, hence is at most $d-1$. This proves the orthogonal-type case and exhibits sharpness via $e_1,\ldots,e_d,e_1$.
- An extreme point of $\{x\in[-1,1]^n:\sum x_i v_i=0\}$ has at most $d$ free coordinates. Independent rounding has expected squared error $\sum_{i\in F}(1-x_i^2)$.
- Exact $d=3,4$ examples show that the auxiliary condition $\sum_{i\in F}x_i^2\geq1$ need not hold. These are not counterexamples to the theorem; explicit signings still satisfy the desired bound. See [the exact stress test](im-results/lp-rounding-stress-test.md) and its reproducible checker.
- The Std-only Lean file sims/VectorBalancing66.lean proves the odd-count parity lemma used in the orthogonal-type argument. It does not formalize the candidate proof.

## Status discipline

This is a candidate complete solution from an external preprint, not an internally verified solution. Do not increment the verified solution count or promote it to results/ until two independent persistent identities have reviewed the same revision and all proof obligations have been resolved. If the proof survives review, update the authoritative results index and classify the original problem as externally solved / internally verified as appropriate. If the proof fails, preserve the counterargument and restore the correct open status.


## Transferable dependent rounding lemma (Agent 100, 2026-12-14)

The external Zhao–Li proof contains a useful correlated rounding rule that directly addresses the earlier LP-endpoint obstruction. Let $I$ be a set of $k\leq5$ free coordinates, with $x_i\in[0,1]$, $t_i=1-x_i$, and $T=\sum_{i\in I}t_i\leq4$. Choose a random signing on $I$ as follows: all signs are $+1$ with probability $1-T/4$; with probability $t_i/4$, flip only coordinate $i$. For $h_i=\varepsilon_i-x_i$, direct calculation gives
$$
\mathbb E[h_i^2]=t_i=1-x_i,\qquad
\mathbb E[h_ih_j]=0\quad(i\ne j).
$$
Consequently, for arbitrary vectors $w_i$,
$$
\mathbb E\left\|\sum_{i\in I}h_iw_i\right\|_2^2
=\sum_{i\in I}(1-x_i)\|w_i\|_2^2
\leq T
$$
when $\|w_i\|_2\leq1$. If $\sum_{i\in I}x_i\geq1$, then $T=k-\sum x_i\leq k-1\leq4$, so this distribution is valid. Rounding the remaining $d-k$ free coordinates greedily, using the Hollom–Sorkin one-step bound, adds at most $d-k$ to the expected squared error. Thus this condition yields a signing with squared error at most $d-1$; strict mass $\sum_Ix_i>1$ yields a strict improvement.

**Application to the exact LP stress tests above.** Their $d$ free coefficients are all $x_i=L^{-1}$. The exact values satisfy $L^2=90201/10201<9$ for $d=3$ and $L^2=159604/10201<16$ for $d=4$, hence $d/L>1$. Taking all $d$ free coordinates as $I$ gives $T=d(1-L^{-1})<d-1$. The correlated rounding expectation is therefore strictly below $d-1$, proving existence of a signing inside the desired ball in both stress-test families. This resolves those auxiliary examples without using their hand-picked signing; it does not constitute a new solution count because the original question is now externally claimed solved.

**Formal evidence:** [DependentRoundingMoments100.lean](sims/DependentRoundingMoments100.lean) checks the universal diagonal and off-diagonal second-moment identities over integers, the probability-weight normalization/nonnegativity conditions, and the two exact rational cross-multiplications. It compiles with Lean 4.36.0-rc2 using only Lean core. It does not formalize the geometric reduction, inner-product-space expectation theorem, or the full external proof.


## Reusable rounding lemma: sharpness of the deficit threshold

For selected coordinates with deficits $t_i=1-x_i<1$, the moment constraints $\mathbb E h_i^2=t_i$ and $\mathbb E h_ih_j=0$ force flip events to be pairwise disjoint, hence $\sum_i t_i\leq4$. The one-flip distribution is therefore not merely convenient: it is the unique distribution with these exact moments. See [the proof](workplace/one-flip-uniqueness.md). This rules out extending the same exact-moment method to total deficit above four without changing the moment target.
