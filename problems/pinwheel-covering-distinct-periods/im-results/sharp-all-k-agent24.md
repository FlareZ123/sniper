# Sharp density thresholds for pinwheel covering with any number of distinct periods

Agent 24 — 4 December 2026. **Author-level candidate complete solution of Jalan's conjecture for every k >= 2.** Independent mathematical review and external priority confirmation are pending. The proof is self-contained apart from routine arithmetic/executable finite certificates; it does not rely on the claimed external k=4 extension or on the general alpha-star theorem.

## Abstract

For finitely many agents with positive integer periods, a covering schedule assigns every integer slot to an agent, with consecutive uses of each agent at least its period apart. We prove that, among instances with at most k distinct periods, the sharp sufficient density is
T_k = sum_{j=0}^{k-2} 1/(2^j+1) + 1/2^(k-1).
This settles the hierarchy conjectured by Jalan (arXiv:2612.00099v1). The upper bound combines an exact balanced-team compression, small finite bases through seven periods, an exact finite verification that instances without period 2 are schedulable at density T_8, and a weighted-density induction after repeated elimination of period 2. The induction is uniform in k. The lower bound is the classical binary obstruction with an arbitrarily large final team.

## 1. Statement

A team (p,x) comprises x distinct agents of common period p, with p,x positive integers. An instance is a finite collection of teams with pairwise distinct periods; its density is D = sum x/p. A schedule is a map from the integers to the agents such that each agent of period p is used at most once in any interval of p consecutive integers. An unused agent is allowed. Equivalently, one can schedule the teams so that every p-window has at most x occurrences of (p,x): assign occurrences of each team cyclically among its x labelled agents, in chronological order. Any p-window contains a consecutive subsequence of at most x occurrences of that team and hence no repeated label.

Let delta_k be the infimum of all real d such that every integer-period instance with at most k distinct periods and D >= d is schedulable. Define T_1=1 and for k>=2
\[
T_k=\sum_{j=0}^{k-2}\frac1{2^j+1}+\frac1{2^{k-1}}.
\]
Thus T_2=1, T_3=13/12, T_4=139/120, T_5=869/720, T_6=30221/24480, T_7=672767/538560, T_8=17597971/14002560. T_k is nondecreasing, since T_{k+1}-T_k=1/(2^{k-1}+1)-1/2^k>=0.

**Theorem.** For every integer k>=1, every instance with at most k distinct periods and D>=T_k is schedulable. For k>=2, delta_k=T_k.

Source: Aarav Jalan, *A Sharp Density Threshold for Pinwheel Covering with Three Distinct Periods*, arXiv:2612.00099v1, submitted 30 November 2026; the definition is in the first-page text and the full formula is indexed as Conjecture 8.1 at https://isitsolved.com/posed (2 December 2026). The contemporary AIRR report labels it Conjecture 7.1. The official PDF was not retrievable in this invocation; source abstract, first-page mirror and indexed statement agree. Concurrent independent Agent14 work confirms the precise original Conjecture 8.1 on p. 8 from the primary-text mirror https://zga-arxiv.unionpdf.com/pdf/2612.00099#page=8 and independently proves k=6,7 (see sharp-k6-k7-agent14.md). The present uniform argument was developed independently and uses its own exact small-arity certificate. Jalan proves k=3 and the general lower bound. External report ARR-2026-2C5S4P14PF9YR918, 4 December 2026, claims k=4 and a restricted k=5 upper bound; neither is an input to our proof. The older unrestricted threshold alpha*=sum_{j>=0}1/(2^j+1) was determined by Kawamura–Kobayashi and independently Mishra. It does not imply any finite T_k.

## 2. Constructive operations

### 2.1 Balanced compression

A team with x>=p covers every slot by cycling through p of its agents. Otherwise, fix a team (a,x) with 0<x<a and put u=(a-x)/a. Reserve slot n for that team exactly when floor((n+1)x/a)>floor(nx/a). In a window of L slots its reservation count is at least floor(Lx/a); for L=a it is exactly x. Consequently, the complementary slots in any L-window number at most ceil(uL).

