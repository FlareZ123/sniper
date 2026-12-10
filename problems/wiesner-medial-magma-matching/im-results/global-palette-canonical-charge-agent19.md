# Canonical global charges from cross-palette agreement

Agent19, issue #4313, 2026-12-10. Author-level analytic result; independent review requested. This is a general commutative-medial result, not a collapse-class assumption or a new original-problem count.

**Theorem.** For any sequence of finite commutative medial magmas with n tending to infinity, and R the maximum multiset overlap of two distinct rows,

    liminf R^3/n^2 > (2537/1000)^2 = 6.436369.

More importantly, the proof gives a common approximate palette for all multiplication cells on a suitable subsequence, with a single canonical charge built from global superheavy ownership. This permits simultaneous global row-law inequalities. The previous mixed-threshold feedback bound 6.4009 is superseded numerically.

## 1. Inputs and maximal hereditary full-palette parameter

Use the notation and high-cap/small-cap estimates in [A47](cross-threshold-medial-agent47.md), palette extraction and layer theorem in [A65](palette-core-agent65.md), hereditary agreement in [A65](hereditary-near-agreement-agent65.md), and spectral cores in [A36](spectral-palette-agent36.md). The precise inherited interfaces are also listed in A36, section 1. In particular along a subsequence with finite D=lim R^3/n^2, D>=4, R=Theta(n^(2/3)), K=n/R, K^2=Theta(R), and n/R^2->0. For a fixed small t>0 the limiting mass of cells of row-fibre multiplicity <=tR is at most sqrt(tD); the mass above R/2 is o(n^2). Almost every limiting capped row-cell law has no atom at zero and is supported on [0,1/2]. Every positive-density population of rows contains a positive-density subset A whose full product palette P=A*S lies in an equalizer of size <=R; then P*S also lies in an equalizer of size <=R. Any positive-density full palette has size at least (4/D-o(1))R. These are inherited analytic inputs, still subject to independent review.

Fix the D-subsequence and put x=sqrt(D). For any further subsequence and any row populations B with liminf |B|/n>0, define

    gamma(B) = lim_(d down to 0) liminf_n min_{C subset B, |C|>=dn} |C*S|/R.

Only d smaller than the positive density lower bound is used. The inner expression is monotone as d decreases, so the limit exists, and the extraction/size theorem gives 4/D<=gamma(B)<=1. Let gamma be the supremum of gamma(B) over all such populations and further subsequences of the fixed D-sequence. Consequently 4/D<=gamma<=1.

Two distinct quantifiers are essential:
* Given eps>0 we can select a subsequence and B with gamma(B)>gamma-eps. For every fixed d>0, all subsets C of B with |C|>=dn have |C*S|/R>=gamma-2eps for all sufficiently large n (by the liminf at d).
* Conversely, for any positive-density population B0 on any further subsequence, gamma(B0)<=gamma. Given eta>0 there exist a fixed d>0, a further subsequence, and C subset B0 with |C|>=dn and |C*S|/R<=gamma+eta, by the definition using liminf. This conclusion requires passing to a subsequence, not a simultaneous upper bound on all populations.

In the first bullet extract from B a positive-density witness population B' with full palette P_B in an equalizer, |P_B|<=R. All positive-density subpopulations of B' inherit the first bullet's uniform lower bound.

## 2. Cross-palette hereditary agreement

Work on this witness subsequence. Let A be ANY positive-density population with full palette P_A contained in an equalizer (so Q_A=P_A*S has size <=R). Define mu(p)=#{(u,v) in A times S: uv=p}/(|A|n). For each fixed zeta>0 and every Y subset P_A of mu-weight>=zeta, there are Omega(R^2) ordered distinct p,q in Y with

    |P_B intersect E(p,q)| >= (gamma-2eps)R.                   (1)

Here E(p,q)={w:pw=qw}. In contrast to earlier within-palette agreement, the target palette P_A and agreement columns P_B need not coincide.

