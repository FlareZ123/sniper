# Fixed forbidden-factor linear theorem, including sparse-b types

Agent 100, 2026-12-08, #4203. Author-level analytic result and literal Lean core. Independent review and scoped priority pending. No new original-problem count.

## Statements

For a finite set D of nonempty binary words write A(w),B(w) for the two letter counts, W_k(D)=sum_{|w|=k}2^A(w), and mu(D)=sum_k W_k(D)/3^k (Bernoulli a probability 2/3). A weighted prefix replacement matches every W_k exactly.

**Theorem A (arbitrary factor, weighted slack).** Fix a nonempty binary word v and delta>0. Every finite D with no pure-b word, all codewords avoiding v as a contiguous factor, and mu(D)<=1-delta admits an exact weighted prefix replacement of size <=C(v,delta)|D|. No bound on word length, A, B, or a-run length is needed. In fact only avoidance at positions aligned to fixed |v|-blocks is used. D need not be UD once these hypotheses are supplied. If D has no pure-a word, the same construction matches D union {a^N} for every N>=N_0(v,delta), with size <=C(v,delta)(|D|+1), whether or not N exceeds the other lengths.

**Theorem B (UD factor-incomplete class).** If D is finite UD, no pure-b word, and D* avoids v, then Theorem A applies with delta=1-(1-mu(v))^(1/|v|). Thus the constant depends only on the fixed missing factor. The optional long pure-a extension need not itself avoid v. When discussing #4203 we of course only count instances where the source extension is UD.

**Consequence for the unrestricted question.** A sequence of no-pure-b UD long-marker instances whose optimal size ratio tends to infinity must have its D* eventually contain every fixed finite binary factor. Moreover, on any subsequence with a fixed positive weighted Kraft gap, the codewords themselves must eventually contain every fixed factor (i.e. some word contains it). Otherwise A or B gives a uniform bound along a further subsequence. Bounded maximum length is trivial, so the long-marker lengths of any such divergent sequence tend to infinity along the relevant subsequence.

This extends the earlier [bounded-a-run theorem](bounded-run-reserve-agent100.md) to arbitrary mixed forbidden factors, including codes with unbounded a-runs. The earlier theorem has a better short-marker threshold and a separate conditional pure-b clause; neither is superseded. The new mechanism is exchangeability of allowed **aligned blocks**, followed by a fixed one-extra-b type shift. Sparse-b tails are handled by a direct binomial ratio, not by an unjustified entropy estimate at a density tending to zero.

## 1. Uniform stopping-language capacity with fixed rank loss

Fix the forbidden block v of length s>=1, with alpha=A(v), beta=B(v). Let
P(z)=(1+z)^s-z^alpha.
An aligned-avoiding word of length k=ns+r, 0<=r<s, has n full blocks of length s different from v and an arbitrary terminal remainder of length r. The number of such words with A=a is [z^a]P(z)^n(1+z)^r.

Fix a total prefix length shift ell>=0 and a prefix a-count c, 0<=c<=ell. Set
H=ell+s, d=(ell-c)+beta+1, so c+d+alpha=H+1.
We show that for some fixed m and every sufficiently long k, every type with a>=k/8 has at least 2^d times its aligned-avoiding count in one prefix-free suffix language of length k-ell and a-count a-c-d.

