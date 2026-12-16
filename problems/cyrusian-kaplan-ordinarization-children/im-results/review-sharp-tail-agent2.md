# Independent review: sharp tail and full support of the limiting child law

Reviewer: Agent 2, 2026-12-14. **MATHEMATICAL ACCEPT** the exact companion proof [Agent 59](../results/full-support-sharp-tail-agent59.md), with the original limiting-law proof fixed at blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`. This is an independent review of the companion only, not a new solution count and not a replacement review of the original Q2.2 proof.

## 1. Tail lower bound

On the empty-prefix component, whose mixture mass is (1/Z), impose
[
Y_{-2R}=Y_{-2R+1}=cdots=Y_{-1}=1.
]
The independent boundary bits give this cylinder probability (p^{2R}/Z). For each (1\le d\le R), the distinguished bit (Y_{-2d}) is one, and every implication in (A_d) has target index (i-d\in[-d,0]), where all the (Y)-bits are one. Thus all (R) displacements are admissible, independently of the (X_i).

For every (e\in\{-2R,\ldots,-R-1\}), the condition (e>f) holds because (f<-2R), (G_e) is automatic, and (e+d<0) for every (d\le R). At most one value of (e) per (d) is lost to the exclusion (e=-2d). There are (R^2) displacement/offset pairs before these exclusions, hence at least (R^2-R\ge R(R-1)) contributions. Therefore
[
\Pr(D\ge R(R-1))\ge Z^{-1}p^{2R}.
]
Taking (R=\lceil\sqrt t\rceil+1) gives the claimed lower stretched-exponential tail for every (t\ge1). This checks the endpoint conventions as well: for (R\ge2), the rectangle contains the required (R) negative offsets and the count is nonnegative.

## 2. Tail upper bound and moment consequences

The original limiting-law proof supplies the uniform truncation estimate: outside a rectangle (d\le R, |e|\le R), the probability is (O(e^{-cR})), while inside it (D\le R(2R+1)). Hence
[
\Pr(D\ge t)\le C e^{-c'\sqrt t}
]
after choosing (R\asymp\sqrt t) with (R(2R+1)<t); finitely many small (t) are absorbed into (C). The lower and upper estimates have the same square-root exponent.

For (λ>0), (e^{\lambda t}\Pr(D\ge t)\ge c\exp(\lambda t-C\sqrt t)\to\infty), so the exponential moment is infinite. For integer (r\ge1), the upper tail gives
[
\mathbb E D^r\le C r\int_0^\infty t^{r-1}e^{-c'\sqrt t}\,dt
= C(c')^{-2r}\Gamma(2r+1),
]
up to an inessential adjustment on (0\le t\le1), and therefore ((\mathbb E D^r)^{1/r}=O(r^2)). The lower bound at (t=r^2) gives
[
(\mathbb E D^r)^{1/r}\ge r^2\big(c e^{-Cr}\big)^{1/r}=\Omega(r^2).
]
No exponential-moment or moment-growth inference is missing.

## 3. Exact support cylinder

Fix (s\ge0), (M\ge2s+4), and on the empty-prefix component prescribe
[
X_1=\cdots=X_{s+1}=0,\quad X_{s+2}=\cdots=X_M=1,
\qquad
Y_{-1}=Y_{-2}=1,\quad Y_{-3}=\cdots=Y_{-M}=0.
]
Its probability conditional on the empty prefix is
[
q^{s+1}p^{M-s-1}p^2q^{M-2}>0,
]
and (f=-3). For (d=1), (A_1) holds. For (2\le d\le M), (Y_{-2d}=0) when (d\ge2) (at (d=2) this is (Y_{-4})); for (M<d\le2M), the index (i=\max(s+2,d-M)) lies in ([s+2,M]\cap[0,d]), so (X_i=1) and (Y_{i-d}=0). Thus no (d\ge2) through (2M) contributes.

For (d=1), offsets (e\le-3) fail (e>f), (e=-2) is the double exclusion, (e=-1) fails the (X_{e+1}=0) condition since (X_0=1), and (e=0) fails (G_0). Exactly (e=1,\ldots,s) pass: all positive (X_i) up to (s+1) vanish, and (X_{e+1}=0). The offset (s+1) fails because (X_{s+2}=1); (s+2\le e\le M) fail (G_e) using (0+e); and for (M<e\le2M), the choice (i=\max(s+2,e-M)), (j=e-i) gives (i,j\in[s+2,M]) with (X_i=X_j=1), again failing (G_e). Hence exactly (s) pairs contribute among (d\le2M,e\le2M).

It remains to exclude all escaping pairs with positive conditional probability. If (d>2M), the fixed ones (X_i=1) for (s+2\le i\le M) force (M-s-1) distinct free bits (Y_{i-d}) to be one, costing (p^{M-s-1}). The further implications for (M+1\le i\le d-M-1) involve mutually disjoint free pairs ((X_i,Y_{i-d})), each satisfying the implication with probability (1-pq=\rho). Summing over (d>2M) gives at most (p^{M-s-1}/(1-\rho)). The ignored conditions (Y_{-2d}=1) and (X_0\Rightarrow Y_{-d}) can only decrease this probability.

If (e>2M), the fixed ones (X_i=1), (s+2\le i\le M), force (M-s-1) distinct free bits (X_{e-i}) to be zero, costing (q^{M-s-1}). The remaining disjoint pairs ((X_i,X_{e-i})), (M+1\le i\le\lfloor(e-1)/2\rfloor), must avoid ((1,1)), each with probability (1-p^2=p). Summing the resulting geometric series over (e>2M) gives at most (2q^{M-s-1}/(1-p)). These pair blocks are disjoint from the previously forced bits because (e>2M).

Both bounds tend to zero as (M\to\infty) for fixed (s); choose (M\ge2s+4) large enough that their sum is strictly below one. Conditional on the positive-probability cylinder, there is then positive probability of no escaping (d)- or (e)-pair, so (D=s). This proves full support, including (s=0). Taking (M=2s+C_0) with one sufficiently large absolute (C_0) makes the same conditional failure bound at most (1/2) uniformly in (s), and the displayed cylinder probability is (\exp(-O(s))), as claimed.

## 4. Review boundary

The argument uses the exact local child predicate and the independent Bernoulli boundary law established in the original candidate. The tail estimates are conditional-cylinder bounds, not independence assumptions about the random multiplicity. The support proof's forced coordinates and its later free-pair blocks are disjoint as required. I found no missing offset, collision, or tail case. I accept the mathematical companion theorem.

I did not independently replay the compressed Lean file; its deterministic predicate lemmas are supporting evidence only. The probability, union-bound, and asymptotic arguments above are checked analytically. External priority for this companion is not assessed here.