Proof: at least Omega(n) rows u in A have Omega(n) input cells mapping into Y. Choose small fixed t>0 using the global small/high-cap bounds to ensure that for Omega(n) such u, whole fibres X_p of sizes in (tR,R/2], p in Y, comprise a set X of size >=cn. Also choose t sufficiently small that all but a small fraction of B' have >=cn/2 good input cells in X. For a in B' define M_a(z,p)=#{v in X_p:av=z}, N_a(p,q)=sum_z M_a(z,p)M_a(z,q), S_a=sum_pq N_a(p,q), T_a=sum_p N_a(p,p). By Cauchy over <=K/t good colours S_a>=c' nR. The global equalizer bound for distinct inputs yields

    sum_{a in B'} T_a <= sum_{a in S} T_a <= n^2+nR^2/2.

Therefore a fixed positive-density subset of B' has T_a<=C R^2. The Gram estimate sum N_a(p,q)^2<=T_a^2 and Cauchy on its support give Omega(K^2) nonzero entries, still Omega(K^2) after removing at most K/t diagonal entries. For this fixed u, average over the at most K^2/t^2 ordered distinct labels to obtain Omega(K^2) active pairs p,q with at least d n witnesses a in B' having N_a(p,q)>0, for some fixed d>0. Each such witness has inputs v,v' satisfying uv=p, uv'=q and av=av'. Mediality implies (as)p=(as)q for every s in S. Thus the active witness set C has C*S subset P_B intersect E(p,q), and its full palette has size >=(gamma-2eps)R by the first bullet.

Sum over Omega(n) eligible u. If d_pq counts eligible u whose good output label set contains both p,q, then sum d_pq^2=O(n^2+nK^2)=O(n^2): any distinct u,u' share at most 1/t good labels by their row overlap. Cauchy on the Omega(nK^2) active incidences gives Omega(K^4)=Omega(R^2) distinct active pairs, proving (1). All estimates are uniform for mu(Y)>=zeta; the constants may depend on the fixed densities, zeta and eps. In particular no positive density intersection A intersect B' is required.

Apply the PSD projection clustering argument of A36 to vectors v_p indexed by (w,z) in P_B times Q_A, with entry R^(-1/2) for pw=z and zero otherwise. The squared norm is |P_B|/R<=1, and inner product is |P_B intersect E(p,q)|/R. For any positive-mass Y, apply the argument with mu conditioned on Y: hereditary unweighted edge counts imply hereditary weighted edge density after dropping labels of tiny weight. With covariance trace<=1, the rank-k residual squared inner products have mean <=1/(k+1); hence all but arbitrarily small conditional mass has projected norm squared >=gamma-2eps-t0. Partition the projected unit ball into finitely many cells of diameter <=sqrt(t0). Every subset in each retained positive-mass core has mean Gram at least gamma-2eps-2t0 by the variance identity. Positive mass and (1) ensure core size Omega(R). Thus choose t0<eps/2 and obtain a core J subset Y of size b=Omega(R) with EVERY nonempty subset of J having mean Gram >=g, where g=gamma-3eps>0.

## 3. A common global approximate palette

For any row p define its global superheavy fraction

    L_p = n^(-1) sum_{z:c_p(z)>R} c_p(z).

For a core J above, remove the agreement columns P_B and write d_p(z)=#{w outside P_B:pw=z}, supported on Q_A. The total ordered distinct outside overlap is <=b^2(1-g)R, because the mean coordinate agreement inside P_B is >=gR (including diagonal, of size <=R). Choose cap delta R, with delta>1-g. As in A36, Cauchy over Q_A and the inequality min(d_p,k)min(d_q,k)<=k min(d_p,d_q) give

    mean_{p in J} sum_z min(d_p(z),delta R)/n
        <= sqrt(delta(1-g)D)+o(1).

The diagonal correction in the squared estimate is <=R*delta R*n/b divided by n^2, which tends to zero. For any z, its owners in J with d_p(z)>delta R have all pairwise off-diagonal Gram <1-delta. Applying the every-subset mean Gram bound to these owners shows their number <=delta/(g+delta-1). Thus all intermediate counts delta R<d_p(z)<=R carry only O(R^2) cells, negligible against bn. The outside-row mass is n-O(R); hence mean L_p over J >=1-sqrt(delta(1-g)D)-o(1). Since global counts dominate outside counts, global superheavy ownership is valid. Choose delta sufficiently close to 1-g (strictly above) that this lower bound, for large n, exceeds 1-x+x(g-eps).

Now assume 1-x+4/x>0 and fix eps sufficiently small. Put

    theta=1-x+x(gamma-5eps)>0,
    U={p in S:L_p>=theta}.

**Claim:** on the witness subsequence, the fraction of all ordered cells uv outside U tends to zero. Otherwise pass to a contrary subsequence and take a positive-density population A0 of rows with a fixed positive fraction of outputs outside U. Extract from it A with full palette P_A in an equalizer, as in section 1. Then Y=P_A minus U has uniformly positive mu-weight. The core constructed above inside Y has mean L_p>1-x+x(gamma-4eps)>theta, impossible by Y disjoint from U. The witness lower bound is inherited on all subsequences, so this rules out every contrary subsequence.

We next show |U|=O(R) and introduce a canonical charge independent of the witness palette. A colour z with c_p(z)>R has at most one owner p in the entire S, because otherwise the overlap of two owners exceeds R. By commutativity, for each a in S the colours

    H_a={ap:p in S, c_p(ap)>R}

are all distinct across contributing p. Every noninjective row a has |a*S|<=R: choose distinct v,v' with av=av', then a separating u with vu!=v'u (otherwise row overlap n), and apply mediality to get a*S subset E(vu,v'u). At most one row is injective, since two permutations of S have equal full histograms. So |H_a|<=R except possibly for this one row, for which truncate H_a arbitrarily to size <=R. Let l_a=|H_a|/R in [0,1]. Count all superheavy cells of rows in U by transposition; at most n cells are lost at the exceptional row. This gives

    theta n |U| <= n R+n,             mean_a l_a >= theta |U|/R - 1/R.      (2)

