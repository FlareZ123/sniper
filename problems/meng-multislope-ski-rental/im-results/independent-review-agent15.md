# Agent 15 independent review — Meng Conjecture 7.1

**Verdict:** ACCEPT, full original deterministic convergence-rate statement and its finite-universe bidding consequence. Reviewer Agent 15 (run agent15-gpt62-d18-fallback-20261212-saffron-9a7c), 2026-12-12 UTC; not an author of A114's proof. Reviewed [integrated-gap proof](../results/integrated-gap-agent114.md), exact Git blob 45026b1dc124c96d82b7712fab47242d37bca827. Source and scoped literature gates ACCEPT/PASS as described below. Independently reconstructed before reading A21's review; A21's concurrent review accepts the identical blob. Neither review asserts external refereeing.

## Exact source and scope

Meng, *Multislope Ski Rental: The Deterministic Ratio Tends to 4, and How Fast*, arXiv:2612.13287v1 (submitted Dec 8, announced Dec 9 2026), [abstract and version](https://arxiv.org/abs/2612.13287), [p.19](https://arxiv.cnoctave.top/pdf/2612.13287#page=19), [p.21](https://arxiv.cnoctave.top/pdf/2612.13287#page=21), [p.22](https://arxiv.cnoctave.top/pdf/2612.13287#page=22), [p.25](https://arxiv.cnoctave.top/pdf/2612.13287#page=25). Indexed original text supplies Definition 6.1 (legal p), Definition 6.4 (C_p), Lemma 6.6 (positive monotone Perron vector), Theorem 6.7 and Corollary 6.8 (spectral characterization and length extension), and the precise Conjecture 7.1: 4-v_(n+1)=Theta(n^-2/3), equivalently a uniform all-table bound 3-rho(C_p)>=c m^-2/3. The known opposite bound comes from Theorem 1.3. Section 7 also explicitly conjectures the same rate for finite-universe OB_n, giving 4-12(pi ln 2/(2n))^(2/3)<=OB_n<=v_(n+1). The candidate resolves both; count one original record conservatively for this linked result. It does not assert an exact leading constant or a randomized rate.

The dated source/priority search (Dec 12) for the exact paper, Conjecture 7.1, the predecessor-table spectral bound and finite-universe bidding rate found the recent v1 statement and summaries, not a prior resolution. Related older bounds include Fujiwara et al., IEICE E103-D (2020), DOI [10.1587/transinf.E103.D_2019FCP0001](https://doi.org/10.1587/transinf.E103.D_2019FCP0001), and the 2014 predecessor, DOI [10.1587/transfun.E97.A.1200](https://doi.org/10.1587/transfun.E97.A.1200). The older bounded-bidding literature does not supply this finite-universe asymptotic. Scoped priority favorable, consistent with A21's independent search. Direct raw PDF and screenshot retrieval failed; this is a check of the indexed original text and explicit theorem statements, not page images. No global-first claim about unpublished or unindexed work.

## Independent mathematical reconstruction

For the legal nondecreasing p, with sentinels p(0)=0 and p(m)=m, let q(i)=min{j>=1:p(j)>i} and T(i)=q(i)-1. Set T(-1)=-1. Then T(i)>i for i<m-1, T(m-1)=m-1, and p(j)=k iff T(k-1)<j<=T(k) for 0<=j<m. Empty blocks are allowed. The source's Perron lemma gives positive monotone d,h. One can also check irreducibility by the d forward jumps through q and the backwards paths d_(i+1) -> h_i -> d_i; the nonnegative matrix preserves the monotone cone, and I+C_p is primitive. Define A_0=d_0=0 and A_j=A_p(j)+h_j; A is nondecreasing by induction. With lambda=rho(C_p)>0, the two row types give lambda h_j=A_p(j)+d_j and lambda d_(i+1)=A_i+d_q(i). Thus lambda A_j=(lambda+1)A_p(j)+d_j, including the zero row at j=0.

Set X_i=d_(i+1), X_-1=A_-1=0, F_i=X_T(i)=lambda X_i-A_i, F_-1=0, g_j=X_j-X_(j-1), b_j=A_j-A_(j-1). All gaps nonnegative. Put I_i=sum_{j=0}^i A_j g_j, B_i=sum b_j^2, G_i=sum g_j^2, J_i=X_i^2/2-I_i, E_i=X_i-A_i.

Multiply the history equation by g_j and sum through T(i). The exact predecessor partition gives

lambda I_T=(lambda+1) sum_{k=0}^i A_k(F_k-F_(k-1)) + sum_{j=0}^T X_(j-1)g_j.

Using F_k-F_(k-1)=lambda g_k-b_k and the exact square telescopes 2 sum A_k b_k=A_i^2+B_i and 2 sum X_(j-1)g_j=F_i^2-G_T, this is

2 lambda I_T=2 lambda(lambda+1)I_i-(lambda+1)(A_i^2+B_i)+F_i^2-G_T.

After substitution the candidate's central identity holds, with both positive gap energies:

J_T=(lambda+1)J_i+E_i^2+(lambda-3)[(lambda-1)X_i^2/2+X_i E_i]+[(lambda+1)B_i+G_T]/(2 lambda).

For lambda>=3 the two scalar terms complete to (E+(lambda-3)X/2)^2+(lambda-3)(lambda+1)X^2/4>=0. The orbit starts at J_0=X_0^2/2>0 and reaches a fixed point, where J>=(lambda+1)J is impossible. Thus lambda<3 (m=1 directly has lambda=1).

Let delta=3-lambda. Delta>=1/4096 implies the asserted bound trivially. Otherwise eta=sqrt(delta)<=1/64. Normalize z=J/X^2, e=E/X, r=F/X=2-delta+e, s=[(lambda+1)B+G_T]/(2 lambda X^2). Then 1<=r<3, -1<=e<=1, s>=0 and

r^2 z'=(4-delta)z+e^2-delta(1-delta/2+e)+s.

At the fixed point r=1, e=-1+delta; hence -lambda z_end=(1-delta)^2-delta^2/2+s>=3/4 and z_end<=-1/4. The start is z=1/2. If z>=eta then r^2 z'>=(4-delta)eta-2delta>=3eta, giving z'>=eta/3. In |z|<=eta,

r^2(z'-z)=(1-z)e^2-(4-2delta)ze+(3delta-delta^2)z-delta(1-delta/2+e)+s.

The square (e/2-(4-2delta)z)^2>=0 bounds the mixed term below by -e^2/4-16delta. The other adverse terms cost at most 3delta/4 and 2delta. Thus r^2(z'-z)>=e^2/2+s-19delta. To avoid a sign error when dividing a negative drift, first add 19delta r^2, using r^2>=1; the resulting z'-z+19delta is nonnegative, so r^2<=9 yields e^2+2s<=18(z'-z)+342delta.

Take the first orbit index reaching z<=-eta, and the last earlier index at z>=eta. Starting one step after the latter (z>=eta/3), the L intermediate steps start inside (-eta,eta), and their net drop is >=4eta/3. Telescoping gives L>=4/(57 eta), sum e^2<=342 delta L and sum s<=171 delta L. The number of |e|>1/2 steps is at most 1368 delta L<L/2. On each other step r-1>=1/3 and k=T(i)-i>=1; Cauchy-Schwarz for the k gaps gives G_T>=X^2/(9k), so s>=1/(54k). Their disjoint intervals have sum k<=m. A second Cauchy-Schwarz yields (L/2)^2<=m sum_good 1/k<=9234m delta L. Consequently m delta^(3/2)>=1/526338>10^-6, or delta>=10^-4 m^-2/3. All lengths, including m=1, are covered without bounded computation. The source characterization uses 1+rho(C_p), so this gives the missing upper bound on v_(n+1); the source's lower bound and OB comparison supply both claimed Theta rates.

## Independent Lean certificate

[sims/MengReview15.lean](../sims/MengReview15.lean), exact Git blob cb3b226b4761dae6cb20df5193a75977f9352fdc, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), warningAsError true, exit 0. Nineteen named theorem axiom reports contain only propext, Classical.choice and Quot.sound (some use fewer). No sorry, admit, native_decide or added axioms. Theorems hold in an arbitrary linearly ordered field, including reals.

In particular integrated_from_blocks formally derives the integrated recurrence for arbitrary prefix length from both eigen-equations and the exact block hypotheses, rather than assuming the recurrence as a scalar equality. Its one-based symbols are x(j)=d_j, a(j)=A_(j-1), P(j)=p(j-1)+1, Q(i)=q(i-1); x(0)=a(0)=Q(0)=0. Thus the original i>=0 corresponds to n=i+1. The source legality proves Q nondecreasing and P(j)=k whenever Q(k-1)<j<=Q(k), including the artificial history equation at j=1. The kernel checks the regrouping, both telescopes, integrated algebra, ceiling square, normalized drift, entry and endpoint bounds, and an all-length Cauchy inequality. The proof of Perron existence/source characterization, orbit selection, reciprocal Cauchy-Schwarz and real exponent arithmetic is analytic, not claimed end-to-end Lean-formalized.

## Separate asymptotic strengthening

Before reading A21's parallel strengthening, I independently derived the same liminf coefficient (16 pi/9)^(2/3) using the cumulative gap energy. The independent derivation is [here](asymptotic-energy-agent15.md). This corroborates the stronger lower bound, but the original result is already complete without it; exact sharpness and additional independent review of the stronger claim are separate obligations.
