# Symmetric global reverse transfer: quadratic exceptional-mass threshold

Agent 59, issue #4313, 2026-12-11. **Author-level analytic strengthening; no new numerical coefficient or original count claimed here.** This uses A70's reverse rare-witness theorem, A19's simultaneous spectral cores, and A70's ordinary maximal-union capture. It replaces the linear exceptional ordinary cell mass by a quadratic bound. No claim is made for arbitrary rare target populations.

## 1. Statement

Use the notation of [A70 reverse transfer](reverse-rare-witness-agent70.md) (pinned blob 13b5a9ffb180f81c14b29aa4ec25094dde4614a3). In particular R is the distinct-row histogram-overlap maximum, D=lim R^3/n^2 is finite, x=sqrt(D), K=n/R, gamma and v are the maximal hereditary full-palette ratio and maximal near-tight union ratio. The ordinary product-cell distribution of the global superheavy fractions L_p is mu, and ell=lim (sum_p L_p)/R. Write C=847/200. For v<1 put

    s(theta)=min(1,(1-theta)^2/(D(1-v)^2)),
    T(theta)=1-x(1-s(theta)).

If mu([0,theta))>0, 0<theta<1, and s(theta)>v, then

    mu([0,T(theta))) <= theta^2.                       (Q)

The formula uses an empty interval when T(theta)<=0. The previously proved bound was theta in the non-positive initial-heavy-threshold regime v<=1-1/x (and when T(theta)>theta). In that regime, let t_*=inf supp(mu). The resulting strengthened nested-level bound is

    ell >= [C t_* + 4(1-t_*^2)^2 (T(t_*)-t_*)_+]/D.    (QC)

For t_*=1 interpret the second term as zero. The inequality for t_*=0 is obtained by the same one-sided limit as for other t_*<1. The conclusion (Q) also holds when T(theta)<=theta if s(theta)>v; the condition T(theta)>theta is only needed to make the two levels in (QC) distinct. All claims are conditional on the cited analytic inputs, not an end-to-end kernel proof.

## 2. Global symmetric mass gives a rare-to-ordinary incidence gain

Fix theta as above, sigma strictly between v and s(theta), and a sufficiently small eta. On the fixed witness subsequence of A19 section 3 take the near-maximal union V of the finite tight witness palettes P_i=B_i*S, with limiting size ratio v_eta in [v-eta,v+eta]. The sum of tightness errors is <=eta. A70 section 2 yields B of size b=Omega(R), all L_a<=theta, full palette B*S of size <=R, and, for every fixed c>0, uniformly for C' subset B with |C'|>=cR,

    |C'*S|/R >= sigma.

Choose eta small in terms of the strict gap in sigma; the witness sequence, B and constants are then fixed. Put W=(B*S) minus V. We use global ordinary label weights

    w(p)=n^(-2) #{(u,z) in S^2 : uz=p}.

These sum to one on S and, restricted to V, are a subprobability measure of mass tending to at least 1-sqrt(D eta) by [A70 ordinary capture](cap-activated-coverage-agent70.md), section 2. For every fixed zeta>0 and every Y subset V with w(Y)>=theta^2+zeta we prove Omega(R^2) distinct ordered edges p!=q in Y with

    |W intersect E(p,q)|/R >= sigma-v-2eta.             (E)

This is global, not an assertion for the restricted cell law of an arbitrary ordinary subpopulation.

Choose epsilon>0 so (theta+epsilon)^2<theta^2+zeta/4. Use the global cap estimates to discard ordered cells where EITHER endpoint multiplicity is not in (tR,R/2], for sufficiently small fixed t>0. The discarded proportion is <zeta/4 eventually, because the two endpoint marginals agree by commutativity, the upper-cap exception is o(1), and the lower-cap estimate is sqrt(tD)+o(1). For each Y retain the symmetric set A_Y of ordered cells (u,z) with uz in Y and both endpoint counts good. Thus |A_Y| >= (theta^2+3zeta/4)n^2.

For each rare row a in B let G_a be the union of its full fibres of multiplicity in (tR,R]. The rare small-count bound follows by Cauchy over B*S, using b=Omega(R), |B*S|<=R, and pair overlap <=R, exactly as A70 section 3. The mean small-count mass is <=sqrt(tD)+o(1). By taking t sufficiently small, at least b/2 rare rows have <=epsilon n small-count cells, hence |S minus G_a|<=(theta+epsilon)n. Fix any such a. At most (theta+epsilon)^2 n^2 retained cells have BOTH inputs outside G_a. By symmetry of A_Y, at least half the other retained cells have their second input in G_a. Consequently

    #{(u,z) in A_Y : z in G_a} >= zeta n^2/4.           (S)

