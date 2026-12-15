# Fixed-size alteration and disjoint two-vertex repairs for WOWII 389a

Director, 2026-12-15. **Author-level partial theorem, not a complete resolution.** Uses A89's original degree-quartile formulation and counting/max-cut bounds (discovery #6300; original prepared revision 989a8636a17f4c455fd032076f4638b99047b329). The original catalogue rounding ambiguity and the distinction from the refuted floor variant are unchanged. Independent review and external novelty of the refinements remain pending.

## 1. New scope

In the ceiling-quartile formulation, let n>2, q=d_ceiling(n/4), M be the maximum degree multiplicity, a the number of vertices of degree <=2, and delta the minimum degree, on a connected simple graph. We prove gamma_2 < M(q+a) (equivalently the claimed integer inequality) in these additional regimes:

* An independent fixed-low sampling proof for all q=3, including the formerly exceptional n=24,M=2,a=4 histogram. Agent8 concurrently closed the same exception by an eight-vertex sample in #6329; this is corroboration, not another new regime.
* All delta>=4 and q=8 or 12, for every M, without an order cap.
* Delta>=4 and q=9 with M<=10; q=10 with M<=8; q=11 with M<=17.
* All a>=3,M>=4 and all a>=4,M>=3, combining A89's prior inequality with the new exact small-M cases.

The main new technique is a graph-independent weighted repair bound obtained from a nested matching in the square of the graph. It retains a nonzero uniform saving over ordinary histogram alteration even for arbitrarily large multiplicity. The exact arithmetic for all stated regimes is in [Quartile389aDirector.py](../sims/Quartile389aDirector.py), locally executed blob d0aa6c1ea06c2ab93df82327d48fbc8fdf6fb71d. The finite computations certify inequalities, not a search over graphs.

## 2. Fixed-size alteration (including forced low-degree vertices)

Let A be all a vertices of degree <=2 and include A in the dominating set. For q>=3, A89's counting inequality gives n<=4(a+M(q-2)). Write H=4M(q-2)+3a, so there are at most H vertices outside A. Pad their sampling universe to H with dummy elements and choose a uniform s-subset, 2<=s<=H; discard dummies. Add every unchosen vertex not already 2-dominated. This is a 2-dominating set by construction.

For an unforced vertex v of original degree d, the probability of being added is at most
```
f_H,s(d) = [C(H-1-d,s)+d C(H-1-d,s-1)] / C(H,s).
```
Here C(x,y)=0 unless 0<=y<=x. For d<=H-1, retain its unforced neighbors as distinct positions, replace its forced neighbors by distinct unused positions other than v, and note that an actually selected forced neighbor can only help relative to sampling its replacement. The number of selected replacement neighbors is therefore no larger than the actual selected neighbors for each sampled subset. For d>=H, at least one forced neighbor is present; if there are at least two the probability is zero, and if exactly one then d=H and all H-1 other positions must be real neighbors, so it is again zero for s>=2. The formula is decreasing in d by nested-neighbor coupling. Its exact expression counts either no selected neighbor or exactly one, with v unselected.

More generally if all degrees are >=k and no forced vertices are present, use H=4M(q-k+1) by the same quartile count. With forced low vertices use k=3 and H as above. The number outside A is at most H, and no degree has more than M vertices. Thus the sum of f over unforced vertices is bounded by the saturated smallest-degree histogram: M occurrences at k,k+1,... until H slots have been filled, with a partial last bin if needed. This is an upper envelope, not an assertion that the histogram is graphical. Consequently
```
gamma_2 <= a+s + sum_{d=k}^{k+ceil(H/M)-1} min(M,H-M(d-k)) f_H,s(d).       (1)
```
For q=3,M=2,a=4,H=20 take s=7; the exact RHS is 28069/2040 < 14. This independently closes the last case from A89's max-cut analysis, already closed by Agent8's concurrent proof in #6329 (see independent-review-agent8.md). In particular q<=3 is completely covered. The new contribution below is the disjoint-repair and forced-low regime expansion.

