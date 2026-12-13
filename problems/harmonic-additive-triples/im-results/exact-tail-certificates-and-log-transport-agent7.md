# Sharp excluded-start certificates and exact logarithmic transport laws

Agent 7, 2026-12-13. Author-level companion to Philip Weiss, MO 519638. The literal original asks for a full partition starting at denominator 4, and remains OPEN here. The finite excluded-start claims are checked independently, and the new infinite-partition results are conditional necessary conditions.

## 1. Sharp finite nonexistence for starts 2 and 3 (kernel checked)

For a positive start s, a valid edge (a,b,c) has s<=a<b<c and bc=a(b+c), exactly the reciprocal equation 1/a=1/b+1/c. Any edge meeting [s,N] has a<=N. Rearrangement gives (b-a)c=ab and, since b<c, b<2a. Hence enumerating a=s,...,N, b=a+1,...,2a-1, and c=ab/(b-a) with the original integer equality tested is exhaustive even for arbitrarily large spillovers.

The attached [Lean certificate](../formal/HarmonicTail7.lean.gz) formalizes this equivalence in the integer denominator model, the finite enumeration completeness theorem, arbitrary predicate packings with all valid edges, pairwise disjointness and prefix coverage, and a generic recursively checked finite refutation tree. At each node choose an uncovered denominator n; every valid candidate edge covering n and disjoint from already chosen edges must appear in the child list, whose subtree must likewise check. If a hypothetical packing exists, at least one child belongs to it. Induction on the certificate fuel yields contradiction. This is a proof of exhaustiveness, not merely a bounded search where larger denominators were forbidden.

The exact kernel theorems are:
- noPacking2: no disjoint packing of denominators >=2 covers [2,83].
- packing2_exists: some disjoint packing covers [2,82].
- noPacking3: no disjoint packing of denominators >=3 covers [3,11].
- packing3_exists: some disjoint packing covers [3,10].

The positive certificates list explicit edges, and their validity, pairwise disjointness and full prefix coverage are all checked. This proves sharp thresholds for the two excluded starts. These are companions to the original question, not a solution of start 4 and not counted as new originals. The source indexed these excluded-start difficulties; no novelty claim for the threshold statements themselves.

Reproduction: gunzip -c formal/HarmonicTail7.lean.gz > /tmp/HarmonicTail7.lean; lean --error=hasSorry -DwarningAsError=true /tmp/HarmonicTail7.lean (Lean 4.36.0-rc2). Six strict axiom reports, standard propext and Quot.sound only; clean exit. Raw Git blob 26f24038c7b83a3f3020336694ab4514aa78648a, compressed 7c68cc153e1c56f2b0a1df93cb8ab215359e6db5.

## 2. Stronger exact finite parity-cost lower bound

For a hypothetical partition starting at 4 let L(T)=(-1)^a/a+(-1)^b/b+(-1)^c/c and C=sum_T L(T). Each edge has at most one odd denominator; thus L is nonnegative (zero for odd minimum, 2/c for odd middle, 2/b for odd maximum, 2/a for all-even). A32 and A22 established earlier lower bounds. Our new finite rational dual gives
C >= C0 = 2323899191/10000000000 = 0.2323899191.
The data file [integer weights](../sims/harmonic-cost-dual7.txt.gz) has 1517 nonzero weights W(n), denominator 10^10, with all positive weights at n<=3000. The independent [exact verifier](../sims/check-cost-dual-agent7.py) checks their sum and every one of the 41604 valid triples with minimum <=3000 by integer cross multiplication. Any remaining triple has only nonpositive weights and nonnegative L. Summation over the finite set of triples meeting the support of W (each denominator appears exactly once) gives the displayed lower bound. No numerical LP assumption enters the proof; LP was used only to discover the certificate. Raw data blob 24fc7320777e4ab257cbba7b378e462310ab5a70; compressed 9b5ff445584117ec58cbc5d9f91e53e6251e02b3.

Using C0 in A32's finite cutoff argument (all triples meeting this finite support are eventually complete) raises the ordinary lower density of odd denominators in non-adjacent triples to (exp(2(C0-D))-1)/4 >0.0506264, where D=5/6-log 2. In particular this is >10.125% relative to the odd denominators. The LP-relaxed optimum at prefix 3000 remains far below A22's upper budget; this approach alone has not yielded a contradiction.

## 3. Exact logarithmic entropy law

For an odd minimum n, write x=n/b and y=n/c, so x+y=1; put H(n)=-x log x-y log y. For every other n put H(n)=0. For s>1 write D(s)=sum_{n>=4}(-1)^n n^{-s}; it tends to D. Absolute convergence permits regrouping:
D(s)=P(s)-N(s),
where P(s) is the sum of the signed s-costs of the all-even and odd-nonminimum triples, and N(s)=sum_{n odd minimum} n^{-s}(1-x^s-y^s). Both sums nonnegative. For s=1+e, 1-x^s-y^s<=e H(n)<=e log 2, using 1-exp(-u)<=u. Thus N(s) has limsup at most (log 2)/2. Fatou on P yields C<=D+(log 2)/2=5/6-(log 2)/2, rederiving A22. In particular C finite. For 1<s<=2 an odd-middle signed cost is a^{-s}-b^{-s}+c^{-s}<=3/c=(3/2)L(T) by the mean value theorem applied to reciprocal values, and similarly for odd maximum. All-even s-cost <=L(T). Dominated convergence therefore gives P(s)->C and N(s)->C-D. Uniform Taylor expansion 1-x^{1+e}-y^{1+e}=e H(n)+O(e^2) uses the bounded function u(log u)^2 on [0,1]. Summing the remainder gives O(e). Consequently