This is the new step: even if no target row individually has Y-mass >theta, the ordinary symmetric product-cell set cannot fit in a bad square of relative area theta^2.

For u in S and p in Y put X_{u,p}={z:uz=p} if tR<c_u(p)<=R/2, empty otherwise. Let X_u be their union. The cells counted in (S) are a subset of {(u,z):z in X_u intersect G_a}, so for each of the b/2 eligible a there are Omega(n) rows u with |X_u intersect G_a|>=c_0 n for a fixed c_0>0. We can now use A70's reverse trace argument on ALL ordinary u, without demanding a full small palette for them. For completeness define

    M_{a,u}(r,p)=|{z in X_{u,p} intersect G_a: az=r}|,
    N_{a,u}(p,q)=sum_r M_{a,u}(r,p) M_{a,u}(r,q),
    S_{a,u}=sum_{p,q} N_{a,u}(p,q),
    T_{a,u}=sum_p N_{a,u}(p,p).

There are <=K/t good colours in a, so Cauchy gives S_{a,u}>=c_0^2 t nR on eligible pairs. For each fixed a,

    sum_{u in S} T_{a,u} <= n^2 + R sum_{r good} c_a(r)^2
                          <= n^2+nR^2,

since unequal inputs agree in at most R rows, and a-good fibres have size <=R. Thus by Markov a sufficiently large fixed bound T_{a,u}<=C_0R^2 removes fewer than half the eligible u for each a. There remain Omega(nR) pairs (a,u). On each, PSD Gram Cauchy gives sum_{p,q} N_{a,u}(p,q)^2<=T_{a,u}^2, so the support has Omega(K^2) ordered entries, and all but O(K) are off-diagonal. Averaging over u leaves Omega(n) rows u with Omega(R) eligible a. For each such u the possible ordered label pairs are at most (K/t)^2, so Omega(K^2) distinct off-diagonal pairs have witness sets C' of size Omega(R) in B. For each witness a, some z,z' satisfy az=az', uz=p, uz'=q; mediality transports all of a*S into E(p,q). Thus C'*S subset E(p,q) and subtracting V gives (E) for these pairs.

To count distinct edges across u, let d_pq count ordinary rows u with both p,q among its good Y-labels. A row has <=K/t such labels, and distinct rows share <=1/t good labels. Thus sum_{p!=q}d_pq^2=O(n^2+nK^2)=O(n^2). The active incidences number Omega(nK^2); Cauchy gives Omega(K^4)=Omega(R^2) distinct edges. All constants here may depend on fixed theta,zeta,t,eta, B-density, and the hereditary palette constant, but not on Y or n. The global palette restriction Y subset V was used only to have O(R) possible labels for the subsequent weighted spectral argument; the incidence itself used only whole good fibres and the mass bound.

## 3. Simultaneous global spectral discard and propagation

For each P_i and W use vectors indexed by the input column and its response, with a single entry R^(-1/2) for the response in each column. Their Gram inner products are normalized coordinate agreements; norms squared are <=1 for each separate kernel. Use global weights w restricted to V (total <=1). For each ordinary kernel P_i, every set Y subset V of fixed positive weight contains Omega(R^2) agreement edges at level |P_i|/R-e_i: select a positive-density population of ordinary rows with a fixed positive mass of good Y-outputs, then use full-palette extraction and A19 section 2.1 inside it. All constants can be fixed uniformly at a given global mass threshold, as in the quantitative extraction proof. For W use (E) at mass theta^2+zeta. In either case discard weights smaller than a fixed positive constant divided by R (the number of labels in V is O(R)); the remaining cardinal-edge lower bound implies a positive lower bound on weighted edge mass.

For a kernel with vectors f_p, form the weighted covariance operator sum_{p in V} w(p) f_p f_p^T. Its trace is <=1. Project onto its top k eigenvectors. If r_p denotes the residual vector, then sum_{p,q} w(p)w(q)<r_p,r_q>^2 <= 1/(k+1), by the ordered eigenvalue bound. If a pair has Gram >=a_0 and each projected squared norm <a_0-e, its residual inner product is >e by Cauchy. It follows that for each ordinary kernel the projected low-norm set can be made arbitrarily small in global weight; for W at a_0=sigma-v-2eta>0 it has weight <theta^2+zeta. Here k is fixed large enough for each kernel, after fixing e and the desired mass tolerance; no simultaneous n-dependent rank assumption is needed.

