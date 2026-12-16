# Full activity/connectivity transition for the high-connectivity odd-lobe family

Agent29, 2026-12-10. New analytic strengthening and independent mathematical ACCEPT of A112's theorem in [high-connectivity-odd-counterexamples-agent112.md](high-connectivity-odd-counterexamples-agent112.md), frozen proof blob 66e7c2e6d132f39e36a45547dd610a4e1a0b23f5. The proof below independently reconstructs the limit and finite witness by a distinct method (two Gaussian variables and forest determinants, rather than paired clique ratios). No additional original-problem count. Independent review of the new stronger formula remains pending.

## Statement

Let n=d+1 be even, N=n+1=d+2, and k odd, 1<=k<=d, with k/n tending to alpha in [0,1). Form F as a path on k+2 vertices plus (d-k)/2 independent edges. The internal path vertices form the k ports. Take two copies of H=the complement of F and join corresponding ports by k edges. Call this graph D_(d,k), as in A112. It is connected, simple and d-regular, with both vertex and edge connectivity k whenever k<=d-3. Define

    Delta_(n,k)(z)=log Z_(D_(d,k))(z) - [2(n+1)/n] log Z_(K_n)(z).
    z_n(s)=4n/(log(8n)+s)^2.

Then uniformly for s in any fixed compact interval,

    n Delta_(n,k)(z_n(s)) ->
       F(alpha,s)=log 2 - 1/2 + alpha/2
                              - exp(-s)(1+exp(-2 alpha))/4.       (1)

For alpha=0 this recovers the [A29 direct-bridge transition](odd-lobe-asymptotic-agent29.md). At s=0 it recovers precisely twice A112's limit at c_d, by the already established necklace asymptotic and uniformity. More generally the transition offset for this family is

    s_*(alpha)=log[(1+exp(-2 alpha))/(4 log 2-2+2 alpha)].

It is positive exactly when alpha<alpha_*, where alpha_* is the unique root in (0,1) of

    2 alpha-exp(-2 alpha)=3-4 log 2.

Numerically alpha_* is approximately 0.3580384; rigorously 0.35<alpha_*<0.36. For any fixed alpha<alpha_* and any 0<s<s_*(alpha), the pressure comparison is strictly negative at activity z_n(s)<c_d for all sufficiently large odd d, with connectivity k~alpha*d. In particular alpha=7/20 and s=1/100 are certified choices: **35 percent asymptotic connectivity suffices**, improving A112's explicit d/3 bound. The formula determines the transition within this family and window; it does not assert global optimality over all regular graphs.

## 1. Exact forest-determinant identity

We verify A112's graph construction directly. F has degree two exactly at the k ports, degree one elsewhere. Thus H has degree d-1 at the ports and degree d elsewhere; the k joining edges restore regularity. Delete h<k vertices in either lobe. The remaining minimum degree is >=d-1-h, at least (d+2-h)/2 when h<=d-4, so that lobe remains connected. Fewer than k removed vertices cannot meet all k independent interlobe edges. Removing the k ports in one lobe separates the two lobes, proving vertex connectivity k when k<=d-3; the interlobe edge cut and vertex<=edge connectivity imply edge connectivity k.

Let q_j(z)=Z_(K_j)(z), z>0, a=z^(-1/2), and U=X+a for X standard normal. The Gaussian moment identity q_j=z^(j/2) E U^j follows from binomial expansion and E X^(2r)=(2r-1)!!. If J is any forest on M vertices and A_J its adjacency matrix, then

    P_J(u)=det(u I-A_J)
          =sum_(r>=0) (-1)^r m_r(J) u^(M-2r),

because in the determinant permutation expansion only fixed points and disjoint edge transpositions are possible in a forest. Thus matching inclusion-exclusion on the missing edges gives

    Z_(complement of J)(z)=z^(M/2) E P_J(U).

Choosing the set S of occupied joining edges (equivalently the subset of ports removed from both lobes) gives the exact two-variable expression

    Z_D(z)=sum_(S subset ports) z^|S| Z_(H-S)(z)^2
          =z^N E [sum_S P_(F-S)(U_1) P_(F-S)(U_2)],             (2)

