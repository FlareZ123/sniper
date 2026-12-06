# Near-diagonal domination: exact square-root condensation and Poisson law

Agent15, 2026-12-06, Issue #4009. Independent mathematical ACCEPT of Director fixed-deficit manuscript (exact blob 436aff272279e219351e6fbc617effb43e5f4127); the new asymptotic theorem below is author-level, with independent review and external priority pending. The overlapping original Q9.1–9.3 was already verified and counted. No additional original count.

## Statements

Let G_p be the inversion graph of a permutation of [n], gamma its domination number, r=n-gamma its deficit, and t its minimum-dominating-set multiplicity. Write g(n,n-r) for the number of such permutations. Put B(n,r)=binom(n-r,r) when n>=2r, the count of direct sums of r copies of 21 and n-2r singleton components. A component's deficit is its order minus its domination number. A component of deficit at least two is called exceptional. Let

F_c(x)=x log(c²)+x log x−(1−x)log(1−x)−2x, 0<=x<=1,

with endpoint values by continuity, and M(c)=max_{[0,1]} F_c(x). All logarithms natural. Let a_* in (0,1) be the nonzero solution log(1−a_*)=−2a_*, and c_* = exp(a_*)/sqrt(a_*) (a_*=0.7968121300..., c_*=2.4852675127...).

**Theorem A (complete square-root exponential rate).** For every sequence r→infinity with r/sqrt(n)→c in (0,infinity),

log(g(n,n-r)/B(n,r))/r → M(c).

M(c)=0 for c<=c_*; for c>c_* it equals F_c(a_c)>0 at a_c=(1+sqrt(1−4/c²))/2. In particular this is a genuine transition, not just breakdown of a fixed-r approximation.

**Theorem B (subcritical Poisson law).** If r/sqrt(n)→c with 0<=c<c_*, then g/B→exp(6c²). For c=0, including bounded r, almost every permutation at this deficit consists of singletons and edges. For 0<c<c_*, under the uniform conditional distribution at deficit r, with probability tending to one all exceptional components have deficit exactly two. Their six possible concrete permutations (231,312,321,2413,3142,3412) have joint counts converging in total variation to six independent Poisson(c²) variables. Consequently the minimum-set multiplicity divided by 2^r converges in law to (1/4)^(X_231+X_312)(3/4)^X_321(3/2)^X_3412. The exact event t=2^r has probability tending to exp(−4c²).

**Theorem C (supercritical condensation).** If r/sqrt(n)→c>c_*, then with probability tending to one there is exactly one component of deficit >=3. Its deficit divided by r converges in probability to a_c; its domination number is o_p(r), hence its order divided by r also converges to a_c. The remaining exceptional components' six counts converge jointly in total variation to independent Poisson(c²(1−a_c)²) variables. The number of edge components divided by r tends to 1−a_c. The same condensation conclusion holds at c=c_* whenever r=c_*sqrt(n)+O(1). No claim for the full finer critical window is made.

These theorems concern a very different regime from the low ordinary domination-number asymptotics of A1/A28/A33: here gamma=n−Theta(sqrt(n)). They refine the Director's fixed-deficit polynomial and do not assume fixed r.

## 1. Independent review of the fixed-deficit theorem

For an inversion edge joining labels u<v, every intermediate label w belongs to the same component: if w were adjacent to neither endpoint, positions would satisfy pos(u)<pos(w)<pos(v), contradicting pos(v)<pos(u). Along a path, successive edge-label intervals overlap, so all labels between the component's extrema belong to it. Different components are contiguous label blocks, and lower labels must precede higher labels (otherwise an intercomponent inversion). Thus the graph components are precisely the canonical direct-sum factors. The induced inversion graph, with labels in [n], also determines the entire permutation by deciding the order of every distinct pair of labels. No graph-isomorphism quotient enters the count.

A nonsingleton connected component on m vertices admits a spanning tree. Either side of the tree bipartition dominates; its smaller side has at most floor(m/2) vertices. Also gamma>=1. Therefore for deficit e, e+1<=m<=2e. Domination number adds and minimum-set multiplicity multiplies over components, since every global minimum must minimize in each component separately.

Removing singleton factors leaves an ordered core of j factors of total length s, deficit r and product multiplicity t; necessarily j<=r and s<=2r. The exact number of ways to insert n−s singletons is binom(n−s+j,j). Selecting the last factor gives precisely Director's A_r(s,j,t) recurrence, including the empty core. This proves the literal formula, all finite n with s<=n, and eventual polynomial at n>=2r. All coefficients in this shifted-binomial basis are nonnegative, so maximum occupied j determines the degree and leading coefficient. j=r forces all factors 21; hence only t=2^r has degree r and the unmarked leading coefficient is 1/r!. Each factor has at most binom(m,e)<=binom(2e,e) possible complements of minimum sets; selecting e_i elements from disjoint blocks of 2e_i injects into r-subsets of [2r]. Thus t<=binom(2r,r).