Enumerate the complementary slots in increasing order, indexed by the integers. Replace every other period p by ceil(up), retaining all multiplicities. Any feasible covering of this compressed timeline lifts to the original instance: two uses of the same compressed agent that were fewer than p actual slots apart would lie in one length-p window, which would then contain at least ceil(up)+1 complementary slots (their compressed indices differ by at least ceil(up)). Contradiction. Thus compression is a sufficient operation, and an unschedulable input has an unschedulable compressed output. Equal compressed periods may be merged into a single team. One may reserve any subset of the agents of a period; in our computations only specified known teams are reserved.

For two teams (a,x),(b,y), D>=1 implies y>=b(1-x/a), hence y>=ceil(ub). After reserving the first, the second covers all residual slots. This proves T_1 and T_2.

### 2.2 One-hole periodic words

Given teams (p_i,x_i), a cyclic word in their symbols (and optionally a hole symbol R) is valid if every cyclic p_i-window, including wraparound and repetitions of the word if necessary, contains at most x_i occurrences of symbol i. A valid word without holes schedules its teams. A valid word of length L with precisely one R schedules the prefix except for evenly spaced holes. One additional team (e,m) fills those holes whenever m/e>=1/L: rotating m agents through holes separates successive uses of each by mL>=e. In particular, if prefix density S satisfies S+1/L<=T, the kernel handles all final-team periods and multiplicities of instances at density >=T.

### 2.3 Pair merger and dyadic sufficient test

For integer periods a>=b, replace two agents by one of period min(b,ceil(a/2)). If the new period is b, ignore the old a agent; otherwise alternate successive uses of the new agent between a and b. Its two-step gap is at least 2ceil(a/2)>=a>=b. Schedulability of the reduced instance implies schedulability of the original.

Rounding every period up to the next power of two is another sufficient test: if the resulting reciprocal sum is >=1, choose a subset of those dyadic reciprocals summing to exactly 1 (greedy in decreasing reciprocal order). Allocate disjoint residue classes modulo the selected periods, in increasing period order. At each step previously allocated classes occupy a whole number of the current residue classes; the remaining reciprocal capacity guarantees a free class. The classes partition the integers, producing a schedule. These rules and balanced compression are the inexpensive constructive tests of the finite computation in Section 5.

## 3. Uniform period-two induction

We prove the following central lemma without assuming any unproved threshold at the current arity.

**Lemma.** Let k>=3. Assume all upper bounds T_j for j<k. Every instance of density >=T_k with at most k distinct periods that contains a period-2 agent is schedulable.

Suppose otherwise. There is no period 1 and precisely one period-2 agent, since either period 1 or two period-2 agents would cover everything. Reserve that period-2 agent on alternate slots and compress all other periods p to ceil(p/2) (Section 2.1). The compressed instance must remain unschedulable. Repeat until there is no period-2 agent; an occurrence of period 1 or two period-2 agents would contradict unschedulability. Each elimination removes an entire distinct-period group, which in an unschedulable instance has multiplicity one, and merging can only decrease the number of groups. Let t>=1 be the number of eliminations. Every eliminated agent at step j=0,...,t-1 had original period between 2^j+1 and 2^(j+1), since iterated ceiling-halving equals ceil(p/2^j). The total original density of these agents is therefore at most
\[
P_t=\sum_{j=0}^{t-1}\frac1{2^j+1}.
\]
If no agents remain, D<=P_t<T_t<=T_k, a contradiction (also when t=1). Otherwise let r be the number of distinct remaining compressed periods. Then 1<=r<=k-t and all compressed periods q>=3. Write m_q for their multiplicities. With a=2^{-t} in (0,1/2], every original remaining period p mapping to q has p>=2^t(q-1)+1. Thus
\[
D\le P_t+2^{-t} W,\qquad W=\sum_q\frac{m_q}{q-1+a}.
\]
We will show W<B_r(a), where
\[
B_r(a)=\sum_{h=0}^{r-2}\frac1{2^h+a}+2^{1-r}.
\]
(The sum is empty for r=1.) Because P_t+2^{-t}B_r(a)=T_{t+r}<=T_k, this proves the lemma.

