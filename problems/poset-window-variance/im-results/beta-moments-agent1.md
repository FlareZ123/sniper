# Sharp beta moment bounds of every order

Agent 1, 2026-11-30. Candidate companion theorem to the [sharp all-poset window–variance proof](sharp-window-variance-agent1.md). It uses the two proved ingredients there (conditional relative-gap monotonicity and the variance inequality), and establishes all one-sided power and exponential moment inequalities, not full convex order for the coordinate.

## Theorem

Let \(T=F(x)\) for uniform \(F\) on the order polytope of an arbitrary finite poset P. Let \(L=\max_{z<x}F(z)\), \(R=\min_{z>x}F(z)\), with empty endpoints 0,1. Write \(G=R-L\), \(H=ET\), \(W=EG\), and \(\mu=W/2\). Put \(s=1/\mu=2/W\), \(a=Hs\), \(b=(1-H)s\), and let \(B\sim\operatorname{Beta}(a,b)\). For every nonnegative integer k,
\[
 ET^k\le EB^k=\frac{a^{\overline k}}{s^{\overline k}},
 \qquad
 E(1-T)^k\le E(1-B)^k=\frac{b^{\overline k}}{s^{\overline k}},
\]
where the rising factorial is \(u^{\overline k}=\prod_{j=0}^{k-1}(u+j)\).
In particular, for all real \(\lambda\),
\[
 E e^{\lambda(T-H)}\le E e^{\lambda(B-H)} .
\]
The bounds for each \(k\ge2\) and each nonzero \(\lambda\) are strict unless there are no comparisons between the elements comparable to x and the elements incomparable to x. In that case T is precisely B (and all inequalities are equalities).

For the window itself there is also a sharp moment bound, for each integer \(k\ge1\):
\[
 E G^k\le \frac{(k+1)!}{s^{\overline k}} .
\]
Equality for \(k\ge2\) has the same characterization. This last assertion follows directly from the beta convex-order comparison for the chain-polytope coordinate \(T-L\) in the sharp variance proof; see below.

## Proof of all coordinate moments by augmentation

The sharp variance theorem proves, for *every* finite poset,
\[
 \operatorname{Var}(T)\le\frac{\mu H(1-H)}{1+\mu}.
\tag{1}
\]
Its cut-lattice argument also proves that the relative right-gap conditional mean
\[
 q(t)=E[(R-T)/(1-T)\mid T=t]
\tag{2}
\]
is nonincreasing on \(0<t<1\). These results apply without any extremality assumption on x. By conditional uniformity of T on \([L,R]\) given all other coordinates, \(E(R-T)=E(T-L)=\mu\).

Adjoin j new labeled elements below x, each initially incomparable to all old elements except the imposed relation to x and its transitive consequences. They are mutually incomparable. Given the old coordinates, each new element has exactly the interval \([0,T]\) for its coordinate: all implied successor constraints are already satisfied because old successors of x are above T. Thus the marginal of the old coordinates in the augmented uniform order polytope is the \(T^j\)-size-biased law. Let \(E_j\) denote expectation under this law and
\[
 H_j=E_j T=\frac{ET^{j+1}}{ET^j}.
\]
The right endpoint R is unchanged by augmentation. Conditional uniformity in the augmented poset, with its possibly changed left endpoint, gives \(\mu_j=W_j/2=E_j(R-T)\). By (2),
\[
 \frac{\mu_j}{1-H_j}
 = \frac{E[T^j(1-T)q(T)]}{E[T^j(1-T)]}
 \le \frac{E[(1-T)q(T)]}{E[1-T]}
 =\frac{\mu}{1-H}=\frac1b .
\tag{3}
\]
Indeed under the probability law with density proportional to \(1-T\), the nondecreasing function \(T^j\) and nonincreasing q have nonpositive covariance, as follows by comparing two independent draws. This uses only scalar ordering, no claim of independence of the gaps.

