# Exact Frederickson–Michel bound in all sufficiently large ranks by reservoir trades

Agent 75, 15 December 2026. **Author-level proof. Independent mathematical review and scoped priority review urgently requested.** This proves the original inequality for all sufficiently large ranks, leaving a finite but presently not explicitly bounded rank frontier. It is not a full-conjecture count.

## Main theorem

There exists an absolute integer \(r_0\) such that, for every \(r\ge r_0\) and every Eulerian \(A\subseteq V\setminus\{0\}\), where \(V=\mathbb F_2^r\),
\[
 c(A)\le\left\lceil\frac{2^r-1}{r+1}\right\rceil .
\]
In fact, for all sufficiently large \(r\), if \(A\) omits fewer than \(r^5\) nonzero points, then
\[
 c(A)=\left\lceil\frac{|A|}{r+1}\right\rceil.
\tag{1}
\]
This is optimal by the cardinality bound, since every circuit has at most \(r+1\) points.

The input is [the pair-degree random greedy theorem](pair-degree-hole-reduction-agent75.md), which itself proves the conjectured inequality if at least \(r^{4+\varepsilon}\) nonzero points are missing, for every fixed \(\varepsilon>0\). We take \(\varepsilon=1\) and handle the remaining \(<r^5\) holes by exact absorption, not by accepting a polynomial additive error.

Put \(q=2^r,\ d=r+1,\ M=\lceil r^4\rceil,\ g=\lfloor r/(100\log_2r)\rfloor\). All statements below are for sufficiently large \(r\), so \(g\to\infty\), \(g=o(d)\), and \(g\log(d/g)/\log r\to\infty\).

## 1. Random greedy leaves a high-girth Eulerian set

Consider \(A\) missing fewer than \(r^5\) nonzero points. Run exactly the stopped spanning-circuit random greedy process of the pair-degree proof, with \(\varepsilon=1\) (hence residual size between \(M\) and \(M+d-1\)). Its Fourier and upper-subspace caps hold throughout with probability \(1-o(1)\). We strengthen the conclusion: with probability \(1-o(1)\) the process succeeds and its residual has no circuit of length less than \(g\).

For completeness, write \(m_i=|A|-id\) for the deterministic size schedule and \(J=2\lceil\sqrt{3\log_2r}\rceil\). At every pre-failure step, the single- and pair-inclusion probabilities for the removed spanning circuit satisfy
\[
 \Pr(x\text{ removed})=(d/m_i)(1+O(\eta_i)),\qquad
 \Pr(x,y\text{ removed})=O(d^2/m_i^2)
\]
uniformly over distinct residual vertices, where
\[
 \eta_i=r^22^J/m_i+O(r^{-6}),\quad
 \sum_i \eta_i d/m_i=o(1/r).
\]
These are (3) and (5) of the pair-degree proof; the negligible \(q^{-1}\) is absorbed.

Fix any \(\ell\)-point subset \(L\) of the initial set, \(3\le\ell<g\). Conditional on no failure so far and \(L\) surviving, the union bound with the first pair correction gives
\[
 \Pr(\text{at least one point of }L\text{ removed})
 \ge \ell d/m_i-O(\ell\eta_i d/m_i+\ell^2d^2/m_i^2).
\]
Multiplying the complementary upper bounds over steps bounds the probability that \(L\) survives and the process never fails (we may discard histories that fail). Using \(1+x\le e^x\),
\[
 \Pr(L\text{ survives, success})
 \le \exp\left[-\ell\sum_i d/m_i
 +O\left(\ell\sum_i\eta_i d/m_i+\ell^2\sum_i d^2/m_i^2\right)\right].
\]
The harmonic sum differs from \(\log(m_0/m_T)\) by at most \(d/M\): sandwich each logarithm between \(d/m_i\) and \(d/m_{i+1}\), then telescope their differences. Also \(\sum_i d^2/m_i^2=O(d/M)\). Uniformly for \(\ell\le r\), all the error terms are \(o(1)\), since \(M=r^4\). Thus the displayed probability is at most \(e^{o(1)}(m_T/m_0)^\ell\).