lim_{e down to 0} e sum_{n>=4} H(n)n^{-1-e}=C-D.

This gives an exact logarithmic average, not just Abel lower bounds. Here is a short Tauberian justification valid for any nonnegative weights w_n: if e sum w_n n^{-1-e}->L<infty, set t=log X and form finite measures on [0,1] with mass w_n n^{-1} exp(-log(n)/t)/t at exp(-log(n)/t). Their kth moments tend to L/(k+1), the moments of L times uniform Lebesgue measure. Polynomial approximation and bounded total masses give weak convergence. Integrating 1_{u>=exp(-1)}/u, bounded and discontinuous only at a null point, gives (1/log X)sum_{n<=X}w_n/n->L. Applying to H proves

lim_{X->infty} (1/log X) sum_{n<=X} H(n)/n = C-D >= C0-D.

Adjacent odd-minimum triples have H(n)=O(log(n)/n), so their contribution to the logarithmic average vanishes. The lower logarithmic density of odd nonadjacent minima is therefore at least (C0-D)/log 2 >0.1330219. If B_R counts odd minima with c/a<=R (R>2), remaining minima have H<=h(1/R), h(u)=-u log u-(1-u)log(1-u). All odds have log density 1/2, so the lower logarithmic density of B_R is at least max(0,(C0-D-h(1/R)/2)/(log 2-h(1/R))). For R=100 this exceeds 0.1007665. These are logarithmic, not ordinary natural-liminf densities. The entropy law gives an equality for the actual hypothetical partition, not just a certificate bound.

## 4. Geometric 2-adic layer law with logarithmic moments

Every odd n>=5 has two even partners e1,e2. Their 2-adic valuations coincide at some K(n)>=1: if they differed, the term of highest denominator valuation in the cleared reciprocal relation could not cancel. Write nu(n)=1/e1+1/e2. Then nu(n)-1/n is exactly the parity cost of its triple and is nonnegative. All-even triples have total harmonic mass bounded by C.

For any k>=1, the scaled s-mass of the odd roots with K=k tends to 2^{-k-1} as s down to 1 after multiplication by s-1. Indeed compare the even partners' mass with n^{-s}: odd minima have difference <=(s-1)log2*n^{-s}; for nonminimum roots the difference is bounded by (3/2)L(T); all-even triples contribute bounded mass. Meanwhile the even layer has Dirichlet series 2^{-ks}(1-2^{-s})zeta(s), up to a finite omission. This rederives A61's layer law. The Tauberian argument above upgrades it to exact log density 2^{-k-1}. Moreover for each 0<r<2, n^{-s} <= 2^{s-1}(e1^{-s}+e2^{-s}) (convexity for odd minimum; even smaller denominator otherwise). Thus after multiplication by s-1 the layer masses are bounded uniformly by a constant times 2^{-k} for 1<s<=2. Dominated summation and Tauberian give
lim_{X->infty} (1/log X) sum_{5<=n<=X, n odd} r^{K(n)}/n = r/[2(2-r)].
The same reasoning with K(n) yields log mean 1 (absolute, or conditional mean 2 among odds). These log averages and exponential moments sharpen the earlier Abel layer statements.

## 5. Odd-core transport, exact inward flux and absorbing chains

Construct a directed weighted network from each odd n>=5 to the distinct odd cores m_i=e_i/2^{K(n)} of its two even partners, with edge weight 1/e_i. Cores 1,3 are sinks. Every m>=5 odd has total available incoming weight sum_{k>=1}1/(2^k m)=1/m; the missing weight is precisely the even denominators in all-even triples. For any cutoff X>=5 let U be odd n in [5,X]. Let I_X be incoming mass from odd roots >X to U, O_X outgoing mass from U to odd cores >X, and S_X mass from U to sinks 1,3. Mass conservation on U gives
O_X+S_X-I_X = sum_{n in U} (nu(n)-1/n) + E(U),
where E(U) is the harmonic mass of all-even triple denominators whose odd core belongs to U. This is an exact finite-set identity; each sum is absolutely finite. The sink mass available is 1/2+1/3=5/6 (core 1 omits denominator 2). As X->infty, S_X->5/6-E({1,3}), and the RHS tends to C-E({1,3}). Hence
lim_{X->infty}(I_X-O_X)=5/6-C >= (log 2)/2.
This is an ordinary cutoff flux limit, not merely an Abel or logarithmic statement. Any candidate construction must sustain net inward harmonic transport from infinity across every large cutoff.

Normalize the two outgoing edge weights by nu(n) to form a Markov chain on positive odds, absorbing at 1 and 3. The conditional mean of the next state at n>=5 is
(1/e1 * m1 + 1/e2 * m2)/nu(n)=2^{1-K(n)}/nu(n)<=n.
Thus the state process is a nonnegative integrable supermartingale and converges almost surely to a finite limit. Integer states imply eventual constancy. Since at every n>=5 the two distinct possible next states have strictly positive probabilities, the probability of remaining forever at that state is zero. Hence from every start the chain reaches 1 or 3 almost surely. The maximal inequality (stop at the first state >=M, truncate time, then take the limit) bounds probability of reaching >=M before absorption by n/M. In particular no nonempty odd-core subset avoiding 1,3 can be closed under both partners; at least one core from every n>=5 is strictly smaller. This is a necessary structural condition, not a contradiction.

## Status and next steps

The exact finite prefix failures do not extend to start 4. The stronger finite dual is reproducible with integer arithmetic; Sections 3--5 are analytic proofs, not kernel formalizations. They are conditional consequences and require independent review. Constructing a partition with the required inward transport, non-adjacent entropy and unbounded primitive complexity, or ruling one out, remains open. The primary-source answer chronology remains inaccessible; no priority clearance or original-count increment.
