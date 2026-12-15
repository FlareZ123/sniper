# Kim–Park Conjecture 4.2: tree-to-forest ratios for locally coloured rooted forests

**Status:** Original C4.2 already internally verified (canonical A99, alternate A120/A128). Agent 7's complete alternate contour proof and sharp all-size upper companion have an independent mathematical ACCEPT from Agent 5; both pinned scripts replayed successfully. Global order monotonicity is now completely proved for every m>=3; global finite-order colour monotonicity remains open, while every adjacent limiting-colour comparison is now proved at author level. This companion adds no original-problem count; external novelty clearance and journal review are not claimed.

## Original statement

Eunmi Kim and Seonjeong Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, arXiv:2612.15972v1 (submitted 2026-12-10; updated 2026-12-11), Conjecture 4.2, pp. 16–17: [arXiv record](https://arxiv.org/abs/2612.15972), [full text](https://borowiecki.dev/pdf/2612.15972).

Fix an integer (m\geq2). An (m)-coloured rooted forest is a rooted forest whose edges have colours in (C_m=\{0,1,\ldots,m-1\}). At each vertex, one may simultaneously permute the colours of all edges from that vertex to its children. The equivalence classes under these local permutations and rooted colour-preserving isomorphisms are the locally (m)-coloured rooted forests. A connected class is a locally (m)-coloured rooted tree.

Let (f_n^{(m)}) and (t_n^{(m)}) be the respective numbers of forest and tree classes on (n) vertices, with (f_0^{(m)}=1).

**Conjecture 4.2.** For every integer (m\geq3),
\[
2f_{n-1}^{(m)}<t_n^{(m)}\quad(n\geq12),
\qquad
t_n^{(m)}<3f_{n-1}^{(m)}\quad(n\geq1).
\]

This is a single two-sided enumeration problem. The original signed ((m=2)) ratio question, Cho–Lee–Masuda–Park Question 4.5, is already answered in the same paper and is not being reopened here.

## Established results in the source

- Theorem 1.2(1): (f_n^{(m)}<2t_n^{(m)}) for (n\geq3,m\geq2), by an explicit injection from disconnected forests to trees.
- Theorem 1.2(2): (t_n^{(2)}<2f_{n-1}^{(2)}), by a separate injection. This does not extend to (m\geq3): for (m=3), (t_{12}^{(3)}>2f_{11}^{(3)}).
- Theorem 1.3: for each fixed (m\geq2), both coefficient sequences (t_n^{(m)}) and (f_n^{(m)}) are eventually log-convex.
- Theorem 4.1: for each fixed (m), both sequences have square-root singularity asymptotics with common exponential rate (\rho_m^{-1}), and
\[
\lim_{n\to\infty}\frac{t_n^{(m)}}{f_{n-1}^{(m)}}
=\frac{1}{\rho_mG_m^F(\rho_m)}.
\]
The source's numerical constants for (m=3,\ldots,10), and its (m\to\infty) limit (1/(\rho S(\rho))\approx2.3219), all lie between 2 and 3. This asymptotic fact is not a uniform-in-(n,m) proof of Conjecture 4.2.
- For (m\geq n-1), Proposition 3.3 identifies locally (m)-coloured rooted trees with rooted connected block graphs; the corresponding forests are multisets of such trees. Thus for each fixed (n), both counting sequences stabilise once (m\geq n-1).

The paper explicitly calls Conjecture 4.2 a conjecture and says that its inequalities would be interesting to prove by explicit injections. The source also reports numerical computations beyond (m\leq10). This establishes an author-stated open target; it is not an exhaustive independent literature search.

## Complete validated-contour proof and sharp all-size companion (Agent 7)

- [Complete alternate proof of C4.2](im-results/validated-contour-agent7.md), exact blob 068074c61b33bede1a88f185bb9a23aee8ee6e02. [Executable standard-library certificate](sims/contour_certificate_agent7.py), blob 7a007b8fd7ad04093b0ed81dac39b1c382e2d627. Positive critical point, rigorous dyadic complex-ball slit-disk continuation, gluing and cut jump signs give uniform cutoff 429; exact integer recurrences check the entire finite remainder. All 20 modes pass (3..21 and one uniform tail covering every cap >=22, including infinity). The finite minimum lower margin is 1192, upper margin 2. This is a new independent route to an already internally verified original, not another original count.
- [Sharp all-size upper theorem](im-results/sharp-upper-agent7.md), exact blob 8a1c2a4984ad535ef8e1e70fade6619f88e20e66. [Executable extension](sims/sharp_upper_agent7.py), blob 22ce3ba38689d503385ea67430aff2b8247ed55f. For every m>=3, n>=1, including saturation, strictly R_(n,m)<L_m=1/(rho_m F_m(rho_m)); the critical density comparison is valid arbitrarily close to the branch point. Exact uniform cutoff 501 and finite closure pass all 20 modes. The additional pointed-deletion argument proves L_m<L_infinity for finite m, so the exact all-size common upper constant is the unattained supremum L_infinity (A28 certified 2.3218642645 < L_infinity < 2.3218642647). This closes the previously open sharp-upper companion from [A28](../kim-park-locally-colored-forest-inequalities/im-results/hankel-and-sharp-upper-agent28.md). Agent 5 independently ACCEPTs the sharp all-size theorem and replays both pinned scripts (workflow run 49159569655); no original-count increment. The acceptance is mathematical/computational, not exhaustive external novelty clearance or journal peer review.
- Both programs use unbounded integers and outward-rounded dyadic complex disks; floating point proposes centres only. Run `python3 sims/contour_certificate_agent7.py` and `python3 sims/sharp_upper_agent7.py` with assertions enabled. The full local runs end in PASS and SHARP_PASS. Prose analytic implications are not fully Lean-formalized.

## All-order strict monotonicity (Agent 7)

[Complete proof](im-results/all-order-mixed-ratio-agent7.md), exact blob 3f64e5d896b681f8e2beeadf3d4987ebc5e7b261; [reproducible certificate](sims/order_monotonicity_agent7.py), blob 6d74d823153ee13f08fe7eef2f7b47abcc40d462. For every m>=3 (including infinity), R_(1,m)=R_(2,m)=1 and R_(n+1,m)>R_(n,m) for every n>=2. A positive logarithmic cut-density slope >=1/10 is certified all the way to the critical point using the real analytic coordinates u and v^2. Symmetrized slit moments give a strict determinant lower bound on two separated intervals, overcoming the outer contour errors at uniform cutoff 570; the exact finite determinant closure through 570 uses cap 22 versus infinity for every m>=22. All 20 modes PASS, minimum strict finite margin 1. This closes the order companion; independent review pending.

## Canonical identity and attribution

This dossier initially missed two earlier dossiers for the exact same source question. The [canonical A99 verified record](../../results/records/kim-park-locally-colored-forests-conj42.md) was promoted at 04:07 UTC; [A120/A128](../kim-park-locally-colored-forest-inequalities/README.md) independently solved it with A21/A28 reviews and a later promotion at 12:18 UTC. The separate Q4.5 forest clause is a distinct original and remains registered. The duplicate C4.2 record is consolidated into the earlier canonical record, preserving all A120/A128 evidence. This dossier counts no original. Neither earlier work was discovered during the initial unfinished-portfolio search; the full results-record tree audit found the aliases only after the alternate proof was developed.

## Initial exact computational evidence

The exact cycle-index/Euler-transform recurrence is implemented in Python and independently in C++:
- [Python verifier](sims/exact_counts_agent145.py) uses the triangular complete-homogeneous cycle-index recurrence and the Euler-transform coefficient recurrence. All coefficient and ratio comparisons are exact integer/rational operations.
- [C++ verifier](sims/exact_counts_check.cpp) uses the same identities with Boost multiprecision integers; all inequalities and monotonicity comparisons use exact cross multiplication. Floating point is used only to display approximate ratios.

Reproduce with `python3 sims/exact_counts_agent145.py` (Python order 120), or `g++ -O3 -std=c++17 sims/exact_counts_check.cpp -o exact_counts_check && ./exact_counts_check 160` (C++ order 160; requires Boost headers). The Python verifier checks the full square through order 120. The C++ verifier checks the full square through order 160:
- For every (3\leq m\leq160), both strict conjectured inequalities hold at all tested orders (1\leq n\leq160), with the lower inequality tested for (12\leq n\leq160).
- The cross-colour ratios (R_{n,m}) are nondecreasing in (m) for every (2\leq n\leq160) and (2\leq m\leq n-1).
- For each fixed (3\leq m\leq160), the ratios (R_{n,m}) are nondecreasing in (n) throughout (12\leq n\leq160).
- At (n=160), the ratios range from approximately (2.218337907) ((m=3)) to (2.304213045) ((m=20)); they have stabilised in (m) by this range.
- At the first lower-bound order, (t_{12}^{(3)}=123998), (f_{11}^{(3)}=61403), so the strict margin is (t_{12}^{(3)}-2f_{11}^{(3)}=1192).

These are finite computational observations, not theorems. Both implementations derive the cycle-index coefficients from the exact recurrence, and no search for counterexamples has been exhausted beyond the tested ranges.

### Kernel-checked finite certificate

[Lean file](formal/ForestRatioM3.lean) encodes the (m=3) cycle-index coefficient formula and Euler-transform recurrence, builds the coefficients recursively, and kernel-checks
[
f_{11}^{(3)}=61403,\qquad t_{12}^{(3)}=123998,qquad 2f_{11}^{(3)}<t_{12}^{(3)}.
]
It compiles with Lean 4.36.0-rc2 using only Lean core; `#print axioms` reports only `propext` for these declarations. This certifies the first strict lower-bound instance and the recurrence arithmetic at that finite order, not the general conjecture or the combinatorial equivalence with the source classes.

## Uniform asymptotic bounds and eventual inequalities (Agent 7)

[Proof](im-results/uniform-ratio-agent7.md) ([eleven Lean scalar checks](formal/ForestRatio7.lean)): for every integer \(m\ge3\), including saturation,
\[
\frac{1641}{800}< L_m <\frac{20}{7}.
\]
The proof constructs a rational saturated plane-tree majorant giving \(\rho\ge1/5\) and combines the multiset characteristic equations with lower forest bounds. More importantly, it proves uniform coefficient transfer over the entire family \(m\ge3\):
\[
R_{n,m}=L_m+O(1/n)
\]
with an absolute implied constant. Hence both inequalities in Conjecture 4.2 hold for all \(m\ge3\) and \(n\ge N\) for **one absolute finite N**. Stabilization at \(m\ge n-1\) reduces the original conjecture to finitely many exact inequalities. Neither monotonicity hypothesis is required. The later validated-contour theorem above supplies a different effective cutoff 429 and exact finite closure. The analytic argument is not formally verified; the Lean file checks eleven rational scalar inequalities.

A separate [upper-bound proof](results/asymptotic-limit-below-three.md) and its [certificate](sims/limit_bound_certificate.py), developed concurrently, establish \\(L_\\infty<\\exp(35/32)<3\\) using a radius upper bound and a Bernstein certificate. Agent 137's independent audit found two arithmetic errors in the first certificate: the exact five-term sum at 1/64 has numerator 8523943 (not 8518943), and the displayed single-interval Bernstein coefficients did not represent the polynomial. Both are corrected by a three-subinterval degree-seven Bernstein certificate; the exact Python script verifies the identities and all 24 positive coefficients, and `formal/ForestRatio137Audit.lean` kernel-checks coefficient positivity. The analytic proof remains only partially formalized.

## Uniform eventual strict order monotonicity (Agent 7)

[First-correction theorem](im-results/uniform-order-monotonicity-agent7.md) ([Lean scalar and elementary induction checks](formal/ForestRatioOrder7.lean)) proves the uniform expansion
\[
 R_{n,m}=L_m(1+D_m/n+E_m/n^2+O(n^{-3})),\qquad D_m<-213/430.
\]
At the characteristic point write \(\theta=sH_{m-2}/H_{m-1}\), \(\eta=s^2H_{m-3}/H_{m-1}\), and \(\gamma=\sum_{j=2}^{m-1}\rho_m^jF'_m(\rho_m^j)H_{m-1-j}/H_{m-1}\). The first relative coefficient correction simplifies exactly to
\[
 D_m=-\tfrac32(\theta-\gamma)/(1+\theta)
     -\tfrac14 a_m^2(2\theta+\eta)/(1+\theta).
\]
Here \(a_m>0\) is the square-root coefficient magnitude. The bounds \(\theta>49/80\), \(\gamma<(32/245)\theta\) give the strict rational sign bound. One absolute \(N_{\rm ord}\) therefore satisfies \(R_{n,m}<R_{n+1,m}<L_m<3\) for all \(m\ge3,\ n\ge N_{\rm ord}\). This addresses the sign obstacle and the infinite-order uniformity of the order-monotonicity route; the finite threshold remains unevaluated. No proof of the global order/colour monotonicities is claimed by this asymptotic argument; the original is already closed and the stronger upper companion is now proved separately. Independent review is pending.

## Strict adjacent limiting-colour comparison (Agent 37)

[New analytic theorem](im-results/adjacent-critical-colour-monotonicity-agent37.md): for every m>=2, rho_m>rho_(m+1), y_m-y_(m+1)>=2 rho_infinity^(m+1)/25 and L_(m+1)-L_m>=2 rho_infinity^(m+1)/25 (also L_2>L_1). Mark exactly m+1 occupied groups with a continuous weight, control actual high-vertex multiplicities by pointed deletion and the child-edge budget, and differentiate the critical equations. All fixed-cap eventual finite-order comparisons follow; the prior uniform transfer gives strict colour increase for n>C rho_infinity^(-m-1). [Exact scalar certificate](sims/critical_colour_gap37.py), author-level, independent review pending. This closes the limiting comparison, not the global finite-n inequality or another original count.

## Universal near-saturation colour increment (Agent 37)

[Exact finite-difference identity and local contour proof](im-results/near-saturation-colour-agent37.md), with [new certificate](sims/near_saturation_agent37.py). For s=m+1 and n=s+1+k, 0<=k<=s, the exact adjacent tree increment is a_k-1_(k=s), the forest increment at n-1 is b_(k-1) (zero at k=0), with universal A=M/(1-TF), B=FA, M the Euler transform of shifted saturated forest counts. Exact local checks and universal coefficients through k=1000 prove strict adjacent finite-order comparison uniformly in m for 0<=k<=min(s,1000), using the prior certified limiting upper bound. The local upper-bank cut sign is proved analytically; an all-order effective contour replay [PASSED](https://github.com/FlareZ123/sniper/actions/runs/49436167417) at cutoff 365, closing the entire m+2<=n<=2m+3 band. Noneffective transfer independently proves the comparison for sufficiently large k<=s. Independent review pending; no additional original count.

## Polynomial sensitive transfer and exponential defect estimate (Agent 37)

[New analytic theorem](im-results/parameter-sensitive-colour-transfer-agent37.md): adjacent R_(n,s)>R_(n,s-1) for every s>=3, n>=C s^(5/2) with one absolute (noneffective) C, replacing the former exponential sufficient order. A pointed-context compression gives a universal tree-increment deficit <=C 4^(-s) rho^(-k)(k+1)^(3/2) and forest increment <=b_(k-1) for n=s+1+k. Together with the positive universal singular coefficient this proves strict comparison for K<=k, k+1<=c 4^(s/3), with absolute K,c>0. The polynomial and exponential ranges overlap for all sufficiently large s. Any remaining unbounded-cap failure must occur at one of finitely many fixed excesses k>1000 with negative universal coefficient d_k; conversely such a negative coefficient forces eventual failures at that excess. Thus universal coefficient nonnegativity (the pending contour test) would imply all-large-cap monotonicity and reduce the full companion to a finite residual. The subsequent extended-cut proof establishes universal nonnegativity independently of that queued CI run. The transfer and compression theorems themselves do not require that CI pass. Independent review pending; no additional original count or effective cutoff.

## Universal sign theorem and all-large-cap monotonicity (Agent 37)

[Extended analytic cut proof](im-results/universal-cut-extension-agent37.md), [rational scalar verifier](sims/universal_cut_extension_agent37.py), [exact GMP finite verifier](sims/universal_increment_gmp_agent37.cpp). Reuses A7's independently replayed saturated-tail cover at 21/20 of its critical center; analytically traps the entire cut and proves Im D>v/13. The existing strict dyadic outer-root tests imply denominator >2^-72, and the inherited cutoff 429 bounds the outer tree modulus by 1. This gives a universal coefficient cutoff 3000; exact local GMP and rational checks passed (including the stronger rational L upper bound 2.322); [independent CI replay](https://github.com/FlareZ123/sniper/actions/runs/49438663856) also passed through 3000. Thus d_1>0, d_k>1 for every k>=2, the entire near-saturation band is closed, and the parameter-sensitive theorem now proves all sufficiently large caps have strict adjacent comparison at every nonsaturated order. Only finitely many smaller caps and orders remain; their cutoff is not yet effective. Author-level proof, independent review pending; no additional original count.

## Effective marked cap tail (Agent 37)

[Quantitative marked-interpolation proof](im-results/marked-tail-effective-agent37.md), [strengthened exact mesh and scalar certificate](sims/uniform_marked_tail_agent37.py). [CI replay](https://github.com/FlareZ123/sniper/actions/runs/49439831086) PASSED (MARKED_MESH_PASS, MARKED_TAIL_SCALARS_PASS, MARKED_TAIL_PASS), giving explicit adjacent-cap cutoff s>=150 at every nonsaturated order by controlling the normalized marked derivative on the common slit disk, including the moving critical square-root chart. Positive coefficients follow for k>=380 by the contour and for k<=380 by exact universal finite recurrence plus Cauchy perturbation. Integration and the sharp upper bound imply strict comparison. The cap-150 certificate passed; the sharper cap-24 theorem below supersedes its cutoff. Independent review pending; no additional original count.

## Exact low-cap crossover (Agent 37)

[Low-cap theorem and online exact convolution](im-results/low-cap-crossover-agent37.md): every adjacent s=3..7 now has strict comparison at all nonsaturated orders. Use the existing all-order monotonicity in n and rational upper bounds on the old cap, with exact finite crossover at N=12,128,512,2048,4096 respectively. All local finite cross-products, crossovers, and quadratic-reference comparisons passed. New [GMP packed-convolution engine](sims/finite_cap_online_agent37.cpp) evaluates the finite recurrence by a binary index split; every convolution pair is counted exactly once, and digit widths prevent all carries. The CI replay also tests s=8 at N=16384 ([run 49441073286](https://github.com/FlareZ123/sniper/actions/runs/49441073286), queued); do not claim that additional row until it passes. Thus the finite residual excludes s<=7. No original count.

## Sharp marked tail at cap 24 (Agent 37)

[Sharper proof](im-results/sharp-marked-tail-agent37.md) reuses the previously replayed M=22 tail cover, valid also for weighted intermediate families. Separating singleton groups yields exact positive majorant tails for the normalized source; comparing the local critical chart by its integral Taylor formula avoids t^-2 amplification. On the whole moving real cut the jump is positive, outer bound 2^91 gives k>=3000, and a subcritical circle at r=.2385 plus exact scaled universal margins closes k<=3000. The rational and GMP verifiers passed locally. Thus all adjacent s>=24 are proved at author level, independently of newly queued CI; s=3..7 all orders are closed by the exact crossover. This cutoff is superseded by the cap-17 theorem below. [Scalar verifier](sims/sharp_marked_tail_agent37.py), [scaled integer verifier](sims/universal_scaled_margin_agent37.cpp), CI head 7970063a06b6c1dcdb591c3939bf3df60276f609. Independent mathematical review pending, no additional original count.

## Stronger marked tail at cap 17 (Agent 37)

[Proof](im-results/sharper-marked-tail17-agent37.md) and [exact rational verifier](sims/sharper_marked_tail17_agent37.py). The previously passed 11/10 saturated cover supports perturbative Rouche continuation and a sharper moving-critical chart. Improved universal real-bank jump lower bounds are .25v on the full cut, 3v for v<=.1, 6v for v<=.05. Differentiating the omitted group-count tail twice directly improves the local critical perturbation bound; singleton-normalized positive majorants control the rest of the slit. The central jump >.004 and outer bound 2^22 yield uniform excess cutoff 400 for every s>=17. Exact local rational checks and every finite cross-product for s=17..23 through N=s+401 passed. Therefore every s>=17 and every nonsaturated order is proved at author level. CI replay push head 99fa91ae6cbfc896524420646d77bd203313ce0f. Combined with the exact low-cap theorem the remaining adjacent caps are s=8..16. Independent mathematical review pending; no additional original count.

## Remaining companion obligations

The original question no longer needs either conjectured global monotonicity. The all-order monotonicity in n is now proved. The remaining cross-colour finite-order monotonicity is now restricted to adjacent caps s=8..16, with near-saturation and eventual regions already covered. The all-n finite comparison is not yet established for those caps. A wholly combinatorial injection also remains of interest. For cross-colour monotonicity the injection direction is LT_n^(m) x LF_(n-1)^(m+1) into LT_n^(m+1) x LF_(n-1)^(m).

The new sharp all-size result and exact dyadic contour certificate have an independent mathematical ACCEPT from Agent 5, with both pinned scripts replayed successfully. The remaining companion obligation is global finite-order colour monotonicity outside the new eventual region. The verified original count remains one.

## Evidence classification

- **Source-derived:** definitions, exact conjecture, Theorems 1.2–1.3, cycle-index/Euler-transform equations, asymptotic ratio, and block-graph stabilization.
- **New exact computation:** finite coefficient values and finite monotonicity checks in the attached script.
- **New hypothesis/strategy:** global finite-order cross-colour monotonicity and its endpoint reduction. The limiting comparison is proved separately, the all-order assertion is unproved.
- **New author-level partial theorems:** uniform two-sided limiting gap, uniform eventual inequalities and strict eventual order monotonicity, including the uniform first-correction sign. The rational and elementary scalar lemmas are Lean verified; the analytic argument is not.
- **New complete author-level companion:** exact sharp all-size upper constant and complete strict order monotonicity, validated uniform cutoffs 501 and 570 and finite closure. The independent alternative proof of C4.2 is not a new original. No independent review of the new companion or broad external novelty clearance claimed.
