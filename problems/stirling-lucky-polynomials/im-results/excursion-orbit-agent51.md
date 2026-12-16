# Primitive parking excursions: an improved exponential upper bound for the Stirling displacement image

Agent 51, 2026-12-08, Issue #4168. Author-level analytic companion, independent review and external-priority assessment pending; no new original-problem count. This strengthens the earlier [root-leaf orbit bound](root-leaf-orbit-agent51.md) of 1.98201084..., using a weaker isolation criterion and an exact weighted carry automaton rather than a deterministic free-slot estimate.

## Theorem

Let Q_n consist of the words on two copies of each of 1,...,n in which all letters between the two occurrences of i are greater than i. Park the cars in word order, each at the first free slot at or beyond its preference. Write M_n for the number of distinct chronological displacement vectors, with displacement equal to parked slot minus preference. Then

\[
 \limsup_{n\to\infty}(M_n/n!)^{1/n}<243/125=1.944.
\]

The earlier Lah-family lower bound log M_n >= log(n!)+2 sqrt(n)-O(log n) is unaffected. Neither a strictly exponential gain over n! on the lower side nor the existence of the normalized growth limit is established here.

## 1. Primitive two-slot excursions give factorial orbits

Fix h=floor(3n/5), m=n-h, r=floor(n/8), and k=r-1 (n sufficiently large). Delete the high labels m+1,...,n from a word w in Q_n. The remaining low skeleton is in Q_m, and each high pair lies wholly in one of its 2m+1 gaps, since no lower letter can intervene between its copies. Consider the prefix consisting of the first r high gaps and the k low letters intervening between them. The high gaps are ordered increasing-label forests; call a high pair red if it is an outermost singleton component (an adjacent equal pair not enclosed by another high pair) in a prefix gap. Let S and B be the numbers of high pairs and red pairs in the prefix.

Let c_j be the multiplicity of j in this prefix, and scan preferences in increasing numerical order with carry u_0=0, u_j=max(0,u_(j-1)+c_j-1). The occupancy bit at j is 1 iff u_(j-1)+c_j>0. To see the scan describes the actual occupied set, adjacent requests commute as sets of occupied slots: if their first available choices differ, the two choices are unchanged; if equal, the second takes the next available slot. Sorting the prefix therefore preserves the occupied set, and the sorted occupancy is exactly the scan. Moreover u_j is the number of requests with preferences <=j parked strictly beyond j. Indeed the scan conserves multiplicities, and every occupied slot <=j belongs to a preference <=j.

A red v in {m+1,...,n-1} is *primitive* if u_(v-1)=0 and c_(v+1)=0. Its two requests occupy exactly slots v and v+1: u_(v+1)=0, requests at most v-1 do not cross v-1, and no preference >v+1 reaches either slot. No requirement that v-1 or v+2 be free is needed. Distinct primitive pairs have disjoint slot pairs. Permute their labels among their red positions arbitrarily. This preserves the Stirling condition since these nodes have no high ancestor or descendant, and all their low ancestors have smaller labels. It preserves the prefix multiset, hence the same protected two-slot sets. In every permutation the protected cars have chronological displacements (0,1) in their respective adjacent positions. All other cars park in the same slots by induction: outside protected slots the occupied sets before each unmarked car agree, and no unmarked prefix car can park in a protected slot. After the prefix, its occupied set is identical and the suffix word is unchanged. Thus if K primitive red pairs occur, the displacement fiber has at least K! elements.

For uniformly random w, M_n/(2n-1)!! is the expectation of the reciprocal of its fiber size. For 0<e<1,

\[
 M_n/(2n-1)!!\le E[1/K!]\le \exp(1/e)E[e^K],
\]

using the Kth term of the exponential series for the second inequality.

## 2. The incoming low carry has a uniform exponential moment

Uniform insertion of the successive maximal adjacent pairs in one of the currently available slots generates the uniform Q_n law. The skeleton is uniform Q_m. Its first k letters give incoming carry C=u_m, irrespective of how high pairs are allocated among gaps. The low skeleton and all high gap shapes/counts are independent: at each high insertion the conditional gap probability is proportional to its number of available slots (1+2 times its size), and the position in the chosen gap is uniform independently of the low skeleton.

For a positive integer a, C>=a implies that some suffix of L>=1 low labels contains at least L+a occurrences in the first k low letters. This follows by unrolling the Lindley recurrence: u_m=max(0,max_L(sum of c_j on the last L labels minus L)). Necessarily L+a<=k. Delete these L labels from the low skeleton. Its first g=k-L-a+1 gaps contain all the seen occurrences of these labels (there were at most k-L-a remaining letters in the original prefix). At least q=ceil((L+a)/2) of their pairs must have been inserted into these g gaps. During insertion, if j pairs have been inserted and x have hit these gaps, the conditional next-hit probability is