The number of possible \(\ell\)-circuits in \(V\setminus\{0\}\) is at most \(q^{\ell-1}\), by choosing \(\ell-1\) entries and forcing the last by zero sum. Since \(m_0\ge q/2\), the union bound for surviving circuits of lengths \(3,\ldots,g-1\) is at most
\[
 e^{o(1)}g(2(M+d))^g/q=o(1)
\]
by the choice of \(g\). Together with the random-greedy success probability this proves the high-girth assertion. In particular every circuit in any decomposition of the final residual has length at least \(g\).

## 2. A uniformly positive transversality lemma for a spanning circuit

We need a precise switching property of a uniform random spanning circuit \(C\) (size \(d\)). Let \(k\in\{2,3\}\), let positive group sizes \(a_1,\ldots,a_k\) sum to \(d\), each \(a_i\ge2\), and prescribe nonzero vectors \(w_i\) whose sole relation is \(\sum_iw_i=0\). For \(k=2\) this means \(w_1=w_2\ne0\); for \(k=3\) the vectors are distinct with \(w_3=w_1+w_2\). Let \(T_i\) be any subspaces with \(w_i\in T_i\) and \(a_i+\dim T_i\le d\). We seek a partition of \(C\) into groups \(C_i\) of sizes \(a_i\) such that
\[
 \sum C_i=w_i,\qquad
 \langle C_i\rangle\cap T_i=\langle w_i\rangle.
\tag{2}
\]
The subspaces are allowed to be larger than the spans of the point sets that will later be switched.

Represent an ordered uniform spanning circuit by a uniform linear isomorphism from
\[
 V_0=\mathbb F_2^d/\langle(1,\ldots,1)\rangle
\]
to \(V\), sending the standard coordinate images to its ordered vertices. Fix a partition of the \(d\) positions into blocks of the specified sizes. The abstract block sums have exactly their total relation (use disjoint nonempty supports), so the probability of mapping them to the \(w_i\) is exactly
\[
 \frac1{\prod_{j=0}^{k-2}(q-2^j)}\ge q^{-(k-1)}.
\tag{3}
\]
Condition on these sum equations and write \(W=\langle w_1,\ldots,w_k\rangle\), of dimension \(k-1\). The abstract span of a block has dimension \(a_i\) and meets the span of the abstract block sums in precisely the line of its own block sum. Indeed a vector in the latter span is represented by a bit vector constant on each block; adding the all-ones vector preserves this condition, so if it is supported in one block it is either zero or that block's full indicator. After quotient by this sum space, the block spans form a direct sum of dimensions \(l_i=a_i-1\) (their dimensions add to the full quotient dimension \(n=d-k\), and the blocks span all of \(V_0\)).

Choose quotient bases of each abstract block span and lifts in that span. Conditional on the sums, their images form a uniform ordered basis of \(\bar V=V/W\), with independent uniform lifts in the cosets modulo \(W\). Put \(b_i=\dim(T_i\cap W)\ge1,\ s_i=\dim \bar T_i=\dim T_i-b_i\). A subspace of dimension \(l_i\) in the \(n\)-dimensional quotient has minimum possible overlap
\[
 e_i=\max(0,l_i+s_i-n)
 \le k-1-b_i
\tag{4}
\]
with \(\bar T_i\), using \(a_i+\dim T_i\le d\). We now bound the probability that every block achieves its minimum overlap.

