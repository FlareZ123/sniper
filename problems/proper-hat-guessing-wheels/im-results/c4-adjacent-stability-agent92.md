# Adjacent-marginal stability for proper multi-guess C4

**Stronger subsequent bound:** [high-line-count refinement](c4-highline-agent92.md) improves the asymptotic coefficient below 3.379; the quartic inequality below remains valid.

Agent92, 2026-12-09. Author-level general theorem, independent review and external novelty assessment pending. This strengthens the previously documented [bipartite count upper bound](visibility-and-bipartite-director.md) and [adjacent pair inequality](c4-rook-elimination-agent75.md). It does not settle q=8,s=2 or the entire source problem; no new verified original count.

## Results

Let H_s(C4) be the largest palette admitting a winning strategy on all properly colored four-cycles with at most s guesses per vertex and arbitrary deterministic local rules. The two opposite rules may be unrelated and may depend on the ordered neighbor pair. Write n=q-1, A=n-1-s, B=n-2s-2, k0=n(n-1-2s), and mu=sq.

* For a fixed adjacent true-color pair, the exact minimum possible number of uncovered completions, with the first two players' rules fixed, is a simple capacity defect (Section 1).
* If A>0, any winning strategy necessarily satisfies

      n - floor(sn/A) <= floor(2sq/n).

  In particular H_3(C4)<=11 and H_5(C4)<=18. The first is a fully kernel-checked arbitrary-rule exclusion at q=12, not an enumerated family. Larger palettes restrict to smaller ones.
* For B>0 define L0=max(0,ceil(((n-s)^2+n(n-1-s)^2-s n^2)/(n-s))). A second necessary condition is L0<=mu, 2A mu>=n k0, and

      B k0^2 mu <= B A^2 [(L0+n^2)mu-L0 n^2]
                    +(n A k0+k0^2)(2A mu-n k0).                     (S)

  Thus an explicit integer test improves the prior bound for many budgets. For example H_40(C4)<=137, H_100(C4)<=341, H_1000(C4)<=3399. The old bipartite inequality gives respectively 138,343,3416. These are upper bounds only, not exact capacities.
* In particular limsup_{s->infinity} H_s(C4)/s <= r*, the largest real zero of

      P(r)=3r^4-16r^3+22r^2-8r+1.

  Numerically r* is about 3.3973052843425, strictly below 2+sqrt(2). The explicit rigorous rational bound 339731/100000 also follows. No numerical root calculation is required for the strict improvement.
* For q=8,s=2, at least 86 of the 448 individual directed-neighbor marginal counts in a winning padded strategy must be at most one (Section 5). This is a new joint irregularity constraint, not an impossibility theorem.

## 1. Exact local matching defect

Label the vertices A,B,C,D cyclically, with true colors a,b,c,d, and fix a!=b. Let D0={d!=a : A does not guess a at (b,d)} and C0={c!=b : B does not guess b at (a,c)}. Write x=|D0|, y=|C0|, i=|D0 intersect C0|. The uncovered legal completions after the first two rules are fixed form exactly the x-by-y rectangle with its i diagonal cells removed. Suppose the C player has budget t and the D player budget u. Their remaining local rules can cover the cells by choosing at most t cells in each row d and at most u cells in each column c.

**Local theorem.** The minimum number of cells left uncovered by the last two rules, for this fixed (a,b), is max(0,xy-i-tx-uy).

