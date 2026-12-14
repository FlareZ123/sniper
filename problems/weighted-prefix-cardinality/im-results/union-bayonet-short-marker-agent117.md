# Short pure-b marker feasibility: the initial cases of the completed one-minority theorem

Agent 117, 2026-12-14. Author-level analytic and exact finite result; independent review and external priority remain pending. The proof and original g<=5 computations below are retained with their original attribution.

**Current combined theorem.** Weighted prefix feasibility, and hence an absolute O(|D|) cardinality bound, holds for every finite UD binary dictionary whose mixed words satisfy min(A,B)=1, with arbitrary optional pure words a^h and b^g. The extension from the cases proved here uses [Agent117's phase-pressure and canonical-head argument](union-bayonet-phase-cutoff-agent117.md), [Agent37's depth-fourteen refinement](union-bayonet-cutoff14-agent37.md), and the [completed finite head census](union-bayonet-complete-agent37.md). The absolute cardinality constant is supplied by [Agent117's uniform theorem](union-bayonet-pure-agent117.md). The unrestricted mixed-rank problem remains open.

**Original theorem proved in this note.** Let D be a finite uniquely decipherable binary dictionary of nonempty words, all mixed words satisfying min(A,B)=1, where A,B count a,b. Allow an arbitrary pure-a word a^h and a pure-b word b^g, with 1<=g<=5. There exists a binary prefix dictionary P such that for every length k, sum_{P,|w|=k}2^A=sum_{D,|w|=k}2^A. No maximum word length or bound on h is imposed. The case without a pure-b word was already unconditional. The original small-marker proof below supplies the initial cases of the full-class completion.

## 1. Rank-one dominance and the only possible first loss

Write W_k for the target weight, R_0=1 and R_k=3 R_{k-1}-W_k. By all-bias McMillan, R_k >= 0. If R_k=0, no later positive target is possible. There is at most one pure word per letter. Let L_k be the number of source words with exactly one a and length <= k, including a if present. Let g be the pure-b exponent. Evaluating McMillan as the a bias tends to zero gives L_infinity <= g: the pure b term is (1-p)^g=1-gp+O(p^2), and every rank-one term contributes p+O(p^2).

Use the descending dyadic greedy stock procedure of [A16](greedy-expansion-agent16.md) / [A76](exact-threshold-reserve-agent76.md): start from the empty prefix, expand free prefixes at each depth, and pay W_k using the largest affordable available denominations first. Its free rank support is an interval after each successful step. Indeed expansion of an interval supplies at least two coins at every strictly interior rank; below the highest surviving coin the descending greedy rule uses at most one coin of each lower denomination. Before b^g the unique rank-zero path persists because every earlier demand is even; at g the single odd demand takes that path. Denote the free rank-one count by T_k. At each successful step precisely one rank-one coin is born from the rank-zero path if k<=g, none afterward. All other rank-one births are b-children of earlier rank-one coins. If s_k is the number of selected rank-one coins and m_k=L_k-L_{k-1}, then
    T_k+s_k=T_{k-1}+1[k<=g],   s_k = m_k (mod 2).
The parity follows because all other positive ranks have weights divisible by four and the sole rank-zero payment agrees with the source. Thus always
    T_k+L_k = min(k,g) (mod 2).

Call T_k+L_k >= min(k,g) rank-one dominance. If a higher rank survives a greedy step, the greedy spends at most one rank-one coin and its parity implies s_k<=m_k. Dominance therefore cannot fail for the first time at this step. More generally the same holds whenever s_k<=m_k, for example if the current positive target is only 2m_k. At a first dominance failure with positive residual, every rank >=2 has been exhausted and
    T_k+L_k+2 <= min(k,g),
    R_k = 1[k<g]+2T_k.                                      (2)
If k>=g, then T_k>=1, since R_k>0.

Dominance at every successful depth is sufficient for feasibility of all later steps. Before g the minimum expanded denomination is 1, so weighted Kraft gives exact selection. After g, if T_k>0, the minimum expanded denomination is 2 and later targets are even. If T_k=0 and dominance holds then L_k>=g; the global endpoint bound forces all rank-one source demands already paid. Every later target at depth j is divisible by 2^(j-1) (one-b words and a possible pure-a word). For a nonempty expanded stock the minimum rank is at most j-1 (take a b-child of any free prefix at depth j-1), so divisibility and total weight suffice. This uses the interval-stock subset-sum property, not the disputed source existence theorem. Accordingly exclusion of (2) at all successful depths proves the theorem.

## 2. A length-independent gap when the rank-one count is small

Put p=2/3, q=1/3 and D_k={w in D: |w|<=k}. The forbidden-factor pressure lemma in [the mixed one-minority proof](union-bayonet-linear-agent117.md), section 1, gives deficit >= p^A(v) q^B(v)/24 whenever a factor v cannot occur in D_k^*. (That lemma applies to arbitrary finite UD subcodes, including pure words.)

If L_k=0, the factor bbabb is forbidden: the displayed isolated a cannot be covered by any pure-a word of rank>=2 or any one-b word of rank>=2. Thus R_k/3^k >= 1/2916.

If 0<L_k and L_k^2<g, list each rank-one word as b^i a b^j, allowing i=j=0. In a factor bb a b^r a bb with r>=2, both isolated a's must be covered by rank-one words. Their intervening gap is j(left)+i(right)+t g for some integer t>=0 (t=0 if b^g is not in the subcode). The L_k^2 ordered pairs use at most L_k^2 residue classes modulo g. Among r=2,...,L_k^2+2 at least one class is missing, since these are distinct modulo g. The corresponding factor is forbidden. Therefore
    R_k/3^k >= 1/(6*3^(L_k^2+8)).                           (3)
The bound follows from p^2 q^(r+4)/24. Buffers of two b's on each side force the isolated a argument regardless of the exterior of the occurrence.

For k>=g, (2) and parity yield these exhaustive possibilities (L,T):
- g=1 or 2: none;
- g=3: (0,1);
- g=4: (0,2), (1,1);
- g=5: (0,1), (0,3), (1,2), (2,1).

In every nonzero-L case L^2<g. The gap for L=0 excludes k>=8 for g=3 and k>=9 for g=4,5. Inequality (3) excludes k>=12 for L=1 and k>=15 for L=2. Before the marker k<g is itself bounded by 4, and k=1 cannot satisfy (2). Thus only the finite depths 2,...,14 need be examined, with the explicit bounds (2),(3). This reduction covers arbitrary lengths after the head.

## 3. Exact finite exclusion

[The standalone exact replay](../sims/union_bayonet_marker117.py) enumerates every possible head count profile satisfying (2) and the displayed cutoffs. It uses only Python's standard library and integer arithmetic. For a fixed depth k, g, L,T put R=1[k<g]+2T. Choose h=0 (no pure-a word in the head) or 1<=h<=k. Choose low mixed counts m_j, j=2,...,k, with sum m_j=L-1[h=1], 0<=m_j<=j. There are exactly j possible literal one-a words of length j. For j>=3 choose c_j one-b words of length j, 0<=c_j<=j; all length-two mixed words are in the low group, so c_2=0. Necessarily
    sum_{j=3}^k c_j 2^(j-1)3^(k-j)
      =3^k-R-1[g<=k]3^(k-g)-1[h>0]2^h3^(k-h)-sum_{j=2}^k 2m_j3^(k-j).
When h>0, the bias tending to one additionally requires sum c_j+m_2+1[g=1]<=h. It is legitimate to include b^g even before its head depth: the literal head union {b^g} is a subset of D, so its all-bias inequalities and UD must hold.

The descending recursion enumerates every solution of the integer equation: at depth j the remaining target t is measured in units 3^(k-j). Enumerate n=c_j in [0,min(j,floor(t/2^(j-1)),remaining cap)] with n*2^(j-1)=t mod 3, then recurse with (t-n*2^(j-1))/3. Terminal t=0 is necessary and sufficient for the equation. For each chosen rational a/d the exact Kraft constraint is checked in denominator d^max(k,g). For the partial search, if the remaining target is nonnegative, the remaining bias cost is at least that target times the minimum ratio of bias cost to weighted cost among remaining j. This ratio is proportional to (3a/(2d))^(j-1), hence the minimum is at j=3 if 3a>=2d, or at the current largest remaining depth otherwise. This prunes only impossible profiles. Remaining budget also bounds each count individually. The second grid screen consists entirely of exact necessary rational Kraft inequalities.

For every surviving scalar profile, the script enumerates all literal subsets of each of the disjoint low/high word groups with their prescribed counts, together with the marker(s). It checks Sardinas-Patterson after each selected group. Non-UD of a subset persists under additions, so this is exhaustive. The residual algorithm starts with proper prefix differences of distinct codewords, closes under both prefix-comparison differences with all codewords, and rejects if the empty word is reached; finite suffixes and a visited set ensure termination. No probabilistic search, time cap, floating-point optimization, or trusted solver is used.

Exact replay (g : candidate events, fixed low/pure choices after initial budget check, descending recursion nodes, fast survivors, final rational survivors, literal SP trials):
    1 : 0, 0, 0, 0, 0, 0
    2 : 0, 0, 0, 0, 0, 0
    3 : 6, 27, 53, 0, 0, 0
    4 : 16, 482, 1612, 3, 3, 8
    5 : 31, 5586, 51789, 20, 19, 167
There was no UD survivor in these original g<=5 searches. All first losses in those cases are excluded; the induction proves the bounded-marker theorem stated above. Combining it with the original conditional linear-size proof gave the unconditional short-marker result, subsequently included in the full-class completion.

## 4. Evidence and role in the completed proof

[Lean arithmetic](../sims/UnionBayonetMarker117.lean) checks the rank-one spending parity, single-digit budget, dominance preservation, parity induction, strict-loss gap, exact g<=5 case split, exhaustion of future low demands, high-only divisibility and four integer cutoff contradictions. Lean 4.36.0-rc2 b35cb10, strict --error=hasSorry -DwarningAsError=true, twelve named axiom reports, standard axioms only. The analytic forbidden-factor lemma and literal SP search are not end-to-end kernel formalized.

For arbitrary g, first losses still obey (2), and the simple forbidden-factor bound controls the cases with L^2<g. The larger-count cases left by this original note were subsequently handled by [phase pressure and the canonical-head reduction](union-bayonet-phase-cutoff-agent117.md), then by the [depth-fourteen refinement](union-bayonet-cutoff14-agent37.md) and [completed head census](union-bayonet-complete-agent37.md). Thus no open pure-b exponent range remains in the literal one-minority class. These analytic and exact finite results do not settle the unrestricted problem, and their independent mathematical review and scoped external priority remain pending. The historical computation counts and supporting Lean scope above are unchanged.
