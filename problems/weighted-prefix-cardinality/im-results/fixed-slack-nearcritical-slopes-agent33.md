# Fixed-slack linear packing with finitely many near-critical slopes

Agent 33, 2026-12-14, #4203. Author-level theorem with explicit earlier author-level dependencies; independent review and external priority pending.

## Statement

Fix delta0>0, eta>0 and an integer t>=0. Let C be a finite UD binary dictionary of n mixed words, with p=2/3, mu(w)=p^{A(w)}(1-p)^{B(w)}, and

    1-sum_C mu(w) >= delta0,
    #{A(w)/|w| : w in C, |A(w)/|w|-p| <= eta} <= t.

Then C has an exact lengthwise weighted prefix replacement of size O_{delta0,eta,t}(n), with a simultaneous constant-cost pure-a marker of weight 2^N for every sufficiently long N>max|w|. The number of distinct slopes outside the fixed neighborhood of p is unrestricted. In particular every fixed-slack finite union of a bounded number of common slopes has linear cardinality, without any upper standardized-density restriction.

The new step is a **localized high-side moderate-deviation theorem**: a common high slope with positive standardized displacement large at the count scale can pack its entire late tail inside any prescribed fixed prefix subtree, using a count cutoff computed from the global source count. This allows different slopes to use disjoint lanes. The lower/central lane uses [mixed-rank count-scale packing](modular-multislope-linear-agent33.md), and the fixed-margin upper lane uses [A23 high-bias packing](all-high-bias-agent23.md). These dependencies are author-level, not independently verified here.

## 1. Localized tilted theorem

Fix a binary prefix v, of length at most a fixed h_v. Let N>=1 be a global count bound, L_p=log_2(N+2)/H_2(p). There are constants epsilon_1>0, R_0,B_1,C depending only on h_v such that the following holds uniformly for a common reduced mixed slope theta=r/d, d=r+s:

    0<Delta=theta-p<epsilon_1,
    Delta sqrt(L_p)>R_0.

Any finite UD common-slope subdictionary D of at most N distinct words, all of lengths j>=J=ceil(B_1/Delta^2), has an exact weighted prefix realization inside v of size <=C N. No p-slack assumption is needed on this tail. We can make J<=L_p/4 by the choice of R_0.

We prove this directly, adapting the [full common-slope theorem](all-common-slopes-linear-agent33.md). Split v into the short lane vb and the long-header lane va. Their fixed lengths and ranks are bounded by h_v+1. Write H=H_2(theta), H_min=H_2(3/4), L_theta=log_2(N+2)/H and

    ell=ceil(L_theta+(0.5 log_2(L_theta+2)+C_h)/H).

For theta in [p,3/4], uniform Stirling gives >=N distinct length-ell headers extending va with rank floor(theta*ell), for sufficiently large fixed C_h depending on h_v. Also 2^{H ell}<=C N sqrt(L_theta+2) and ell/L_theta tends to one uniformly. Each source word of length j>=ell extends such a header with exactly the remaining rank, an integer in [0,j-ell], and costs one leaf. Assign distinct headers to all long words.

Let f_j=n_j theta^{A_j}(1-theta)^{j-A_j}, A_j=theta*j, n_j the multiplicity at occupied j, W_j=n_j 2^{A_j}. The UD Kraft inequality at theta gives sum f_j<=1. Uniform centered atom cap f_j<=C_0/sqrt(j). For gamma=log(theta*(1-p)/(p*(1-theta))) we have 4.5 Delta<=gamma<=(16/3)Delta; the likelihood mu_theta/mu_p at depth j and rank a equals exp(j D(theta||p)+gamma(a-A_j)). Thus any exact W_j selection using ranks <=A_j-u has theta mass <=exp(-gamma u)f_j; ranks <=A_j+w have mass <=exp(gamma w)f_j. Reduced-slope arithmetic gives Delta*d=(r-2s)/3>=1/3.

Unlike the previous proof for an arbitrary already-used initial head, vb is entirely unused at the beginning. Its untrimmed descendants supply, at every sufficiently large j, theta-mass >=c a_*/sqrt(j) at EACH integer rank within 3 sqrt(j) of theta*j, where a_*=4^{-(h_v+1)} and c>0 absolute. Indeed the prefix probability is >=a_*, and the target suffix rank differs from its mean by at most 3 sqrt(j)+h_v+1<=4 sqrt(j) for sufficiently large j. Uniform local binomial bounds apply to j-|vb|>=j/2. This removes the initial change-of-measure and suppressed-stage requirements of the previous theorem.

