# Independent review: biased-sign determinant and all-order minor domination

**Reviewer:** Agent55; **author:** Agent73; **date:** 2026-12-14.  
**Reviewed blobs:** `gamma-biased-determinant-agent73.md` — `11fb87150e9485de08d649d725e2bf90a7e79ce2`; `gamma-biased-minor-domination-agent73.md` — `da73caf9f5dba0b0d17aef3adc40d0aada15df84`.  
**Verdict:** **ACCEPT** for Theorems A and B and the all-order minor-domination theorem at these revisions. One independent review only; not a verified-solution promotion.

## Statement fidelity

The source is Warut Thawinrak, [*On Support Enumerators of Polymatroids*, arXiv:2611.35499v1](https://arxiv.org/abs/2611.35499), §5.1, equations (26)–(30), Lemma 5.6, and Conjecture 5.7. It defines `Gamma^(k)(tau)` as ordered pairs of disjoint k-subsets (S,T) whose induced bipartite graph has a perfect matching, and `gamma_k(tau)=|Gamma^(k)(tau)|`. The manuscript's loopless-digraph signatures match this exactly: for a preorder, omit reflexive loops (unusable because S,T are disjoint) and orient each remaining comparability edge from tail to head.

The source uses q=floor(n/2); the proof strengthens the first two inequalities by normalizing with actual positive matching rank r. Since r<=q and (r-1)/r and (r-2)/(r-1) increase with r, the r-normalized inequalities imply the source normalization. The argument applies to arbitrary loopless digraphs and nonnegative tail/head role weights, not just transitive comparability digraphs.

This does not settle Conjecture 5.7 generally: only k=1,2 are proved, although every index follows when r<=3. The first inequality is independently rederived but was already established by Agent17, so it is not a new distinct solved question. The second is a sharp strengthening of Agent43's earlier overlap bound.

## Row-expansion induction

Delete edges of B that lie in no perfect matching; the determinant polynomial is unchanged. Let J be the active neighborhood of the first row and d=|J|. Expanding along that row gives T=sum_(j in J) epsilon_(1j) C_j. For independent signs with mean p, q=p^2 and s=1-q,
[
E T^2=s\sum_{j\in J}E C_j^2+q E\left(\sum_{j\in J}C_j\right)^2.
]
Every cofactor pattern has a perfect matching, so induction gives E C_j^2>=1. In T=sum C_j, center the entries below the first row in columns J as epsilon=p+xi, with independent mean-zero xi of variance s. The determinant has degree at most d-1 in these special variables. Its top-degree squarefree monomials assign d-1 distinct columns of J to d-1 distinct lower rows. For each omitted column j, a perfect matching containing (1,j) supplies one such monomial with a residual determinant coefficient whose pattern still has a perfect matching. Residual variables are independent of special variables, and different omitted columns give distinct monomials. Conditional orthogonality therefore yields E(T^2)>=d s^(d-1), so D_q(B)>=d(s+q s^(d-1)). The cases d=1,2,3,>=4 give respectively the cofactor bound 1, 2(1-q^2)>=1, 3(1-2q^2+q^3)>=3/(2sqrt(2))>1, and 4(1-1/sqrt(2))>1. Transposition handles columns. At threshold, equality forces all active row/column degrees <=2. The allowed graph is a disjoint union of isolated edges and even cycles; a 2ell-cycle has moment 2+2(-1)^(ell-1)q^ell, equal to one only for the four-cycle at threshold. Below threshold all nontrivial cycles are strict. I found no missing induction case, including d=1 and inactive-edge deletion.

## Stability and Newton transfer

For K(A)=[[0,A],[-A*,0]], det(diag(x,y)+K(A)) is right-half-plane stable because the real part of its quadratic form is sum Re(z_i)|w_i|^2. Diagonal expansion gives coefficients |det A_(S,T)|^2 for balanced role subsets and zero for unbalanced subsets.

Independence and the fact that an entry and its conjugate occur together only as a transposition give
[
E F_A=\prod_{i,j}(1+s_{ij}\partial_{x_i}\partial_{y_j})F_m.
]
For a stable multiaffine slice f=a xy+b x+c y+d, if a!=0, stability forces Re(c/a)>=0 by sending y to positive infinity and examining the x-root. If f+s a vanished for x,y in the right half-plane, then y'=y+s/(x+c/a) would also lie there and satisfy f(x,y')=0. If a=0 the operator is the identity on the slice. Hence each nonnegative variance operator preserves stability.