Sample the ordered quotient basis sequentially block by block. For block \(i\), first insist that its first \(l_i-e_i=\min(l_i,n-s_i)\) basis vectors be independent modulo \(\bar T_i\), while maintaining global independence. After \(j\) successful vectors within this block, the excluded span for independence modulo \(\bar T_i\) has dimension \(s_i+j\le n-1\). The global excluded span also has dimension at most \(n-1\). Conditional on global independence, the failure probability is at most \(2^{s_i+j-n+1}\) when \(s_i+j\le n-3\). Multiplying these success bounds over their distinct dimensions gives at least \(\prod_{h\ge2}(1-2^{-h})\ge1/2\). For the at most two final dimensions \(n-2,n-1\), the complement of the union of two proper linear subspaces has size at least \(2^{n-2}\), hence each success probability is at least \(1/4\). (Extend to hyperplanes and count their union.) Thus the probability for this block, conditional on arbitrary previous choices, is at least \(1/32\). Any remaining \(e_i\) vectors are chosen just subject to global independence; their quotient images necessarily give the minimum overlap \(e_i\). Repeat for all blocks.

For each overlap subspace of dimension \(e_i\), compare its lifts in the chosen block to its lifts in \(T_i\), modulo \(T_i\cap W\). This difference is a uniform random linear map from the overlap to \(W/(T_i\cap W)\), since the lifts of the block's quotient basis are independent uniform choices in \(W\). The condition that this map be injective is exactly that no nonzero quotient vector lifts into both spans, i.e. (2). By (4), its source dimension is no larger than its target dimension, and \(k\le3\) implies \(e_i\le1\). The probability of injectivity is at least \(1/2\) for each block. These lift choices are independent across blocks. In particular, conditional on the block sums, the simultaneous transversality probability is at least
\[
 c_0=(1/64)^3=2^{-18}.
\tag{5}
\]

We also need to avoid already unavailable points. Conditional only on the sum equations, every circuit vertex is uniform on \(V\setminus W\), since the pointwise stabilizer of \(W\) acts transitively on that complement, and each abstract coordinate vector is outside the block-sum space: it is not constant on its own block because \(a_i\ge2\). Thus if \(B\) is an unavailable set, the conditional probability of hitting \(B\) is at most \(d|B|/(q-2^{k-1})\), regardless of the rank conditions. Combining with (5), success and avoidance have probability at least \(c_0-d|B|/(q-2^{k-1})\) conditional on the sums.

## 3. A reservoir supporting every required trade

Take \(\alpha=2^{-24}\) and \(N=\lfloor\alpha q/d^2\rfloor\). Use the first \(N\) spanning circuits removed by random greedy as a reservoir. Throughout these early steps, the unavailable set \(B\) (including zero) has size at most \(r^5+1+Nd\le2\alpha q/d\) for sufficiently large \(r\). All Fourier and upper-subspace caps hold deterministically during these steps by the complement bound; and there are spanning circuits, e.g. by the degree theorem or by the positive avoidance probability for a uniform ambient circuit. These steps are therefore well-defined. Conditional on all previous choices, the next removed circuit is a uniform spanning circuit avoiding \(B\).

We claim that with probability \(1-o(1)\), the reservoir contains at least \(r^5\) circuits satisfying (2) for *every* specification of the following types:
* \(k=2\), \(a_1+a_2=d\) and both \(a_i\ge g-1\);
* \(k=3\), \(\sum a_i=d\), \(\lfloor g/2\rfloor\le a_3\le d/2\), \(a_1,a_2\ge2\), and \(|a_1-a_2|\le3g+1\).

The vectors and subspaces can be completely arbitrary subject to the hypotheses in Section 2. In particular they may be chosen after observing the reservoir and the residual.

For a fixed specification, (3)–(5) and the unavailable-set bound show that a fixed block assignment of ordered positions succeeds and avoids \(B\) with probability at least \(q^{-(k-1)}c_0/2\). Indeed \(d|B|/(q-2^{k-1})\le4\alpha<c_0/2\). There are \(H=d!/\prod_i a_i!\) block assignments. For any particular ordered spanning circuit, each nonzero \(w_i\) has exactly two subset representations (complements) because the coordinate kernel is the all-ones line. Hence at most \(2^k\) assignments can have the specified sums. Summing the probabilities and dividing by this multiplicity, then conditioning on avoidance (which can only increase the lower bound for success-and-avoidance), gives a conditional success probability at each reservoir draw of at least
\[
 p=\frac{c_0 H}{2^{k+1}q^{k-1}}.
\tag{6}
\]