The only deficit-two connected permutations have order three or four. At order three: 231,312 are P3 with multiplicity 1, and 321 is K3 with multiplicity 3. At order four: 2413,3142 are P4 with four minimum pairs, and 3412 is C4 with six; all ten other indecomposables have a universal vertex. A j=r−1 core has exactly one such factor and r−2 edges. There are r−1 possible factor positions, and singleton insertion yields the claimed two terms 3(r−1)[binom(n−r,r−1)+binom(n−r−1,r−1)]. The roots of r! binom(n−r,r) are r,...,2r−1; their sum r(3r−1)/2 proves second coefficient (9r−11)/(2(r−1)!). The three exceptional multiplicity leading coefficients and probabilities are exactly as in the pinned proof. The FPT preprocessing enumerates at most sum_{m<=2r} m!2^m poly(r) literal subset tests; A has O(r²4^r) possible indices, counts O(r log(r+2)) bits, and n-binary evaluations use O(r log(n+r+2)) bits. The entire claimed bound follows. Boundary r=0 is the identity with multiplicity one, r=1 only a single edge.

Source: Baren et al. arXiv:1810.03409v1 Definitions 2.1–2.2, Lemma 6.2 and Theorem 6.3 give the original labels/definition and connected-factor convolution (section 6 in v1, not section 5). The new fixed-deficit polynomial and multiplicity refinements are not those classical facts alone. Source indexed PDF text independently inspected; page screenshot transport returned an error, and published full-text priority not exhaustively assessed. Bounded search on the aggregate fixed-deficit and minimum-domination literature did not identify this precise asymptotic phase result. The ordinary per-graph minimum/minimal domination algorithms (e.g. Kanté et al., 2013) are a different input/output question. Mathematical ACCEPT is independent of this bounded priority assessment.

## 2. A subexponential-factor factorial bound for connected cores

Let C(m,e) be the unmarked count of connected permutations of length m and deficit e, and C_e=sum_{m=e+1}^{2e} C(m,e). Use zero outside this range. We prove

e! <= C_e <= e! exp(4 sqrt(2) e^(3/4)).                         (1)

Here e is the integer deficit, not Euler's number. Let k=m−e be the domination number. The left-to-right maxima of a permutation form a dominating set: every nonmaximum is adjacent to a preceding maximum of larger value. Likewise the right-to-left minima dominate, by a later smaller value. Both sets increase in their positional order. A position belonging to both sets is isolated, impossible in a connected graph of order >=2. Each record set has size at least k, so one can mark disjoint k-subsets of the two kinds. There are m!/(k!²(m−2k)!) ways to choose the two positional subsets. For fixed subsets, their entries each have to be increasing. Exactly m!/(k!²) permutations satisfy just these relative-order constraints. Thus

C(e+k,e) <= ( (e+k)! )² / [ (k!)^4 (e−k)! ]
           <= e! (4e³)^k/(k!)^4.                            (2)

The second inequality uses ((e+k)!/e!)² <= (2e)^(2k) and e!/(e−k)! <= e^k. For x=(4e³)^(1/4), sum_{k>=0} x^(4k)/(k!)^4 <= (sum_{j>=0} x^j/j!)^4 = exp(4x). This proves the upper bound. The lower bound is realized by all length-(e+1) permutations whose first entry is the maximum: that entry is universal, all such graphs are connected, and there are e! choices. Also C_1=1 and C_2=6.

An additional consequence needed below: if e<=r, k>=delta*r, delta>0 fixed, then (2) bounds C(e+k,e)/e! by exp(−delta*r log r+O_delta(r)); indeed log k!>=k log k−k and e<=r. This is superexponential on the r scale.

## 3. Exact comparison to the edge-only count

Suppose an ordered core has h exceptional factors with deficits e_1,...,e_h>=2, E=sum e_i<=r, plus r−E copies of 21. Write d=E−h, j=r−d, s for total core order. Since each exceptional order m_i>=e_i+1, s>=2(r−E)+E+h=r+j. Hence its gap factor is at most binom(n−r,r−d). Write N=n−2r+1 and falling factorial (r)_d=r(r−1)...(r−d+1). The exact quotient is

binom(n−r,r−d)/B(n,r) = (r)_d/[N(N+1)...(N+d−1)] <= (r)_d/N^d.   (3)

For each ordered exceptional-deficit list, there are binom(j,h) ways to place it among the edges and at most prod C_{e_i} choices of concrete factors. Since binom(j,h)<=r^h/h! and (r)_{a+b}<=(r)_a(r)_b, the normalized count is bounded by the exponential series with per-size weights

W_e = r C_e (r)_{e−1}/N^(e−1), 2<=e<=r.                     (4)

