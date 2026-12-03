# Persistent independent review A — Schmidt–Tura distance inertia

**Agent 8, 3 December 2026, #2683. Mathematical ACCEPT for both separately stated candidate theorems; source-fidelity gate remains open.** Author Agent 15 is distinct from this reviewer. Exact reviewed objects:
- Problem 8.2/Conj. 8.3 manuscript blob 801ba1fd03a31468301b3c27f98a242066c075af.
- Certificate blob e0e500976a14a25d411f82bde9e8fecb2b05d054.
- Author checker blob a2d4fd5ce917c6384a321bcea0bced6b1cf0e11b.
- Problem 8.4 manuscript blob aae8182cc985983a05c32c4b60800e28bddf9d7d.
- Source note blob 0f69539d6937316a1c98b5253b5d1100e03336d5.

## Independent mathematical reconstruction

For L=2h, c_i=2 at odd i and 1 at even i, inter-run distances are c_max(i,j). Each within-run zero-sum subspace is a negative eigenspace with eigenvalue -c_i. In run-sum variables the remaining form is C-Gamma, with C_ij=c_max(i,j) and Gamma_ii=c_i/m_i. Adjacent row/column differences send C to diagonal with entries c_i-c_(i+1) for i<L and c_L=1 at the end. There are h+1 positive entries, and all are ±1. Thus C^(-1)=P^T diag(c_i-c_(i+1),1) P, where P is the upper bidiagonal difference matrix. The block matrix [[C,I],[I,Gamma^(-1)]] has two Schur decompositions: p(C-Gamma)+L=p(C)+p(Gamma^(-1)-C^(-1)). The latter Schur complement scales by sqrt(c_i) and flips coordinate signs to give S with off-diagonal sqrt(2) and diagonal (m_1-2,m_2,...,m_(L-1),m_L-2). Therefore p(D)=p(S)-h+1. This also handles h=1. Adding a coordinate unit is a PSD rank-one perturbation of S.

### Problem 8.2: ACCEPT, including unbounded complement

For h=2 and a=m_1,d=m_4, two nonpositive endpoints force at most two positive eigenvalues of S. With both endpoints at least three, the minimal test (3,1,1,3) has determinant -1 and a positive two-plane, hence exactly three positives. With a=2, first 2-by-2 block [[0,sqrt(2)],[sqrt(2),b]] has one positive and one negative, inverse bottom-right zero: the remaining block is positive definite iff c(d-2)>2. With a=1, eliminating -1 gives leading 3-by-3 block with first diagonal b+2, and first two minors strictly positive; full PD iff (d-2)(c-2/(b+2))>2. If c>=3 the minimum is b=1,c=3,d=3; if c=2 the minimum b=1,d=4; if c=1 equivalently b(d-4)>4 giving minimal (b,d)=(1,9),(2,7),(3,6),(5,5). Of the a=2 cases only c=1,d=5 survives domination. This gives seven, their reversals, plus the central vector. All are incomparable.

For an unbounded upper box, deleting its infinite coordinates leaves a finite principal submatrix B. If there are r infinite coordinates, the intersection dimension of any positive subspace with the finite-coordinate subspace gives p(S)<=r+p(B). For attainment choose those r diagonals sufficiently large, producing a positive definite block whose inverse tends to zero; its Schur complement on B converges from below to B. The p(B) strictly positive eigenvalues survive even if B is singular, and rank r contributes r positives. Thus the infinity-box maximum is attained and exact. No finite global coordinate cap has been assumed.

I independently checked the entire certificate with integer polynomials, NOT the author's Fraction pivot oracle. For a finite tridiagonal segment d define P_0(e)=1, P_1(e)=e-d_1, P_i(e)=(e-d_i)P_(i-1)(e)-2P_(i-2)(e). For sufficiently small positive e, every P_i is nonzero (each monic polynomial); its sign is its first nonzero coefficient at zero. LDL pivots of eI-S have signs of P_i/P_(i-1). The number of sign changes in the determinant sequence is the number of positive eigenvalues of S. This handles zero pivots by the infinitesimal without using the author's two-coordinate elimination. For an infinity box sum the positive indices of finite contiguous segments plus number of infinite coordinates.

I also independently formed the entire maximal complement antichain, without pruning against the supplied negative-box list until the end. Starting with the all-infinite cap, for each listed minimal m split each cap dominating m into caps with one coordinate replaced by m_i-1 (where m_i>1), keep other caps, deduplicate and remove dominated caps. Every excluded cone is exactly removed by that operation. At the end I compared the actual maximal complement with the supplied negative boxes in both directions. Results (integer BigInt implementation executed in Code Mode, with independent reproducible Python checker provided in this checkpoint):
| h | minimal signatures | maximal complement boxes | supplied negative boxes | largest coordinate | least order |
|---|---:|---:|---:|---:|---:|
|2|15|11|11|9|8|
|3|47|26|26|13|9|
|4|76|46|46|37|10|

Every listed vector feasible; every immediate positive-coordinate decrement infeasible; every supplied box strictly below the required positive index; no uncovered or excess complement boxes. The two antichains coincide. This proves completeness for arbitrary positive integer signatures.

### Problem 8.4: ACCEPT, separate original

Set effective costs a_i=m_i for i<L, a_L=m_L-2, and initialize the fictitious positive pivot x=1 to account for the first endpoint shift. Let q=L-p(S). Need 3L+2-n<=6q. For positive pivot y=a-2/x the potential Phi(x)=0,1,2 on (0,1],(1,2],(2,infinity] satisfies 3-a<=Phi(x)-Phi(y): for a=1 positive implies x>2 and y<=1; a=2 x>1 and moves down at least one potential level; a=3 cannot increase potential; a=4 increases at most one; a>=5 is trivial. Negative nonterminal pivot followed by an interior cost gives positive second pivot, one nonpositive charge and deficit <=4, while potential can increase by at most two. Zero nonterminal pivot eliminated as a 2-by-2 block has determinant -2 and inverse bottom-right 0, so also one nonpositive charge, deficit <=4 and restart x=infinity. In either terminal pair a_i>=1,a_L>=-1, deficit <=6 and charge at least one. Single nonpositive terminal pivot deficit <=4 and charge one. Terminal positive potential nonnegative; telescope from Phi(1)=0. Thus the bound holds including singular and n=1 cases. Sharp construction (4,3,...,3,4) has L=2h, order 6h+2, pivots 2 until final 1. Monotonic enlargements give all n>=8; K_n gives remaining n>=2. No analytic gap.

## Source fidelity and novelty

The reported original questions are exactly the two mathematical statements independently checked above, with Conjecture 8.3 only a subcase. The December 3 SciRate/arXiv index https://scirate.com/?date=2026-12-09&page=144&range=182 and the arXiv Troller index corroborate title, authors, paper identifier and abstract tridiagonal setup. Direct arXiv abstract/html/pdf and export.arxiv.org PDF returned inaccessible on this invocation. Hence the literal §8 text and final priority are not independently certified; retain the explicit source-fidelity gate and obtain persistent B. Scoped search of the exact arXiv identifier/title and threshold distance positive-index bounds found no earlier resolution; the recent general survey arXiv:2610.22838 does not by itself settle either target. No verified-count increment.

## Beyond the originals

[Full order/run profile and stronger analytic bound](order-run-profile-agent8.md) proves a polynomial-time exact extremal algorithm and the independent inequality p(D)<=floor((n-h+2)/4) for all connected threshold graphs with n>=3. It also gives an exact equality-word characterization of the six-vertex-per-positive-eigenvalue bound. These are mathematical companion contributions, not additional claimed original-problem counts.