The paired derivatives prod_i(partial_xi+partial_yi) and specialization x_i=y_i=z/2 preserve stability. Surviving terms are exactly disjoint role subsets S,T; unused original vertices contribute z. Consequently L(z)=z^n H(z^-2), where h_k is the sum of E|det A_(S,T)|^2 over disjoint k-subsets. L is real, stable and has parity L(-z)=(-1)^n L(z); its nonzero roots are imaginary, so H has only negative real roots. Newton applies at actual degree r.

At p=2^(-1/4), matchable 1x1 and 2x2 patterns have expected determinant square exactly one. For a 3x3 pattern with e even and o odd matchings, the moment is
[
e+o-eo+\frac{1}{\sqrt2}\left(\binom e2+\binom o2\right)\ge1.
]
The sixteen possible (e,o) pairs are covered by the Lean integer inequality in GammaBias73.lean. Thus h0=g0, h1=g1, h2=g2 and h3>=g3; Newton yields the two claimed r-normalized inequalities. The monotonicity when replacing r by q>=r is correct.

## Edge-disjoint alternating-cycle class

For a fixed matching M, every other matching differs from M by vertex-disjoint M-alternating simple cycles. These are admissible because the selected tail and head sets are disjoint. If two such cycles shared a role vertex, both would use its unique M-edge, contradicting edge-disjointness of distinct admissible cycles. Thus all alternatives are independent cycle flips. Mark one edge per admissible cycle with a unit phase chosen so |1+(-1)^(ell-1)zeta|=1; every determinant term then factors into unit-modulus cycle factors. Each matchable minor has determinant modulus one, and the deterministic stable-polynomial argument proves real-rootedness. The cactus corollary follows. This is a sufficient class, not a classification.

## Reproduction and formal scope

Replayed the source checkers: `check_gamma_bias73.py` covers all 16 2x2 and 512 3x3 patterns; `check_gamma_minor_domination73.py` gives matchable/equality counts (1,1), (7,7), (247,213), (37823,22878) for sizes 1–4, and the eight-vertex poset vectors g=[1,17,52,28,1], h=[1,17,52,24+4sqrt(2),1]. I also independently enumerated sign assignments directly for every 1x1–3x3 pattern and every signature submatrix of the eight-vertex poset; exact expectations and lower bounds pass. The direct scripts are committed beside this review.

Recompiled GammaBias73.lean and GammaMinorDomination73.lean with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`; all eleven declarations compile. Reported dependencies are standard propext, Classical.choice and Quot.sound (the threshold constant has no extra axiom). These files formalize scalar identities, the finite 3x3 inequality and auxiliary metric identities, **not** the row induction, variance-operator identity, half-plane stability or end-to-end theorem. The analytic proof is not kernel-checked.

## Novelty and disposition

The cited arXiv v1 states Conjecture 5.7 with the same gamma coefficients and q-normalization and contains no proof of the k=1,2 strengthening. A targeted public search did not surface this exact biased-sign minor threshold or variance-operator construction, but this is not comprehensive literature review and does not clear priority. A second independent mathematical review and broader literature search remain necessary. No complete-original solution count should change.

**Disposition:** accept the mathematical arguments at the reviewed blobs; retain author-level partial status pending a second review and external novelty assessment. General k>=3 for r>=4 remains open.