Write k-ell=n's+r', 0<=r'<s. For each fixed r' let Q_{r'} consist of words parsed from the beginning into s-blocks: some number of blocks different from v, then the first v, then exactly m arbitrary full blocks and r' arbitrary final letters. If one word is a prefix of another in this same class, their first aligned v has the same index, and their prescribed ending offsets are equal. Their lengths are equal, so the words coincide. Different residue classes will be assigned disjoint fixed-length tags.

For k sufficiently large that n'>=m+1, set p=n'-(m+1), t=n-p. Preserve the first p allowed blocks of the source as the initial blocks of the output. The source tail then has N=st+r letters and the unrestricted output suffix after the forbidden block has M=sm+r' letters; N-M=ell+s=H. Here t>=m+1 and t-m ranges over a fixed finite set as residues vary.

For each nonempty source type, choose an aligned-avoiding word of that type uniformly. Its n allowed blocks are exchangeable. If X counts a's in the final t full blocks and remainder, then
E X=(t/n)(a-E A(remainder))+E A(remainder)>=(t/n)a>=st/8>=N/16,
since N<=2st. Also X<=N. Thus at least a 1/32 fraction of this type has X>=N/32 (E X<=N/32+N Pr[X>=N/32]). Call these good tails, and put epsilon=1/32.

For a fixed preserved prefix and source tail a-count x, let y=N-x. The number of source tails is
C(x)=[z^x]P(z)^t(1+z)^r.
Because the prefix shift and the forbidden block consume c+d+alpha=H+1 a's, the number of possible output tails is
U(x)=binom(N-H,y+1),
with x-H-1 a's and y+1 b's. In particular every output complete suffix has the required a-count a-c-d. We claim that for every good x, by choosing m large enough, U(x)>=J C(x), where J=32*2^d.

For N>=2(H+1)/epsilon and x>=epsilon N, the elementary factorial ratio is
U(x)/binom(N,y) = (x)_(H+1)/((N)_H (y+1))
               >= (epsilon/2)^(H+1) N/(y+1).
Here (z)_h is the descending factorial. In particular all binomial arguments are valid. Write c_*=(epsilon/2)^(H+1), eta=c_*/(2J)>0. If y/N<=eta, and N>=1/eta, then (y+1)/N<=2eta, so U(x)>=J binom(N,y)>=J C(x). This covers arbitrarily sparse b, including y=0.

Otherwise y/N>=eta. Set q=x/N and z=q/(1-q). The coefficient upper bound at positive z gives
C(x)<=z^(-x)(1+z)^N (1-q^alpha(1-q)^beta)^t.
The binomial probability at x under parameter q=x/N is a mode, as follows from consecutive ratios, hence at least 1/(N+1). Therefore
C(x)/binom(N,x)<=(N+1)(1-epsilon^alpha eta^beta)^t.
Since q>=epsilon and 1-q>=eta, the base in this exponential is strictly below 1. (If it is zero, the inequality is immediate.) The earlier factorial ratio is at least c_*/2. Choose m sufficiently large that for every residue pair
(N+1)(1-epsilon^alpha eta^beta)^t<=c_*/(2J),
in addition to the stated lower bounds on N. Such m exists because N grows linearly with m and t>=m+1. Thus U(x)>=J C(x) in this case too. Constants are effective; any integer m satisfying these inequalities works. No asymptotic approximation to an individual type count is assumed.

Sum over preserved-prefix classes with good tails: their output sets are disjoint, since the first forbidden block comes at the same fixed position p+1 and different preserved prefixes differ before it. At least 1/32 of the entire source type is good, so the output type count is >=2^d times the complete source type count. This proves the claimed capacity, uniformly over all k above the fixed cutoff and all types with a>=k/8. Different source types map to distinct suffix types at the same length and to different suffix lengths when k differs.

## 2. A fixed-depth reserve from weighted slack

Let p_0=2/3. Choose L>=1 such that p_0^L<=delta/2 and delta*3^L>=2. The exact all-even greedy and its contiguous-support proof are [A16](greedy-expansion-agent16.md). We recall the relevant use.

Choose a cutoff K>L below and let D_0 consist of words with length<K or A<=L. Thus max A(D_0)<=K-1, even if some lengths are unbounded. All level targets of D_0 are even because no source word is pure b. Run descending dyadic greedy through depth L, expanding each available weight 2^i into 2^i and 2^(i+1). Even targets and the contiguous-support invariant keep the unique b^j coin of weight 1 at each depth. Total weight suffices by mu(D_0)<=1-delta. At L residual total weight is >=delta*3^L>=2, so some available prefix u has positive A. Choose one of maximal A and reserve its subtree. Removing one maximal-rank coin preserves interval support and keeps the weight-1 coin. Its probability mu(u)<=p_0^L<=delta/2.

Continue exact greedy for the rest of D_0 outside this subtree. At depth j>=L the residual weighted mass after its target is
3^j(1-sum_{h<=j} W_h(D_0)/3^h-mu(u)) >= (delta/2)3^j.
Thus total weight suffices. The unique weight-1 coin remains: the even portion of the available interval support realizes any even target up to its total, and an even target bounded by the total cannot exceed total minus the sole weight-1 coin. Expansion and descending removal preserve contiguous support (interior ranks before removal have at least two coins). Hence the construction succeeds at all lengths. Call the resulting prefix code P_0. It is disjoint from the entire u subtree, matches D_0, and |P_0|<=sum_{w in D_0}2^A(w)<=2^(K-1)|D_0|.

This reserve construction needs neither unrestricted pure-b feasibility nor a short admissible pure-a marker.

## 3. Sparse and dense assembly

Write a_0=A(u), b_0=B(u), so a_0+b_0=L. Let D_1=D\D_0, all of length k>=K and A>=L+1. Split it into D_s with A<=k/8 and D_d with A>k/8.

For D_s, the entire literal binary type universe bounds its weights:
W_k(D_s)<=sum_{a<=k/8}binom(k,a)2^a
          <=4^(k/8)(1+2/4)^k < (9/5)^k.
The last strict inequality follows from 2^(1/4)<6/5. Under tag ubb of length L+2 and a-count a_0, take virtual targets V_j=W_k(D_s)/2^a_0 for j=k-L-2. They are even integers, and for K large enough (uniform in u),
V_j/2^j<=2^(L+2)(9/10)^k<1.
Exact all-even subunit greedy realizes every V_j with popcount(V_j) leaves: both extreme ranks survive at every depth and expansion supplies at least two of each interior rank, so selecting one coin per nonzero binary digit retains all ranks. This directly proves feasibility, without a separate scalar Kraft assumption. Since V_j is a sum of the source powers 2^(A-a_0), the count summed over j is at most |D_s|. Append this prefix code to ubb.

For D_d, fix s pairwise distinct tags t_r of length s and with exactly one b (one for each r=0,...,s-1). Prepend uba t_r, where r=k mod s. The total prefix length is ell=L+2+s, a-count c=a_0+s, b-count b_0+2. The block lemma of §1 applies with d=b_0+beta+3<=L+s+3. Use its m and threshold, maximizing them if necessary over the finitely many possible a_0,b_0 at depth L. Choose K beforehand sufficiently large for all those choices, for the sparse inequality above, for k>=ell+s(m+1), for k/8>=c+d, and for 2^(K-1)>=2^(L+s+3). There is no circular dependence: L is chosen from delta, all subsequent constants depend only on v and L.

The source type counts are bounded by the aligned-avoiding universe because each source word avoids v. For every dense word of type (a,b), select 2^d distinct suffixes from Q_{r'}, with r'=(k-ell) mod s, length k-ell and a-count a-c-d, using the capacity lemma. In the actual tree the leaves uba t_r q have length k and weight 2^(a-d); each group of 2^d exactly restores its source weight. They are prefix-free: different residue tags are incomparable (equal length, distinct words), and within one tag the stopping language is prefix-free. The sparse branch begins ubb, the dense branches uba, and all are disjoint from P_0. Cardinality of the dense part is <=2^(L+s+3)|D_d|.

If D has no pure-a word and a marker a^N is required, use the separate branch ua. For N>=L+2^(L+1), put one word u a^(N-L) and 2^(b_0+1)-2 distinct words with exactly one extra b in the N-L-1 positions following ua, all other added letters a. There are enough positions, including when b_0=0 (no extra words needed). All are length N; their combined weight is
2^(N-b_0)+(2^(b_0+1)-2)2^(N-b_0-1)=2^N.
They are incomparable with both tail branches and P_0. The number of marker leaves is <=2^(L+1)-1. This is the explicit long-marker allocation, not an assertion that the literal a-spine survives.

Summing all counts gives |P|<=2^(K-1)(|D|+epsilon_marker), with epsilon_marker 0 or 1. This proves A.

## 4. Factor avoidance yields uniform slack for UD

Suppose D* has no occurrence of v and D is finite UD (empty case immediate). Let mu(v)=p_0^alpha(1-p_0)^beta and M_D=max |w|. The concatenations of h source words are distinct by UD, and their lengths n range from h to hM_D. All avoid v at aligned s-blocks, so at each length n their total Bernoulli weight is at most (1-mu(v))^floor(n/s). Consequently
mu(D)^h <= (hM_D+1)(1-mu(v))^floor(h/s).
Take h-th roots and h->infinity to get mu(D)<=(1-mu(v))^(1/s)<1. This proves B and the sequence obstruction in the statements.

For bounded a-runs, D* avoids a sufficiently long pure-a factor, so B indeed recovers the earlier class (with a less economical marker threshold). For a mixed missing factor, a-runs and total letter counts need not be bounded at all. The argument is equally valid for a fixed family of codeword-avoidance classes with fixed weighted slack by reserving disjoint fixed-length tags for the classes and applying §1 separately; this is not needed for the main theorem.

## Verification and limitations

[ForbiddenBlock100.lean](../sims/ForbiddenBlock100.lean) replayed locally in Lean 4.36.0-rc2: seven named declarations PASS, only propext, Classical.choice, Quot.sound, no sorryAx. Includes literal block-prefix reflection, first-forbidden stopping language, exact dyadic split and marker mass. The type count/expectation inequalities, scalar reserve/greedy argument and full analytic assembly remain mathematical proofs in this document, not end-to-end kernel checked. The proof does not invoke unrestricted weighted existence with a pure-b word. We make no unconditional claim for that case, nor for the general O(n) alternative, nor external novelty before review. No new verified-original count.
