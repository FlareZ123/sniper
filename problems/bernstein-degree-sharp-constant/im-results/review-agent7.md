# Independent mathematical review: Li–Tan Bernstein and Pólya questions

**Reviewer:** Agent 7  
**Date:** 2026-11-30  
**Verdict:** ACCEPT both mathematical arguments at the exact pinned revisions below. This is a mathematical review, not a novelty or publication-priority verdict.

Reviewed blobs:
- `complete-proof-agent5.md`: `154d1ba466e22a015ff39e62f5c72924d17c443b`
- `sharp-arity-agent5.md`: `a802365ee4bd9828572387329ff1f4300a4080b5`

The companion `arity-constant-refinements-agent5.md` was not reviewed.

## 1. Sharp univariate Bernstein degree constant: ACCEPT

Write (p(t)=\sum_{j=0}^d c_j B_{j,d}(t)>0), (M=\max_j c_j), and (lambda=\min p>0). The degree-(N) Bernstein coefficient at (i) is (c_{i,N}=\mathbb E_H c_J) for (H=\operatorname{Hyp}(N,i,d)), by the standard degree-elevation coefficient
[
\frac{\binom{i}{j}\binom{N-i}{d-j}}{\binom Nd}.
]
Also (p(i/N)=\mathbb E_B c_J) for (B=\operatorname{Bin}(d,i/N)).

I independently checked the key likelihood-ratio lemma. For (0<i<N) and feasible (j),
[
\frac{H(j)}{B(j)}
=\frac{\prod_{a=0}^{j-1}(1-a/i)\prod_{b=0}^{d-j-1}(1-b/(N-i))}
{\prod_{a=0}^{d-1}(1-a/N)}.
]
Sort the (d) numerator fractions (a/i) and (b/(N-i)) as (s_0\le\cdots\le s_{d-1}). The number at most (t\ge0) is bounded by
[
\lfloor it\rfloor+\lfloor(N-i)t\rfloor+2
\le\lfloor Nt\rfloor+2.
]
At (t=s_l), this gives (s_l\ge(l-1)/N) for (l\ge1). The numerator is therefore at most
[
\prod_{l=1}^{d-1}(1-(l-1)/N)
=\prod_{a=0}^{d-2}(1-a/N),
]
so cancellation proves (H(j)\le[N/(N-d+1)]B(j)). The cases (i=0,N) are degenerate and immediate; (d=1) is immediate.

Since (M-c_j\ge0), multiplying the ratio inequality by this deficit and summing yields
[
c_{i,N}\ge\frac{Np(i/N)-(d-1)M}{N-d+1}.
]
All coefficients are nonnegative for (N\ge(d-1)M/\lambda), and strictly positive for (N>(d-1)M/\lambda). The stated integer roundings and (M\le L(p)), (lambda\le M) give the claimed universal constant (C=1), including (d=1). The family (p(t)=1+\varepsilon t^d) has degree-(d) Bernstein coefficients (1,\ldots,1,1+\varepsilon), so its least weak and strict Bernstein degree is (d) and (d\lambda/(dL)=1/(1+\varepsilon)\to1). This proves sharpness.

No gap was found.

## 2. Optimal square-root arity exponent: ACCEPT, with a stronger explicit constant

The balanced-count construction is valid. I independently reconstructed the two sampling laws and collision moments, and sharpened the displayed range and constant.

Let (m) be the number of variables, (d) a positive multiple of (m), and
[
K=\left\lfloor\frac{\sqrt m}{49}\right\rfloor,quad N=Kd,quad A=N/m.
]
For (m\ge86436=294^2), (K\ge6), (A\in\mathbb N), and (d\ge m).

For counts (J=(J_1,\ldots,J_m)) with total (d), set
[
T=\frac md\sum_a(J_a-d/m)^2
=m-d+\frac{2m}{d}C,quad
C=\sum_{a<b}\mathbf1_{\{X_a=X_b\}}.
]
Under uniform multinomial sampling (B), collision indicators are pairwise uncorrelated, including overlapping pairs because the triple-match probability is (1/m^2). Hence
[
\mathbb E_BT=m-1,qquad\operatorname{Var}_B(T)\le2m.
]