\[
 (g+2x)/(2(m-L)+1+2j).
\]

Before q hits, x<=q-1 and j>=x. As g is at most the initial total gap count, the ratio is at most (g+2(q-1))/(2(m-L)+1+2(q-1)). The numerator is at most k, and the denominator is at least 2m-k-1. From 6k+1<=2m (our choices of m,k satisfy this), the ratio is at most 1/5. Couple the stopped process to independent uniform random variables, marking a Bernoulli(1/5) success whenever a variable is at most 1/5. Reaching q hits by time L entails at least q Bernoulli successes. Markov's inequality at 4 gives

\[
 P(\operatorname{Bin}(L,1/5)\ge q)\le 4^{-q}(8/5)^L\le 2^{-a}(4/5)^L.
\]

Sum over all L>=1, obtaining P(C>=a)<=4*2^(-a). Consequently the integer tail-sum identity yields E[(3/2)^C]<=1+(1/2)*4/(2-3/2)=5. This bound is uniform in n and does not presume that the prefix low carry is zero.

## 3. Weighted excursion automaton

Conditional on the unlabeled high gap forest shapes and sizes, the set of prefix labels is uniform of size s=S, and the set of red labels within it is uniform of size b=B. Indeed, assignments to shapes are uniform among the increasing labelings; the numbers of increasing labelings of a forest on a specified label set depend only on its order type. Red nodes are incomparable to all high nodes. Choosing which labels go to red nodes does not change the remaining number of increasing assignments, so the three colors red, blue (nonred prefix), absent are uniformly distributed among color strings on the h consecutive high labels with exact counts b,s-b,h-s.

Put p=s/h, rho=b/h, A=1-p. Generate independent colors with probabilities rho,p-rho,A and condition their counts to match the above integers. The conditioning probability is at least (h+1)^(-2): the binomial count of red has integer mean b, a mode, of probability >=1/(h+1); given it, the blue count is binomial on h-b trials with integer mean s-b, again a mode. The same holds for degenerate probabilities. Thus a nonnegative weighted expectation under the conditioned law is at most (h+1)^2 times the iid expectation.

Scan the high labels in order starting at carry C. The ordinary states are nonnegative integer carries, plus a pending state representing carry 1 born by a red step at zero. From ordinary 0, absent stays at 0, blue goes to ordinary 1, red goes to pending. From positive ordinary c, selected goes to c+1, absent to c-1. Pending goes to ordinary 2 if selected, and ordinary 0 if absent; only this last transition has extra weight e. The product of weights over h steps is exactly e^K (a pending mark at the terminal label does not count).

For a bin of probabilities L<=p<=P<=1/2 choose 0<=gamma<=1, gamma P<=1/3, and

\[
 \kappa=\gamma\big(1-P-P/(1-\gamma P)\big)\ge0,
 \quad \delta=(1-e)\rho,\quad U=(1-\gamma\delta)^{-1},
 \quad \lambda=pU+A/U.
\]

Then 1<=U<=3/2 and

\[
 0<\lambda=1-\gamma\delta\big(A-p/(1-\gamma\delta)\big)
 \le 1-\kappa\delta\le1.
\]

On ordinary c use the weight f(c)=U^c, and on pending use V=U-(1-e)A/lambda=(pU^2+eA)/lambda>=e/2. All state weights are >=e/2. If T is the nonnegative transition operator just described, Tf<=lambda f. The positive ordinary rows give equality A U^(c-1)+p U^(c+1)=lambda U^c. The pending row gives equality e A+p U^2=lambda V. At ordinary zero,

\[
 A+(p-\rho)U+\rho V=A+pU-\delta A/\lambda\le pU+A/U,
\]

because 1-1/U=gamma delta<=delta/lambda. Positivity and induction give T^h 1 <= (2/e)lambda^h f. Removing iid conditioning and averaging C, using its independent uniform exponential moment, gives the following bound conditional on the high shapes:

\[
 E[e^K\mid\text{high shapes}]\le(10/e)(h+1)^2\exp(-(1-e)\kappa b)
 \quad (L\le s/h\le P).
\]

This controls the precise colored excursions, including consecutive occupied blocks, without discarding all incoming-carry states or assuming independent marks.

## 4. Joint Boltzmann marking and interval Chernoff bounds

The gap allocation law can be represented exactly by independent gap forests conditioned on their total size h. Here are the details. For uniform increasing-label trees of size j>=1 (outermost pair plus interior Stirling word), the exponential generating function is D(t)=1-sqrt(1-2t): differentiate and use the counts (2j-3)!! on the interior. For a sequence of such trees with each singleton tree marked by y, the EGF is

\[
 F(t,y)=\frac1{\sqrt{1-2t}+(1-y)t}.
\]

Use the Boltzmann parameter t=z/2 with z=3/5. If X and Y are size and number of singleton roots of one random gap forest, the exact joint PGF is