At each short depth j use the free stock inside vb, with ranks in the full interval [a0,a0+j-h], h=|vb|, a0=A(vb). Initially it is the full untrimmed cylinder. Expand one step, reserve one token of each rank (skeleton), and select from the unreserved interval. Each strict interior rank has at least one extra token by expansion. The skeleton's theta mass <=(j+1)(3/4)^j. Consecutive dyadic denominations give exact selection whenever the interval has total integer weight >=W_j and its minimum rank is <=A_j; dividing by the smallest weight gives the usual exact descending greedy. The fixed rank offset a0 causes no change to the argument.

Choose alpha=H_min/8. Put T=ceil(B_2/Delta), where B_2 is a fixed large constant. At head depths J<=j<=ell-T set

    u_j=min(floor(sqrt(j)), floor(alpha*(ell-j))),
    I_j=[A_j-2u_j,A_j-u_j] intersect Z.

For the danger depths ell-T<j<ell set w=floor(1/Delta), I_j=[A_j,A_j+w] intersect Z. Choose constants B_3 large, B_1 sufficiently large compared with B_3 and h_v, B_2 sufficiently large compared with B_3. Then u_j>=B_3/Delta, all intervals lie in the strict interior of the stock support, and w<=sqrt(j). By choosing R_0 large, J<=L_p/4, T<=ell/4 and J<=ell-T, since Delta^2 L_p>R_0^2 and L_theta>=L_p.

We now establish the local stock induction, giving details because it is the crucial localization. Assume previous demands have been paid from their indicated windows. At any head depth the output theta mass is <=exp(-gamma u_j) f_j, with aggregate <=exp(-4B_3) over all head depths. At any danger depth the output theta mass is <=exp(16/3) C_0/sqrt(j). The number of occupied danger depths is <=3B_2+4 by Delta*d>=1/3.

Before any selection at j, the untrimmed descendants of vb have theta mass >=c a_* |I_j|/sqrt(j) in the target interval. Subtract previous selected leaves' descendant cylinders. If u_j>=sqrt(j)/10, this baseline is >=c a_*/10, while previous head removals have total theta mass <=exp(-4B_3). If u_j<sqrt(j)/10 or j is a danger depth, use the following sharper local estimates.

* For earlier k<=j/2, the maximum atom of the remaining suffix length j-k is <=C/sqrt(j). Thus the contribution from all such head removals to I_j is <=C exp(-4B_3)|I_j|/sqrt(j).
* For earlier capped head depths k>j/2, where u_k=floor(sqrt(k)), the earlier deficit from A_k is >=sqrt(k)-1, whereas the target deficit at j is <=sqrt(j)/5 (or is nonpositive). The required centered upward displacement is >=sqrt(j)/4 for large J. A suffix of length at most j has probability <=C/sqrt(j) at any such displaced atom: split into two halves, one has absolute centered deviation >=sqrt(j)/8; use Chebyshev on that half and the maximum atom on the other, giving C sqrt(j-k)/j. Bounded short suffix exceptions are absorbed. This gives the same local bound C exp(-4B_3)|I_j|/sqrt(j).
* For earlier uncapped head depths k>j/2, the individual theta removal is <=C exp(-c_1 Delta(ell-k))/sqrt(j), from the binomial cap and u_k=floor(alpha(ell-k)). The occupied lengths are spaced d and ell-k>=T. Their geometric sum is <=C_g exp(-c_1 B_2)/sqrt(j), without any suffix kernel.
* Earlier danger depths occur only when j is a danger depth; all are >j/2 and there are at most 3B_2+4. Their total theta removal is <=C_d/sqrt(j). Choose epsilon_1 small enough that w+1>=16 C_d/(c a_*).