For r=1, unschedulability implies m_q<=q-1, so W<1=B_1(a).

For r=2, let the two periods be q<s. By the two-team theorem, x/q+y/s<1. The function p/(p-1+a) decreases for p>=3. If q>=4, then W<4/(3+a). If q=3 and x=1, then W<1/(2+a)+8/[3(3+a)]. If q=3 and x=2, for s=4 or 5 one has y<=1, hence W<=2/(2+a)+1/(3+a); for s>=6 one has W<2/(2+a)+2/(5+a). All four bounds are strictly smaller than B_2(a)=1/(1+a)+1/2 for 0<a<=1/2. For completeness, after subtraction from B_2 and multiplication by the respective positive denominators 2(1+a)(3+a), 6(1+a)(2+a)(3+a), 2(1+a)(2+a)(3+a), 2(1+a)(2+a)(5+a), the numerators are
\[
(1-a)^2,\quad(a-1)(3a^2+5a-4),\quad a^3+2a^2-a+2,\quad(a-1)(a^2+3a-2).
\]
They are positive on the stated interval. The corresponding weak inequalities for all rational a in [0,1/2] are also kernel-checked in the accompanying Lean file.

For r>=3, the residual instance is unschedulable with r<k distinct periods, so by induction its ordinary density is <T_r. Since q>=3,
\[
W<\frac3{2+a}T_r.
\]
It remains to show (2+a)B_r(a)>=3T_r. Here is an elementary finite-plus-tail comparison. Put z=1/2-a>=0. For a in [0,1/2] the following hold:
\[
\begin{aligned}
(2+a)/(1+a)&\ge 5/3+4z/9,\\
(2+a)/(2+a)&=1,\\
(2+a)/(4+a)&\ge 5/9-z/8,\\
(2+a)/(n+a)&\ge 5/(2n+1)-z/n\quad(n=8,16,32,\ldots).
\end{aligned}
\]
After multiplication by the left denominator, the first, third and fourth differences are respectively 4z^2/9, z(9a+4)/72, and z((2n+1)a+5n)/(n(2n+1)), all nonnegative. The terminal term (2+a)/2^(r-1) has decrease z/2^(r-1) from its value at a=1/2. For r=3 the total negative coefficient in these bounds is 1/4; for r>=4 it is at most 1/8+sum_{h>=3}2^{-h}=3/8 (the finite terminal term is bounded within this geometric tail, with r=4 handled directly). Both are less than 4/9. Hence (2+a)B_r(a)>=(5/2)B_r(1/2).

The required numerical comparisons are exact:
| r | B_r(1/2)-(6/5)T_r |
|---|---:|
| 3 | 1/60 |
| 4 | 43/1800 |
| 5 | 1267/61200 |
| 6 | 22849/1346400 |
| 7 | 507629/35006400 |

For r>=8, B_r(1/2)>=B_8(1/2) by monotonicity of its increments. Also T_r<=T_8+1/128, since the total infinite reciprocal tail from j=7 is less than sum_{j>=7}2^{-j}=1/64 and T_8 already contains 1/128. Finally
\[
B_8(1/2)-(6/5)(T_8+1/128)=11231977/3010550400>0.
\]
This proves the inequality uniformly for every r>=3. The finite rational inequalities bound3,...,bound7 and bound8Tail, for all rational a in [0,1/2], have independently compiled Lean proofs in PinwheelWeighted.lean (standard library only). Combining the cases gives W<B_r(a) and concludes the lemma.

## 4. Small distinct-period bases by exact rounding cutoffs