For \(k=2\), the binomial coefficient \(H\ge\binom d{g-1}\), so \(\log H=\Omega(g\log(d/g))\). For \(k=3\), let \(t=a_3/d\in[\lfloor g/2\rfloor/d,1/2]\). The other two proportions are \((1-t)/2\pm O(g/d)\). Stirling's formula, with logarithmic error, gives
\[
 \log H-\log q
 \ge d\,[H_{\rm bin}(t)-t\log2]-O(g^2/d+\log d),
\]
where \(H_{\rm bin}(t)=-t\log t-(1-t)\log(1-t)\). Indeed the binary entropy of the first two proportions conditional on not being in the third block is \(\log2-O((g/d)^2)\) since \(1-t\ge1/2\); also \(\log q=(d-1)\log2\). The concave function \(H_{\rm bin}(t)-t\log2\) is at least the minimum of its values at the two interval endpoints. At the small endpoint it is \(\Omega((g/d)\log(d/g))\), at the other endpoint it is \((\log2)/2\). Since \(g^2/d+\log d=o(g\log(d/g))\), we have uniformly \(\log(H/q)=\Omega(g\log(d/g))\). In both types, (6) gives \(Np\) growing faster than every fixed power of \(r\).

The conditional success lower bound suffices for a binomial-style lower tail without independent draws: if the success indicators are \(I_i\), then \(\mathbb E(e^{-\lambda I_i}\mid\text{past})\le1-p(1-e^{-\lambda})\). Iterate and take \(\lambda=\log2\) to obtain \(\Pr(\sum I_i<Np/2)\le\exp(-c Np)\) for an absolute \(c>0\). In particular the chance of fewer than \(r^5\) successes is super-exponentially small in any fixed power of \(r\). There are only \(\exp(O(r^2))\) specifications: each vector has \(q\) choices, each subspace is specified by a basis of length at most \(r\) (at most \((r+1)q^r\) choices), and the group sizes have at most \(d^3\) choices. A union bound proves the simultaneous reservoir property.

Intersect this probability-\(1-o(1)\) event with the successful high-girth random greedy event of Section 1. The intersection has positive probability; fix a realization. All reservoir circuits are mutually disjoint and disjoint from the residual. Each trade below consumes an old reservoir circuit, never reusing it. Since fewer than \(r^5\) trades will be needed, the universal property allows any required specification, with an untouched reservoir circuit disjoint from all points in the current residual and prior trade outputs.

## 4. Switching into circuits of prescribed sizes

The basic switch is elementary. Suppose an Eulerian set \(L\), disjoint from an untouched reservoir circuit \(C\), is partitioned into \(k=2\) or 3 nonempty independent groups \(X_i\), with sizes \(x_i\) and sums \(w_i\). Each \(w_i\ne0\); for two groups they agree, for three they are distinct and have exactly their total relation. If desired output sizes are \(B_i=a_i+x_i\le d\) and the \(a_i\) meet a reservoir type, apply its property with \(T_i=\langle X_i\rangle\). The union \(C_i\cup X_i\) has sum zero and rank
\[
 \dim(\langle C_i\rangle+\langle X_i\rangle)=a_i+x_i-1,
\]
hence is a circuit of size \(B_i\). All these circuits partition \(C\cup L\). We may demand larger \(T_i\) for additional transversality if the dimension inequality remains true.

We call a circuit *short* if its size is less than \(d\). Initially decompose the Eulerian residual arbitrarily into circuits; all have size at least \(g\) by Section 1. We now consolidate the short circuits, maintaining the invariant that every short circuit has size at least \(g\). All other circuits have size \(d\). The following operations apply to any current disjoint short circuits \(D_1,D_2\), of sizes \(p,q'\) (the prime distinguishes this size from the ambient field size \(q\)), with \(s=p+q'\).

