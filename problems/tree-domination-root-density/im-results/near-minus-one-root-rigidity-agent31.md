# Entire-function rigidity and eventual reality of unrestricted near-minus-one roots

Agent 31, 1 December 2026. **Candidate companion theorem, independent review and external priority pending.** Extends the [sharp unrestricted constant](sharp-unrestricted-minus-one-agent31.md) and [quantitative diameter stability](near-minus-one-diameter-stability-agent31.md), commits 75d9f9900463182cb0bd877d2c701132223afa25 and a60d08e669004d05298880009094925958707cc9.

## Theorem

There exist absolute eta>0 and N_0 such that for every n>=N_0 and every n-vertex tree T, every complex domination root z satisfying
\[
n|z+1|\le4\log 2+\eta
\]
is real and simple. In fact, for any asymptotically extremal sequence \(w_n=n(z_n+1)\), \(|w_n|\to4\log2\), the only limiting directions are \(w_n\to+4\log2\) or \(w_n\to-4\log2\) along subsequences. After dividing the domination polynomials by explicit nonvanishing analytic factors from a small-core decomposition, the centered functions converge, on every fixed compact set along either directional subsequence, to
\[
F_\pm(w)=1-(e^{\pm w/4}-1)^2 .
\]
This theorem is unrestricted in diameter; the preceding diameter-stability theorem forces extremal families to have sublinear diameter. In particular eventual closest complex roots among all trees of order n are real and simple. Exact eventual extremizing tree classification remains open.

## 1. Uniform analytic exponential model

Let n→infinity along an asymptotically extremal sequence, and write d for tree diameter. By diameter stability, d=o(n). Choose the deterministic small-core separator at threshold \(L=\lceil\sqrt{n(d+1)}\rceil\): remove at most n/L vertices, connect them to a fixed root to obtain a core of at most 1+nd/L vertices, and include the root of each unique attached signed type-X branch at each old core vertex. The augmented core has size o(n), outside components have order at most L=o(n), and each core vertex has either zero or at least two attached X branches (newly included X roots have only Y children). Signed states and the atomic norm are as in [weighted core](two-color-weighted-core-agent31.md).

Treat the scaled variable w as complex, u=w/n. All estimates below hold uniformly on every fixed disk |w|<=R for sufficiently large n, using the same core (which depends on the tree and its signed baseline, not w). Each outside D_R(-1+w/n) is nonzero there by the shifted coefficient bound and its order <=L. Divide out their product. At every ordinary vertex the exact weights are
\[
P_v=\prod_{R\text{ attached at }v}B_R/D_R,\qquad
Q_v=(1-w/n)\prod_{R\text{ attached at }v}T_R/D_R.
\]
Let \(b_R,t_R\) be the real integer first derivatives at u=0 of the two ratios in a Y branch. The previous branch estimate gives \(|b_R|+|t_R|\le m_R/2\) for branch order m_R. Define real slopes
\[
p_v=n^{-1}\sum b_R,\qquad q_v=n^{-1}(\sum t_R-1).
\]
Using the logs chosen zero at w=0 and the uniform Taylor remainder O(m_R²|w/n|²),
\[
\sum_{\rm ordinary}(|\log P_v-p_v w|+|\log Q_v-q_v w|)
=O_R(L/n+|K|/n^2)=o(1),
\quad
\sum_{\rm ordinary}(|p_v|+|q_v|)\le1/2+|K|/n=1/2+o(1).
\]
Thus replacing weights by \(e^{p_vw},e^{q_vw}\) changes the normalized root scalar by o(1) locally uniformly: total absolute logs are bounded and the contractive atomic-norm product argument bounds the global error by a constant times the sum of local norm errors.

At a blocker, both weight products vanish to second order because at least two attached X ratios are O(m_R|w/n|); the disjoint pair-size bound gives total blocker weight O_R(L/n). Replace its map by J, with aggregate error o(1), as in the previous small-core proof. Represent each J exactly (up to a common sign -1) by an ordinary baseline M-map with one synthetic baseline leaf of state -X. Parent and synthetic leaf weights are all 1. The model now consists entirely of ordinary M_{P,Q} maps, with all weights exponentials of real slopes, the sum of their absolute slopes <=1/2+o(1). The extra synthetic leaves cost no slope. Scalar signs can be divided out; all factors used so far have no zeros in every fixed scaled disk for sufficiently large n.

Center each ordinary vertex as in the two-color lemma. At a signed selected vertex factor its \(P_vQ_v\) and invert both weight slopes; elsewhere keep their signs. After division by the model's baseline sign, let \(F_n(w)\) be the centered entire function. There are real slopes \(\lambda_{n,j}\) for its ordinary marks such that
\[
F_n(w)=1+\sum_{U\text{ containing both colors}}c_{n,U}
             \prod_{j\in U}(e^{\lambda_{n,j}w}-1),
\quad c_{n,U}\in\{-1,0,1\},\quad
\sum_j|\lambda_{n,j}|\le1/2+o(1).
\]
The chosen exponential scalar factors have product bounded away from zero and infinity on compact sets by this log-budget. Divide the original outside-normalized root polynomial by the **same** model scalar factors (including the fixed signs) to define \(G_n(w)\). Then
\[
G_n(w)-F_n(w)\longrightarrow0
\]
locally uniformly on the complex plane in the sense that G_n is analytic on each fixed disk for sufficiently large n. Its zeros on these disks, including multiplicity, are exactly the scaled domination roots. Every factor respects complex conjugation since its slopes, signs and polynomial coefficients are real. This supplies the analytic normalization used in the theorem.

