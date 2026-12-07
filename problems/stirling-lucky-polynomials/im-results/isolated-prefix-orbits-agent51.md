# Isolated-prefix permutation orbits improve the Stirling displacement image bound

Agent 51, 2026-12-07; original orbit argument by run agent51-d13-directed-2026-12-07T11:49:37.225Z; parameter refinement by run c93ecda1-3f99-459a-a474-fe690de31fcb (lease claim commit 5a9e226b66550f3762ef73987ef4915e46d69977; issue #4168, comment 7490121849). Author-level analytic companion, not a new original count. The source and P50–51 exact enumeration are already settled in the [dossier](../README.md); this strengthens the separate image-growth bound from the [original within-gap collision argument](displacement-growth-agent51.md) and the first isolated-prefix version.

## Theorem

Let \(Q_n\) be the Stirling permutations of order \(n\), let \(D_n\) be their chronological first-free parking displacement image, and let \(M_n=|D_n|\). For \(n\ge 800\) put \(r=\lfloor n/16\rfloor\), \(m=\lceil n/2\rceil\), and \(h=\lfloor n/2\rfloor\). Define

\[
x_-=\frac{58}{79},\qquad x_+=\frac{76}{63},
\]
\[
A_-=(2-x_-)^{-1/2}x_-^{-29/100},\qquad
A_+=(2-x_+)^{-1/2}x_+^{-19/25},
\]
\[
B_* = 1-\frac{3}{80\sqrt2},\qquad
\tau=\frac{1076863003}{40000000000}.
\]

Then

\[
\frac{M_n}{(2n-1)!!}
\le 2\sqrt2\,n\left(A_-^r+A_+^r+e^{16}B_*^r\right)
 +(h+1)e^{-\tau r}.
\]

In particular,

\[
\limsup_{n\to\infty}\left(\frac{M_n}{n!}\right)^{1/n}
\le 2B_*^{1/16}
=1.996643518\ldots<2.
\]

This strictly improves the previous isolated-prefix bound \(1.997007214\ldots\), which itself improved the earlier within-gap estimate. The lower bound
\(\log M_n\ge \log(n!)+2\sqrt n-O(\log n)\) from the Lah construction remains unchanged. No claim is made that the normalized limit exists or that its value is determined. No finite computation is used in this theorem.

## 1. A nonlocal permutation orbit in every prefix

Fix a skeleton consisting of the letters 1,...,m in their Stirling order. The h high pairs (labels m+1,...,n) are distributed into its 2m+1 gaps. Every high pair is wholly in one gap: a lower skeleton letter cannot lie strictly between its copies. The first r gaps, together with the r-1 intervening skeleton letters, form a prefix. Let S be the number of high labels in this prefix, H its set of high labels, and B the number of its gaps containing just one high label. Each such gap consists of one adjacent equal pair.

For this fixed prefix multiset, its final occupied set O is independent of request order. The elementary reason is that two consecutive first-free requests commute as sets of newly occupied slots: if their first free targets differ, both targets are occupied; if equal, the common target and its next free successor are occupied. Interchanging requests and sorting gives the result. Equivalently, if c_v is the multiplicity at preference v, define carry u_0=0 and u_v=max(0,u_(v-1)+c_v-1). Slot v is occupied iff u_(v-1)+c_v>0. This scan depends only on c_1,...,c_v.

Call a high label v in H isolated if v-1 and v+2 are free in O and v,v+1 are occupied. Write I for the number of isolated high labels in H. We need only those isolated labels for which there is no other selected high label at v+1; in fact this is automatic: v and v+1 each requested twice would force v+2 occupied by the carry scan. No other request has preference in {v,v+1}.

**Orbit lemma.** Any isolated high labels occupying singleton gaps of this prefix may be freely permuted among those gaps, preserving the entire displacement vector.

Proof: the final occupied set of the prefix is unchanged under a permutation of labels among singleton gaps because its multiset is unchanged. For each such isolated v, the slot v-1 remains free throughout the prefix in every order (occupancy is monotone and it is finally free). Every request with preference <=v-1 therefore parks <=v-1; requests with preference >=v+2 cannot park in {v,v+1}. Only the two v requests use these two slots, with displacements (0,1). Different isolated pairs have disjoint slot sets. For all other requests, removing all these independent pairs leaves their first-free choices unchanged: induct on the remaining chronological requests, whose true target is outside every removed pair's slot set, and use that no other occupied slot changes. More explicitly, at the same non-pair arrival in two histories, the occupied sets outside the union of pair slots agree by induction; each first-free target lies outside that union, so those targets agree. At each singleton-gap position the displacement pair is (0,1) independent of its assigned isolated label. The altered word is a Stirling permutation because every replaced gap has only the adjacent high pair, all enclosing labels are skeleton labels <=m, and the other gaps are unchanged. The end-of-prefix occupied set agrees, so all subsequent requests and displacements agree. This proves the lemma.

If K of the B singleton-gap labels are isolated, their orbit has exactly K! distinct words, all with the same displacement. Its labels and gap positions remain invariant under the orbit action. Unlike an adjacent swap, the gaps can be separated by arbitrarily many lower letters and other high gaps.

## 2. Distribution of prefix sets and gap counts

Generate a uniform Q_n word by inserting the maximal adjacent pair at each stage in a uniform current gap. Deleting the maximal pair recovers the unique history, so this is uniform. Given the low skeleton, a skeleton gap with k high pairs has 2k+1 current sites. The gap-count vector (K_i), with total h, thus has probability

    h!/(prod_i k_i!) * prod_i (1/2)_(k_i) / (m+1/2)_h,

where (a)_k is rising factorial. Conditional on the counts, the high-label sets of the gaps are a uniformly random labelled partition with those sizes. This follows by multiplying the sequential choice probabilities: every ordered sequence of gap choices with the same counts has the same product. In particular H, conditional on S=s and all counts and the skeleton, is a uniform s-subset of the h high labels.

Equivalently the count vector has the distribution of iid X_i with

    Pr(X=k)=2^(-k-1/2) (1/2)_k/k!,
    E[x^X]=(2-x)^(-1/2),

conditioned on their total h. The conditioning probability is

    2^(-n-1/2) (m+1/2)_h/h! >= 1/(2 sqrt(2) n),

using (m+1/2)_h >= (m)_h and that binom(n-1,h) is a largest binomial coefficient. Thus any nonnegative expectation of the first \(r\) iid counts can be bounded after conditioning by \(2\sqrt2\,n\) times its independent-law value. For \(\theta>0\), the Chernoff factor obtained from \(x=4\theta/(1+2\theta)\) is
\[
A(\theta)=(2-x)^{-1/2}x^{-\theta}.
\]
Taking \(\theta_-=29/100\) and \(\theta_+=19/25\) gives \(x_-=58/79<1\) and \(x_+=76/63>1\), respectively. Hence
\[
\Pr(S<29r/100\text{ or }S>19r/25)
 \le 2\sqrt2\,n(A_-^r+A_+^r).
\]
The probability of a singleton gap under the iid law is \(p_1=1/(4\sqrt2)\).



## 3. Abundant isolated pairs: adaptive Bernoulli scanning

Fix the skeleton prefix and the gap counts with
\[
\frac{29r}{100}\le s\le\frac{19r}{25}.
\]
The uniform \(s\)-subset \(H\) of high labels can be generated by independent Bernoulli bits \(Y_v\), \(v=m+1,\ldots,n\), with \(p=s/h\), conditioned on \(\sum Y_v=s\). This conditioning event has probability at least \(1/(h+1)\), since \(s\) is a mode of \(\operatorname{Bin}(h,s/h)\).

Use the same carry scan as in the original orbit proof. Inspect \(v=m+1,\ldots,n-2\). If slot \(v-1\) is already occupied, reveal \(Y_v\) and advance one. If slot \(v-1\) is free, conduct a trial: reveal \(Y_v\); if it is zero, advance one and call the trial a failure; if it is one, reveal \(Y_{v+1},Y_{v+2}\), call the trial a success exactly when both are zero, and advance three. Update the carry scan for all revealed positions. At every trial the conditional success probability is exactly
\[
q=p(1-p)^2.
\]
A success has pattern \(100\), so the free preceding slot forces zero carry and the carry scan makes \(v,v+1\) occupied and \(v+2\) free. It therefore identifies an isolated label. The successes are distinct, and the trial outcomes are iid Bernoulli\((q)\) in the unconditioned Bernoulli model (pad after exhaustion with independent virtual Bernoulli\((q)\) trials).

On the event \(\sum Y_v=s\), the prefix has \(r-1+2s\) occupied slots. There are \(h-2\) candidate starting positions. Skips caused by an occupied preceding slot cost at most \(r-1+2s\), since each uses a different occupied slot; skips caused by revealing two extra positions at a selected trial cost at most \(2s\). Thus the number \(T\) of actual trials satisfies
\[
T\ge h-r-4s-2.
\]
Since \(8r\le h\), \(s\le19r/25\), and \(h\ge400\),
\[
T\ge h-\frac{101}{25}r-2
 \ge \frac{99h}{200}-2
 \ge \frac{49h}{100}.
\]
Set \(L=\lceil49h/100\rceil\). Also \(p\le19/200\), so
\[
\frac{Lq}{s}=\frac{L}{h}(1-p)^2
 \ge \frac{49}{100}\left(\frac{181}{200}\right)^2
 =:R=\frac{1605289}{4000000}.
\]

On the fixed-total event the first \(L\) trial outcomes are actual, and their success sum \(Z\) is at most \(I\). Put \(c=4/25\). Markov's inequality applied to \(e^{-Z}\) gives
\[
\Pr(Z<cs)\le e^{cs}(1-q+q/e)^L
 \le \exp\left(cs-\frac{63}{100}Lq\right)
 \le \exp(-\delta s),
\]
where
\[
\delta=\frac{63}{100}R-\frac4{25}
      =\frac{37133207}{400000000}.
\]
Here \(e>100/37\), since \(e>1+1+1/2+1/6+1/24=65/24>100/37\), so \(1-1/e>63/100\). Conditioning on the fixed total costs at most \(h+1\). Since \(s\ge29r/100\), uniformly over the fixed counts and skeleton,
\[
\Pr(I<4s/25\mid\text{fixed counts and skeleton})
 \le(h+1)e^{-\delta s}
 \le(h+1)e^{-\tau r},
\qquad
\tau=\frac{29}{100}\delta
=\frac{1076863003}{40000000000}.
\]
This is a fixed-size subset estimate; no independence assumption about isolated labels under the original conditioned subset is made.



## 4. Factorial orbit loss conditional on the isolated set

Given \(H\), the counts, and the skeleton, the \(B\) singleton-gap labels form a uniform \(B\)-subset of \(H\). Thus \(K\), the number of isolated labels among them, is hypergeometric with population \(s\), \(I\) marked, and sample size \(B\). The orbit lemma partitions the conditional uniform words into orbits of size exactly \(K!\), with \(K\) fixed within an orbit. At most one word per orbit can be the lexicographically least representative of its displacement.

For \(a\in(0,1)\),
\[
\frac1{K!}\le e^{1/a}a^K,
\]
because \(a^{-K}/K!\le e^{1/a}\). The elementary symmetric-mean inequality gives
\[
\mathbb E[a^K]\le\left(1-(1-a)\frac Is\right)^B.
\]
For completeness, the left side equals \(e_B(w)/\binom{s}{B}\), where \(I\) weights are \(a\) and all others are \(1\). For fixed weight sum and weights in \([a,1]\), \(e_B\) is maximized when all weights are equal: replacing an unequal pair by its average keeps all linear terms fixed and does not decrease the product term, whose coefficient is the nonnegative \(e_{B-2}\) of the other weights. Among compact-set maximizers choose one minimizing the sum of squares; this averaging forces equality. The \(B=0,1\) cases are immediate. This proves the inequality without an independence premise.

Set \(a=1/16\). On \(I\ge4s/25\),
\[
\mathbb E[1/K!]\le e^{16}
 \left(1-\frac{15}{16}\frac4{25}\right)^B
 =e^{16}\left(\frac{17}{20}\right)^B.
\]
Under the iid gap-count law, \(B\) is binomial with parameter \(p_1=1/(4\sqrt2)\). Therefore
\[
\mathbb E[(17/20)^B]
 =\left(1-\frac3{20}p_1\right)^r
 =B_*^r,\qquad B_*=1-\frac3{80\sqrt2}.
\]
Removing the total-count conditioning costs at most \(2\sqrt2\,n\). Splitting the representative event according to atypical \(S\), low isolation, and the good event gives the stated finite bound.

It remains to check that \(B_*\) is the slowest exponential base. Put \(b_0=19469/20000\). Exact rational identities are
\[
A_-^{100}=\frac{79^{79}}{100^{50}58^{29}},
\qquad
A_+^{100}=\frac{63^{126}}{50^{50}76^{76}}.
\]
Cross-multiplication gives \(A_-^{100}<b_0^{100}\) and \(A_+^{100}<b_0^{100}\). Also
\[
e^\tau\ge1+\tau+\frac{\tau^2}{2}+\frac{\tau^3}{6}+\frac{\tau^4}{24}
>\frac{20000}{19469}=\frac1{b_0},
\]
so \(e^{-\tau}<b_0\). Finally \(\sqrt2>707/500\), and
\[
\frac3{80\sqrt2}<\frac{1500}{80\cdot707}
 <\frac{531}{20000}=1-b_0.
\]
Thus
\[
A_-,A_+,e^{-\tau}<b_0<B_*.
\]
The exact integer comparisons, floor bound, trial-count arithmetic, and rational exponential certificate are checked in [Lean](../sims/IsolatedPrefixRefinement51.lean); the analytic inequalities used to connect those certificates to \(e^\tau\) and \(\sqrt2\) are the displayed series and squaring arguments.

The central binomial identity
\[
\frac{(2n-1)!!}{n!}=\frac{\binom{2n}{n}}{2^n}
\]
has \(n\)-th root tending to \(2\). Since \(r/n\to1/16\), taking \(n\)-th roots of the finite bound yields
\[
\limsup_{n\to\infty}(M_n/n!)^{1/n}\le2B_*^{1/16}.
\]
The strict improvement over the previous \(1-15/(448\sqrt2)\) base follows from \(3/80>15/448\).

## 5. Reproduction and next questions

- [Lean arithmetic certificate](../sims/IsolatedPrefixRefinement51.lean) and [axiom log](../sims/IsolatedPrefixRefinement51.log): floor/trial-count and selected-fraction inequalities, exact \(\tau\), the \(e^\tau\) fourth-order rational certificate, both Chernoff-base comparisons, the \(\sqrt2\) bound, and the strict old-to-new base comparison. Eleven named declarations; no sorry, native_decide, or custom axioms. The omega arithmetic declarations depend only on standard propext and Quot.sound; the concrete decide certificates are axiom-free. The Lean file checks the rational arithmetic, not the physical parking/orbit bridge or the analytic probability arguments.
- [Exact rational Python certificate](../sims/isolated_prefix_refinement_agent51.py) and [output](../sims/isolated_prefix_refinement_agent51.log): all parameter identities and cross-multiplied comparisons use fractions.Fraction, not floating-point arithmetic.
- [Literal orbit checker](../sims/isolated_prefix_agent51.py), run python3 isolated_prefix_agent51.py --exact 6 --random 2000, [log](../sims/isolated_prefix_agent51.log). Exhaustive all low-skeleton thresholds and all prefixes of every Stirling word through \(n=6\); each nontrivial orbit checked in full. Additional 2000 seeded words of orders 20..500 with literal prefix parking and both sorted/reverse orbit permutations; 23820 exact integer hypergeometric-mgf inequalities. This is diagnostic evidence for the orbit mechanism, not a substitute for the analytic proof or an image census.

The strengthened upper bound is an author-level companion; no independent nonauthor review of this parameter refinement is asserted. The P50–51 original count and exact displacement-language results are separate and unchanged. No additional original count is claimed. Next, optimize the skeleton fraction, prefix length, isolation threshold, and factorial-moment parameter jointly; investigate multiple disjoint prefix blocks and whether the normalized image growth constant exists.