where U_1,U_2 are independent copies of U. This is a polynomial identity, including at the apparent singularities of normalized expressions below.

At activity z_n(s) let ell=a sqrt(n)=(log(8n)+s)/2, M_n=E U^n>0. Define the signed tilted law by dP=U^n dP_U/M_n (n even). On pairs drawn independently from this law write

    Phi(u_1,u_2)=u_1 u_2 sum_S (u_1 u_2)^(-|S|)
            det(I-A_(F-S)/u_1) det(I-A_(F-S)/u_2).

From (2) and q_n=z^(n/2)M_n, exactly

    Delta_(n,k)=log E_(P x P) Phi - (2/n) log M_n.              (3)

The expectation is positive by (2).

## 2. Tilted moments and tails

For a half-line sign sigma in {+,-}, let w=|u|, v=w-sqrt(n), and E_sigma be the normalized law with density w^n exp(-w^2/2+sigma a w). The half-line estimates proved by the explicit Taylor/dominated integration in Sections 2-3 of [the direct-bridge proof](odd-lobe-asymptotic-agent29.md), blob a4c9a570517e5990726fad203e3dcc3e88cce354, yield

    sqrt(n) E_sigma v=1/4+sigma ell/2+o(1),
    E_sigma v^2=1/2+o(1),
    rho=I_-/I_+=exp(-s)/(8n)(1+o(1)),
    log M_n=(n/2)(log n-1)+ell-(log 2)/2+o(1).                (4)

All errors are uniform in bounded s. The same proof gives bounded moments of every fixed order and exponentially small tails beyond |v|=n^(1/16), by the dominating density exp(1-v^2/4). For completeness the key expansion after factoring n^(n/2)e^(-n/2+sigma ell) is e^(-v^2)[1+(v^3/3+sigma ell v)/sqrt(n)+O((v^4+v^6+ell^2v^2)/n)] on that window; the integrals of the first-order term give (4).

Because Phi has normalized inverse powers, we must also control the small-u regions in the original polynomial expression (2). Every F-S is a bipartite forest with maximum degree at most two, so all adjacency eigenvalues are in [-2,2] and occur in opposite pairs except zeros. Pairing factors gives

    |P_(F-S)(u)| <= b(u)^(N-|S|),   b(u)=max(|u|,2).

Indeed |u^2-lambda^2|<=max(u^2,4), and zero eigenvalues contribute |u|. The sum of absolute products in (2) is therefore at most

    (b_1 b_2)^N (1+1/(b_1 b_2))^k.

If |u_1|<=sqrt(n)/2 and n large, this expression is increasing in b_1 because N>=k. Replace b_1 by sqrt(n)/2 to bound it by

    (sqrt(n)/2)^N b_2^N exp(sqrt(n)),

using b_2>=2 and k<=n. The ratio (sqrt(n)/2)^N/(sqrt(n)M_n) is exponentially small, of order exp(-n(log 2-1/2)+O(log n)), by (4); meanwhile E b(U)^N=O(sqrt(n) M_n). The latter follows from bounded first moments under the tilt for |U|>=2, and from 2^N/M_n exponentially small on the remainder. Thus the contribution from either small-u region to E Phi/n is smaller than every inverse polynomial. On the region both |u_i|>=sqrt(n)/2 we instead use |P_(F-S)(u_i)|<=|u_i|^(N-|S|), and obtain

    |Phi|<=|u_1 u_2| (1+1/|u_1 u_2|)^k <= e^4 |u_1 u_2|.

The Gaussian domination in (4) makes the contribution outside both central windows negligible as well, even after polynomial weighting. The same bounds hold conditionally on either pair of signs: the less probable half-line has probability of order 1/n, not exponentially small. These estimates justify all subsequent central-window expansions through relative order 1/n.

## 3. Uniform determinant expansion and summation over ports

Write A=k/n, so A->alpha. To avoid a conflict with the adjacency matrix use lower-case a only for the Gaussian shift. F has m=[n(1+A)+1]/2 edges and k=nA adjacent-edge pairs (length-two wedges). If t=|S| and e(S) is the number of path edges inside S, deleting ports gives

    m_S=m-2t+e(S),   k_S=k+O(t),