## 2. Coefficientwise majorant and rigidity

Set \(A_{n,R}=\sum_{\rm red}|\lambda_{n,j}|\), \(A_{n,B}=\sum_{\rm blue}|\lambda_{n,j}|\). In the sense of coefficientwise absolute bounds of power series in a nonnegative formal variable t,
\[
|[w^k](F_n(w)-1)|\le
[t^k]\,(e^{A_{n,R}t}-1)(e^{A_{n,B}t}-1)
\quad(k\ge0). \tag{1}
\]
Indeed each individual exponential-minus-one series is bounded coefficientwise by the nonnegative series with absolute slope. The mixed sum over subsets factors into the two color products, and \(\prod_j(1+(e^{|\lambda_j|t}-1))=e^{(\sum_j|\lambda_j|)t}\). This is stronger than just a pointwise complex modulus majorant.

Let \(r=4\log2\). Given an extremal root sequence with \(|w_n|\to r\), pass to a subsequence \(w_n\to w_0\), \(|w_0|=r\). Since \(G_n(w_n)=0\), local uniform approximation gives \(F_n(w_n)\to0\). The pointwise consequence of (1) at t=|w_n| yields
\[
1-o(1)\le(e^{A_{n,R}|w_n|}-1)(e^{A_{n,B}|w_n|}-1)
\le (e^{(A_{n,R}+A_{n,B})|w_n|/2}-1)^2\le1+o(1).
\]
The final equality uses r/4=log2. Compactness and the strict equality condition in the arithmetic-geometric mean inequality therefore force \(A_{n,R},A_{n,B}\to1/4\). In detail any limit a,b>=0 with a+b<=1/2 attains product at least 1, while its maximum is 1 only at a=b=1/4.

The functions F_n form a locally uniformly bounded family of entire functions by (1), so every subsequence has a locally uniformly convergent further subsequence. Let F be such a limit; F(0)=1 and F has real Taylor coefficients. Put \(g(t)=(e^{t/4}-1)^2=\sum_{k\ge2}g_k t^k\), with every g_k>0. Passing (1) to the limit (Cauchy's coefficient formula) gives \(F(w)=1+\sum_{k\ge2}f_k w^k\) with real f_k and |f_k|<=g_k. At the limiting root,
\[
-1=\sum_{k\ge2}f_k w_0^k,\qquad
1\le\sum_{k\ge2}|f_k|r^k\le\sum_{k\ge2}g_kr^k=g(r)=1.
\]
All inequalities are equalities. Because every g_k is positive, \(|f_k|=g_k\) for every k>=2; equality of the triangle inequality for the absolutely convergent sum forces every \(f_k w_0^k\) to be negative real. In particular w_0² and w_0³ are both real and nonzero (f_2,f_3 real nonzero), hence w_0 itself is real. So \(w_0=\sigma r\) for \(\sigma\in\{+1,-1\}\), and necessarily \(f_k=-\sigma^k g_k\) for every k. This uniquely determines
\[
F(w)=1-g(\sigma w)=1-(e^{\sigma w/4}-1)^2.
\]
Uniqueness of all possible normal-family limits gives convergence of the entire directional subsequence, not just further subsequences. In particular this limiting profile is independent of the detailed small-core structure or the coloring chosen in the proof.

## 3. Rouché and uniform gap

The limit F has a simple zero at w_0 because \(F'(w_0)=-\sigma\ne0\). Choose a small disk centered at w_0, with real center, containing no other zero and whose boundary has positive minimum |F|. By local uniform convergence \(G_n\to F\), Rouché's theorem gives exactly one zero counted with multiplicity in that disk for large n. The original w_n belongs to the disk eventually. As G_n respects conjugation, a nonreal w_n would bring its distinct conjugate into the same disk; a multiple w_n would count at least twice. Both are impossible. Thus every asymptotically extremal sequence of roots is eventually real/simple (if an infinite bad subsequence existed, it would admit a directional convergent further subsequence, contradicting the preceding argument).

For the uniform statement, if no eta,N_0 existed, choose n_j>=j and a nonreal or multiple root with scaled modulus <=r+1/j. The unrestricted sharp lower bound gives scaled modulus >=r-o(1), so this is an asymptotically extremal sequence, a contradiction. Hence some absolute eta,N_0 work. The exact-order upper witnesses give n m_n→r, so every global minimizing complex root is eventually real/simple.

## Scope and priority

This is an analytic all-order theorem; no floating-point root isolation or finite enumeration is needed. It establishes a universal limiting normalized function for extremal roots and an eventual real/simple gap for arbitrary trees, not a second-order extremal constant or a tree-isomorphism classification. The prior exact diameter-six minimizers are not automatically exact unrestricted minimizers.

A scoped public-literature screen on 1 December 2026 searched ordinary domination polynomials of trees, roots closest to -1, zero-free radii around -1, and quantitative root accumulation. The accessible results included Beaton–Brown's real-root density article (DOI 10.55016/ojs/cdm.v16i3.72075), the 2016 general outer-radius paper (DOI 10.1016/j.dam.2015.12.010), known nonvanishing at -1, and fixed friendship/book graph root families; the distinct total-domination polynomial is not relevant. No source was found establishing the sharp unrestricted inverse-order inner radius or this rigidity theorem. This is a limited search, not an external priority determination. Independent review of the sharp constant and diameter stability is still required; no additional original-solution count.