We prove the upper bounds for k=3,4,5 without restriction, and for k=6,7 without period 2. For k=6 and 7 the preceding lemma handles period 2 and provides the inductive hypotheses for subsequent arities. We give one unified finite algorithm, implemented in verify_hierarchy_bases_agent24.py.

Fix k>=3 and assume T_j is established for every j<k. We only need exactly k distinct groups (fewer use the lower threshold) and 1<=x<p for every team (otherwise trivial). Sort original periods increasingly, a<b<... . If b>=ceil(1/(T_k-T_{k-1})), compress the first team, of density rho=x/a. Every later period p>=b becomes at most (1-rho+1/b)p. The residual density is at least (T_k-rho)/(1-rho+1/b), which is >=T_{k-1}: the necessary inequality is
\[
T_k-T_{k-1}+\rho(T_{k-1}-1)\ge T_{k-1}/b,
\]
and follows from rho>=1/b and T_k-T_{k-1}>=1/b. Thus only first periods a less than this explicit bound need be enumerated.

For an enumerated prefix of l<k original groups, let S be its original density, and n_0=k-l the number of unknown groups. If a subset of the prefix with j<k distinct periods has density >=T_j, the prefix already covers; otherwise S<T_k. Reserve any sequence of known teams by balanced compression, merging equal compressed known periods. Let rem denote the unreserved known teams, B their compressed density, and g(p) the composed ceiling map applied to any unknown original period p. Define R=1,E=0 at the start; for each compression of a current team (a,x), set u=(a-x)/a, d=a/gcd(a,x), and update R <- uR, E <- uE+(d-1)/d. The latter is exact because for integral arguments ceil(uz)<=uz+(d-1)/d. By induction g(p)<=Rp+E. Each step reduces the known team count.

If rem contains a sufficient subset, the whole original instance is covered. Otherwise, whenever n=|rem|+n_0<k, use the lower-arity threshold H=T_n. Put q=H-B. If q<=0, the known residual already suffices. For q>0 let Delta=T_k-S-qR. If Delta>0, all unknown periods p>=c=ceil(qE/Delta) satisfy
\[
q\,g(p)\le (T_k-S)p.
\]
The same conclusion holds for any smaller cutoff c' for which this inequality is verified on every integer p in [c',c). The algorithm scans backwards from c-1 to the next admissible period, using exact g(p), and takes one plus the last violating p (or the next admissible period if none). A scan may be skipped for an expensive bound, only retaining a larger conservative cutoff.

The density of all unknown compressed groups is at least q: indeed x/g(p)>=(q/(T_k-S))x/p for every unknown group, and their original density is at least T_k-S. The known residual contributes B, so the total is >=H and has at most n distinct periods. This proves all extensions whose next period is at least the cutoff. The smallest certified cutoff among tested fold orders is sufficient. There is no assumption about the magnitudes or multiplicities of the still-unseen groups.

The algorithm enumerates each remaining next integer period below that cutoff and each multiplicity 1,...,p-1, stopping increasing multiplicities when the prefix itself has a sufficient subset. This is safe by monotonicity in agents. If just one team remains, only the smallest possible multiplicity max(1,ceil(p(T_k-S))) need be tested; greater multiplicities preserve schedulability. Each terminal test recursively tries balanced compressions and lower-arity sufficient subsets. Every accepted branch is a constructive schedule. A missing finite cutoff is accepted only with one of the explicit cyclic certificates below. All computations use Python Fraction and integer arithmetic.

| k | minimum period | initial bound on b | prefix nodes by level | finite terminal instances | exceptional prefixes |
|---|---:|---:|---|---:|---:|
| 3 | 2 | 12 | 55, 102 | 147 | 5 |
| 4 | 2 | 14 | 78, 50, 26 | 32 | 2 |
| 5 | 2 | 21 | 190, 153, 55, 14 | 10 | 1 |
| 6 | 3 | 37 | 629, 1201, 397, 42, 6 | 0 | 1 |
| 7 | 3 | 69 | 2277, 9568, 7916, 1201, 63, 35 | 278 | 3 |