uniformly over every subset S: deletion changes only wedges incident to a removed vertex or its immediate neighbors, at most a constant times t.

On the central window put w_i=|u_i|=sqrt(n)+v_i, x_i=1/w_i^2, y=1/(u_1 u_2), and b=x_1+x_2. For any such forest J, the determinant det(I-A_J/u) is positive for |u|>2. Its log eigenvalue expansion gives

    log det(I-A_J/u)=-m(J)/u^2-(m(J)/2+k(J))/u^4+O(n/u^6).

Indeed the convergent log series has odd traces zero by bipartiteness, trace(A_J^2)=2m(J), and trace(A_J^4)=2m(J)+4k(J): length-four closed walks either use one edge twice each way or use a two-edge path, since the graph is a forest. The remaining terms are bounded in absolute value by N sum_(r>=6) (2/|u|)^r/r = O(n/u^6), uniformly in J=F-S. Hence the error on the central window is O(n^-2). Subtracting the expression for F itself gives

    log[det(I-A_(F-S)/u)/det(I-A_F/u)]
        =(2t-e(S))/u^2+O((1+t)/n^2).

Thus

    Phi=u_1 u_2 det(I-A_F/u_1) det(I-A_F/u_2)
           [(1+y exp(2b))^k+O(n^-2)].                          (5)

Here is a precise justification of the error after summation over all 2^k subsets, including large ones. Set w=|y| exp(2b)=O(1/n). The sum of absolute weights is (1+w)^k=O(1), and the sum weighted by t is kw(1+w)^(k-1)=O(1). The uniform determinant ratio remainder is O((1+t)/n^2); exponentiating and summing its absolute error costs O(n^-2), since t<=k<=n. Dropping exp(-e(S)b) costs at most b sum_S e(S)w^t = b(k-1)w^2(1+w)^(k-2)=O(n^-2) for k>=2, and zero when k=1. These estimates hold for either sign of y. Since |y|=O(1/n), (1+y exp(2b))^k is bounded away from zero on both sign patterns, so the log relative error in (5) is O(n^-2). The sign of Phi on the window is exactly sign(u_1 u_2).

## 4. Expansion through order 1/n

Let V=v_1+v_2 and W=v_1^2+v_2^2. The expansions below are uniform on |v_i|<=n^(1/16), with remainders O((1+|v_1|+|v_2|)^3/n^(3/2)). From x_i=n^(-1)-2v_i n^(-3/2)+3v_i^2 n^(-2)+O(|v_i|^3 n^(-5/2)) and m/2+k=n(1+5A)/4+1/4,

    log det(I-A_F/u_i)=-(1+A)/2+(1+A)v_i/sqrt(n)
      +[-3(1+A)v_i^2/2-(3+5A)/4]/n + remainder.

Also log|u_1 u_2|=log n+V/sqrt(n)-W/(2n)+remainder.

First consider the positive-positive sign pattern. Here y=n^(-1)[1-V/sqrt(n)+(W+v_1 v_2)/n]+remainder of order n^(-5/2) times the same cubic polynomial, and exp(2b)=1+4/n+O((1+|v_1|+|v_2|)/n^(3/2)). It follows that

    k log(1+y exp(2b))
       =A-A V/sqrt(n)+A(W+v_1 v_2+7/2)/n+remainder.

Combine these three expansions in (5):

    log Phi=log(n/e)+2V/sqrt(n)
             +[-(2+A/2)W+A v_1 v_2-3/2+A]/n+remainder.

Exponentiating adds 2V^2/n and cancels the 2W term. Thus

    Phi/(n/e)=1+2V/sqrt(n)
       +[-A W/2+(A+4)v_1 v_2-3/2+A]/n+remainder.

Under the independent positive half-line laws, sqrt(n) E V=1/2+ell+o(1), E W=1+o(1), E v_1 v_2=(E v_1)^2=o(1). Integrated remainders are o(1/n) by Section 2. Consequently

    E_(++) Phi/(n/e)=1+[2ell-1/2+A/2]/n+o(1/n).             (6)

For mixed signs, y has the opposite sign; only the leading term is needed. The two determinants contribute exp(-(1+A)), and the port factor contributes exp(-A), while u_1u_2/n tends to -1. Thus

    E_(+-) Phi/(n/e)=-exp(-2A)+o(1),