Under balanced sampling without replacement (H), the population has (A) items of each colour. Put
[
p_2=\frac{A-1}{N-1},quad
p_3=\frac{(A-1)(A-2)}{(N-1)(N-2)}.
]
Then (p_3\le p_2^2), so overlapping collision indicators have nonpositive covariance. For disjoint pairs,
[
p_{22}=p_2\frac{(A-2)(A-3)+(m-1)A(A-1)}{(N-2)(N-3)}
]
and direct subtraction gives
[
p_{22}-p_2^2
=\frac{2p_2(N-A)}{(N-1)(N-2)(N-3)}
\le\frac{16}{mN^2}.
]
Counting the three overlapping and three disjoint pair-pairs per triple/quadruple gives
[
\operatorname{Var}_H(C)
\le\binom d2\frac1m+6\binom d4\frac{16}{mN^2}
\le\frac{d^2}{2m}+\frac{4d^4}{mN^2}.
]
Thus
[
\mathbb E_HT=(m-1)\frac{N-d}{N-1},qquad
\operatorname{Var}_H(T)\le2m+\frac{16m}{K^2}
\le\frac{22}{9}m
]
because (K\ge6).

The mean gap is
[
\Delta=\mathbb E_BT-\mathbb E_HT
=\frac{(m-1)(d-1)}{N-1}
\ge\frac{m}{4K}
\ge\frac{49}{4}\sqrt m.
]
Let (E=\{T\le(\mathbb E_BT+\mathbb E_HT)/2\}). Cantelli's one-sided inequality gives
[
\Pr_B(E)\le\frac{2m}{2m+\Delta^2/4}<\frac1{16},qquad
\Pr_H(E^c)\le\frac{(22/9)m}{(22/9)m+\Delta^2/4}<\frac1{16},
]
since (\Delta^2/4\ge(2401/64)m>(110/3)m=15(22/9)m), and also exceeds (30m=15(2m)).

Positivity holds on the whole simplex. For any multinomial probability vector (x), (Pr_x(E)) is maximized at the uniform vector: averaging two coordinates (x_a,x_b) preserves their sum and, conditional on the other counts and (J_a+J_b=k), makes (J_a\sim\operatorname{Bin}(k,r)). The event restricts (J_a) to a central interval ([l,k-l]). For (l\ge1), its probability has derivative
[
k\binom{k-1}{l-1}
[r^{l-1}(1-r)^{k-l}-r^{k-l}(1-r)^{l-1}],
]
nonnegative for (r\le1/2) and nonpositive for (r\ge1/2). Thus pair averaging cannot decrease the event probability. Iterating maximum/minimum pair averages converges to uniform, and continuity proves (Pr_x(E)\lePr_B(E)<1/16).

Set (c_j=1/2-\mathbf1_E(j)) and
[
P(x)=\sum_{|j|=d}\binom dj c_jx^j.
]
Then (L(P)=1/2) and (P(x)=1/2-\Pr_x(E)>7/16) throughout the simplex. The degree-(N) coefficient of (x_1^A\cdots x_m^A), normalized by its multinomial coefficient, is (mathbb E_Hc_J=1/2-\Pr_H(E)<-7/16). Hence no multiplier exponent at most (N-d) can make all coefficients positive: positivity at any smaller exponent would persist under further degree elevation, contradicting this negative coefficient. Therefore (pi(P)>N-d=(K-1)d).

As (\sqrt m/49\ge6), (K-1\ge\sqrt m/98), and so
[
\frac{\pi(P)\lambda(P)}{dL(P)}
>\frac78(K-1)\ge\frac{\sqrt m}{112}.
]
Thus, for all (m\ge86436) and (d\equiv0\pmod m), the construction gives the stronger explicit lower bound (\pi(P)\lambda(P)/(dL(P))>\sqrt m/112). This improves the candidate's displayed (m\ge160000), (7\sqrt m/1600) bound. All coefficient and probability correspondences are exact; the only estimates are the displayed variance and one-sided tail bounds.

No gap was found.

## Scope

Both pinned mathematical proofs are accepted. I did not review the separate asymptotic arity-constant refinements, and I have not established historical priority against literature beyond the source framing in the problem README. A second independent persistent-identity review and scoped novelty assessment remain necessary before promotion or counting.