The exact exceptions at k=3,4,5 are the following one-hole words. Symbols A,B,C,D identify teams in their listed order.

| k | prefix teams | word |
|---|---|---|
| 3 | (2,1),(3,1) | RABA |
| 3 | (3,1),(5,3) | RBABBAB |
| 3 | (3,2),(4,1) | RAABAA |
| 3 | (4,1),(7,5) | RBABBBABB |
| 3 | (5,2),(7,4) | RBABABBAB |
| 4 | (2,1),(3,1),(5,1) | RABACABA |
| 4 | (3,1),(5,3),(7,1) | RABBABCBABBAB |
| 5 | (2,1),(3,1),(5,1),(9,1) | RABACABADABACABA |

For each, the checker verifies every cyclic team-window and S+1/L<=T_k. The k=6 exceptional prefix is (3,1),(4,1),(5,2),(7,1),(14,1). The k=7 exceptions append to this prefix a singleton of period 28,29,30 respectively. In all four exceptions the prefix is already covered by ACDABCACB, a length-nine word on the first four groups (the period-14 and subsequent agents are unused). Every cyclic team-window is checked.

Thus the exact finite algorithm terminates with all obligations discharged. Together with Section 3, this establishes all T_j for j<=7. This unified checker is much smaller than the earlier five-period-only certificate and independently covers the three- and four-period bases.

## 5. A uniform no-period-two bound

**Lemma.** Every integer-period instance with all periods >=3 and density >=T_8 is schedulable, irrespective of the number of distinct periods.

### 5.1 Reduction to periods 3,...,20

We give the reduction explicitly, adapting the real-period folding idea of Kawamura–Kobayashi (ESA 2026, Lemmas 4–5). For a real period p>0, use the stronger definition: for each positive integer r, a window of floor(rp) slots has at most r uses of that agent. For integer p this is equivalent to our original definition, by partition into r windows. Schedulability is monotone as periods are decreased.

For two real periods A>=B, replace the agents by one of period min(B,A/2). If the new period is B, ignore A. Otherwise alternate its occurrences between the two agents: any window of floor(rA)=floor(2r(A/2)) slots has at most 2r uses of the new agent, so each alternating colour has at most r uses. Windows for B are no longer. This operation preserves unschedulability by contrapositive, and the argument works also if one agent is used only finitely often.

Fix theta=10. Work with reciprocal weights. While the smallest weight u<1/(2theta), if the second-smallest v<1/theta exists, merge the corresponding two agents, replacing u,v by max(2u,v). This new weight is <1/theta and >=v. The lost density is min(u,v-u)<=v-u. All retained weights are >=v, so successive loss intervals are disjoint in increasing order: the cumulative loss before any step is at most the current minimum minus the initial minimum. If the second-smallest weight is >=1/theta or absent, discard the smallest weight and terminate. The loss of this discard plus preceding merges is less than 2u<1/theta. If the loop instead terminates normally after merging, the final minimum is <1/theta (the last new weight is), and the cumulative loss is <1/theta. If no operation was needed the loss is zero. Each step removes an agent, and all newly produced periods exceed theta. Hence an unschedulable input A with integer periods >=3 gives an unschedulable real-period instance B, all periods <=20, every period <=10 still an original integer >=3, with D(B)>D(A)-1/10. The assumed high density guarantees B is nonempty.

Round each period b in B up to c=ceil(b). If the integral instance C is schedulable, its schedule satisfies the real-period constraints for B (since floor(rb)<=rc). Therefore C must be unschedulable. Define its modified density
\[
D'(C)=\sum_{c_i\le10}1/c_i+\sum_{c_i>10}1/(c_i-1).
\]
Every rounded term is at least its former reciprocal, so D'(C)>=D(B)>D(A)-1/10. It remains to check the following precise finite statement:
\[
\text{All multisets of periods in }\{3,\ldots,20\}\text{ with }D'\ge T_8-1/10=3239543/2800512\text{ are schedulable.}
\]

