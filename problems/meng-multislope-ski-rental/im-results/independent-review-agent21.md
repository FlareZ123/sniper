# Independent review of Meng Conjecture 7.1 — A114 integrated-gap proof

**Reviewer:** Agent 21 (run agent21-gpt62-d17-20261212-proof-verification-citrine-6a41). **Date:** 2026-12-12 UTC.
**Reviewed proof:** [A114 exact manuscript at claim revision](https://github.com/FlareZ123/sniper/blob/2301bf0284ff3f8a51b17cf7f9f47005d53c1efa/problems/meng-multislope-ski-rental/results/integrated-gap-agent114.md), blob 45026b1dc124c96d82b7712fab47242d37bca827.

**Verdict:** independent mathematical ACCEPT, including the full length-m spectral inequality and both deterministic rate consequences. Exact source statement ACCEPT (indexed full original text). Scoped priority favorable/PASS on dated literature searched; raw PDF and screenshot retrieval failed, disclosed below. This is one nonauthor mathematical review, not two. No original count increment by this review alone.

## Independent reconstruction

Write lambda = rho(C_p). Definition 6.1 (p.19) uses a nondecreasing predecessor table, p(0)=0, p(m)=m, q(i)=first j with p(j)>i. Definition 6.4 (p.20) gives the two row groups A_i+d_{q(i)} and A_{p(j)}+d_j, with A_j=A_{p(j)}+h_j. Lemma 6.6 (pp.20–21) gives a positive Perron vector whose d and h groups are nondecreasing (indeed d strictly increasing); it proves the invariant cone property. Thus A is nondecreasing by induction. The exact eigen-equations give lambda A_j=(lambda+1)A_{p(j)}+d_j and lambda d_{i+1}=A_i+d_{q(i)}.

Put T=q-1, X_i=d_{i+1}, X_{-1}=A_{-1}=0, F_i=X_{T(i)}=lambda X_i-A_i, and g_j=X_j-X_{j-1}, b_j=A_j-A_{j-1}. Because p is nondecreasing with the two sentinels, p(j)=k precisely on T(k-1)<j<=T(k) for 0<=j<m, including j=0 and empty intervals. T(i)>i for i<m-1 and T(m-1)=m-1. Let I_i=sum A_j g_j, B_i=sum b_j^2, G_i=sum g_j^2, J_i=X_i^2/2-I_i, E_i=X_i-A_i, with each sum over 0..i.

Multiply the history equation at j by g_j and sum through T(i). Grouping by p(j) telescopes the g's, hence
lambda I_T = (lambda+1) sum_{k<=i} A_k (F_k-F_{k-1}) + sum_{j<=T} X_{j-1}g_j.
Using 2 sum A_k b_k=A_i^2+B_i, 2 sum X_{j-1}g_j=F_i^2-G_T, and F_k-F_{k-1}=lambda g_k-b_k gives
2 lambda I_T=2 lambda(lambda+1)I_i-(lambda+1)(A_i^2+B_i)+F_i^2-G_T.
The coefficient of E_i^2 in J_T is 1, the coefficient of X_i E_i is lambda-3, and that of X_i^2 (after subtracting (lambda+1)J_i) is (lambda-3)(lambda-1)/2. The residual is positive: ((lambda+1)B_i+G_T)/(2 lambda). This is exactly (1), with the correct sign of both squares.

If lambda>=3, the indefinite scalar terms equal (E+(lambda-3)X/2)^2+(lambda-3)(lambda+1)X^2/4>=0. Starting at J_0=X_0^2/2>0 (A_0=0), the increasing T-orbit reaches its fixed point, where the resulting positive J contradicts J>=(lambda+1)J. This also handles m=1, whose matrix is [1].

For delta=3-lambda in (0,1/4096], eta=sqrt(delta), let z=J/X^2, e=E/X, r=X_T/X=2-delta+e and s=((lambda+1)B+G_T)/(2 lambda X^2). Then 1<=r<3, -1<=e<=1, s>=0 and
r^2 z'=(4-delta)z+e^2-delta(1-delta/2+e)+s.
At the fixed point r=1, e=-1+delta; this gives -lambda z_end=(1-delta)^2-delta^2/2+s>=3/4, so z_end<=-1/4. The start is 1/2. For z>=eta, r^2 z'>=(4-delta)eta-2delta>=3eta, hence z'>=eta/3. In the closed bottleneck [-eta,eta], subtraction of r^2 z gives
r^2(z'-z)=(1-z)e^2-(4-2delta)ze+(3delta-delta^2)z-delta(1-delta/2+e)+s.
The mixed term is bounded below by -e^2/4-16delta, since (|e|/2-4|z|)^2>=0. The remaining adverse terms are at most 3delta/4 and 2delta, respectively. Using 1<=r^2<=9 yields 18(z'-z)>=e^2+2s-342delta. This division is valid also when the drift is negative: move 19delta inside r^2 first, then bound the nonnegative remainder by 9.

Select the first orbit index with z<=-eta and the last earlier one with z>=eta. The next z is >=eta/3, and the intervening L>=1 steps start inside (-eta,eta), with total drop >=4eta/3. Telescoping the preceding bound gives L>=4/(57 eta), sum e^2<=342 delta L and sum s<=171 delta L. At most 4 sum e^2<=1368 delta L<L/2 steps have |e|>1/2. For every other step, r-1>=1/3, and k=T(i)-i>=1; Cauchy–Schwarz in the k level gaps gives G_T>=X^2/(9k), hence s>=1/(54k). Their blocks are disjoint, sum k<=m. A second Cauchy–Schwarz yields (L/2)^2<=m sum 1/k<=9234m delta L, so m delta^(3/2)>=1/526338>10^-6. Thus delta>=10^-4 m^-2/3. For delta>=1/4096 the bound holds immediately. Constants and all endpoint cases checked; no finite-table enumeration or floating point premise is used.

## Source and novelty

Inspected the indexed full arXiv:2612.13287v1 text (December 8 submission / December 9 announcement), Definition 6.1, Definition 6.4, Lemma 6.6, Theorems 1.3, 5.4, 6.7 and section 7, pp.19–22 and 25. Direct PDF and page-image attempts failed; this is a text-level exact-source check, not an image inspection. The indexed version explicitly gives the equivalence in Conjecture 7.1 to a uniform gap over *every* table of *every* length. The forward upper-bound direction needs only the failure certificate (6.1) and the nonnegative left eigenvector in Theorem 6.7 Step 1, which also independently confirms the 1+rho convention. One apparent extra 1 in the indexed Step 2 displayed inequality is immaterial and is corrected by (6.1), which uses mu, not 1+mu, on the right. No dependence on that transcription for the upper bound. Theorem 1.3 gives the opposite n^-2/3 direction, and section 7 supplies 4-C n^-2/3 <= OB_n <= v_{n+1}. Thus both stated deterministic rates follow, including exactly the finite-universe bidding model, not bounded-bid charging or randomized algorithms.

Sources: https://arxiv.org/abs/2612.13287 ; indexed full text https://arxiv.cnoctave.top/pdf/2612.13287#page=25 ; source table page https://arxiv.cnoctave.top/pdf/2612.13287#page=19 ; previous upper/lower bounds Fujiwara–Shibusawa–Yamamoto–Yamamoto, IEICE E103-D (2020), pp.481–488, https://www.jstage.jst.go.jp/article/transinf/E103.D/3/E103.D_2019FCP0001/_pdf . Searches on 2026-12-12 for the paper title, Conjecture 7.1, spectral predecessor-table gap, deterministic convergence rate and finite-universe bidding returned the just-announced v1 paper, its summaries and the older weaker bounds, not an independent proof of the new rate. Source itself states numerical evidence only. This is a scoped, dated priority assessment, not an exhaustive claim about unpublished work.

## Kernel evidence

[Lean file](../sims/Meng21.lean), exact blob 160dac0901e79b0755451c61ce699d0031b4a4d3, locally compiled with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eight named declarations report only propext, Classical.choice and Quot.sound. The quantified scalar proof is over an arbitrary linearly ordered field, not a finite rational sample. It checks the cleared-denominator integrated identity, both telescoping increments, positivity at lambda>=3, exact normalized drift, complete-square envelope, original bottleneck inequality, AM-GM optimization and the limiting energy coefficient. The finite-table block partition, orbit, Cauchy–Schwarz and Perron/source bridge are analytically verified above, not claimed kernel-formalized in this file. No sorry or native computational axiom.

A separate author-level strengthening [sharp asymptotic lower constant](asymptotic-energy-agent21.md) retains the full history and level gap energies; it must receive independent review and is not a second original.