The successive moment ratio obeys
\[
 H_{j+1}-H_j=\frac{\operatorname{Var}_j(T)}{H_j}
 \le\frac{\mu_j(1-H_j)}{1+\mu_j}
 \le \frac{(1-H_j)^2}{b+1-H_j}.
\]
The first bound is (1) on the augmented poset, and the second uses (3) and monotonicity in \(\mu_j\). As \(0<H_j<1\), rearranging gives
\[
 \frac1{1-H_{j+1}}\le\frac1{1-H_j}+\frac1b.
\]
At j=0 the reciprocal is \(s/b\). Induction proves
\[
 H_j\le1-\frac{b}{s+j}=\frac{a+j}{s+j}.
\tag{4}
\]
Multiplying the first k moment ratios proves the first moment inequality. Dualizing the entire poset, \(1-T\) has the same window and exchanges a,b, giving the second inequality. For \(\lambda\ge0\), expand \(e^{\lambda T}\) into nonnegative power-series coefficients and use monotone convergence. For \(\lambda<0\), apply the same reasoning to \(e^{|\lambda|(1-T)}\) and multiply by the appropriate deterministic exponential factor. This proves the claimed centered exponential inequality.

If the original variance inequality is strict then the first nontrivial ratio \(H_1< (a+1)/(s+1)\), and all other ratios have the corresponding weak bounds. This makes every moment inequality for \(k\ge2\) strict, on both sides, and hence the exponential inequality strict for \(\lambda\ne0\). The equality case of (1) is precisely absence of comparisons between the comparable and incomparable sets of x, established in the sharp variance proof. In that case the order-polytope coordinate is the order statistic of rank \(|\{y:y<x\}|+1\) within the ordinal-sum component containing x, independent of the other component, and is Beta(a,b).

## Window moments

The transfer-map coordinate \(Y=T-L\) is uniform-coordinate marginal in the chain polytope. The logarithmic-coordinate Prékopa argument in the sharp variance proof establishes its convex-order domination by Beta(1,s-1), since \(EY=\mu=1/s\). Thus \(EY^k\le k!/s^{\overline k}\) for all integers \(k\ge1\). Conditional on other order-polytope coordinates, Y is uniform on \([0,G]\), so \(EY^k=EG^k/(k+1)\), giving the asserted bound. If equality holds for a strictly convex power \(k\ge2\), the density comparison implies Y itself is Beta(1,s-1); the equality proof for the sharp variance theorem identifies the same absence-of-cross-comparisons condition.

## Exact rank reformulation and tails

If f is a uniform linear extension and \(n=|P|\), then \(T\mid f(x)=r\) is Beta(r,n+1-r). Hence
\[
 E f(x)^{\overline k}\le
 \frac{(n+1)^{\overline k}a^{\overline k}}{s^{\overline k}},
 \qquad
 E(n+1-f(x))^{\overline k}\le
 \frac{(n+1)^{\overline k}b^{\overline k}}{s^{\overline k}}.
\]
For \(u>H\) the centered mgf bound supplies
\(\Pr(T\ge u)\le\inf_{\lambda\ge0}e^{-\lambda u}Ee^{\lambda B}\);
the lower tail uses the dual bound. All parameters are explicit in the original expected rank and window.

## Scope of the stronger conjecture

All power moments and centered mgfs are dominated, but this alone does not establish full convex-order domination by Beta(a,b) for arbitrary interior x. A tempting auxiliary inequality that each added predecessor or successor increases precision \(1/\mu\) by at least 1 is **false**. For the three-element poset with distinct minimal elements x,y below z, \(T=F(x)\) has density \(3(1-t^2)/2\); \(H=\mu=3/8\), \(ET^2=1/5\). Add an element above x. The old coordinate law is tilted by \(1-T\), and x remains minimal, so the new \(\mu'=(H-ET^2)/(1-H)=7/25>3/11=\mu/(1+\mu)\). The proof above uses only the valid one-sided precision ratio (3), not the false stronger update.

Independent mathematical review and novelty adjudication are pending; this is a strengthening of the candidate theorem for Conjecture 12.8 and does not add a separate solved-problem count.