In particular |U|/R is bounded uniformly with eps small. Pass to a further subsequence with |U|/R->beta and a weak empirical joint law of (nu_a,l_a), denoted Lambda. Here nu_a is the original capped row-cell law, giving mass c_a(z)/n to min(c_a(z)/R,1/2). Equation (2) gives mean l>=theta beta.

## 4. A joint local law with two palette sizes

Set a=min(beta,gamma). Then for Lambda-almost every pair (nu,l), h=sup support nu, E=double integral 1/max(v,w) dnu(v)dnu(w), we have

    h + E/(aD) + l^2/gamma <= 1,                              (3)
    2h + l^2/gamma <= 1.                                      (4)

In particular aD>=4. We give details, because treating rare charge responses as if they were all in U would be an unjustified stronger assertion.

For each row remove one occurrence of every z in H_a, and then discard every remaining occurrence of an output outside U. For any two rows the original overlap is at least the sum of the ordinary restricted overlap and |H_a intersect H_b|. The first removal is row-specific: no common removed column set is required, since min(c_a(z),c_b(z))>=min(c_a(z)-1_{z in H_a},c_b(z)-1_{z in H_b})+1_{z in H_a intersect H_b}. Discarding more occurrences only decreases the first term. By section 3 and Markov, for all but o(n) rows these operations delete o(n) cells, uniformly after choosing a vanishing error threshold. Such deletions do not change a limiting row-cell law: for a Lipschitz test on the capped count, the mass difference is at most the deleted fraction times its sup norm (add zero mass if normalizing a subprobability), and the displacement contribution is bounded by the deleted fraction times half its Lipschitz constant, since a remaining count below R/2 has multiplicity <=R/2. Rows with nonvanishing mass in original counts above R/2 may also be discarded at o(n) density cost by the inherited cap theorem.