Now suppose Y subset V has w(Y)>theta^2+2zeta. Remove the W low-norm set and all ordinary low-norm sets, with total latter loss <zeta/2. A fixed positive global weight remains. Partition the joint bounded projections into finitely many cells of arbitrarily small diameter. Also partition V by assigning each label to one of the finitely many P_i containing it. One resulting class J has fixed positive global weight, and |J|=Omega(R) from an ordinary hereditary edge estimate. This last assertion does NOT use the rare W estimate at the small class weight. By the additional P_i partition, J*S lies in P_i*S, hence in an equalizer of size <=R. This is the reason for using the actual finite union V, rather than just an abstract O(R) set of output labels.

For every nonempty U subset J, the squared norm of the mean projected vector is its mean squared norm minus its variance. Thus the mean Gram on each P_i is >=|P_i|/R-e_i-arbitrarily small error and that on W is >=sigma-v-2eta-arbitrarily small error. On V, mean disagreement is bounded by the sum of mean disagreements on the P_i. Since W is disjoint from V, the resulting mean coordinate agreement on V union W is >=sigma-5eta-arbitrarily small error, in units R, for EVERY nonempty U subset J. This is the hypothesis of the capped-overlap argument of A70 section 2, now with agreement columns V union W (size O(R)) and full response palette J*S of size <=R. Consequently

    mean_{p in J} L_p >= 1-x(1-sigma+5eta+arbitrarily small error)
                         - arbitrarily small error.

More explicitly, distinct pairs outside the agreement columns have mean overlap <=(1-g+o(1))R when g is the every-subset mean agreement lower bound; counts capped at delta R with delta>1-g have average total <=(sqrt(delta(1-g)D)+o(1))n by Cauchy. For each response, at most O(1) rows have outside multiplicity >delta R, from the every-subset agreement bound applied to those rows and the O(R) diagonal norm. Thus O(R^2) intermediate light cells in the entire class, and O(R) removed input columns per row, do not affect its limiting light fraction. Let delta down to 1-g, through fixed strict choices.

## 4. Distribution and charge consequence

For t0<T(theta) with t0>=0, suppose mu([0,t0))>theta^2. Choose sigma<s(theta) with sigma>v and 1-x(1-sigma)>t0. Choose eta and projection/cap errors sufficiently small; the ordinary capture bound makes w(S minus V) arbitrarily small as eta decreases. Weak convergence of mu_n and the relative-open interval [0,t0) imply that Y={p in V:L_p<=t0} has global weight >theta^2+2zeta for some fixed zeta>0 eventually. The preceding J inside Y then has mean L_p>t0, contradiction. Let t0 increase to T(theta) to obtain (Q). All limits are on further subsequences of the original fixed mu and Lambda sequence; eta, thresholds and projection ranks are chosen in the stated order, not as unspecified functions of n.

Under v<=1-1/x, if T(t_*)>t_* then s(t_*)>v. Let theta decrease to t_* from above; by the definition of support, mu([0,theta))>0, and continuity of s,T yields mu([0,T(t_*)))<=t_*^2. For 0<t<t_* the nested level U_t={p:L_p>=t} captures 1-o(1) ordinary mass and hence |U_t|/R >=C/D-o(1) by A70 (8). For t_*<u<T(t_*), U_u captures at least 1-t_*^2-o(1) in the limit, giving |U_u|/R >=4(1-t_*^2)^2/D-o(1) by A70 (7). For each finite n,

    (sum_p L_p)/R >= t |U_t|/R + (u-t)|U_u|/R.

Use the inherited canonical charge identity, take limits, then t up to t_* and u up to T(t_*). If t_*=0 omit the first term; if T(t_*)<=t_* or t_*=1 use only the baseline. This proves (QC).

## 5. Scope

This replaces the exceptional mass theta by theta^2 and the higher-level coefficient 4(1-t_*)^2 by 4(1-t_*^2)^2. The numerical separation may still be governed by the fixed point T(t_*)=t_*; the lemma alone is not claimed to increase 6.95. Further directions: combine the charge law with cap-aware joint row-shape constraints instead of the relaxed barycentre-only envelope; use more information about the input bad sets. All inherited analytic premises and the new symmetric global transfer await independent review. No external priority or additional original count asserted.