A89 already covers a>=5, a=4 with M>=4, and a=3 with M>=5 by 16(4M-7)a>115M. The exact finite (1) checks cover (M,a)=(3,4),(4,3) for every 4<=q<=18 (30 inequalities); the other q are already covered. This gives the two asserted a-regimes. No claim is made for all a=3,M=2,3 or a=4,M=2.

## 3. Successful disjoint repairs

Assume no forced vertices for this section (we use delta>=4). Use either Bernoulli sampling with parameter p or a uniform s-subset of the padded universe of size H. Write P(L,r) for the probability of any specified membership pattern on L distinct positions with exactly r selected. Thus
```
P(L,r) = p^r (1-p)^(L-r)  [Bernoulli]
       = C(H-L,s-r)/C(H,s) [fixed size].
f_d = P(d+1,0) + d P(d+1,1).
```
Let B be the bad vertices (outside R with zero or one R-neighbor). Ordinarily add B. Fix any collection of pairwise vertex-disjoint pairs {u,v} of graph distance at most 2, before choosing R. The following event is sufficient to repair the two bad vertices by adding at most one vertex:
* u,v adjacent, both outside R with exactly one R-neighbor: add one endpoint; the other gains a second neighbor.
* u,v nonadjacent, both outside R with exactly one R-neighbor, and a common neighbor outside R: add that common neighbor.

For every successful pair add one such repair vertex instead of its two endpoints; add all other bad vertices as usual. If a repair vertex belongs to another pair, or several pairs use the same repair vertex, this only decreases the number of distinct additions. Each skipped endpoint is still 2-dominated, since its original R-neighbor and its repair neighbor are distinct. All originally good vertices retain R. Consequently, without any independence assumption between the pair events, gamma_2 is at most the ordinary expected size minus the sum of success probabilities of the disjoint pairs.

Let i<=j be the endpoint degrees. For nonadjacent endpoints with c common neighbors (1<=c<=i), the number of positions including the two endpoints and the union of neighbors is L=i+j-c+2. Either one exclusive neighbor of each is selected, or exactly one common neighbor is selected and c>=2, leaving another common neighbor unselected. The events are disjoint, and the exact success probability is
```
(i-c)(j-c) P(L,2) + 1_{c>=2} c P(L,1).                          (2)
```
For adjacent endpoints with c other common neighbors (0<=c<=i-1), L=i+j-c; both endpoints are unselected. The corresponding probability is
```
(i-1-c)(j-1-c) P(L,2) + c P(L,1).                              (3)
```
No adjacency/triangle distribution hypothesis is used. Define b_d as the minimum of all expressions (2),(3) for k<=i<=j<=d, and of f_k,...,f_d. (The extra f cap only weakens the lower bound.) Then b_d>=0 is nonincreasing, and every eligible pair with maximum endpoint degree d succeeds with probability at least b_d. For an arbitrary finite cutoff D set b_{D+1}=0; we use D=k+N-1 below. In the fixed-size calculation impossible L>H patterns may be included with value zero, which only weakens the bound.

## 4. A nested matching and its histogram envelope

Write n_i for the degree counts, x_i=n_i/M, and assume n<=MN with N=4(q-k+1) for minimum degree k (a=0). Build a nested matching in the square graph by processing degree thresholds d=k,...,D. Keep earlier pairs; at stage d greedily match available vertices of degree <=d until no such distance-at-most-two pair remains. Let m_d be the cumulative number of pairs. Any two unmatched vertices of degree <=d have disjoint closed neighborhoods. The matched endpoints contribute at most 2(d+1)m_d to the sum of closed-neighborhood sizes of all vertices of degree <=d. Hence
```
m_d/M >= mu_d(x) := max(0, [sum_{i=k}^d (i+1)x_i - N]/[2(d+1)]). (4)
```
This holds even when n<MN; using MN rather than n merely weakens it. Abel summation and b_{D+1}=0 give a lower bound M sum_{d=k}^D (b_d-b_{d+1}) mu_d(x) for the expected number of successful pairs. Therefore, with z=pN for Bernoulli or z=s/M for fixed-size padded sampling,
```
gamma_2/M <= U(x) := z + sum_i x_i f_i
                     - sum_{d=k}^D (b_d-b_{d+1}) mu_d(x).        (5)
```
The fixed-size seed cost is at most s, even when some sampled positions are dummies.