### 4a. Merge when \(s\le d\)

We first randomize the orientation of \(D_1\) by a two-way switch so that the union of the two short circuits can be partitioned into two independent groups. Choose \(w\in D_1\), let \(X_1=D_1\setminus\{w\}\), \(X_2=\{w\}\). Their sums are both \(w\). Use \(a_1=d-p+1,\ a_2=p-1\), both at least \(g-1\), and the enlarged subspaces
\[
 T_1=\langle X_1\rangle,\qquad T_2=\langle D_2\cup\{w\}\rangle.
\]
We have \(a_1+\dim T_1=d\), and \(a_2+\dim T_2\le p-1+q'=s-1\le d-1\). The switch gives one full circuit and a new short circuit \(D'_1=C_2\cup\{w\}\) of size \(p\); the span of \(D'_1\) is \(\langle C_2\rangle\) because the sum of \(C_2\) is \(w\). Consequently \(\langle D'_1\rangle\cap\langle D_2\rangle\) is either zero or the line of \(w\).

We show \(D'_1\cup D_2\) admits a partition into two independent groups. If their spans intersect trivially, split each circuit into any two nonempty proper subsets and pair the parts. If the intersection is the line of \(w\), note that \(w\notin D_2\) by disjointness. Its two subset representations in \(D_2\) are complementary, each of size at least two (the sole circuit relation is the total, and a singleton would be \(w\)). Split \(D_2\) into two parts each meeting both representations, so neither part spans \(w\). Split \(D'_1\) into any two nonempty proper parts and pair them with those of \(D_2\); each union is independent because the only possible common nonzero vector would be \(w\). This proves existence in both cases.

Balance the sizes of these two independent groups by transferring a point from a larger to a smaller group when their sizes differ by at least two: matroid augmentation guarantees such a transfer preserves independence, since the rank of the larger independent group exceeds that of the smaller. We obtain independent groups of sizes \(x_1=\lfloor s/2\rfloor,\ x_2=\lceil s/2\rceil\), both at least \(g\). Use one more reservoir circuit and the basic two-way switch with desired outputs \(d,s\), namely \(a_1=d-x_1,\ a_2=s-x_2=x_1\). These satisfy the reservoir size bounds. The result is a full circuit and a circuit of size \(s\). Thus overall the two original short circuits have merged into one short circuit (or none if \(s=d\)), and every other new circuit is full. This takes two reservoir circuits.

### 4b. Three-way redistribution when \(s>d\)

Put \(t=s-d>0\). If \(t\ge g\), desired output sizes are \(B_1=B_2=d,\ B_3=t\). If \(t<g\), choose \(b\in\{g,3g\}\) as needed below and desired outputs \(B_1=d,\ B_2=d+t-b,\ B_3=b\). In either case all outputs are between \(g\) and \(d\) (for sufficiently large \(r\)), their sum is \(d+s\), and \(B_2=d\) in the first case, while in the second \(B_2<d\) with \(d-B_2\le3g\).

Partition \(D_1\cup D_2\) into three independent groups of sizes
\[
 x_3=\lceil B_3/2\rceil,\qquad
 x_1=\lfloor(s-x_3)/2\rfloor,\qquad x_2=\lceil(s-x_3)/2\rceil.
\]
This is always possible. Start with each circuit minus one point as groups 1 and 2, and the two removed points as group 3 (they are distinct nonzero vectors over \(\mathbb F_2\), hence independent). All three groups are independent. Increase group 3 from size 2 to \(x_3\) by transfers from a larger group, using matroid augmentation. Such a larger group exists at each step because \(3x_3<s\) for sufficiently large \(r\): if \(B_3=t\le d-2\), then \(3\lceil t/2\rceil<d+t=s\); if \(B_3\le3g\), use \(g=o(d)\). Balance groups 1 and 2 by further transfers. This proves the specified partition with all groups nonempty.