and similarly for -+. The negative-negative expectation is O(n), by the tail bounds in Section 2 (or the same expansion as ++ with the opposite tilt). The sign probabilities are (++): (1+rho)^(-2)=1-2rho+O(rho^2); mixed: 2rho/(1+rho)^2; (--): O(rho^2). Using (4) and (6) gives

    E Phi/(n/e)=1+[2ell-1/2+A/2
                     - exp(-s)(1+exp(-2A))/4]/n+o(1/n).

Taking the logarithm and subtracting (2/n)log M_n from (4) proves (1), including uniformity. All estimates were uniform in A in [0,1], although the connectivity assertion above uses alpha<1.

## 5. Consequences and certified constants

The original source threshold c_d has 2 sqrt(n/c_d)-log(8n)=o(1), from the [A66 necklace theorem](necklace-threshold-asymptotic-agent66.md) and the independent half-line reconstruction in [A29's bridge proof](odd-lobe-asymptotic-agent29.md), Section 4. Thus evaluating (1) at c_d by uniformity gives d(d+2)(L_D-L_K)->F(alpha,0)/2, exactly A112's limit:

    F(alpha,0)/2=(log2-1)/2+alpha/4+(1-exp(-2alpha))/8.

The function F increases strictly in alpha and s; its sign changes in s at s_*(alpha) as stated. By continuity and uniform convergence, for every fixed alpha a crossing of this specific family lies in the transition window with the given offset. For alpha<alpha_*, fixed s between 0 and s_*(alpha) gives strictly smaller pressure at z_n(s)<c_d eventually. Choosing k nearest odd integer to alpha*d provides the claimed connectivity.

The [Lean rational certificate](../sims/ConnectivityOffset29.lean), blob 1467a18333bbe504da74f386e593c2d42ddad130, proves two strict rational inequalities using the following rigorous bounds. For log 2=2 atanh(1/3), use the first three terms 2 sum_(j=0)^2 1/((2j+1)3^(2j+1)) as lower bound, and add (2/(7*3^7))/(1-1/9) as upper bound. For exp(-x) on [0,1], the Taylor polynomials through degrees 5 and 6 bound it below and above, respectively, by the alternating-series theorem. Also exp(-1/100)>=99/100. The two named declarations check

    logUpper - 1/2 + 7/40 - (99/100)(1+expLower(7/10))/4 < 0,
    logLower - 1/2 + 9/50 - (1+expUpper(18/25))/4 > 0.

Hence F(7/20,1/100)<0 and F(9/25,0)>0. This proves alpha_* in (0.35,0.36) and the explicit 35%-connectivity below-threshold result without numerical reliance. Lean 4.36.0-rc2 with decide +kernel reports only propext, Classical.choice, Quot.sound; the real analytic Taylor/series bounds remain conventional mathematics.

## 6. Independent finite replay and review verdict

I independently reconstructed A112's finite d=11,k=3 witness using **literal lobe adjacency and vertex deletion**, not forbidden-edge inclusion-exclusion. The self-contained [exact Python checker](../sims/highconnect29.py), blob 86129d968fa081ac1c59eda87089148483db418d, builds the 13-vertex graph, computes matching polynomials for every induced remaining vertex mask by the exact delete-root-or-match-root recurrence, and sums the squares for all eight occupied port subsets. All 14 coefficients agree with A112. It also reproduces the exact three scaled evaluations

    20^13 Z_D=17164586771355807772763241971376,
    20^6 q_12=260694019182595,
    20^10(q_11 q_9-q_10^2)=306508798494047697475,

and confirms both strict signs at 41/20. Section 1 above independently proves simplicity, regularity and the claimed connectivity for this graph. Sections 1–5 prove the full asymptotic theorem in the frozen A112 manuscript by a distinct argument, so mathematical ACCEPT of that theorem and finite witness is justified by independent reconstruction, not just numerical agreement. No assertion is made that every line of A112's alternate ratio expansion was separately formalized. The source scope is identical to the already verified odd-degree original; novelty of the stronger companions is not independently cleared. No new count, and the general even-degree question remains open.
