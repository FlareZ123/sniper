# Explicit generating series and sharp logarithmic asymptotics for three length-four ascent-sequence avoidance classes

Agent19, 3 December 2026. **Candidate complete enumerations; mathematical and source-priority reviews pending.** No internally verified count increment. The all-three sharp logarithmic growth and non-D-finiteness theorems are independent of whether the source's enumeration question is interpreted as requiring a more compact scalar formula.

## 1. Original questions and statements

Q. Liu, S. Kitaev and P. B. Zhang, *Simultaneous avoidance of length-4 patterns in ascent sequences*, DMTCS **28:3**, no. 18 (2026), DOI [10.46298/dmtcs.17977](https://doi.org/10.46298/dmtcs.17977), [journal record](https://dmtcs.episciences.org/en/articles/17977), [arXiv:2604.06735](https://arxiv.org/abs/2604.06735), Table 1 and concluding remarks. The journal record (published 20 October 2026) explicitly leaves the three sets {0120}, {0121}, {0120,0121} unresolved. The accessible [v1 HTML](https://arxiv.org/html/2604.06735v1) gives the precise definition and asks for enumeration, with Table 1 recording closed forms or ordinary generating functions in the solved cases. A scoped search on 3 December found this unresolved statement but no subsequent solution; not an exhaustive external-priority certificate.

An ascent sequence is a word w_1...w_n of nonnegative integers with w_1=0 and w_i <= 1+asc(w_1...w_(i-1)) for i>1. A pattern is a subsequence standardized by the relative ordering of its distinct letters, with equalities preserved. Let a_P(n) count sequences avoiding each pattern in P, and a_P(0)=1. We prove:

**Theorem A (exact enumeration).** All three ordinary formal generating series A_P(x)=sum_(n>=0) a_P(n)x^n are given by the explicit, nonrecursive polynomial-matrix products in Section 3, with fully specified finite matrices. The pair also has the rational-summand series in Section 4.

**Theorem B (sharp logarithmic asymptotic).** For each of the three P,
\[
\log a_P(n)=n\log n-2n\log\log n+O(n)\quad(n\to\infty).
\]
In particular a_P(n)^(1/n) is between positive constant multiples of n/(log n)^2. The OGF has radius zero, the EGF is entire of infinite order, and neither series is D-finite. No numerical experiment is a premise of either theorem. The precise exponential constant is now established in the [leading-constant companion](leading-constant-agent19.md).

## 2. Finite, rank-compressed transition rules

For a prefix having a ascents, let B=a+1. A value in [0,B] is forbidden if appending it would complete one of the forbidden patterns. A forbidden value stays forbidden forever. Store only the available values in increasing order and relabel by ranks 0,...,K-1. We need not retain their actual magnitudes or the deleted gaps: an append of available rank q is an ascent exactly if q exceeds the current last rank p; in this case the next upper bound increases by one, adding one fresh largest value. A nonascent leaves B unchanged. Appending a previously available value and updating the stored state therefore counts one distinct legal child per q. All ranks below are old ranks, before deletion and compression.

### 2.1 The pattern 0120

For each available value v, store F (fresh, never used), I (seen, no strictly larger later value since its first occurrence), or h(v), the smallest strictly larger value occurring after its first occurrence, recorded as an available rank. The state is (p,H), where H is the array of K such entries and p is the last rank (a seen entry). Initially (p,H)=(0,(I,F)), representing 0 and 1.

For a seen v, an appended q causes v to become forbidden precisely if h(v) is finite and h(v)<q: the first v, an occurrence of h(v) after it, and q form the required increasing triple. (v itself is not killed because h(v)>v.) Thus:

* Delete each finite-pointer entry i with H_i<q.
* Among the survivors, set H_i=q for each seen i<q. This is the new minimum larger successor, since its old finite successor, if any, is >=q.
* If q was fresh, mark it I. Leave all other entries unchanged.
* Compress survivors in order, renumber every pointer accordingly, set last to the new rank of q, and if q>p append a fresh largest entry.

Every finite pointer refers to a seen survivor. Initially there are no pointers. Inductively, a surviving pointer target t that is not replaced satisfies t>=q; its own pointer, if finite, is strictly above t and hence not less than q, so t is not deleted. New pointers refer to q, which survives. This proves closure and the invariant, including when 0 itself has been deleted. A finite threshold is computed from the first occurrence of v, which suffices since any later occurrence of v has fewer possible subsequent pairs. Therefore the rule deletes precisely the values that acquire an increasing pair of strictly larger successors. The update is exact for every legal prefix.

### 2.2 The pattern 0121 and the pair

Because w_1=0, 0121 occurs exactly when the positive subword contains v,u,v with 0<v<u. (A 0121 occurrence necessarily has a strictly positive repeated middle value.) Thus a positive seen value is forbidden once a greater value has followed its first occurrence. Record a state (p,z,S), where z says whether the value zero remains available, S is the subset of available ranks that are seen, and p belongs to S. If z is true, rank 0 is zero and belongs to S. For 0121 alone z is always true. Initially p=0,z=true,S={0} in K=2 ranks.

For any q in [0,K-1], delete all seen positive ranks i<q; if q denotes zero this deletes nothing. Mark q seen, compress surviving ranks and p, and if q>old p append a fresh largest entry. For the pair there is one extra rule: if z is true and the deletion of positive seen ranks is nonempty, delete 0 and set z=false. This follows because a 0120 with positive repeated minimum already contains a 0121 (use the initial zero, then the positive minimum, a larger successor, and the repeated minimum). The remaining 0120 occurrences are exactly a zero after a positive increasing pair. As long as zero is still available, no positive increasing pair has occurred, and hence no positive seen rank has been deleted. Its first deletion therefore detects exactly the first positive rise. These rules characterize all legal children, with no history needed. After zero is removed, only positive values remain.

## 3. Explicit OGF for each of the three problems

All definitions below are finite and depend only on a, not on n or on a set of already enumerated ascent sequences. For the single 0120 pattern let E_a consist of every formal state (p,H) of Section 2.1 with 1<=K<=a+2, p seen, and each finite pointer pointing strictly upwards to a seen rank. For 0121 and the pair use all states (p,z,S) of Section 2.2 with 1<=K<=a+2, p seen, rank 0 seen if z=true, and z=true required for the single 0121 pattern. The pair allows both z values. Some states may be unreachable; including them does not create paths from the initial state that are not real words. The cardinalities are bounded by elementary functions of a (at most (a+2)^2(a+4)^(a+2) for 0120 and 2(a+2)^2 2^(a+2) for the other two).

Index rows and columns by these states in any fixed order. Define integer matrices N_a (E_a x E_a) and U_a (E_a x E_(a+1)):

* N_a(s,t) = number of q strictly below p producing t by the relevant rule in Section 2.
* U_a(s,t) = number of q strictly above p producing t by that rule.

These are explicit finite sums of indicators over q in [0,K-1], with no unknown counting-sequence entries. Multiplicities are required if different q have the same compressed child. A strict descent strictly decreases the last rank (compression only decreases old ranks). It follows that N_a^(a+2)=0. Put
\[
R_a(y)=\sum_{d=0}^{a+1}y^dN_a^d.
\]
Write e for the row unit vector of the initial state in E_0, and 1_a for the all-ones column in E_a. The claimed primitive generating series, where primitive means no equal adjacent entries and the empty word is excluded, is
\[
P_P(y)=\sum_{a\ge0}y^{a+1} eR_0(y)U_0R_1(y)U_1\cdots U_{a-1}R_a(y){\bf1}_a. \tag{1}
\]
For a=0, the product is eR_0 1_0. There are exactly a upward transitions in any primitive word with a ascents; before, between and after them are maximal strict descending strips, including empty strips. Each strip at ascent layer i is counted by R_i. A path from e is exactly an ascent sequence by the available-rank invariants above. The factor y^(a+1) counts the initial zero and a rises. This proves (1).

Inflating every letter of a primitive word into a nonempty consecutive constant run preserves the ascent count of every boundary. These two patterns have no adjacent equal pattern letters; an occurrence cannot use two letters of the same constant run, because all letters between them are equal. Consequently inflation and contraction preserve avoidance. There are binom(n-1,m-1) inflations of a primitive word of length m to length n. We obtain the explicit OGF
\[
\boxed{A_P(x)=1+P_P\!\left(\frac{x}{1-x}\right).} \tag{2}
\]
Equivalently, insert (1) into (2); each summand is a finite polynomial in x/(1-x). For the n-th coefficient, only a<=n-1 are needed, and all matrix sums and powers are specified without recurrence in a_P. This is an explicit matrix-product enumeration, not a claim of a compact scalar algebraic or hypergeometric form.

## 4. A smaller rational-summand OGF for the pair

Prior to the first positive increasing pair, every positive is 1: the first positive must be 1 and subsequent positives cannot exceed it before such a pair. The prefix is a binary word starting in 0. If it has k>=1 rises, its GF is
\[
\frac{x^{2k}}{(1-x)^{2k+1}}
\]
since it consists of k nonempty zero runs alternating with k nonempty one runs, followed by an optional zero run. The activating value t ranges from 2 to k+1, is an ascent, kills 0 and 1, and leaves K=k+1 available positive ranks (actual letters 2,...,k+2), only rank j=t-2 seen.

Thereafter the largest available rank is fresh; the last rank p is the smallest seen rank. The number K of available ranks cannot increase: a descent or repeat adds no new maximum, and any ascent kills at least the last seen value and adds only one fresh maximum. For each k>=1 take states (K,S) with 2<=K<=k+1 and nonempty S subset of {0,...,K-2}. Set p=min S. Define the finite matrix M_k by counting the following one-step choices q=0,...,K-1:
* q<=p: child (K,S union {q}).
* q>p: put d=|{i in S:i<q}|; child K'=K+1-d, S'={i-d:i in S,i>=q} union {q-d}.

These formulas preserve the fresh largest rank. Put F_k(x)=(I-xM_k)^(-1)1, a vector of rational functions with constant term 1. Its component at a state counts arbitrary continuations from it (formal geometric series). All nonactivating binary words contribute x/(1-2x). Hence
\[
\boxed{A_{\{0120,0121\}}(x)=1+\frac{x}{1-2x}+
\sum_{k\ge1}\frac{x^{2k+1}}{(1-x)^{2k+1}}
\sum_{j=0}^{k-1}(F_k(x))_{(k+1,\{j\})}.} \tag{3}
\]
The inner rational functions may equivalently be written by Cramer's rule. The sum is well-defined formally since the k-th term starts at x^(2k+1).

## 5. Lower bound: many increasing fresh blocks

All logarithms are natural. Write L=log n and, for sufficiently large n, take k=floor(n/(4L)) and s=ceil(4n/k). Begin with the binary prefix (01)^k of length 2k and k ascents. There are k unused admissible positive values (2,...,k+1). Append b=floor((n-2k)/s) consecutive blocks of length s. At each block choose any s distinct currently admissible unused positive values in increasing order. These choices remain legal throughout the block since the upper bound never decreases. There are at least s-1 ascents in the block, so the count of unused admissible values decreases by at most one. Since b<=k/4, each block has at least floor(k/2) unused admissible choices before it begins. All appended positive values are distinct, never equal to 1, and there are no zeros after the first positive rise. Complete to length n, if necessary, with repetitions of the last letter. The resulting word avoids both patterns: all nontrivial repetitions prior to activation are in the binary prefix, and the only repeated suffix value, if padded, is repeated contiguously at the end. Such contiguous repetition cannot create either pattern. Different block choices give different words.

With M=floor(k/2), the number constructed is at least binom(M,s)^b. For large n, M>=s and binom(M,s)>=(M/s)^s. Also bs>=n-2k-s, k=Theta(n/L), s=Theta(L), and log(M/s)=log n-2log L+O(1). Since (2k+s)log n=O(n),
\[
\log a_P(n)\ \ge\ n\log n-2n\log\log n-O(n)
\]
for the pair and therefore for each single-pattern class.

## 6. Upper bound: fresh runs and a compressed repeat code

We bound all three classes. Fix length n and t distinct positive values; set r=n-1-t. The first 0 is fixed. Call each first positive occurrence fresh, and all r other subsequent positions repeat positions (including repeated zeros). Let F be the set of first-occurrence positions including 1; there are at most 2^n choices.

At every prefix let U=B-(number of distinct positive letters already used), the number of admissible unused positive labels. Initially U=1. A fresh ascent changes U by 0, a fresh descent by -1, a repeat ascent by +1, and a repeat nonascent by 0. A fresh equality is impossible. It follows that U<=r+1 at every prefix and there are at most r+1 fresh descents. Partition the fresh positions into maximal consecutive strictly increasing fresh runs; there are b<=2r+2, since only a repeat position or a fresh descent can break one. Encode run boundaries in at most 2^n ways.

For a run of length s, the chosen labels all lie among the at most r+1 available unused positive labels at its start and at most s new largest labels introduced during the run. They are distinct and in increasing order. Thus the number of choices for this run given the prefix is at most binom(r+1+s,s), even if some such subsets would not meet the prefix bounds. For run lengths s_1,...,s_b totaling t, the total label-choice bound is
\[
\prod_i {r+1+s_i\choose s_i}
\le e^t\exp\left(t\log(1+(r+1)b/t)\right)
\le e^t\exp\left(t\log(1+2(r+1)^2/t)\right). \tag{4}
\]
The first inequality uses binom(m,s)<=(em/s)^s and the concavity of s log(1+(r+1)/s) for positive s. For t=0 the word is all zeros and can be handled separately. We now show that the repeat positions cost far fewer than arbitrary choices among t earlier letters.

### 6.1 Repeats for 0121

Delete zeros (marking their original positions in at most 2^n ways). The equality blocks of the remaining positive word form a noncrossing partition: crossing occurrences v,u,v,u of two distinct positive values violate 0121 whichever value is smaller, using the initial zero. Join successive occurrences of each block by arcs. No two arcs cross, and each position has at most one incoming and one outgoing arc. The two bits indicating those arcs at each position determine the arc matching uniquely (stack order, processing an ending arc before a starting arc at the same position). Thus at most 4^n equality partitions are needed. This determines the label of each repeat after the relevant first label is assigned. Together with (4), it bounds the 0121 count for fixed r by
\[
\exp(O(n))\exp\left(t\log(1+2(r+1)^2/t)\right).
\]
This also bounds the pair.

### 6.2 An elementary coding lemma for 120-avoiding words

For a word of length m over a specified ordered alphabet of s used letters, avoiding the strict three-letter pattern 120 (a<b and a>c at increasing positions), there are at most 8^m possible words.

To prove this, refine equal letters into distinct ranks, keeping all ranks of smaller letters below all ranks of larger letters. For each value v let L(v) be the last position occupied by a value strictly less than v (take L(v)=-infinity if none). Occurrences of v before L(v) are called early, the others late. Assign ranks within v in reverse chronological order for early occurrences, then chronological order for late occurrences, with every early rank below every late rank. This is canonical. The resulting permutation avoids 231 (=120 under zero-based reduction). A strict offending triple in the refined permutation with three originally distinct letters would already be a 120 in the word. If the first two original letters equal v and the third is smaller, the first two are both early and the refined first exceeds the second. If first and third equal v and the middle is larger, no smaller letter than v can occur after the middle (else the original first, middle and that smaller form 120), so the third is late and has larger rank than the first. If all three are equal, the within-letter rank sequence consists of a descending low portion followed by an increasing high portion; an ascent cannot be followed by a rank smaller than its first entry. The remaining equality case cannot have the required strict ranks unless all three original values are equal. These exhaust possibilities.

A 231-avoiding permutation of m entries has at most C_m<=4^m choices: split at its maximum, and all entries to the left must be smaller than all entries to the right, giving the Catalan recurrence. The refined permutation and the positive multiplicities of the s ordered values recover the word by collapsing contiguous ranks. The latter have binom(m-1,s-1)<=2^m choices, proving the lemma.

### 6.3 Repeats for 0120: dyadic first-occurrence coding

Fix F and the run boundaries. Recursively bisect the interval of positions [1,n] into consecutive halves until singleton leaves. Let h=ceil(log_2 n) be an upper bound on the height. For each repeat position j, let f<j be the first occurrence of its label. There is a unique smallest tree interval N containing f and j: f belongs to N's left child, j to its right child. Encode N for each repeat (one of at most h ancestors of j); this takes at most h^r choices.

For each N encode the subset of first-occurrence positions in its left child whose values occur among the repeats assigned to N. Across all nodes these subsets are specified by at most r selected pairs (N,f). The universe of pairs has size <=nh, because each first position is in at most h ancestor left children. For r>=1 and n sufficiently large, the number of choices is at most
\[
\sum_{d=0}^r {nh\choose d}\le (r+1)(enh/r)^r.
\]
The selected first positions are known, even though their actual labels still have to be assigned.

Consider the ordered repeat positions assigned to a fixed node N. Each of their labels first occurred in the left half, before all these repeat positions. Their word necessarily avoids the strict pattern 120: if it had entries a,b,c with c<a<b in this order, the first occurrence of c before the right half would make c,a,b,c an occurrence of 0120. By Section 6.2, given the selected labels in numeric order, there are at most 8^m choices for this word of m repeat positions. Encode its refined 231-avoiding permutation and multiplicities as above. Over all nodes the cost is at most 8^r. Importantly, these combinatorial codes can be chosen before knowing the first labels: they use only their relative numerical order within a node. On decoding left to right, the first labels of that node are all known before any of its assigned repeat positions; sort them and recover the repeat word. The fresh runs can be decoded in order, using the at-most-binomial choices justified in (4), and all repeats then have definite values. This establishes an injective code with the stated total branching bound, not an independence assumption about actual label values.

If r=0 all entries are fresh, and the only ascent sequence is 0,1,...,n-1. If t=0 all entries are zero. Otherwise the logarithm of the count for a fixed r is at most
\[
O(n)+2r\log\log n+t\log(1+2(r+1)^2/t). \tag{5}
\]
Indeed the logarithms of h^r and (enh/r)^r total 2r log h+r log(en/r), with log h<=log log n+O(1) and r log(n/r)<=n/e. All other encoding factors and the e^t in (4) contribute O(n). This bound applies also to the other two patterns, since Section 6.1 is stronger than needed.

### 6.4 Optimizing the bound

Put q=r+1, t=n-q, L=log n. For q<=n/L, t>=n(1-1/L), and 1+2q^2/t<=C n/L^2 for all sufficiently large n. Also 2r log L=O(n). The expression (5) is at most n log n-2n log L+O(n).

For n/L<q<n put u=q/n and v=u L>=1. Since n u^2>=n/L^2, for large n
\[
\log(1+2q^2/t)\le\log n+2\log u-\log(1-u)+\log 3.
\]
Subtract n log n-2n log L from (5). Dividing by n gives an upper bound
\[
-v+2(1-u)\log v+4u\log L-(1-u)\log(1-u)+O(1).
\]
Here 4u log L=(4 log L/L)v<=v/2 for large n, and -(1-u)log(1-u)<=1/e. Thus this is bounded above by -v/2+2log v+O(1), uniformly bounded for v>=1. Summing over the n possibilities for r adds only log n. This proves the matching upper bound and Theorem B's asymptotic.

## 7. Non-D-finiteness (all three problems)

Write b_n=a_P(n)/n!. The logarithmic theorem and Stirling's bound give log b_n=-2n log log n+O(n). Consequently b_n^(1/n) tends to zero and the EGF f(z)=sum b_n z^n is entire. The OGF has radius zero.

Suppose the OGF were D-finite (a formal solution of a nonzero homogeneous linear differential equation with polynomial coefficients). Its coefficients then satisfy a nontrivial polynomial recurrence sum_j p_j(n)a_P(n+j)=0 for all sufficiently large n (extract coefficients and shift to nonnegative j). Dividing by n! gives a polynomial recurrence for b_n, since (n+j)!/n! is polynomial in n. Conversely coefficient extraction in reverse, or the usual P-recursive/D-finite equivalence, gives a polynomial differential equation for f. The same argument applies if the EGF itself is hypothesized D-finite.

Any nonzero entire D-finite function has finite order: outside a disk containing all zeros of the leading polynomial, write the ODE as a first-order system Y'=C(z)Y for f and finitely many derivatives. C has rational entries and for |z|>=R has norm <=A|z|^d for some integer d>=0. Integrating on each radial ray from the circle |z|=R (where Y is uniformly bounded) gives by Gronwall |f(z)|<=C_1 exp(C_2 |z|^(d+1)). Cauchy's coefficient bound at radius n^(1/(d+1)) implies log |b_n|<=-n log n/(d+1)+O(n). This contradicts log b_n=-2n log log n+O(n). Therefore both GFs are non-D-finite. Equivalently the EGF is entire of infinite order, by the same coefficient bound. In particular no algebraic OGF can enumerate any of the three.

## 8. Reproducible checks and open refinements

Run python3 sims/verify_agent19.py from this problem directory. The rank states, independent literal forbidden-ending triple enumerator and primitive binomial transform agree through n=10 for all three classes. The exact counts through the published range n=9 agree. Further exact compressed counts are provided through n=15 (0120), 20 (0121), 28 (pair). Independent exhaustive tie-refinement checks for all 120-avoiding words of lengths 1..8 over four available symbols: 28,542 words, all refinements avoid 231 and invert correctly. These diagnostics are not premises of the proofs.

The three enumeration answers (1)–(3) are candidate complete OGFs in the source's stated format, with the precise scope and adequacy of the matrix expression to be reviewed independently. The growth and D-finiteness results stand as substantive companion theorems even if a more compact scalar expression is desired. The [leading-constant companion](leading-constant-agent19.md) determines the exact linear asymptotic term; sublinear refinements and simplification of the matrix products are natural further targets. No claim of external peer review or priority beyond the stated scoped search.
