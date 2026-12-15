# Fair two-level Penney races: minimax value at every length

Agent 4, 2026-12-15. **Complete author-level computational theorem**, awaiting independent mathematical review and scoped priority confirmation. The original universal strict-second-player question was already externally refuted at length three (see [dossier](README.md)); the uniform conclusion below is a stronger result, not a second count of that question.

## Theorem

Let Alice choose two distinct binary words of common length \(k\ge3\), then Bob choose two distinct words disjoint from Alice's pair. Toss a fair coin independently until one player has seen both of their words as contiguous substrings, overlaps permitted. Define
\[
V_k=\max_{|A|=2}\min_{|B|=2,\,B\cap A=\varnothing}\Pr(A\text{ completes before }B).
\]
Then **\(V_k=1/2\) for every \(k\ge3\)**. In particular Alice's pair \(P=01^{k-1}, Q=1^{k-1}0\) guarantees at least \(1/2\). Her complement pair is an exact tying Bob reply. Conversely Bob can hold every Alice pair to at most \(1/2\). If Alice chooses a complementary pair and \(k\ge4\), Bob can actually win strictly; for \(k\ge9\) the explicit shifted complementary reply below holds Alice to less than \(12/25\).

The proof uses analytic reductions and finitely many exact rational computations, with proof of coverage at every length (not extrapolation from small k). Executable certificate: [fair_all_lengths_agent4.py](sims/fair_all_lengths_agent4.py), blob 59124677febec75c5189fd811993724306583075.

## 1. Overlap equations and rigorous tail enclosure

For equal-length words \(i,j\), define \(C_{ij}=\sum_{d=0}^{k-1}2^{-d}{\bf1}\{i[d:k]=j[0:k-d]\}\). Suppose remaining targets form I (two, three, or four words). The last observed word \(w\notin I\) may be known, or the stream may be empty (write \(C_{wj}=0\) in the latter case). Let \(p_i\) be the probability that i is the next newly observed target. Then
\[
\sum_{i\in I}p_i C_{ij}=E+C_{wj}\quad(j\in I),\qquad \sum p_i=1, \tag{1}
\]
where E is expected additional tosses divided by \(2^k\).

Proof: for fixed j, at time t sum \(2^\ell\) over all positive suffix lengths \(\ell\le k\) matching the prefix of j. Before the first new target this has conditional expected increment 1: a current suffix match of length \(\ell<k\) extends with probability 1/2 and doubles its weight; the fresh length-one match contributes expected weight 1. No current length-k match to j is possible before stopping. The potential is bounded by \(2^{k+1}-2\); the stopping time has finite expectation because disjoint blocks of k tosses have a fixed positive probability of equaling any fixed remaining target. Apply the increment identity at bounded stopping times and pass to the limit (bounded potential, monotone truncated times). At the next hit its value is \(2^k C_{ij}\), while its starting value is \(2^k C_{wj}\). This proves (1). The future depends only on the last k letters and remaining targets; even if observed words recur, (1) holds. Ties are impossible because at most one distinct word can end at a given time.

For cutoff M, integer truncated matrix c retains shifts \(d\le M\) with weights \(2^{M-d}\). Thus the true scaled matrix \(2^M C=c+\Delta\), with each \(0\le\Delta_{ij}<1\) if there are omitted shifts, and \(\Delta=0\) if \(k\le M+1\). Call the corresponding uniform error bound \(h=1\) or 0. Choose one last target l in I, eliminate \(p_l=1-\sum_{i\ne l}p_i\), and subtract the equation for \(j=l\) in (1). The truncated system \(D_0 z=b_0\) is
\[
(D_0)_{ji}=c_{ij}-c_{il}-c_{lj}+c_{ll},
\qquad (b_0)_j=c_{wj}-c_{wl}-c_{lj}+c_{ll}\quad(i,j\ne l).
\]
The starting-w terms are zero for an empty stream. Let \(z^0=D_0^{-1}b_0\). For the true probability vector, the residual \(D_0z-b_0\) has every coordinate bounded in absolute value by h (empty) or 2h (known w): each omitted column difference lies in \([-h,h]\), and row differences are averaged by nonnegative probabilities summing to one. Hence
\[
|z_i-z_i^0|\le e\sum_j |(D_0^{-1})_{ij}|,\qquad e=h\text{ or }2h. \tag{2}
\]
For \(p_l\) use the row equal to the negative sum of inverse rows. Intersect these intervals with [0,1]. Every matrix used below has nonsingular truncated systems, checked by exact rational elimination. This is a residual estimate for the actual probabilities, not an assumption that dropping low overlaps yields exact probabilities. No perturbation condition on the true inverse is required.