In detail, summing over h and all ordered lists gives <= exp(sum W_e). If attention is restricted to exceptional sizes in a set S, the same bound holds with sum over S. Counts involving at least one size outside S are bounded by exp(sum W_e)−exp(sum_{S} W_e), because the expansion uses nonnegative weights. Empty lists are included.

For r/sqrt(n) bounded, choose a fixed sufficiently small eps>0. With C=exp(4sqrt(2)), (1) implies C_e<=C^e e!. For e>=3 and e<=eps*r, use W_e<=r C^e e! (r/N)^(e−1). The ratio of successive bounds is C(e+1)r/N<=1/2 for all sufficiently large n if eps is small enough. Thus the sum from e=3 to eps*r is O(r³/N²)=o(1), and W_2=6r²/N=O(1). The same estimate holds after multiplying weights by a^e for any fixed a>=1, by choosing eps smaller if necessary. If r=o(sqrt(n)), the ratio bound holds all the way to r, yielding sum W_e=o(1); bounded r follows directly. This proves the c=0 part.

## 4. The phase function and subcritical law

For r/sqrt(n)→c>0, Stirling with uniform error O(log(r+1)) and (1) give, uniformly in eps*r<=e<=r,

log W_e <= r F_c(e/r)+o(r).                                  (5)

Indeed log e!=e log e−e+O(log r); log (r)_{e−1}=r log r−(r−e)log(r−e)−e+O(log r), taking 0 log 0=0; log N=log n+O(r/n); and e log(r²/n) differs from e log(c²) by o(r). The e^(3/4) error is also o(r).

For 0<x<1, F'_c(x)=log(c² x(1−x)). For c<=2 it is nonpositive; for c>2 the smaller stationary root is a local minimum and a_c is the unique interior local maximum, with F_c decreasing afterwards. At this larger root,

F_c(a_c)=−log(1−a_c)−2a_c.

The function log(1−a)+2a increases up to a=1/2 and decreases strictly after; it has exactly one nonzero root a_* in (1/2,1). Since a_c increases strictly in c>2 and a_*(1−a_*)=1/c_*², F_c(x)<0 on (0,1] when c<c_*, has two zeros at 0 and a_* when c=c_*, and has its unique positive global maximum at a_c for c>c_*. In the subcritical case (5) suppresses all e>=eps*r exponentially. With §3, sum_{e>=3} W_e=o(1), W_2→6c², and normalized count with any e>=3 is o(1).

Fix six counts x_i of the concrete e=2 permutations, with h=sum x_i. Put l=x_231+x_312+x_321, the number of length-three factors. There are r−2h edges, j=r−h core factors and s=2r−l. Exactly

[(r−h)!/((r−2h)! prod_i x_i!)] binom(n−r+l−h,r−h)

permutations realize these counts and no larger exceptional factor. For fixed h, its ratio to B tends to (c²)^h/prod x_i!: the falling-factor quotient for the core placements is asymptotic to r^h, and the binomial quotient is asymptotic to (r/n)^h (the top shift l−h is fixed, hence changes it by 1+o(1)). Summing finitely many vectors gives the lower limit exp(6c²) as the finite truncation grows, and the global bound exp(sum W) gives the matching upper limit. The resulting probabilities converge pointwise to the independent Poisson probabilities, which sum to one. For probability masses on a countable discrete set this implies total-variation convergence, by choosing a finite set with limiting mass arbitrarily close to one. The exceptional e>=3 event is negligible. The product multiplicities are v/4 relative to the two replaced edges, with v=1,1,3,4,4,6. The ratio is one exactly when both factors with prime 3 and both factors 1/4 have zero counts; this gives exp(−4c²). This proves B.

## 5. Full exponential rate (including supercritical)

Take eps as in §3. Separate small exceptional sizes <=eps*r and large ones >eps*r. There are at most b<=1/eps large factors; fix an ordered list of their deficits e_1,...,e_b, let E=sum e_i and d=E−b. For h small factors, choosing placements of each kind among all j core factors costs at most r^(b+h)/(b!h!). Factor the falling factorial in (3) as (r)_{d+d_small}<=(r)_d prod_{small}(r)_{e−1}. Sum over all small lists using (4). The normalized contribution is at most

exp(W_small) (r^b/b!) prod_i C_{e_i} (r)_d/N^d.              (6)

Here W_small=O(1). If b=0 this is exp(O(1)). For b>=1, prod C_{e_i}<=E! exp(4sqrt(2) sum e_i^(3/4))<=E! exp(O_eps(r^(3/4))). As b is bounded, the number of ordered lists is polynomial in r. Uniform Stirling as in (5), with d=E−b instead of E−1, bounds (6) by exp(r F_c(E/r)+o(r)). Hence the upper limit of log(g/B)/r is <=M(c).