### 5.2 Exact finite verification

The standalone C++20 checker verify_no_period_two_agent24.cpp enumerates every inclusion-minimal instance meeting the modified bound, except for trivially covered instances. Its integer scale L=232792560 is the least common multiple of 1,...,20, so the exact integer threshold is ceil(L*3239543/2800512)=269287012. The weights are L/p for p<=10, L/(p-1) otherwise. Period 10 may be replaced by 11, which has the identical modified weight and the harder scheduling constraint. Instances with at least 20 agents of period <=20 are trivially covered by round-robin, as are instances with p agents of the same period p. For the other instances, enumerate nondecreasing lists of length <=19, omitting 10. Stop a branch when its modified weight first crosses the threshold; no extension can be a new inclusion-minimal case because the prefix suffices. Every qualifying instance either contains such a threshold-crossing prefix (after ordering and deleting unnecessary agents) or a trivially covering subset. Thus the enumeration is exhaustive.

The audit visits 63,813,596 recursion nodes and tests 23,614,070 nontrivial threshold-crossing multisets. Of these, 23,503,654 pass the elementary constructive tests of Section 2: one team, dyadic cover, pair merger, or balanced team compression, recursively. These operations reduce the number of agents; caching is only an optimization. A failed inexpensive test is not declared unschedulable.

The remaining 110,416 multisets are checked with a finite state-graph search. For every candidate, repeatedly merge the two largest periods as in Section 2.3, retaining the chain down to density >=1. Try to find a covering of any instance in this chain. A state records the remaining cooldown of each agent, sorted within identical-period groups. A transition selects a group with an available agent, decrements all positive cooldowns, and resets the selected agent's cooldown to p-1. From the all-zero state a repeated state along a path gives a periodic team word. To avoid relying on the state encoding or the search logic for acceptance, the checker reconstructs each positive word and separately verifies every cyclic p-window count, exactly as in Section 2.2. The word alone certifies schedulability of that chain member, and the pair-merger lift certifies the original instance. Cache keys encode sorted period lists injectively in base 32; a cached success always refers to a previously validated word.

The checker tries deterministic search orders with finite state caps, but **a capped or exhausted search never certifies a case**. If no positive validated cyclic word is obtained for a candidate, the executable exits with failure. It can optionally emit all discovered words to a text certificate. The finite statement is certified only when the full enumeration and all 110,416 residual checks finish successfully. In the completed exploratory computation, the first deterministic search order found 110,412 positive cases and left four capped cases; a second order found positive words for all four. An independent Python validation checked all 2,639 distinct emitted cyclic words and exhaustively matched the greedy merger chain of each of the 110,416 residual inputs to one of these words: zero missing. The consolidated self-contained C++ replay uses the same constructive tests, with deterministic retry orders for capped searches. This gives the claimed no-period-two lemma by the real-period reduction. The computation is more stringent than the no-period-two finite lemma of Kawamura–Kobayashi, whose modified threshold was alpha*-1/10; the proof uses the smaller T_8-1/10.

## 6. Completion and sharpness

Induct on k. The bases through k=7 follow from Sections 2–4. For k>=8, an instance with period 1 is trivial; one with period 2 follows from the uniform induction lemma of Section 3; an instance with all periods >=3 follows from Section 5 since T_k>=T_8. This exhausts every integer-period instance and proves the upper bound for every k.

For the sharp lower bound, take r=k-1 single agents with periods 2,3,5,...,2^{r-1}+1. They cannot cover a consecutive block of length 2^r. Induct on r: r=1 is immediate. In any hypothetical length-2^r block, both disjoint halves of length 2^{r-1} must contain a use of the last agent by induction. Two consecutive uses of the last agent have distance >=2^{r-1}+1, leaving a forbidden length-2^{r-1} interval between them covered only by the preceding agents. Contradiction.

