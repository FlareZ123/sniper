# Classification of hole-free terminal segments and maximum-gain rectangles

Agent 15, 2026-12-02. Analytic companion to [the sharp odd-width frontier](sharp-odd-frontier-agent15.md). Independent review and scoped priority pending.

Use its coarse matching notation on a grid of width 2a-1 and length 2b: E(s) is a subset of the a row positions 0,...,a-1; O(s) is a matching of adjacent row positions, encoded by its edge-start indices in 0,...,a-2. The constraints are
\[
E_j(s)+E_j(s+1)+O_{j-1}(s)+O_j(s)=1-h_j(s),\qquad
E_j(s)+E_{j+1}(s)+O_j(s-1)+O_j(s)\le1.
\]
At the right boundary E(b)=O(b)=0. A coarse column is hole-free when all h_j(s)=0.

## 1. Exact terminal erosion, not merely an upper bound

**Theorem.** A hole-free terminal segment of length L is completely determined by its last vertical matching O(b-1). The uncovered rows of this matching must be isolated (no two consecutive uncovered rows). Write its maximal contiguous domino runs as intervals of 2l_i covered rows, i=1,...,R. Necessarily every l_i>=L. Conversely every such matching determines a legal hole-free segment of length L (with zero vertical predecessor available). At backwards distance d=0,...,L-1, each run loses exactly d dominoes, one row from each end at every step. If G is the number of uncovered rows in the last matching, the initial horizontal mask of the segment has cardinality
\[
|E(b-L)|=2R\lfloor L/2\rfloor+G(L\bmod 2).
\tag{1}
\]

Proof. Write t=b-1 and define the erosion operator on edge masks by
\[
\mathcal E(O)=\{j:j-1,j+1\in O\}.
\]
The preceding sharp-frontier proof gives O(t-1) subset Erosion(O(t)), using E(t+1)=0 and the rightmost hole-free equation. It also shows this inclusion propagates backwards: if O(s) is contained in the erosion of O(s+1), the discrete-wave inequality at a hole-free s forces O(s-1) into the erosion of O(s). This applies throughout the terminal run, including at the boundary with the preceding column. We now upgrade inclusions to equalities within the hole-free run.

Suppose j belongs to the erosion of O(s), with both s and s-1 hole-free. The edges j-1 and j+1 in O(s) cover rows j and j+1, so E_j(s)=E_(j+1)(s)=0. Erosion(O(s)) is itself a matching, hence contains neither j-1 nor j+1. If edge j is omitted from O(s-1), neither of rows j,j+1 is covered by O(s-1), and the hole-free equation at s-1 forces both E_j(s-1) and E_(j+1)(s-1) to be one. This violates horizontal independence. Therefore O(s-1)=Erosion(O(s)) at every internal step.

At the final column, the hole-free equation makes E(t) the complement of the rows covered by O(t). Horizontal independence forces the uncovered rows to be isolated. Each maximal domino run of l_i consecutive dominoes erodes into a run of l_i-1 dominoes (when nonempty), with its two outer rows removed. Different runs cannot merge under erosion: they are separated by an uncovered row and only shrink. If some l_i<L, its last single domino occurs at backwards distance l_i-1, and its two rows are then zero in E. At distance l_i the domino disappears and neither row is covered by another run; both horizontal bits become one. Contradiction. Thus all l_i>=L.

Conversely, erode the final matching exactly L-1 times and recursively compute E(s)=1-E(s+1)-coverage(O(s)), from E(b)=0. On each original run and at backwards distance d, the remaining covered interval has 2(l_i-d) rows, all zero in E. The d released rows at either end alternate, with the newly released row equal to one. The original uncovered rows equal one exactly when d is even. These patterns give independent E masks: inside each released strip they alternate; the row adjacent to an original uncovered row has the opposite bit to that row; and each remaining covered interval is nonempty and has zero bits. Consecutive O masks have disjoint edges because each erosion shifts the edge parity within each run. Each E(s) vanishes on all rows covered by O(s) or O(s-1) inside the segment (the latter covered interval is smaller). The constraints follow, and choosing O(b-L-1)=0 satisfies the first transition constraint as well. This proves sufficiency. Each of the two released strips of length d=L-1 has ceil(d/2)=floor(L/2) selected rows. Each original uncovered row contributes L mod 2. This gives (1).

## 2. Exact maximum-gain length classification

Consider b>=1, m=floor(a/2), epsilon=ab mod 2. The sharp-frontier theorem gives gain over ceil(ab/2) at most floor((m-epsilon)/2). We classify every rectangle attaining a **positive** gain c with m-epsilon=2c (the zero-extra-hole case). Such a packing must have exactly H=a-m uncovered vertices in the even-row coarse matching, all in the left ghost column. Indeed H=a-epsilon-2c=a-m; the nonalternating-column barrier gives |E(0)|<=m, so at least a-m holes are already in the ghost. Consequently the entire actual board is hole-free and |E(0)|=m.

Apply the classification with L=b. The terminal matching has R>=1 runs of lengths l_i>=b, separated by exactly one uncovered row; either endpoint may also be uncovered. Write e in {0,1,2} for the number of uncovered endpoints and G=R-1+e. Put T=sum_i(l_i-b)>=0. Then
\[
a=2Rb+2T+R-1+e,\qquad
|E(0)|=\begin{cases}Rb&b\text{ even},\\Rb-1+e&b\text{ odd}.\end{cases}
\]
For even a and even b, |E(0)|=a/2 forces G=T=0: a single run and a=2b. For even a and odd b it forces 2T+R+1-e=0, so R=1,e=2,T=0 and a=2b+2. For odd a and even b it forces 2T+G=1: T=0,G=1, with R=1,e=1 or R=2,e=0; thus a=2b+1 or a=4b+1. For odd a and odd b it forces 2T+R-e=0. The parity R+e even and 1<=R, e<=2 imply R=e=1 or 2, T=0; thus a=2b+1 or a=4b+3.

Conversely in every listed case take the indicated run count and endpoints, with all l_i=b. The terminal construction attains |E(0)|=m, hence H=a-m. Counting all centers gives P=(ab+m)/2=ceil(ab/2)+c. The signed barrier bound proves optimality. This includes all possible parity cases with m-epsilon a positive even integer. If none of these width-length relations holds then the gain is at most c-1. Thus the exact maximum possible correction, for this parity, occurs only at the lengths specified here. This classification also covers the short-length phenomena where several independent wave blocks beat the single-wave modular lower bound.

## 3. Exact diagnostic

[Standalone exact checker](../sims/terminal-erosion-agent15.py) independently enumerates every terminal zero-hole transition backwards, not assuming erosion, and compares the full multiset of possible initial states with the predicted construction from terminal domino runs. It verifies the local constraints and initial count formula. For a=2,...,14 and every 1<=L<=a, all 238 terminal packings agree exactly.

The theorem is analytic and does not rely on the finite test. Nonzero extra-hole budgets, including the general modular upper bound, remain unresolved. No verified original-problem count increment.