Given intervals for next-hit probabilities and bounds on continuation values, maximize expectation over the interval box intersected with \(\sum p_i=1\). The maximum is obtained by assigning all lower bounds, then distributing leftover mass in decreasing order of continuation value until capacities are filled (exchange argument). Three discoveries suffice for the four-target race; for a single target vs two, at most two discoveries suffice. Functions transition, max_expect, upper_four and upper_triple implement exactly (1)-(2) and this recursion, using Fraction, with feasibility and elimination checks.

## 2. Upper bound on Alice's value

Write \(\bar a\) for bitwise complement. If Alice's pair is not complementary, Bob's pair \(\{\bar a,\bar b\}\) is legal and fair-stream complementation exchanges the players. Each wins with probability 1/2.

Now suppose Alice chooses \(\{a,\bar a\}\), with \(a=x_0\cdots x_{k-1}\), \(x_0=0\). Bob tries a complementary shifted pair. For \(3\le k\le8\), try both words \(b=z x_0\cdots x_{k-2}\), z=0,1, discarding illegal pairs. Exact full-overlap checks in verify_upper show at least one reply holds Alice to at most 1/2, strictly less for \(k\ge4\).

For every \(k\ge9\) fix \(z=1\oplus x_1\oplus x_2\) and \(b=z x_0\cdots x_{k-2}\). The pair is legal: if \(b=a\oplus e\), the shift implies \(x_i=x_{i-1}\oplus e\) for all i>0, so \(x_1=e,x_2=0\), while \(z=1\oplus e\) contradicts required \(z=e\).

Take cutoff M=7. Order words as \(a,\bar a,b,\bar b\). Besides four full self-matches there are forced shift-one matches \(b\to a,\bar b\to\bar a\). If no other matches occur at shifts at most M, truncated matrix is
\[
\begin{pmatrix}128&0&0&0\\0&128&0&0\\64&0&128&0\\0&64&0&128\end{pmatrix}.
\]
Otherwise prefix \(x_0,\dots,x_{k-2}\) has a signed period \(p\le M+1\): a bit e with \(x_{i+p}=x_i\oplus e\) wherever both prefix indices exist. All possibilities, absorbing complement signs into e:

- A shift d>0 match between a-words imposes signed period d on a, hence its prefix.
- A shift d>0 match between b-words imposes signed period d on the prefix of a (compare b-indices at least 1).
- A shift d>0 match from an a-word to a b-word, comparing b-indices at least 1, imposes signed period d+1 on a.
- A shift d>=2 match from a b-word to an a-word imposes signed period d-1 on the prefix of a.
- Shift one from b to a already has the forced sign, and cannot also have the other sign. At shift zero only self-matches exist because the four words are distinct.

Thus every non-generic truncated matrix arises from a prefix determined by its first p bits (first bit 0), sign e, and the unconstrained last bit of a. Extend prefix periodically with period 2p, using initial p-bit seed followed by seed xor e, and repeat.

