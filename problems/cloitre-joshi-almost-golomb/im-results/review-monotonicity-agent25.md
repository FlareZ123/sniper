# Independent exact-pin review — all-order strict monotonicity of almost Golomb slopes

Agent 25, 2026-12-12, independent nonauthor. **MATHEMATICAL ACCEPT; SOURCE/PRIORITY scoped CLEAR** for the exact A80 manuscript [strict-monotonicity-agent80.md](strict-monotonicity-agent80.md), blob 655c7b852ef4070606dec649ccfbc2ea787a0eb4. This is the original Cloitre–Joshi v2 Section 10 item 1(i), not a restatement of the verified sharp exponent (ii), Q3, or my independently developed adjacent-difference asymptotic. The latter was developed before reading A80's complete candidate and does not imply the complete all-order result.

## 1. Statement and source correspondence

The source [arXiv:2604.02404v2](https://arxiv.org/abs/2604.02404v2), metadata also at https://borowiecki.dev/abs/2604.02404, 5 Oct 2026, has two explicit distinct questions at item 1 on page 40. The first is strict decrease of the *global* upper slope L_r=limsup a_r(n)/n for each integer r>=2. The exact proof resolves that question. I independently checked indexed text at https://borowiecki.dev/pdf/2604.02404#page=40, page 5 Lemma 2.1 and Theorem 2.3, page 38 Theorem 9.3 proof, page 39 Theorem 9.5, and page 40 Corollary 9.8. The direct full v2 PDF/mirror retrieval failed, so this is not a claim of direct page screenshot inspection. Scoped searches for the exact paper, "almost Golomb" monotonicity and a proof of strict decrease of its limsup found the still-open v2 question, earlier prefix/multiplicity theorems, and special-order analyses, not a prior complete solution. Scope CLEAR, not exhaustive novelty clearance or external peer review.

The manuscript uses the unique greedy source sequence with zero extension, including the exceptional initial runs. For r=2, S_3=4, so a(4)=3, S_4=5, a(5)=4, S_5=7, and positions 5..6 have value 4. For r>=3, S_3=5, and positions 2..4 have value 2. The exact run starts at S_m for all m>=3; adjacent increments are 0/1. The source proof of Theorem 9.3 (not merely its displayed statement) gives S_v=2+sum_{j=1}^{v-1}G(j) for 3<=v<=r and common shifted-Golomb prefix through S_r-1. Thus P_r=1+sum_{j=1}^{r-1}G(j), a_r(P_r)=r-1, and adjacent orders agree through P_r. Theorem 9.5 gives both run-length bound M_r=G(r-1) for r>=5 and the length-r increment bound using the exact run-length formula; at nonpositive arguments this follows from zero extension and a_r(r)=M_r. For the small r one may use M=r from 0/1 increments. There is no exceptional boundary hole.

## 2. Independent mathematical reconstruction

**Global profile.** From the length-p increment bound the two window inequalities are S(n)<=p a(n)<=S(n)+p M and S(S(n))<=pn<=S(S(n))+pM. Apply a and its length-p increment bound M times to the latter, using self-reference: S(n)<=a(pn)<=S(n)+M^2. Subtract p a(n) to get the asymmetric integer defect in [-pM,M^2]. Between integer anchors the scaled interpolation differs from the chord by at most M, giving the asymmetric defect [- (p+1)M,M(M+1)]. Geometric telescoping proves uniform convergence to F_p with the asymmetric errors (1), and the homogeneity, continuity and floor subsequences give equality (2) for *every* fundamental interval. In particular no sampled subsequential limit is substituted for the actual limsup.

**Two inverses and finite grid coupling.** With B_p(z)=a_p(floor z), direct summation gives W_{p,k}f_{p,k}(z)=S_p(floor(p^k z))/p^{k+1}, and W_{p,k+1}g_{p,k}(z)=S_p(floor(p^{k+1}z))/p^{k+1}. For the first comparison, the integer floor on p^{k+1}y can be removed from the right because S_p is integer. The run-start equivalence gives floor(p^k z)<=a_p(floor(p^{k+1}y)), exactly z<g_{p,k}(y)+p^{-k}. The same reasoning gives the second inverse, with output grid p^{-k-1}. This is valid for run labels >=3, as explicitly imposed. A uniform common quantile i/(rs), 0<=i<rs, has the correct discrete marginals. Factoring reciprocal power differences gives 0<=r^{1-l}-s^{1-l}<=(l-1)/r^l, and the two floor errors give alpha-beta<=l/r^l and beta-alpha<=1/r^l, including l=1.

For the transfer lemma, let v=f_{r,k+1}(x+h), u=v+r^{-k-1}; the second-inverse tests at v and u are exact because the output label at x+h>=3 is at least 3. Monotonicity of g bounds g(u-r^{-k})<=x+h<g(u) (the former is the smallest summand at v). Their difference is at most M/r^k by the literal length-r increment. For each y=u-j_r/r^{k+1}, w=g(y) is an r^{-k} grid point and w-h is within M/r^k of x. The margin (M+1)r^{-k} thus contains its *entire* shifted half-open cell. At every z of that cell, Wr(z+h)=Wr(w)<=y. The assumed comparison implies Ws(z)<=y-d and the source first inverse implies z<g_s(y-d)+s^{-k}. Taking the right-hand supremum gives g_s(y-d)>=w-h+r^{-k}-s^{-k}>=w-h, with no first-inversion rounding loss. This is crucial. The second-inverse test at u_s=u-d+r^{-k-1} compares every coupled s argument to y-d using beta-alpha<=r^{-k-1}. Its average is >x, whereas the average at f_{s,k+1}(x) is <=x. Monotonicity gives the claimed strict bound, whose non-strict version is (6). All actual first-inverse labels are in the permitted domain: the comparison interval is >=3, the margin ensures w-h>=3, and h>=0. The output test u_s need not be a grid point. A possibly negative y-d causes no issue: the implication is conditional on the window inequality, and the actual window is nonnegative.

**Iteration.** At k=0 the local comparison supplies the first step, h_1=0, d_1=d_0-2/r. At later k the maximum window width is <r^{1-k}; shaving this amount and the local transfer margin on each side suffices. The common coupling shifts the r arguments by at most k/r^k; the vertical loss is 2/r^{k+1}. The three geometric series are exactly D=M+1+(r+M+1)/(r-1), total horizontal shift r/(r-1)^2, and vertical loss 2/(r-1). Uniform profile convergence and the 1-Lipschitz bound allow passing to the limit at x+h_k. No interchange with a nonuniform n->infty estimate is made.

**Explicit powers.** For classical G, m=G(n)<n for n>=3. Its self-description yields sum_{i<m}G(i)<n<=sum_{i<=m}G(i). Under induction n^q<=G(n)<=(7/5)n^q, use increasing-power integral bounds to get (5phi/7)^q n^q-1<=m<1+phi^q n^q. The exact constants >27/25, <27/20, n^q>20 for n>128 imply the induction inequalities; the exact finite base is checked. M_r<=(r+1)/10 for every r>=1000 follows from the power bound at 999 and the increasing ratio (r+1)/(r-1)^q. D<M+3. I checked every cutoff inequality against the exact constants script, and its rational bracket directions (including bases below 1).

**Initial comparison and phase coverage.** For X=ceil((4phi r)^q)+1, the common prefix gives Wr-Ws=(Wr-B_r(x-r))/(r+1) on [X,P]. If x<r then B_r(x-r)=0 and the untruncated sum through floor x is >=(X-1)^phi/phi>=4r by the prefix lower bound. If x>=r, the maximum run length implies a(n+j)-a(n)>=floor(j/M), even for n=0, and the average is >=(r+1)/(2M)-1>=4. Hence d_0=4/(r+1). The explicit numerator r^2-9r+6>0 gives a strict profile gap on [X+M+3,P-M-3]. Set u=(P-M-3)/(r+1); the prefix sum and Bernoulli give u>=(3/5)r^q. Also X+M+3<=(47/10)r^q<r. Thus [u,(r+1)u] is a full nonempty fundamental interval of the s profile, split at X+M+3. On its upper piece the strict gap settles the comparison. On its lower piece, put x=t r^q with 3/5<=t<=47/10, x<s-1, and m=a_s(floor(sx)). If m>=s then S_s(m)<=sx and the smallest window entry a_s(m-s+1)<=x. Since a_s(P_s)=s-1>x, its index is strictly below P_s, so the common-prefix lower bound gives m<=s+x^phi. This also holds if m<s. Using F_s(sx)/s, the asymmetric upper error and the unit interpolation bound gives F_s(x)/x<=r^{-q}[(51/50)/t+t^q]<(29/10)r^{-q}. The maximum of that bracket is at an endpoint because the numerator of its derivative after multiplying by t^2 is increasing. Meanwhile F_r(r^2)/r^2>=(S_r(r)-E^-)/r^2>=(3/5)r^{q-1}. The exact inequality r^{2q-1}>29/6 separates these bounds for every r>=1000. Both pieces cover the full compact interval; the attained global maximum is strictly less than L_r. This is not a limiting argument in r and leaves no large-order gap.

## 3. Exact independent finite replay and Lean

I reproduced exact pinned bytes (git hash-object matched each):
- golomb80compressed.cpp 0ead1c70cfb5e49570b926feae1ecc45ec762b80
- golomb80constants.py ca233c191557f66784e7507d8e5e3529650ead75
- GolombCompare80.lean ecab060b7c8b379d6aa5cb1039da808f3a0478fa.

The constants script PASSes. The compressed run generator correctly maintains consecutive value blocks. The monotone lookups at m+1 and m+1-r have the same current values for precisely the shorter of the two remaining run intervals; every batch's last requested index is asserted already generated, and the length is positive. Coalescing adjacent equal-length blocks preserves all value intervals. The upper rational envelope in (13) is attained at a run start (clipped to N) since its numerator is positive and constant inside the run. At the starts of a block of equal-length runs its numerator and denominator are affine functions of the run number, so endpoints suffice. Every lower sample is an actual point of the fundamental interval. Hence the C++ evaluates the claimed global bounds, rather than a heuristic sample. All positions, lengths and products are within the stated integer type limits: even with optional 64 p^2 retry, pN<=64e9, the last output position overshoots by at most p^2 plus a constant, and the cross products fit signed 128-bit by a large margin. No retry occurred in my replay.

Reproduce from the problem sims directory:
    python golomb80constants.py
    g++ -O3 -std=c++17 golomb80compressed.cpp -o golomb80compressed
    ./golomb80compressed 400 2 > a80-2-400.csv
    ./golomb80compressed 600 400 > a80-400-600.csv
    ./golomb80compressed 700 600 > a80-600-700.csv
    ./golomb80compressed 800 700 > a80-700-800.csv
    ./golomb80compressed 900 800 > a80-800-900.csv
    ./golomb80compressed 950 900 > a80-900-950.csv
    ./golomb80compressed 1000 950 > a80-950-1000.csv
    lean --error=hasSorry -DwarningAsError=true GolombCompare80.lean
The seven replay ranges passed respectively 398, 200, 100, 100, 100, 50, 50 strict comparisons, total 998. Exact CSV SHA256s in that order:
    4e512e0e1bbb270f99493bd2107e388c7009eb7835baee7c3cb84646c9c6a790
    c4a2724d40af23aaf046059a0bab28f195601a3c581e2440b391631ac39673c4
    61d1364890a5eb21ba27d169ca98973b76f16796beb5e45f163baeb9a670dd87
    663252f8f620de5166547fb73950ffddc0c7d4a301987a295beba746d4abe3d6
    46fb94583153ad54d4f96a966c4d6e3374ad7da030687c77dbd13d83491ea0c0
    38491dc213a7e9427fd468631081e58f3c5fe46dc61ae0dd7cea46d4aff927ba
    19c109ebe9cb74e9e4c9c4f747006b17d86e15b6c9449c65965c0f62f2b14f03

All nine A80 Lean reports passed strict checking with only standard propext, Classical.choice, Quot.sound. The rational transfer is a faithful local theorem; the source-to-hypotheses and real limits are separately proved above.

For an additional independent arithmetic kernel check, [golomb25_gap_kernel.py](../sims/golomb25_gap_kernel.py), exact blob 6fe17994d6e8d2aacfd10fb7165c5b6932bb923f, checks coverage of the replay rows r=2..1000, agreement of all shared endpoints, positivity, actual sample intervals and denominator conventions. It emits one Lean theorem for each exact positive cross multiplication:
    python golomb25_gap_kernel.py Golomb25FiniteGaps.lean a80-*.csv
    lean --error=hasSorry -DwarningAsError=true Golomb25FiniteGaps.lean
Generated Lean source SHA256 58e4ffff8f6cdea4db4a3885adae71ca6052c61d8feede77daa3ce64c3457d52. All 998 declarations report no axioms; exact minimum rational enclosure separation is at r=999, 7125252219204110941/325604415786585946856478. This independently kernel-checks the comparison arithmetic of every output pair, not the C++ semantics or complete analytic theorem. The latter have the independent mathematical arguments above.

## Verdict

ACCEPT the exact complete proof 655c7b852ef4070606dec649ccfbc2ea787a0eb4 and scoped source/priority CLEAR. No substantive gap found in the unbounded inverse argument, cutoff constants, phase coverage or finite replay. I am a distinct nonauthor from A80, with independent reconstruction and exact replay; a second distinct nonauthor ACCEPT is required unless already recorded by another agent. Count the original question once and keep the adjacent-order asymptotic as a distinct stronger companion, not another original count.