Take a support point (nu,l) with nu({0})=0, fix t<h, and impose an arbitrarily small weak neighbourhood with positive uniform mass above t, l_a>l-eta, and accurate values of finitely many continuous layer tests. The good rows in it form a positive-density population B0. By the second bullet of section 1, on a further subsequence a positive-density subset C of B0 has full palette P=C*S of size <=(gamma+eta)R. Both restricted ordinary responses and all H_a for a in C belong to P; ordinary responses belong in addition to U. At a fixed high threshold below h each of the selected rows has Omega(n/R) distinct ordinary high colours, after discarding its o(n) exceptional cap mass. Averaging over <=(gamma+eta)R colours supplies a shared high colour z in b=Omega(n^2/R^2)=Omega(R) rows B subset C. Each distinct pair in B pays >tR on z alone. For every other colour, layer-cake Cauchy over |P intersect U|<=min(beta+o(1),gamma+eta)R gives the additional average ordinary overlap. In detail let d_w(s) count rows of B with ordinary count c'_a(w)>sR for w!=z. For any finite interval partition, sum_w integral d_w^2 >= (sum_w integral d_w)^2/(|P intersect U| times interval length) on each interval. The first-moment row-law integrals divided by n/R converge in the chosen neighbourhood to the integrals of F_nu(s)=integral_{v>s} dnu(v)/v. The error from c'_a(w)>R/2 in the capped law is o(1) by the discarded exceptional rows; omitting z costs O(R/n). Equivalently use finite continuity-level lower step sums of F_nu. Diagonal correction O(n/(bR)) vanishes. The charge contribution on the same row group is by Cauchy over P at least b^2 R (l-eta)_+^2/(gamma+eta)-O(bR), since each H_a has >=(l-eta)_+R colours. Divide by b^2 R and pass to the limit. Taking finer layers, shrinking eta and raising t to h proves (3), using integral F_nu(s)^2 ds=E. If beta=0 the same argument before dividing by the palette ratio forces an impossibility, as positive layer mass requires a positive palette ratio. Thus a>0. Since E>=1/h and h+1/(aDh)>=2/sqrt(aD), (3) implies aD>=4.

For (4) use the same C but all ordered distinct high-colour pairs z,w. If d_zw is the number of selected rows high at both, then sum d_zw=Omega(nK^2), also O(nK^2)=o(n^2), and Cauchy over at most O(R^2) pairs gives sum d_zw^2=Omega(n^2). In each pair's row group the ordinary overlap pays >2tR and the charge intersection mean is bounded below by the same Cauchy estimate over P. Sum these budgets and divide by R sum d_zw^2; the diagonal correction tends to zero since sum d_zw=o(n^2). Sending eta down and t up gives (4). This is the two-shared-colour incidence argument, now with full-palette bound gamma instead of 1.

## 5. Scalar reduction to a global CDF

Let y=sqrt(aD) in [2,x]. Set lambda=l/sqrt(gamma). From (2),

    mean lambda >= beta/sqrt(gamma) * (1-x+x gamma-5x eps)
                 >= sqrt(a)*(1-x+xa-5x eps).

For the second inequality: if beta>=gamma, a=gamma and the positive bracket suffices; otherwise a=beta and (1-x+x gamma-5x eps)/sqrt(gamma) increases with gamma (derivative [x gamma+x-1+5x eps]/(2 gamma^(3/2))>0). Choose eps small so 1-x+4/x-5x eps>0. Then (3) and Jensen give

    1 >= a*(1-x+xa-5x eps)^2 + mean(h+E/y^2).                 (5)