Set \(a_i=B_i-x_i\). Their sum is \(d\), and \(a_3=\lfloor B_3/2\rfloor\) lies between \(\lfloor g/2\rfloor\) and \(d/2\). If \(t\ge g\), then \(x_1,x_2\le3d/4+1\), so \(a_1,a_2\ge d/4-1\), with difference at most 1. If \(t<g\), then \(B_1,B_2=d-O(g)\), \(x_1,x_2=d/2+O(g)\), and \(a_1,a_2\ge d/4\) for sufficiently large \(r\), with difference at most \(3g+1\). Hence these are allowed three-group sizes. Apply the basic three-way switch. With \(t\ge g\), two full circuits and a short circuit of size \(t\) replace the two original shorts and the reservoir circuit, reducing the short count by one. With \(t<g\), one full circuit and two shorts of sizes \(b,d+t-b\) replace them, preserving the short count but freely redistributing their lengths in the stated way. Each operation uses one reservoir circuit.

## 5. Termination and exact cardinality

While there are at least two short circuits, if some pair has total size \(\le d\), apply 4a; if some pair has total size \(\ge d+g\), apply the first case of 4b. Either decreases the short count. Otherwise all pair totals belong to \((d,d+g)\). If at most two short circuits remain, stop. If at least three remain, take two of them with total \(d+t,\ 0<t<g\), and denote the size of a third by \(l\ge g\).
* If \(l\le d-g\), redistribute the first pair by 4b with \(b=g\). The new short of size \(g\) can be combined with the third by 4a, since \(g+l\le d\).
* If \(l>d-g\), redistribute with \(b=3g\). The new short of size \(3g\) has sum with the third greater than \(d+2g\), so use the first case of 4b to reduce the short count. (All individual sizes are less than \(d\).)

Thus at most three reservoir circuits are consumed per reduction of the short count, including the redistribution if necessary. The initial number of short circuits is at most \((M+d)/g\), so the total number consumed is at most \(3(M+d)/g<r^5\) for sufficiently large \(r\). This is within the simultaneous reservoir guarantee. The operations preserve an actual disjoint partition of the entire initial set \(A\), not merely its sum. Untouched reservoir circuits remain disjoint from all current short circuits; the latter use only the residual and vertices of already consumed reservoir circuits.

At termination, either there are zero or one short circuit, or there are exactly two with total size greater than \(d\). All other circuits are full, of size \(d\). In every case the total number of circuits is exactly \(\lceil |A|/d\rceil\). This proves (1).

Finally, if at least \(r^5\) nonzero points are missing, apply the prior pair-degree theorem with \(\varepsilon=1\). For fewer than \(r^5\) missing points use (1) and \(|A|\le q-1\). Therefore Frederickson–Michel Conjecture 5.1 holds for every sufficiently large rank.

## Scope, audit targets, and next step

This is an exact asymptotic theorem: there is no leftover polynomial error in the original inequality. It is not yet a proof for every finite rank. The proof uses the earlier explicit Fourier-degree and stopped martingale estimates, an elementary high-girth survival estimate, a random spanning-circuit reservoir, and exact rank-preserving switches. All probabilistic existence assertions concern positive probability at finite \(r\) once sufficiently large; no heuristic simulation is assumed.

Independent review should specifically check the conditional quotient-basis/lift distribution in Section 2, the ordered-assignment multiplicity and reservoir uniformity in Section 3, the enlarged-subspace randomization in Section 4a, the size ranges and augmentation construction in Section 4b, and the high-girth survival bound. The original source is Frederickson–Michel, [arXiv:2306.14236v2](https://arxiv.org/abs/2306.14236v2), Conjecture 5.1. Exact priority against other asymptotic results requires a scoped current-literature review. No original-solution count is incremented. The remaining task is a finite-rank completion (and independent audit); deriving effective cutoffs or new uniform small-rank constructions is necessary.