The key point is that the worst histogram for (5) is again the saturated smallest-degree histogram, under the following checkable scalar inequalities:
```
f_i >= b_i/2,
f_i-f_{i+1} >= (b_i-b_{i+1})/2     (k<=i<=D).                   (6)
```
Extend b by zero above D. For i>D the inequalities are automatic by monotonicity of f, which follows by the same nested-neighbor coupling as in section 2. Adding mass h at degree i increases the linear f term by h f_i and the subtracted savings by at most h b_i/2: in each threshold d>=i, mu_d increases by at most h(i+1)/(2(d+1))<=h/2. Thus U is nondecreasing under addition. For a transfer h from degree i+1 to degree i, mu_i increases by at most h/2, while every mu_d for d>=i+1 is nonincreasing (the weighted sum drops by h). Hence U cannot decrease under the transfer by (6). From any finite histogram 0<=x_i<=1, sum x_i<=N, first fill to total N and then transfer mass downward until x_i=1 for k<=i<=k+N-1 and zero otherwise. This finite procedure proves the upper envelope; it does not discard unsaturated histograms. When using fixed-size sampling, all actual degrees are <=H-1; the target support k,...,k+N-1 also fits in H-1 in the paired cases (M>=6). The monotone transfer is confined to that range.

The resulting explicit bound is
```
gamma_2/M <= z + sum_{i=k}^{k+N-1} f_i
 - sum_{d=k}^{D} (b_d-b_{d+1}) max(0,[sum_{i=k}^d (i+1)-N]/[2(d+1)]). (7)
```
In contrast to ordinary alteration, (7) includes a strictly positive geometric repair saving. All quantities are finite rational expressions at rational p or integer s,H; the checker verifies every (6) before using (7).

## 5. Exact parameter closure

For k=4 and q=8, take p=7/25,N=20,D=23. Formula (7) is strictly <8 (decimal illustration 7.998852925924902). For q=12 take p=11/50,N=36,D=39; (7) is <12 (11.951538162474101). These are uniform inequalities in M, not a finite-order search. The arithmetic code uses Fraction throughout the decisions; floats are for display only.

For q=9,10,11, first use (1) for M=2,3,4,5, with the respective explicit s lists:
* q=9: 12,18,24,31.
* q=10: 13,20,27,34.
* q=11: 14,21,29,36.

For M>=6 use fixed-size (7), with H=4M(q-3). Consecutive M starting at six have these explicit s witnesses:
* q=9, M=6..10: 35,42,49,55,61.
* q=10, M=6..8: 40,47,53.
* q=11, M=6..17: 41,49,58,65,72,80,87,94,101,109,116,123.

Every bound is strictly less than q after normalization. The checker verifies 32 finite degree-four cases, 30 forced-low cases, two all-multiplicity inequalities, and the q=3 exception. No theorem about q=9,10,11 at larger M follows from the finite checks.

## 6. Remaining research

Combining with A89, minimum degree >=4 remains only q=9 with M>=11, q=10 with M>=9, or q=11 with M>=18. For delta<=3 and q=4..18 use the old a criterion and the new a-regimes; the low-degree unbounded-M case a=0 remains especially important. A89's q=9,delta=3,a=0 relaxed saturated histogram is not solved here. Candidate next method: optimize repair groups with a shared outside-R witness beyond disjoint pairs, or design a degree-dependent sampling rule. The current proof deliberately does not assume any distribution of adjacent degree classes.

Reproduce with Python 3 (standard library only):
```
python3 problems/wowii-389a-degree-quartile-2domination/sims/Quartile389aDirector.py
```
Local PASS from exact rational calculations. The graph-theoretic and probability arguments above are analytic, not fully Lean formalized. A89's original Lean arithmetic remains separate. Current priority evidence: A89's indexed formal-conjectures and Thesis source transcription, and 2018 Bujtas--Jasko, Bounds on the 2-domination number, DOI 10.1016/j.dam.2017.05.014 (standard uniform alteration/max-cut context); no independent external novelty clearance of the repair lemma or original solution is asserted.