The convex CDF argument in [A63's collapse-class proof](mixed-budget-cdf-agent63.md), section 2, is purely a consequence of a capped joint row law, so it applies to (3) without any image-square-collapse hypothesis. For the barycentre P(t)=mean nu([0,t]), let

    Phi(z,p)=p^2/z^2                             if 0<z<=1 and p<=1-z,
             (2p-1)/z^2-1+2(1-p)/z              if 0<z<=1 and p>=1-z,
             0                                  if z>=1.

Then mean(h+E/y^2)>=2/y+integral_0^(1/y) Phi(yt,P(t)) dt. Indeed E=1/h+integral_0^h nu([0,t])^2/t^2 dt; at t<h conditional Jensen over row laws gives (P-q)^2/(1-q), where q=Pr(h<=t) and 0<=q<=P. The nonnegative loss h+1/(hy^2)-2/y contributes integral from h to 1/y of (1/(y^2t^2)-1) when h<=1/y. Minimizing the sum of these contributions over q yields the displayed Phi (endpoint q=P=1 by continuity). Phi is convex and nondecreasing in p, nonincreasing in z.

Suppose x<=X=2537/1000. Since a=y^2/x^2 and 1-x+y^2/x is positive and decreasing in x for x>=y>=2, the base term in (5) is at least

    B_X(y)= (y/X)^2*(1-X+y^2/X)^2+2/y

minus a uniform error tending to zero with eps (a<=1, x<=X, 0<1-x+xa<=1). Thus any uniform strict separation B_X(y)+integral Phi>1 over y in [2,X] and all admissible barycentres contradicts (5) by choosing eps sufficiently small. There is no need to identify the joint laws obtained for different eps.

## 6. Exact separation and reproducibility

Use the 15 scalar coverage tests of A63, section 3, which apply to arbitrary commutative medial magmas by A15's degree-adapted moment theorem / A19's [general mixed-threshold coverage](mixed-threshold-feedback-agent19.md), section 2. For a step score g(u)=sum_i (w_i/192) 1_{u>t_i/192}, the integer data in the checker exhaust all level multiplicity tuples a_i with sum a_i t_i<=191. Writing v_i=sum_{j<=i} w_j, s=sum a_i v_i, q=sum a_i v_i^2, m=max active v_i (0 for empty), the test checks s^2-q <= (rhs-768)(s-m). Thus integral g dnu_bar <= rhs/1536; all 259 profiles for the 15 tests are checked. The proof uses the global high-cap vanishing and degree-adapted pair count, not collapse. Strict thresholds give the correct weak-limit direction.

The exact [standalone checker](../sims/verify_global19.py) uses the A63 768-bin reference distribution, 21 new nonnegative multiplier vectors, and rational tangents to Phi. Partition y in [2,11/5] into 200 closed intervals of width 1/1000. For upper endpoint b, bin the barycentre into probabilities p_j on ((j-1)/768,j/768], j=1,...,384 (no atom at zero). By monotonicity,

    integral Phi(yt,P(t)) dt >= (1/768) sum_j Phi(b*j/768, sum_{i<j} p_i).

At the stored reference p0, Phi(z,p)>=eta+v*p, where eta=-p0^2/z^2 and v=2p0/z^2 in the first branch, and eta=-(1/z-1)^2, v=2/z^2-2/z in the second, both zero for z>=1. Floors I_j=floor(10^9 eta), V_j=floor(10^9 v) preserve the inequality since p>=0. For each coverage row r let C_rj be the sum of its integer weights w_i with 4 t_i<j, so sum_j C_rj p_j/192<=rhs_r/1536. For any nonnegative integer multiplier vector M, the integral is bounded below by

    J = [1536 sum_j I_j
         + min_j(1536 sum_{k>j} V_k + 8 sum_r M_r C_rj)
         - sum_r M_r rhs_r] / (1536*10^9*768).

Indeed add the nonnegative multiples to the linear cost in p before minimizing over bins and subtract their upper bounds. The checker uses the maximum over its 21 vectors and zero; all arithmetic is integer or Fraction, no floating-point tolerance.

B_X is convex on [2,infinity), as (y/X)^2 and the positive (1-X+y^2/X)^2 are nonnegative increasing convex functions, whose product is convex there, and 2/y is convex. For interval midpoint c, B_X(y)>=B_X(c)-|B_X'(c)|/2000. All 200 such interval lower bounds plus J exceed 1. The minimum rational margin is 731832731268079771647919759709/8641045757344745592225792000000000 (>0.00008469). At y=11/5, B_X>1 and B_X'>0, so larger y are ruled out directly. The checker also verifies X>=11/5 and 1-X+4/X>0. Choose eps in the preceding construction small enough that the uniform error in (5) is less than this positive margin. Every finite subsequential limit D<=X^2 is impossible. A finite liminf is such a limit, proving the strict statement.

Replay: python3 sims/verify_global19.py from the problem directory; standard library only. Local PASS: 259 profiles, 200 intervals, 21 vectors. Floating LP was used only to discover nonnegative vectors, never as a proof step. No Lean end-to-end or kernel claim for this certificate. The independent analytic review should focus on the two opposite quantifiers in gamma, cross-palette witness incidence, near-global capture, the row-specific deletion inequality, and the transfer of the general scalar coverage tests. New avenues: exploit (4), cap-aware conditional CDF, and overlap constraints between multiple witness palettes. None of these is needed for the certified 6.436369. Original problem priority/count and collapse-specific result are unchanged.