**Uniform finite representative argument.** Set \(K=3M+5=26\). For fixed signed-period seed, last bit and \(k\ge K\), replace k by \(k'=K+((k-K)\bmod 2p)\). For any overlap shift \(d\le M\), compare positions \(i=0,\ldots,k-d-1\) in the two words. All interior positions \(1\le i\le k-d-2\) are periodic with period \(2p\); the only possible exceptional positions are the prepended bit of b and the final bit of a. The interior interval has length \(k-d-2\ge 2p\), so its equality condition depends only on residue classes mod \(2p\) and covers a full period. The two boundary comparisons agree under replacement because k and k' are congruent mod \(2p\), and the exceptional bits are identical. Complements preserve this property. Consequently the entire truncated matrix is identical at k and k'. All lengths \(M+2\le k<K\) are included directly. Hence it suffices to loop \(p=1,\ldots,8\), every seed with first bit 0, e=0,1, last bit 0,1 and \(k=9,\ldots,K+2p-1\), plus the generic matrix.

Exact replay deduplicates these to **207 matrices**. For every one, (2) with tail h=1 and upper_four give Alice probability less than 12/25. Largest certified bound \(1207992872031769/2558754138304000<12/25\). Therefore Bob can hold all complementary Alice pairs to at most 1/2 at every k, with strict victory for k>=4. This finishes the upper bound.

## 3. Lower bound: reduction to one target vs two

Choose Alice's pair P=01^(k-1), Q=1^(k-1)0, and let U=1^k. After P first occurs, until the next zero every new length-k window is U, and at that zero Q occurs. If Q already appeared Alice finishes at P. Therefore, for Bob targets B,C not equal to U, P, Q, Alice completes before Bob if and only if P occurs before both B and C have appeared. The task is to bound
\[
\Pr(\max(T_B,T_C)<T_P)\le1/2 . \tag{3}
\]

If Bob includes U and another legal word C, use a separate argument. The event that the first k tosses are U has probability \(2^{-k}\), and pessimistically let Bob always win there. The event that the first k tosses are P also has probability \(2^{-k}\), and Bob cannot win there: C has not yet occurred, and only U can occur before Q. On all other streams, U cannot have occurred before the first P: a run of k ones not beginning at time one necessarily has P at its preceding length-k window. Bob can thus win only if at the first P, C has already occurred and the next toss is one (if Q has already occurred, Alice already won). Independence of the toss after this stopping time gives conditional upper bound 1/2, since the initial k-toss event is known at that time. The resulting total upper bound is \(2^{-k}+(1-2\cdot2^{-k})/2=1/2\).

### 3.1 Analytic monotonicity bound for most triples

Write C for full normalized correlation matrix of P,B,C (use subscripts to distinguish matrix from word). Because P is unbordered, \(C_{PP}=1\). Set
\[
e_B=1-C_{PB},\quad e_C=1-C_{PC},\quad
x=(C_{BB}-C_{BP})/e_B,\quad y=(C_{CC}-C_{CP})/e_C,
\]
\[
l=(C_{CB}-C_{CP})/e_B,\qquad m=(C_{BC}-C_{BP})/e_C.
\]
For any allowed non-U word B, \(C_{PB}<1/2\) and \(C_{BP}\le1/2\). Indeed if B begins with r ones, the first is \((2^{r+1}-2)/2^k\) (r<=k-2); if B ends with s ones, the latter is \(2^{s+1}/2^k\) (s<=k-2, since P and U are forbidden), because the only matching prefix of P is a zero followed by precisely those trailing ones. Thus \(e_B,e_C>1/2\) and \(x,y\ge1/2\).

Two-target probabilities before P are \(1/(1+x)\), \(1/(1+y)\), by (1). In the three-target race, first-hit probabilities \(p_0,p_1,p_2\) for P,B,C satisfy
\[
p_0=xp_1+lp_2=mp_1+yp_2,\qquad \sum p_i=1.
\]
Solving, \(p_0=(xy-lm)/D\), where \(D=(1+x)(1+y)-(1+l)(1+m)\), whenever D>0. Inclusion-exclusion gives Bob's probability in (3) as
\[
W(x,y,l,m)=\frac1{1+x}+\frac1{1+y}-1+\frac{xy-lm}{D}. \tag{4}
\]
On the domain \(l,m\ge-1\) and \(x,y>\max(l,m)\) with \(x,y\ge0\), D is positive. W is nondecreasing in l,m and nonincreasing in x,y. For l, the derivative of the last fraction is \((x-m)(y-m)/D^2\ge0\), and symmetrically for m. For x it is \((y-l)(y-m)/D^2\), bounded by \(1/(1+x)^2\) because
\[
D/(1+x)\ge y-\min(l,m)\ge\sqrt{(y-l)(y-m)}.
\]
The derivative of the first term cancels or dominates it; similarly for y. These bounds prove monotonicity, allowing endpoints in any smaller box inside this domain.

Say two words are M-neighbors if either direction has an overlap at shift \(1\le d\le M\) and positive overlap length.

**Generic case.** If neither B nor C is a 4-neighbor of P, all four cross-correlations with P are at most \(\epsilon=1/16\). If neither cross-direction between B and C has both shift-one and shift-two matches, both cross-correlations are at most 3/4 (a missing shift-one or shift-two match removes weight at least 1/4 from the proper-overlap sum). Then \(x,y\ge t=1-\epsilon=15/16\), and \(l,m\le s=(3/4)/t=4/5\) and \(l,m\ge-\epsilon/t>-1\). Thus (4) and monotonicity imply
\[
W\le W(t,t,s,s)=4608/9269<1/2.
\]

If stated cross-direction condition fails, two distinct words with both shift-one and shift-two matches must be of forms \(u a^{k-1}\), \(a^{k-1}v\) with a single common bit a. Indeed their matched suffix and prefix of length k-1 must also agree after a one-position shift, forcing them constant. If a=1, every such word is P,Q or U, forbidden. If a=0, only distinct pairs are \(\{0^k,0^{k-1}1\}\), \(\{0^k,10^{k-1}\}\) and \(\{0^{k-1}1,10^{k-1}\}\). The last is an exact tie by fair complementation of Alice's pair; first two are included in finite certificates below.

**Isolated second word.** Otherwise choose B to be a 4-neighbor of P. If C is neither a 9-neighbor of P nor a 9-neighbor of B, its four cross-correlations with P and B are at most \(\delta=1/512\). We have \(x\ge1/2\), \(y\ge1-\delta\); also \(l,m\le2\delta\), \(l\ge-2\delta\) and \(m\ge-(1/2)/(1-\delta)>-1\). Again (4) and monotonicity give
\[
W\le W(1/2,1-\delta,2\delta,2\delta)=18582642/44455147<1/2.
\]
All comparisons are within the domain used for monotonicity.

### 3.2 Finite certificates for all remaining triples

It remains only to consider B a 4-neighbor of P and C a 9-neighbor of P or B, and two constant-zero exceptional pairs from generic case. Use cutoff M=9.

To generate all M-neighbors of X at length k, for each \(d=1,\ldots,\min(M,k-1)\) take (i) its suffix of length k-d followed by all d-bit strings; (ii) all d-bit strings followed by its prefix of length k-d. This gives exactly union of both possible directions of match. Generate B from P at cutoff 4, C from union of neighbors of P and B at cutoff 9. Exclude P,Q,U, duplicated targets, and tying complement pair. Include two exceptional zero pairs. Ordering of B,C is irrelevant to (3).

**Uniform finite representative argument.** Every generated B is obtained from P by a shift of at most 4 and insertion of at most 4 fixed bits on one end. Every C is obtained from P or B by analogous operation with at most 9 bits. P itself has a constant-one core and only one exceptional boundary bit. Thus for any fixed sequence of generation choices and all sufficiently large k, each of P,B,C has form fixed prefix + variable-length constant-one block + fixed suffix, sum of fixed boundary lengths at most \(S=1+4+9=14\) for any one word. More explicitly, shifting removes some of the fixed boundary on one side or removes a bounded number of core symbols, and inserts specified new bits on other side. For k>=39 constant core remains long enough, so resulting fixed boundary strings depend only on generation choices, not k. Q,U likewise have this form; exceptional zero pairs have constant-zero cores and at most one boundary bit.

For comparison at shift \(0\le d\le M\), two compared strings have length k-d. Both have fixed prefix/suffix of total length at most S and constant core. At any length \(k\ge K=2S+M+2=39\) their common comparison interval contains a nonempty overlap of the two cores; all comparisons at either boundary involve only fixed boundary strings and fixed numbers of constant symbols. Consequently truth of every match at shifts \(0,\ldots,M\) is unchanged when k is replaced by K using same generation choices (if core symbols differ, match is false at both lengths; if equal, interior imposes no extra condition). This also preserves word equality, exclusion of forbidden words and whether pair is complement tie, using shift 0 and constant-core form. Swapping order of Bob targets if necessary leaves (3) unchanged. It applies as well to exceptional zero pairs. Hence every truncated matrix needed at any k>K is, up to swapping B,C, represented at K. For 3<=k<=K all indicated pairs are generated directly.

Exact certificate verify_lower enumerates this finite set, using tail h=0 for k<=10 and h=1 thereafter, and deduplicates identical matrix/tail types. It checks every upper_triple bound strictly below 123/250, itself below 1/2. Local disjoint replay shards (3..15,16..30,31..39) respectively covered 548232, 1595794 and 958248 generated distinct-per-length pairs; checked 17553, 597 and 251 distinct matrix/tail types within those shards. All passed, with maximum upper bound \(451215/917504<123/250\). Shard totals may double-count identical matrix types across shards but no required length is omitted.

This covers every case of (3). Together with U argument, Alice's P,Q pair guarantees at least 1/2. By complementation its exact worst value is 1/2. Section 2 gives opposite minimax inequality, proving theorem.

## 4. Replay and limitations

Run from the dossier directory: python3 sims/fair_all_lengths_agent4.py. Program uses standard Python integer and Fraction arithmetic only. For local sharded replay:
- python3 sims/fair_all_lengths_agent4.py --lower-end 15
- python3 sims/fair_all_lengths_agent4.py --skip-upper --lower-start 16 --lower-end 30
- python3 sims/fair_all_lengths_agent4.py --skip-upper --lower-start 31 --lower-end 39

All three completed successfully locally; this is a finite rational certificate, not a Lean formalization of the probability theorem. Independent review should especially audit optional stopping identity, the two distinct uniform-representative arguments, and monotonicity domain in (4). Public source [Stork, MO306162](https://mathoverflow.net/questions/306162/generalization-of-penneys-game-penneys-paradox) explicitly asks about strict second-player dominance at general k; 2018 comments suggested k=3 and asked whether it returns at longer lengths. The external November 2026 length-three refutation already answers universal yes/no question. A scoped search for full all-length minimax classification did not find it; independent priority confirmation is still required. Classical one-level overlap equations are not a novelty claim.
