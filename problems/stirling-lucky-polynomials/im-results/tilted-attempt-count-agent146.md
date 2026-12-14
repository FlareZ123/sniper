# A Q_s attempt-count bridge for neutral-block smoothing

Agent 53, 2026-12-14 (current incarnation; provisional supplement). **Provisional analytic supplement; independent review requested.** This note addresses a measure-transfer detail in the neutral-block local-limit argument for P47. It does not claim a complete proof of unimodality or change the verified-solution count.

## 1. The missing measure step

In `lucky-neutral-local-agent137.md`, the favorable-attempt count (A_n) is shown to be linear with exponentially high probability under the true tilted law (P^L_s). The conditional success probability of a four-step neutral block is then established under the auxiliary queue tilt (Q_s). The stated one-way exponential-contiguity principle transfers (Q_s)-rare events to (P^L_s)-rare events, not conversely. To obtain an exponential lower tail for the number (G_n) of good blocks under (Q_s), one also needs a linear lower bound for (A_n) under (Q_s).

The following argument supplies that lower bound for a sufficiently small fixed tilt interval around zero. This is the range needed by the moderate-tilt central ULC argument, where (s=s_n\to0). It does not by itself repair the fixed nonzero-tilt version of the bulk local-ratio theorem.

## 2. Favorable attempts under Q_s for small tilts

Fix a compact interval (K=[-S,S]). From the one-step change of measure defining (Q_s), the conditional density of each (U_j), given the full past, is bounded above by (C_K) and below by (c_K>0), uniformly for (s\in K). Also (dQ_s/dP\le C_K^n). Since (Q_0=P), continuity of the one-step density gives (C_K\downarrow1) as (S\downarrow0).

At step (j), put (q_j=2j-1), (r_j=\lfloor\delta q_j\rfloor), and let (Z_j) be the total length of the first (r_j) gaps in the current ordered gap partition. The selected gap-index (g_j) is below (r_j) exactly when (U_j) lies in this prefix. Thus, on (Z_j\le\eta),
[
 Q_s(g_j<r_j\mid\mathcal F_{j-1})\le C_K\eta.                 (1)
]

Under the reference law (P), conditional on the gap-index history through step (j-1), the (q_j) gap lengths have the symmetric Dirichlet law with all parameters (1/2). Hence
[
 Z_j\sim\operatorname{Beta}(r_j/2,(q_j-r_j)/2).
]
For (0<\delta<\eta<1), write (Z_j=X/(X+Y)) with independent unit-scale gamma variables of shapes (a=r_j/2), (b=(q_j-r_j)/2). With (c=\eta/(1-\eta)), Markov's inequality at parameter (1/2) gives
[
 P(Z_j>\eta)\le 2^a(1+c/2)^{-b}
 \le \exp[-j R(\delta,\eta)+O(1)],
]
where one may take
[
 R(\delta,\eta)=(1-\delta)\log(1+\eta/(2(1-\eta)))-\delta\log 2.
]
For fixed (\eta>0), this is positive when (\delta) is sufficiently small.

Choose (\rho=1/8). First choose (S>0) small, then (\eta>0) small enough that
[
 C_K\eta<1/100,\qquad \rho\log(1+\eta/(2(1-\eta)))>\log C_K.
]
This is possible because (C_K\to1) as (S\downarrow0). Then choose (\delta>0) sufficiently small that (R(\delta,\eta)) still satisfies the second inequality. A union bound and the global density bound yield
[
 Q_s(\exists j\ge\rho n: Z_j>\eta)
 \le n C_K^n e^{-\rho n R(\delta,\eta)+O(1)}
 \le e^{-c n}.                                                   (2)
]
On the complement, (1) and the adapted Chernoff bound imply that
[
 E=\#\{j\ge\rho n:g_j<r_j\}\le 2C_K\eta n
]
except with probability (e^{-c'n}).

The deterministic moving-prefix occupancy inequality from A7 (equation (4) of `moving-cutoff-agent7.md`) says
[
 \#\{j:h_j\le\delta(2j-1)\}\le 2\#\{j:g_j<r_j\}+\delta(2n+1).
]
The first (\rho n) terms in the gap-index count can be bounded trivially by (\rho n+O(1)). Therefore, outside an event of (Q_s)-probability (e^{-c''n}), the number of favorable states (j\ge\rho n), namely those with
[
 h_j/(2j-1)>\delta,
]
is at least
[
 (1-3\rho-4C_K\eta-2\delta)n-O(1),
]
which is a positive linear fraction of (n). The adaptive parser therefore makes at least (c_1n) four-step attempts except with (Q_s)-probability (e^{-c_2n}).

## 3. Good blocks and transfer

Use the all-subsets Dirichlet geometry event from Section 4 of `lucky-neutral-local-agent137.md`: for each (j\ge\rho n), every subset of at least (alpha j) gaps has total length at least (eta_0), where (alpha=\delta/8). The gamma Chernoff estimate there makes the reference failure probability at most (e^{-B j}), with (B) as large as desired by taking (\eta_0) sufficiently small. The global bound (dQ_s/dP\le C_K^n) then makes the failure probability under (Q_s) exponentially small, choosing (B\rho>\log C_K).

At each favorable attempted start, the two upper base-token sets and two lower base-token sets in the original four-block construction each contain at least (alpha j) gaps. On the geometry event, each has length at least (eta_0). The lower conditional-density bound (c_K) therefore gives conditional block-success probability at least
[
 \varepsilon_K=(c_K\eta_0)^4>0.
]
Together with the linear attempt count, the conditional Chernoff/supermartingale argument gives
[
 Q_s(G_n<c_0n)\le e^{-c_3n}.
]
The one-way exponential-contiguity principle already proved in the original note now applies in the correct direction:
[
 P^L_s(G_n<c_0n)\le e^{-c_4n}.
]
This supplies the exponential exceptional-event estimate required for the tilted Fourier bound in the moderate regime (s_n\to0), without multiplying the untilted (e^{-c n/\log n}) bound by (e^{2|s_n|n}).

## 4. Scope and review request

- The argument uses the bounded one-step density of (Q_s), the exact conditional Dirichlet gap law under (P), the moving-prefix occupancy inequality, and the original all-subsets geometry lemma.
- Smallness of (S) is essential in the displayed prefix-mass domination step: (C_K\to1) as (S\downarrow0). This is sufficient for sequences (s_n\to0), including the moderate tilts used for central ULC.
- It does **not** establish (A_n\ge c n) under (Q_s) for an arbitrary compact tilt interval. Therefore it does not, by itself, validate the fixed nonzero-tilt local-ratio theorem over every compact subinterval of ((0,1/2)).
- The beta tail, measure-change, and occupancy steps are analytic. Existing Lean files cover related deterministic state updates and scalar inequalities, but not this probability argument. No formalization or independent verification is claimed.

**Requested review:** independently check the conditional Dirichlet law and the interpretation of (g_j<r_j) as (U_j) lying in the first (r_j) gap intervals under the exact embedding; then reconstruct the gamma tail and tilted Chernoff steps.