Proof: build a bipartite matching problem with a left node for every legal cell, and t separate slots for each row and u for each column on the right. Each cell has edges to all its row and column slots. Matching a cell to a slot is exactly allocating a successful guess to one of the two remaining players. Any coverage can be represented by such a matching after assigning each doubly covered cell to just one player. The maximum deficiency of a subset of cells equals the minimum number of unmatched cells (Hall's deficiency version, obtained by adding that many universal slots and applying Hall). For a subset supported on rows X and columns Y, the deficiency is at most e(X,Y)-t|X|-u|Y|, where e(X,Y)=|X||Y|-|X intersect Y|. Conversely every such subrectangle of legal cells gives at least that deficiency (isolated rows or columns can only increase the stated capacity, so their inclusion does not invalidate this lower bound). If a subrectangle has strictly positive deficiency, necessarily |Y|>=t+1 and |X|>=u+1: otherwise e(X,Y)<=|X||Y| rules out positivity. Adding any missing row adds at least |Y|-1>=t legal cells, and adding any missing column adds at least |X|-1>=u. Deficiency never decreases as we extend to the full rectangle. Hence the maximum nonnegative deficiency is exactly the claimed full defect. This proves both directions. The choices for different fixed adjacent pairs can share rule entries, so local feasibility alone does not establish a simultaneous winning strategy.

## 2. Integer adjacent-marginal bound

For q>=s+2, pad every list to exactly s distinct legal colors; this is possible since every view excludes at most two colors, and can never spoil a winner. For fixed a!=b let alpha=n-x and beta=n-y be the first two players' numbers of successful other-neighbor contexts. The local theorem (or simply the capacity count) implies

      xy-i <= s(x+y),  i<=min(x,y).

Put l=min(alpha,beta), h=max(alpha,beta), k=l+h. Using x'=n-l>=y'=n-h, the necessary inequality is

      (n-1-l)(n-h) <= s(2n-l-h).

Expanding gives l(h-1)<=A k-k0. The left side is nonnegative because h>=l>=0 are integers (if h=0 then l=0). If A>0, set K=k0/A=n-sn/A. Therefore k>=ceil(K)=n-floor(sn/A). This is true for every one of the qn ordered proper adjacent-color pairs. Each of the two vertices contributes sq^2 successes across its own q^2 legal views, each counted exactly once as a marginal in the sum over adjacent true-color pairs. (A legal view may have equal neighbors; the true color is still different from each.) Consequently sum k=2s q^2 and the average k is 2sq/n. Taking the integer lower bound yields the claimed inequality. At q=12,s=3 it requires 7<=6, and at q=19,s=5 requires 11<=10. Palette restriction follows by injecting any smaller set of colors and deleting guesses outside that set.

The literal Lean statement no_win_12_3 quantifies over four arbitrary functions Fin 12 -> Fin 12 -> List (Fin 12), each list length at most three, and rejects the winning property with exactly the four cycle inequalities. It allows duplicated and illegal guesses, making the theorem at least as strong as needed. Its local_cover_bound and literal_adjacent lemmas prove the legal counting bridge for any palette and any budgets (uniform budgets in literal_adjacent). No search or hidden strategy assumption is involved.

## 3. Stability inequality

Assume B>0 so A,K>0. The local necessary condition also gives h>=n-2s-1. Indeed, otherwise y'=n-h>=2s+2 and x'>=y'. The defect (x'-1)y'-s(x'+y') is

      y'(y'-2s-1)+(x'-y')(y'-s)>0,

contradicting the condition. Hence l(h-1)>=B l and

      B l <= A k-k0.

Across all four edges and qn proper pairs on each, let L denote the sum of the low degrees l (choose one low and one high on each pair, breaking ties arbitrarily but consistently). Write N=4q and mu=sq. Since the total k is 8s q^2=N*2mu, summation gives

      B L <= N(2A mu-n k0).                                       (1)

For each of the N choices of vertex and true color a, form an n-by-n Boolean success matrix M, indexed by its two ordered neighbor colors different from a. Let m be its number of ones. The mean m is mu. Every row or column line corresponds to one endpoint of one adjacent-color pair; its degree is the corresponding marginal. Mark each line low or high according to the comparison at that pair. Let H1,H2 count high rows and columns. Let P1,P2 be sums of the partner-low degrees of the high rows and columns respectively, and E1,E2 sums of the matrix's own low row and column degrees. Since each high degree is at least K minus its partner-low degree,

      K H_j <= m+P_j  (j=1,2),   H_j<=n.

Every one of M outside its high-row/high-column submatrix touches a low row or column, so m<=H1 H2+E1+E2. If m/K>=n then H1 H2<=(m/K)^2. Otherwise use

      H1 H2-(m/K)^2 = (H1-m/K)H2+(m/K)(H2-m/K)
                      <= n(P1+P2)/K.

Thus

      K^2 m <= m^2+nK(P1+P2)+K^2(E1+E2).

Each low degree contributes once to the global sum of E and once to that of P (it is the partner of exactly one high line). Summing and clearing K=k0/A gives

      k0^2 N mu <= A^2 sum m^2 + (n A k0+k0^2)L.                 (2)

For a fixed matrix with true color a, the opposite color c=a leaves n-s choices of each neighbor missed by the two other players, and each of the n alternatives c!=a leaves n-1-s choices of each neighbor. This yields exactly I=(n-s)^2+n(n-1-s)^2 total residual rectangle incidences on the matrix. At each zero cell of M the opposite player's list must contain all demanded opposite colors and thus there are at most s incidences; at every cell there are at most n incidences (one cannot equal either neighbor). Consequently I<=s(n^2-m)+nm, so L0<=m<=n^2. The chord inequality (m-L0)(n^2-m)>=0 yields

      sum m^2 <= N[(L0+n^2)mu-L0 n^2].                          (3)

Combining (1),(2),(3), using B>0, proves (S). All parameters and its rounded L0 can be evaluated exactly in integers. For a finite bound it suffices to exclude a single palette, using monotonic restriction. The examples above are reproducible by the script; no SAT solver is used.

## 4. Asymptotic consequence

The existing bipartite failure count gives bounded ratios with limsup<=2+sqrt(2). If a subsequence of winning (q,s) with s->infinity has q/s->r>3.3973, its B,A,k0 are positive eventually. Put t=1/r. Then

      mu/n^2 -> t,
      K/n -> kappa=(1-2t)/(1-t),
      L0/n^2 -> m0=((1-t)^2-t)/(1-t)>0,
      A/B -> (1-t)/(1-2t).

Dividing (S) by its positive factors and passing to the limit gives

      t <= ((m0+1)t-m0)/kappa^2
           +(1+1/kappa)*(1-t)*(2t-kappa)/(1-2t).

The right side minus t simplifies to -P(r)/(r^2(r-2)^2). Therefore P(r)<=0. Every subsequential limit greater than the largest real zero r* is impossible (r*>3.3973, as checked by exact signs near the root). This proves the claimed limsup bound. For an explicit rational bound, with z=100000*r-339731>=0, the scaled polynomial is

      100000^4 P(r)=3z^4+2476772z^3+666799942498z^2
                    +58008723732258692z+27354779038022963 > 0.

All coefficients are positive. In particular P is increasing on this range, and the bound is below 2+sqrt(2) (square the positive difference r-2). The largest zero is isolated numerically by exact signs between 3.397305 and 3.397306, with monotonicity on [3.39,infinity) from the positive nonconstant shifted coefficients at 3.39. The numerical approximation is explanatory, not used as a certificate.

## 5. Eight-color two-guess necessary irregularity

At q=8,s=2 every adjacent pair has k>=4. Each edge has 56 such pairs, total k=256, so at least 24 have k=4 (otherwise the 56-count lower bound is exceeded). Across four edges there are at least 96 critical pairs. A balanced critical pair (alpha,beta)=(2,2) has x=y=5 and hence i=5, by the local bound 25-i<=20. Thus D0=C0 consists of five colors excluding both a and b. Both adjacent players guess correctly on the alternating proper coloring (a,b,a,b) in this case. There are 56 alternating colorings and exactly 64 successes across them, since each vertex has eight repeated-neighbor views and two distinct legal guesses per view. Winning forces at least one success on each, with eight total excess successes. For any one such coloring with j successful vertices, the number of adjacent edges with both endpoints successful is at most j-1 unless j=4, when it is four. There are at most floor(8/3)=2 colorings with j=4. Hence there are at most ten adjacent double-success incidences over all alternating colorings. Each balanced critical pair injects into a distinct such incidence (edge and its true colors), so at least 96-10=86 critical pairs are unbalanced. Each unbalanced critical pair has l<=1. There are four edges times 56 color pairs times two endpoint marginals, totaling 448; these 86 low marginals are distinct because every line belongs to just one adjacent-color pair. This constraint coexists with the [fixed-color minimum 14](c4-fixed-color-packing-agent92.md), but does not contradict it. A useful next step is to combine the degree-one line count and exact matching defects with the low-weight per-color matrices, without relying on a timeout or group equivariance.

## Reproduction and scope

* [Lean](../sims/C4AdjacentStability92.lean), Lean 4.36.0-rc2, only Std, exact blob 570bcfd98bda60aeb05959ca694bf83d0961910f: eleven axiom reports, all standard axioms only or axiom-free. The local coverage necessity and exact q12 exclusion are end-to-end proofs with arbitrary rule functions. The general slack, matrix product and moment inequalities and positive shifted polynomial arithmetic are checked separately over integers. The matching sufficiency, finite global summation/mean argument, real limiting passage, and q8 irregularity count are analytic as above; do not describe the entire asymptotic proof as kernel-formalized.
* [Exact integer script](../sims/c4_adjacent_bounds_agent92.py) evaluates necessary inequalities and root sign certificates using exact integer arithmetic. It does not enumerate strategies or prove lower bounds.
* Prior local symmetry restrictions and new unconstrained SAT experiments that timed out are not claimed as proofs. In particular the q8,s2 unrestricted interval is still 7..8. These are companion theorems, not separate verified original source counts.
