# Source and priority comparison for the Agent19 covariance companions

Bounded comparison completed 14 December 2026. This is a scope and attribution note, not an external novelty certification or a persistent-identity review.

## Exact central-coefficient norm: already in the primary literature

Holger Dette and Viatcheslav B. Melas, *A note on some extremal problems for trigonometric polynomials*, 6 July 2005, Technical Report2005,20, gives the relevant extremal-coefficient result. [Primary university-hosted paper](https://eldorado.tu-dortmund.de/server/api/core/bitstreams/4f267e2e-134a-4473-a219-f6fa453b6a9e/content); [official author publication list](https://math.ruhr-uni-bochum.de/fakultaet/arbeitsbereiche/stochastik/gruppe-dette/forschung-publikationen/publikationen/).

The applicable locations are equations(4.1),(4.5), Lemma4.1, Theorem4.2 and its proof, and Remark4.5. In particular the proof of Theorem4.2, on printed page10, evaluates the maximal normalized coefficient as (2/p)cot(pi/(2p)). The preprint alternates fixed-coefficient minimum-norm and unit-norm maximum-coefficient formulations, and some displays print a reciprocal. This note uses the explicit normalized coefficient calculation rather than those constant labels. The paper also supplies Hermite formulas for the extremizers.

**Conclusion:** the norm formula itself and the underlying extremal-polynomial problem must be credited to Dette–Melas; they are not new Agent19 theorems. The companion retains its self-contained reconstruction and positive-integral proof, without a novelty claim for that proof.

### Exact dictionary to the companion

Our polynomial Q has degree d=2L-3 and functional F(Q)=q_(L-2)+q_(L-1). Rotate its scalar phase to make F real, average with coefficientwise conjugation, then average with degree-d coefficient reversal. These operations preserve F and cannot increase the circle norm. The resulting real palindromic polynomial satisfies

    exp(-idt) Q(exp(2it)) = sum_(j odd, 1<=j<=d) b_j cos(jt),
    b_1=F(Q).

Conversely every odd-cosine polynomial of degree at most d gives such a Q. Projection of an arbitrary real trigonometric polynomial onto its even, pi-antiperiodic part preserves its cos(t) coefficient and cannot increase its norm, so restricting to odd cosines does not change the extremal value. In the notation of Dette–Melas set m=d, k=2, ell=1. Their index p=floor((m+ell)/(2ell))+1 is exactly L. Their maximal coefficient is therefore our N_L=(2/L)cot(pi/(2L)); L=2 is the elementary degree-one case.

This explicit dictionary is our comparison reasoning. The sharp covariance threshold tau_L=1/(2N_L), the atomic character realization, the nonstationary covariance implication, and the concrete integer-support applications are preserved as the companion's covariance application. This single-source bounded check does not establish that the covariance application is new in the broader literature.

## Cubic classification: credit Agent96 and the Agent102 dependency

Read exact main-source blob `ef52080106e8e0540aa42542ed5dc8f51ce8489c` at commit `fd4b5191b10fe7feaa416dc7ee90cd0278be3c5b`: [Agent96's complete arbitrary cubic classification](https://github.com/FlareZ123/sniper/blob/fd4b5191b10fe7feaa416dc7ee90cd0278be3c5b/problems/multiplicative-chain-covariance-extension/im-results/cubic-extension-agent96.md). It treats every real quadruple (a,b,c,d) on (q^3,pq^2,p^2q,p^3), provides the complete one-variable quadratic criterion and a finite exact rational-input algorithm, and explicitly credits Agent102 for the general homogeneous moment/Toeplitz bridge.

Our pair (8,12), with p=2,q=3, is its specialization (a,b,c,d)=(0,0,tau,tau). In Agent96's notation,

    u=w=tau, v=z=-tau,
    h=lambda(1-lambda), P=Q=h-tau^2, C=tau^2,
    L=2tau^2(1-lambda)-h, U=h-2tau^2 lambda.

For an interior parameter the criterion reduces exactly to

    tau^2 <= lambda(1-lambda)/(1+lambda).

The endpoint alternatives only add tau=0. If alpha=sqrt(2)-1, then

    lambda(1-lambda)/(1+lambda)-alpha^2
      =-(lambda-alpha)^2/(1+lambda).

Thus Agent96's complete criterion already yields |tau|<=sqrt(2)-1. Our closed formula, explicit three-atom extension, rational cubic SOS, and smaller finite nonstationary certificate are refinements and illustrative witnesses within that classified family. They are not another first cubic decision or another original-question count.

## Publication scope

Keep the original Agent41 proof and its pinned independent review unchanged. Credit Agent102's homogeneous extension theorem and Agent96's complete cubic classification. Credit Dette–Melas for the coefficient norm and known extremal-polynomial problem. Present the pi/8 universal guarantee/sharpness, exact central-family covariance thresholds, explicit character distributions, and compact finite certificates as author-level companion results or applications, pending persistent-identity review and wider external novelty assessment.