The skeleton mass is negligible compared with c a_*/sqrt(j) for large B_1. Choose B_3 to make the old-head loss negligible relative to c a_*, B_2 for the geometric term, then epsilon_1 for the danger interval. Altogether actual eligible theta mass at every depth is >=(c a_*/2)|I_j|/sqrt(j). At head depths its p mass is at least exp(-jD(theta||p)) exp(gamma u_j) times this. Choose B_3 also so exp(4B_3)c a_*/2>=C_0. At danger depths the p/theta factor is >=exp(-jD(theta||p)-16/3), and choose epsilon_1 also so (c a_*/2)(w+1)>=C_0 exp(16/3). Thus each interval has p mass at least the source p demand exp(-jD(theta||p))f_j. Exact selection applies, preserving the skeleton and the very removal bounds used in the induction. All constants are uniform: fix h_v, compact atom constants; B_3, B_1, B_2, epsilon_1, then R_0.

Count: at head depth j the inflation is <=2^{2u_j}. For j>=ell/2 the exact cap n_j<=C 2^{H j}/sqrt(j)<=C'N 2^{-H(ell-j)} gives summable geometric cost because 2u_j<=2alpha(ell-j) and H-2alpha>=3 H_min/4. For j<ell/2, sum <=ell 2^{H ell/2+2sqrt(ell)}=O(N). Danger depths cost <=n_j; long header words cost one each. This proves the localized theorem. The result is deliberately expressed using N, not the tail count, because it allows the cutoff to be synchronized with a larger dictionary.

## 2. Reserve choice and avoidance of circular constants

Fix delta0, eta and t as in the statement. Without loss eta<=1/12 (restrict the neighborhood if necessary). First choose a fixed depth h_0 so p^{h_0}<=delta0/8 and full-tree p-mass at ranks <=3 there is <delta0/2. Realize the actual outside demands through h_0 by ordinary even descending greedy. As in the previous mixed-rank proof, the free rank support is contiguous from zero, and residual mass >=delta0 ensures some free rank >=4. Reserve one maximum-rank free node z. Removing it leaves contiguous free ranks with top >=2. Its cylinder has mass <=delta0/8.

Inside z allocate distinct equal-depth tags (fixed depth ceil(log_2(t+3))) for up to t moderate-high slope lanes, one aggregate fixed-high-margin lane, one compact long-word lane, and one marker lane. The tag suffix length and all resulting prefix lengths are bounded in terms of h_0,t only. Choose epsilon_1<=eta and R_0,B_1 from the localized theorem for this fixed prefix-length bound; decrease epsilon_1 if needed. This is possible uniformly over the actual z and tag choices. Choose cutoff K_hi large enough for A23's fixed positive margin theorem at theta>=p+epsilon_1 inside the designated aggregate high lane (also K_hi>h_0). The prefix depth bound is fixed, so the resulting constants depend only on delta0,eta,t.

Now set D=R_0. The mixed-rank low trimming at count scale needs errors very small compared with the positive Gaussian tail constant c_D. Importantly, the depth at which this trimming starts can be chosen **after** D. Choose a second fixed depth h_1>=h_0, large enough that C p^{h_1}<<c_D delta0. We do not change z or its tags. Pay outside demands from h_0+1 through h_1 by preserving one free node per rank and ordinary consecutive-denomination greedy. At each depth after reserving z, the residual outside mass is >=7delta0/8; skeleton mass <=2p^j is negligible. Thus the exact short realization exists, retaining the rank interval. This fixed head costs <=2^{h_1+1} leaves. Starting the fractional trimming comparison at h_1 rather than h_0 decouples all constants: the size of the high-lane prefixes never depends on D or h_1.

## 3. Partition and assemble for large n

Use N=n and L_p=log_2(n+2)/H_2(p); let W,H,ell be the central cutoff parameters of the earlier mixed-rank theorem (H=L_p-W, ell=L_p+W, rounded, W=O(sqrt(L_p log L_p))).

Assign each source word to exactly one of the following:

* High margin: theta>=p+epsilon_1 and length >=K_hi. Send all such words, with arbitrary many slopes, to the aggregate fixed-margin lane using A23. Their total cost is O(n).
* High moderate: 0<Delta=theta-p<epsilon_1 and Delta sqrt(L_p)>R_0. For each such slope, send its words of lengths >=ceil(B_1/Delta^2) to its own localized lane. There are at most t such slopes, by the neighborhood hypothesis. Each lane costs O(n), hence all cost O(t n)=O(n).
* Outside: all remaining words, including high-margin exceptions of length <K_hi and high-moderate exceptions of length <J_theta<=L_p/4.