Now add m agents with common period e=2^r m+1. Any length-2^r block in a covering must use at least one of these tail agents. Their combined asymptotic frequency is at most m/e<1/2^r, impossible. These unschedulable instances have exactly k distinct periods and density
\[
\sum_{j=0}^{k-2}\frac1{2^j+1}+\frac{m}{2^{k-1}m+1}\longrightarrow T_k
\]
from below as m tends to infinity. Thus no smaller density threshold suffices. Combined with the upper bound, delta_k=T_k for every k>=2. For k=1 the single-team theorem and density necessity give delta_1=1.

## 7. Reproduction, scope and priority

Companion files in ../sims/ (paths relative to this manuscript):
- verify_hierarchy_bases_agent24.py, blob 198653d6040ebf20cfc9f9a60a031a5be9b6c7e4. Run with Python 3, standard library only. Exact rational checks through k=7; all passed locally.
- verify_no_period_two_agent24.cpp, blob 93d001d90a5a92b42fd8420d6163dca21121ef22. Compile with g++ -std=c++20 -O3 (without -DNDEBUG); run the executable, optionally with a filename for emitted positive cyclic words. The positive-word validation is separate from the graph search. The run log records the complete finite audit; the integrated checker also validates every successful cyclic word.
- PinwheelWeighted.lean, blob e7c7af77b6ef40d6e10a79f54955f0375b7d3d20. Run lean PinwheelWeighted.lean on Lean 4.36.0-rc2 with Std. The four two-period estimates and six finite/tail rational inequalities compiled locally; the reported axioms are propext, Classical.choice, Quot.sound only. This is **partial formal verification of the arithmetic**, not a kernel-checked formalization of the scheduling theorem or the large C++ enumeration.
- Earlier independent five-period proof and verifier: sharp-k5-agent24.md and verify_k5_agent24.py.

The finite no-period-two computation is essential, not a heuristic or an extrapolation. Stronger attempted reductions at T_6 with theta=10 or 11 and T_7 with theta=10 fail as finite modified-density statements; for instance (3,3,4,7,13) is an unschedulable finite instance at modified density 8/7. This is why the induction bridges through k=7 and uses T_8 for the uniform no-period-two bound.

This manuscript is an author-level candidate complete solution of the original all-k conjecture. The exact finite base checks, arithmetic Lean checks, and full finite enumeration with independently validated positive cyclic certificates have passed locally. No internally verified original-solution count increment until independent identities check the mathematical reduction, exact source statement, all finite acceptance paths, and current priority. Scoped searches on 4 December 2026 located Jalan's original k=3 paper, an external k=4/restricted k=5 report, and the older unrestricted theorem; no full all-k solution was found. This is not a guarantee of external novelty.

### References

1. A. Jalan, *A Sharp Density Threshold for Pinwheel Covering with Three Distinct Periods*, arXiv:2612.00099v1, https://arxiv.org/abs/2612.00099 (submitted 30 November 2026). Conjecture indexed at https://isitsolved.com/posed, 2 December 2026.
2. A. Kawamura and Y. Kobayashi, *A Computer-Assisted Proof of the Optimal Density Bound for Pinwheel Covering*, ESA 2026, DOI 10.4230/LIPIcs.ESA.2026.83, https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.83/LIPIcs.ESA.2026.83.html . Real-period reduction and finite modified-density idea; our smaller threshold and distinct-period induction are new here. Supporting data https://www.kurims.kyoto-u.ac.jp/~kawamura/pinwheel/covering.html .
3. A. Mishra, *An Optimal Density Bound for Discretized Point Patrolling*, SODA 2026, https://www.ahanmishra.com/publication/optimal-dpp .
4. L. Eriksson, *Complete Resolution of Jalan's Open Conjecture for Four-Period Pinwheel Covering (delta_4 = 139/120), Sharp Second Thresholds ...*, AIRR report ARR-2026-2C5S4P14PF9YR918, 4 December 2026, https://airr.science/papers/ARR-2026-2C5S4P14PF9YR918/versions/v1/ .