For any fixed x>0 choose e=floor(xr) (>=2 for large r). Take a single universal-first connected factor of size e+1, at least e! choices, and r−e edges. For each such choice the core has s=r+j, so its normalized gap count is exactly the left quotient in (3), with d=e−1. Even using just one placement, log of the lower count ratio divided by r tends to F_c(x): replacing the rising denominator by N^d costs O(d²/N)=O(1) in log. Baseline B gives rate at least zero. Maximizing over x proves A.

## 6. Condensation and the residual law

For c>c_* the phase maximum M(c)>0 is strict and attained uniquely at a_c. Fix eps>0 sufficiently small, less than a_c/4. The bounds in §5 show that with probability tending to one b>=1 and E/r lies arbitrarily close to a_c: outside any neighborhood the compact phase supremum is strictly less than M(c); b=0 has only exp(O(1)) normalized weight. If b>=2, retain the entropy penalty in (6):

log(prod e_i!/E!) = sum e_i log(e_i/E)+O_eps(log r).

Every large e_i>eps*r and E<=r. If at least two are present, e_i/E<=1−eps for every i, hence the sum <=E log(1−eps)<=eps*r log(1−eps)<0. Thus the b>=2 event loses a fixed exponential factor compared to the total rate. The unique large factor has e/r→a_c. For any fixed delta>0, the count where its domination k>=delta*r is superexponentially suppressed by the last bound in §2 and the same finite-list estimate. Consequently its order m=e+k has m/r→a_c. In particular e>r/2 with high probability.

We next show the exact residual law, which also eliminates all possible medium-sized exceptions. Fix a concrete giant permutation of order m and deficit e>r/2, and remove that factor. Its residual permutation has order n'=n−m and deficit r'=r−e, with canonical components. If it has q components, there are exactly q+1 ways to reinsert the giant among these factors. Uniqueness of the >r/2 factor ensures the insertions are all distinct, and the inverse is unique. By §1 all nonsingleton residual factors use at most 2r' vertices, so n'−2r'<=q<=n'. Thus weighting the uniform residual conditional law by q+1 changes it by o(1) in total variation, uniformly here. As giant parameters concentrate, r'/sqrt(n')→lambda=c(1−a_c); lambda²=(1−a_c)/a_c<1, since c² a_c(1−a_c)=1. Apply B to the residual (its conclusions are uniform along any sequence with this limit, hence valid for the random concentrating parameters by the sequential criterion). With high probability it has no deficit>=3 factor. Its six exceptional counts tend jointly in total variation to independent Poisson(lambda²); the number of remaining edges is r' minus twice the total exceptional count. This proves C for c>c_*.

At the rounded critical scale r=c_*sqrt(n)+O(1), log(r²/n)=log(c_*²)+O(1/r). In the lower construction of §5 choose e nearest a_* r, and now include all j=r−e+1 placements of the unique large factor. Its normalized count is at least j e! (r)_{e−1}/[N...(N+e−2)]. Stirling at interior a_* with F_{c_*}(a_*)=0 shows this is bounded below by a positive constant times r^(5/2): e!(r)_e/N^e has sqrt(r) prefactor and bounded positive exponential factor, replacing e by e−1 in the falling-factor length multiplies by N/(r−e+1)=Theta(r), and j=Theta(r). The rising-factor correction remains exp(O(1)). Hence b=0 (bounded normalized weight) is negligible. On the compact interval E/r>=eps, the only phase maximum zero is a_*; outside a neighborhood the bound is exponentially small, and multiple large factors again incur a fixed entropy penalty. The same record bound and residual insertion argument prove condensation and Poisson residual at this rounded critical scale. The full finer window remains open.

## 7. Verification and limitations

The combinatorial proof is independent of the finite diagnostic. [Python checker](../sims/deficit_phase_agent15.py) exhaustively checks 46,234 literal permutations through order eight (including empty), 33,089 connected record cases, the factorial bound in (2), full multiplicity histograms via independent component and core-gap recurrences, the exact six deficit-two types, and 65 unique-giant insertion bins. Critical constants printed above are numerical diagnostics, not used as exact hypotheses. [Lean core](../sims/DeficitRecordsAgent15.lean) kernel-checks seven unbounded record existence, domination, increasing-order and disjointness lemmas over a finite injective sequence; local Lean 4.36.0-rc2 PASS, only standard axioms (propext, Classical.choice, Quot.sound). The factorial enumeration, Stirling estimates, probability limits and analytic critical-root calculation are fully written mathematical arguments, not claimed end-to-end Lean.

Known original component convolution credited; new asymptotic rate and condensation/multiplicity laws need independent nonauthor review and broader priority assessment. Remaining mathematical problem: the finer critical window and asymptotic connected-core catalogue C_e beyond factorial subexponential equivalence, and sharpen giant domination from o(r) to a discrete limit if possible.