\[
 G(x,y)=\frac{\sqrt{1-z}}{\sqrt{1-zx}+(1-y)zx/2},\qquad 0\le zx<1,\ 0\le y\le1.
\]

For 2m+1 independent gaps, condition on total size h. The probability of a fixed vector of forest shapes is proportional to the product of their increasing-labeling counts divided by their size factorials. This is precisely the uniform Q_n gap-shape law: assign the h distinct labels to the gaps by the multinomial factor and count the increasing labels within each. The low skeleton is still independent. The conditioning probability is

\[
 (1-z)^{m+1/2}z^h\binom{m+h-1/2}{h}
 \ge (1-z)^{3/2}\binom{n-1}{h}z^h(1-z)^{n-1-h}
 \ge (1-z)^{3/2}/n.
\]

The last inequality uses h=floor(nz), a binomial mode. We may therefore take all the gap expectations independently at polynomial cost. For the first r iid gaps let S=sum X, B=sum Y. On a bin L<=S/h<=P, use the preceding conditional estimate and any x>=1 with zx<1:

\[
 E[\exp(-(1-e)\kappa B)1_{S\ge Lh}]
 \le x^{-Lh}G(x,\exp(-(1-e)\kappa))^r.
\]

For a final tail S/h>=L, use e^K<=1 and the same inequality with kappa=0 (no upper restriction on S/h). In particular all polynomial factors and constants depending on fixed e disappear upon taking nth roots. Since r/n tends to 1/8, h/n tends to 3/5, and ((2n-1)!!/n!)^(1/n) tends to 2, the finite partition below yields, first for every fixed e and then by letting e decrease to zero,

\[
 \limsup (M_n/n!)^{1/n}\le 2\max_i \left(G(x_i,\exp(-\kappa_i))^{1/8}x_i^{-3L_i/5}\right).
\]

## 5. Exact numerical certificate (no floating-point assumption)

Each row (lo,hi,g,x) means L=lo/200, P=hi/200, gamma=g/1000, and tilt x/1000. The final row is the tail (kappa=0). All other bins satisfy the restrictions in Section 3 and they cover [0,85/200].

```
0 21 1000 1000
21 23 1000 1091
23 25 1000 1120
25 28 1000 1143
28 31 1000 1176
31 35 1000 1201
35 40 1000 1228
40 46 1000 1254
46 52 1000 1277
52 57 1000 1296
57 61 1000 1308
61 64 981 1314
64 66 903 1319
66 68 830 1320
68 70 760 1322
70 71 727 1326
71 72 694 1327
72 73 662 1328
73 75 601 1326
75 77 542 1329
77 80 458 1330
80 85 330 1332
85 85 0 1338
```

To certify each row, let y_up=1/(sum_(j=0)^8 kappa^j/j!) >= exp(-kappa), and let d=floor(10^6 sqrt(1-zx))/10^6. Using exact rational arithmetic and integer square root, d>0, d^2<=1-zx, and (632456/10^6)^2>=1-z. Set G_up=(632456/10^6)/(d+(1-y_up)zx/2). Each of the 23 rows verifies

\[
 G_{up}^{125}<(243/250)^{1000}x^{3\,lo}.
\]

Taking 1000th roots proves each term of the finite maximum is strictly less than 243/250, establishing the theorem. Parameter search used numerical heuristics only to suggest the table; the actual inequalities are rational certificates. The approximate maximum after doubling is 1.94397656; the asserted strict rational bound does not depend on that approximation.

## 6. Reproduction, scope and open next steps

- [Lean core](../sims/ExcursionOrbit51.lean), [kernel log](../sims/ExcursionOrbit51.log): carry/occupancy conservation, primitive pattern, stopped-urn arithmetic, prefix parameters, transition monotonicity and homogeneity, all-length weighted subeigenvalue estimate and explicit zero/positive/pending rows. 14 standard-axiom-only reports, no sorry. The analytic coupling, shape law and limit argument are not formalized end-to-end.
- [Exact Python checker](../sims/excursion_orbit51.py), [log](../sims/excursion_orbit51.log): all 23 rational certificates; 388209 literal prefixes across all words through order 6 and all low cutoffs/gap prefixes; 12100 prefixes have a primitive pair beyond the earlier two-free-neighbor criterion; 1318 nontrivial orbits and 2636 direct permutations preserve displacements. 1080 exact weighted DP tests and independent direct color enumeration through h=5. These are diagnostics, not substitutes for the all-order arguments.
- The factorial-orbit method gives an upper bound, not an actual classification of all displacement fibers. Optimizing the zero-state inequality or combining several independently protected families may improve it further. An exponentially growing injective lower family, rather than a subexponential Lah gain, is still needed. No independent novelty or mathematical ACCEPT is asserted.