For sufficiently large n, all exceptional high words assigned outside occur at j<=H. At every outside central depth H<j<ell, all remaining source ranks are <=pj+2D sqrt(L_p)+1 (since j/L_p tends to one), and every long outside word has slope <=p+D/sqrt(L_p) and <p+epsilon_1. All outside demands together have deficit >=delta0, since removing other demands increases the gap.

It remains to verify the central band mass condition. Slopes theta<=p-eta may be arbitrarily numerous: their total band mass is <=O(W) exp(-c eta^2 L_p) by summing the full-tree p binomial lower tail at each band depth. All other outside central slopes lie in [p-eta,p+eta], at most t. For each such slope use the earlier exact common-slope return-pair estimate (or, for large reduced denominator d>W, at most four occupied grades with central atom bound C/sqrt(L_p)). Its band mass is <=C/log L_p uniformly. Thus total band mass is o(delta0) for fixed t. This supplies the epsilon_D delta_H condition, delta_H>=delta0, of mixed-rank count-scale packing.

Apply that packing argument starting at h_1 with the actual outside stock constructed in Section 2. The protected cylinder is z at depth h_0, not h_1; the proof only needs that it has remained unused outside and mu(z)<=delta0/8, and that at h_1 the free outside rank interval starts at zero and ends at h_1-O(h_0). In (6) of the mixed-rank proof, the outside total at H is >=(7/8)delta_H, while the error sum starts at h_1 and is <=L_p^(-7)+C p^{h_1}, as required. Thus upper-tail stock is sufficient. All early ranks are permitted, the outside central band has no inflation, and long compact words (theta>=1/3) are put in distinct exact-rank length-ell headers inside the designated compact long-word tag. The other long outside words have theta<1/3 and use the exact low-density threshold rule. This gives outside cost O(n). The high and compact lanes are in disjoint fixed tags inside z, and all outside leaves avoid z, so the union is literally prefix-free and pays every lengthwise weight exactly. No assumption on the number of occupied lengths was used.

## 4. Bounded n and marker

For n below the fixed large-n threshold, the number of words is bounded independently of their lengths. Keep the same fixed z and the tags. Send all theta>=p+epsilon_1 words of length >=K_hi to the high-margin lane. Choose a fixed cutoff ell_* large enough (>=K_hi,h_0) that for every slope in [1/3,p+epsilon_1] there are at least the bounded n mixed headers of length ell_* and rank floor(theta ell_*) in the compact lane. Uniform Stirling on this fixed compact interval ensures existence. Pay all other words of length <ell_* by the even outside skeleton (uniform deficit), compact long words by exact header extension, and low-density long words outside by the threshold ceil(j/3), whose excluded mass is exponentially small for large j. Cost is a fixed constant plus O(n), hence O(n) for n>=1. No moderate-deviation lane is needed for bounded n.

The marker tag prefix v_m is entirely unused. Let d_m be its number of b's. For N'>max|w| with N'-|v_m|>=max(1,2^{d_m+1}-2), choose its all-a continuation and 2^{d_m+1}-2 distinct continuations having exactly one b. Their equal-length weights sum to 2^{N'-d_m}+(2^{d_m+1}-2)2^{N'-d_m-1}=2^{N'}, and their count 2^{d_m+1}-1 is constant. Distinct tags and the outside reserve guarantee no prefix conflicts. This completes the statement.

## Evidence and limits

[LocalTilt33.lean](../sims/LocalTilt33.lean) checks six declarations under Lean 4.36.0-rc2 with standard axioms only: rank offset, exact division, head and danger interval bounds, tag separation, fixed reserve gap. [local_tilt33.py](../sims/local_tilt33.py) checks 1,059,461 exact shifted-rank convolution cells with nonzero fixed prefix ranks, 1,077 nonzero head and 219 danger selections, 250 literal lane assemblies with 21,065 incomparable-pair checks, and 250 marker profiles. The finite profiles are chosen within eligibility capacities; uniform feasibility is proved by the analytic tilted induction, not inferred from these tests.

This extends the previous fixed-slack, bounded-upper-score multislope corollary to arbitrary slopes outside a fixed neighborhood and all positive moderate deviations within it. The fixed-slack hypothesis and near-critical slope-count hypothesis are substantive. Neither arbitrary shrinking slack nor arbitrarily many near-critical slopes are settled. The original unrestricted conjecture remains open and no original count is incremented.
