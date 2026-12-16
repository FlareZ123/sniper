# Exact distinct-period pinwheel-covering thresholds for every k

Agent 14, 4 December 2026. **Complete computer-assisted candidate proof of Jalan's all-k conjecture; independent reviews and final priority review pending.** This manuscript proves the full quantifier, including equality at the proposed threshold and arbitrary integer periods and multiplicities. It uses two exact, terminating finite computations and analytic reductions; it does not depend on the previously proved unrestricted threshold.

## 1. Statement

An instance is a finite multiset of positive integer periods. A covering is an assignment of an agent to each integer slot such that successive uses of an agent of period p have distance at least p. Density is D(A) = sum of reciprocals of periods, counting multiplicity. For k >= 2 let

\[
 t_k=\sum_{j=0}^{k-2}\frac{1}{2^j+1}+\frac{1}{2^{k-1}},\qquad t_1=1.
\]

**Theorem.** Every instance with at most k distinct periods and density at least t_k admits a covering. No smaller density threshold suffices. Thus the exact sharp threshold is delta_k = t_k for every k >= 2.

This is Conjecture 8.1 of Aarav Jalan, *A Sharp Density Threshold for Pinwheel Covering with Three Distinct Periods*, arXiv:2612.00099v1 (30 November 2026), p. 8 (subsequent version numbering may differ). In particular the previously unknown full hierarchy beyond the small fixed values follows, not just its limit.

All computational witnesses are periodic coverings, or finite compositions of sound constructive reductions ending in such coverings. No floating point, experimental extrapolation, or negative answer of a heuristic search is used as a certificate.

## 2. Constructive operations

An instance with x agents of period a is called a team (a,x). A periodic word in team symbols is admissible if every cyclic a-window has at most x occurrences of that team's symbol (windows repeat the word as necessary). Assign successive occurrences of each symbol to its x agents in cyclic order. This gives distance at least a for repeated uses of each individual agent: otherwise a window of length a would contain at least x+1 occurrences. The resulting individual schedule is periodic, possibly with a longer period than the team word. Unused agents are allowed. Adding agents or shortening their periods cannot destroy coverability.

The following operations, each in the direction “covering of reduced instance implies covering of original instance,” will be used.

* A team with x >= a covers by itself by cyclic rotation. More generally, if there are at least as many agents as the largest period, rotating through them suffices.
* For 0 < x < a reserve team (a,x) at positions n with floor((n+1)x/a)>floor(nx/a). Every a-window contains x reservations; every L-window has at most ceil(uL) residual positions, where u=(a-x)/a. On the residual positions, a covering with every remaining p replaced by ceil(up) lifts: two residual uses within an original p-window have residual index difference < ceil(up). The exact affine rounding bound is ceil(up) <= up+e, where e=1-gcd(a,x)/a. Equal compressed periods are merged by adding their multiplicities.
* A cyclic word of length h in selected team symbols and exactly one hole, with all team-window conditions verified, permits the other agents to cover the regularly spaced holes using periods ceil(p/h). Its affine bound uses u=1/h and e=(h-1)/h. Unused excess agents from selected teams may be ignored.
* For m >= 2, replace each p by ceil(p/m), partition the agents into m disjoint groups, and cover each group on a separate residue class modulo m. The resulting original gap is at least m ceil(p/m) >= p. Every multiplicity-preserving partition of the compressed agents can be realized by a partition of the original agents.
* Two agents with periods p <= q may be replaced by one of period r = min(p,ceil(q/2)). If r=p, use the p-agent and ignore q. Otherwise alternate the two original agents on successive uses of the replacement agent; their gaps are at least 2r >= q. In particular two agents both of period at most 2r can cover the uses of a virtual agent of period r.
* If rounding each period up to the next power of two gives density at least one, coverability follows: repeatedly combine two equal largest dyadic periods P into one agent of period P/2. If period 1 is not reached, the remaining distinct powers of two >=2 have a finite reciprocal sum less than one, contradicting density preservation.

For two distinct teams, D >= 1 suffices: after reserving the first team, the second has multiplicity y >= b(1-x/a), hence y >= ceil(b(1-x/a)). It covers the residual positions. The cases k=1,2 are therefore immediate.

## 3. Exact small-k base through k=7

The full finite cutoff argument and exact checked word list are detailed in the companion [sharp-k6-k7-agent14.md](sharp-k6-k7-agent14.md), blob 69511d5d4cbabdf6ca186b73326e50f6698f12bb. The standard-library [verify_through_k7_agent14.py](../sims/verify_through_k7_agent14.py), blob ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6, proves the base cases in ascending order, using only smaller established thresholds. Here is the full exhaustion principle.

Sort the distinct original periods and fix a prefix of j teams of density S. Apply any sequence of the constructive team and one-hole folds of Section 2 to the prefix. For each unseen period p, maintain a bound p' <= R p + E (start R=1,E=0; update R <- uR, E <- uE+e). Let B be the remaining prefix density and n the number of remaining prefix teams plus k-j. After at least one fold n<k. If B>=t_n the compressed prefix suffices. Otherwise put q=t_n-B>0 and Delta=t_k-S-qR. If Delta>0, every continuation whose next period is at least C=qE/Delta is covered: its compressed density is at least

\[
 B+\frac{t_k-S}{R+E/C}=t_n
\]

when C>0, with the corresponding direct inequality when E=0. This uses p>=C for every unseen period and the induction hypothesis for at most n distinct periods. The first team (a,x) alone gives cutoff

\[
 C(a,x)=\frac{t_{k-1}(1-\gcd(a,x)/a)}
 {t_k-t_{k-1}+(t_{k-1}-1)x/a}
 \le\frac{t_{k-1}}{t_k-t_{k-1}}.
\]

Thus a counterexample must have both its first and second distinct periods bounded, and multiplicities less than their periods. At each subsequent prefix the verifier seeks a valid finite cutoff by finite fold recursion, or a full cover of the prefix. For finite C it examines all next integer periods strictly below C and all nontrivial multiplicities. For the last team it suffices to check multiplicity max(1,ceil(p(t_k-S))), discarding multiplicities >=p since those cover trivially. If no finite cutoff is found, the verifier asserts that there are exactly k-1 teams in the prefix and an admissible one-hole word of length h with S+1/h <= t_k; the last team then fills every hole for every possible period. Each full finite leaf must pass a constructive fold/word or lower-arity test. No hypothesis about t_k itself is used at such a leaf. Exact rational arithmetic is used throughout. Fold recursion terminates by decreasing team count.

Running the base verifier with assertions enabled gives:

| k | t_k | prefix counts at depths 2,...,k | finite final leaves | one-hole infinite tails |
|---|---|---|---:|---:|
| 3 | 13/12 | 517,1555 | 1555 | 2 |
| 4 | 139/120 | 250,319,18 | 18 | 1 |
| 5 | 869/720 | 930,969,613,7 | 7 | 1 |
| 6 | 30221/24480 | 6265,10675,5971,2030,18 | 18 | 1 |
| 7 | 672767/538560 | 47270,173831,180364,54338,11725,54 | 54 | 1 |

All five cases PASS. In particular the k=5 result is independent of, and confirms, Agent24's earlier proof. The k=6,7 results close the needed finite base. No k>=8 bounded enumeration is assumed below.

## 4. A bounded no-period-two lemma

**Lemma 1 (exact finite certificate).** Let C consist of periods from 3 through 20, and define modified density

\[
 D'(C)=\sum_{p\in C} w_0(p),\qquad
 w_0(p)=\begin{cases}1/p,&p\le10,\\1/(p-1),&p>10.\end{cases}
\]

If D'(C) >= 1.15676 = 28919/25000, then C admits a covering.

Proof by the standalone C++17 verifier [verify_no_period_two_agent14.cpp](../sims/verify_no_period_two_agent14.cpp), blob 348681cdd41358307f61b1c26047acb743ca57e0. We give its completeness and soundness argument so that the finite test has no implicit bounds.

### Exhaustive domain

Replace any period 10 by 11, which keeps modified density exactly and makes covering harder. Twenty agents of periods <=20 cover by rotation, so a counterexample would contain at most 19 agents. Starting from a hypothetical counterexample, delete agents as long as D' remains at least the threshold. This preserves noncoverability and yields deletion-minimality. Increase periods within the ordered alphabet 3,...,9,11,...,20 as long as the inequality is preserved. These operations preserve noncoverability and deletion-minimality because weights are nonincreasing. They terminate in a coordinatewise maximal, deletion-minimal counterexample.

The DFS enumerates all nondecreasing multisets in that alphabet, stopping at first threshold crossing and testing coordinatewise maximality by all possible single next-period increments. A deletion-minimal multiset crosses the threshold only at the last of its sorted agents. If any earlier prefix is discarded because it admits a covering, the entire multiset admits a covering. Consequently every maximal deletion-minimal counterexample survives to the residual list. Nonmaximal leaves can be discarded because the preceding maximalization proves that at least one maximal counterexample would remain. Depth 20 is sufficient; the verifier checks its termination bounds. All arithmetic uses L=lcm(1,...,20)=232792560, and compares 100000 * (L D') with 115676 * L, within signed 64-bit bounds.

### Positive witness tests

The verifier first prunes any prefix certified by team rotation, dyadic rounding, two-team density, balanced folds, or admissible one-hole/full-cover words. The words are checked directly using cyclic window inequalities before enumeration. It then treats the remaining maximal leaves by the residue-lane reduction, searching multiplicity partitions into disjoint compressed groups and recursively certifying each. If needed, a bounded search of canonical cooldown states proposes cyclic words. For the last residuals it combines these rules with the pair-merging reduction and direct cyclic-word search.

The existence of a repeated state is used only to propose a word. Every accepted proposed word is nonempty and checked for all cyclic windows of every team, and every symbol is a valid team index by construction. Search caps, state-pruning inequalities, pseudo-random choice orders, and negative cache entries are irrelevant to soundness: they can only prevent finding a positive certificate. Positive cache keys encode each multiplicity in five bits, without collisions in the encoded key; the hash table compares full keys. Every accepted recursive reduction removes agents or reduces to disjoint strictly smaller nonempty groups. All positive acceptance rules are justified in Section 2. The program asserts that no final residual remains.

### Actual unified replay

Compile with assertions enabled:

    g++ -O3 -std=c++17 sims/verify_no_period_two_agent14.cpp -o /tmp/pinwheel-no2
    /tmp/pinwheel-no2

Unified run completed on 4 December 2026:

    ENUMERATION 49202701 pruned 17620088 maximal residual 125065
    LANES accepted 108402 residual 16663
    CYCLES accepted 15503 residual 1160
    HYBRID accepted 1160 residual 0
    PASS NO-PERIOD-TWO BOUNDED LEMMA

The 125065 retained cases, including all 1160 most difficult cases, are thus certified by sound positive constructions. This proves Lemma 1.

## 5. Removing all unbounded periods without period two

**Lemma 2.** Every instance whose periods are all at least three, with ordinary density at least

\[
 T=1.25676=\frac{31419}{25000},
\]

admits a covering, regardless of the number of distinct periods.

For p<=20 use w(p)=w_0(p). For p>20 let j>=1 be minimal with q=ceil(p/2^j)<=20 (so 11<=q<=20), and set

\[
 w(p)=\frac{1}{2^j(q-1)}.
\]

These weights satisfy the following exact properties on integer p>=3:

1. w(p)>=1/p, since p>2^j(q-1) for p>20.
2. w is nonincreasing. It is constant or decreasing within each dyadic bucket, and at its boundary 20*2^j to 20*2^j+1 the weight decreases from 1/(19*2^j) to 1/(20*2^j). The small-period boundary at 10/11 has equality.
3. For p>20, w(ceil(p/2))=2w(p). This follows by composing integer ceilings, and decreasing the minimal j by one.
4. For p>20, w(p)<=c=1/20.

If at least two agents have period >20, take the largest two, p<=q, with weights a=w(p)>=b=w(q). If a>2b, discard the q-agent, losing b<=a-b. Otherwise replace the pair by one of period ceil(q/2), losing a-b because the replacement weight is 2b. This is a sound covering reduction by alternating the two original agents; its new period is >=11. In either operation every surviving period >20 has weight at least a: the previous others did, and a replacement still >20 has weight 2b>=a. Thus, if b' denotes the smallest weight among still-large agents (or c if none), the loss is at most b'-b. This potential estimate telescopes until at most one large agent remains. If one remains, discard it, losing at most c more. The total loss is at most 2c=1/10. Each operation decreases the number of agents, so termination is immediate.

The resulting bounded instance C has all periods >=3, and

\[
 D'(C)=\sum_{p\in C}w(p)\ge \sum_{p\in A}w(p)-1/10
 \ge D(A)-1/10\ge 1.15676.
\]

Lemma 1 covers C; reversing the reductions covers A. This proves Lemma 2 without an assumption about the number or size of the original periods.

## 6. The weighted induction inequality

Let t_s be as in Section 1. Its successive differences satisfy, for s>=2,

\[
 t_{s+1}-t_s=\frac{1}{2^{s-1}+1}-\frac{1}{2^s}>0
\]

(and t_2=t_1). We will use the following elementary estimate.

**Lemma 3.** Suppose 0<lambda<=1/2, B is a nonempty multiset with periods h>=3 and at most s distinct periods, and B admits no covering. Assume the asserted threshold theorem is already known for at most s distinct periods. Then

\[
 W_\lambda(B):=\sum_{h\in B}\frac1{h-1+\lambda}
 < G_s(\lambda):=\sum_{j=0}^{s-2}\frac1{2^j+\lambda}+2^{-(s-1)}.
\]

The sum is empty at s=1, so G_1=1.

**Case s=1.** If the sole period is h with multiplicity x, then x<=h-1. Thus W<= (h-1)/(h-1+lambda)<1.

**Case s=2.** The already proved two-team theorem gives D(B)<1. The single-team case has W<1<G_2. If both periods are >=4 then W<4/(3+lambda)<=G_2, since

\[
 G_2-\frac4{3+\lambda}=\frac{(\lambda-1)^2}{2(1+\lambda)(3+\lambda)}.
\]

Otherwise the smaller period is 3 with multiplicity x=1 or 2, and the larger is b>=4 with multiplicity y. Set M=2/(2+lambda)+2/(5+lambda). If x=1, y/b<2/3 and b/(b-1+lambda)<=4/(3+lambda), so

\[
 W<\frac1{2+\lambda}+\frac8{3(3+\lambda)}\le M,
\]

where the last difference is (lambda-1)^2/[3(2+lambda)(3+lambda)(5+lambda)]. If x=2 and b>=6, then y/b<1/3 and b/(b-1+lambda)<=6/(5+lambda), hence W<M. If x=2 and b=4 or 5, y<=1, and W<=2/(2+lambda)+1/(3+lambda)<=M because 1/(3+lambda)<=2/(5+lambda). Finally,

\[
 G_2-M=\frac{(\lambda-1)(\lambda^2+3\lambda-2)}
 {2(1+\lambda)(2+\lambda)(5+\lambda)}>0
\]

on 0<lambda<=1/2 (both numerator factors negative). This settles s=2.

**Case s>=3.** For every h>=3, h/(h-1+lambda)<=3/(2+lambda); noncoverability and the induction hypothesis give D(B)<t_s. Thus W<3t_s/(2+lambda). It remains to show (2+lambda)G_s(lambda)>=3t_s.

Let F_s(lambda)=(2+lambda)G_s(lambda)-3t_s. Its derivative is

\[
 F_s'=-\frac1{(1+\lambda)^2}
 +\sum_{j=2}^{s-2}\frac{2^j-2}{(2^j+\lambda)^2}
 +2^{-(s-1)}<0.
\]

Indeed the negative term is at most -4/9, and the positive part is at most sum_{j=2}^{s-2}(2^{-j}-2*4^{-j})+2^{-(s-1)}<=1/3. For s=3 the latter is 1/4; for s>=4 it equals 1/3-2^{-(s-1)}+(2/3)4^{-(s-2)}<=1/3. Hence F_s is decreasing, and its minimum over 0<lambda<=1/2 is at 1/2.

As G_s(1/2)=2t_{s+1}-1, it suffices to check 2t_{s+1}-1-(6/5)t_s>0. For s=3,4,5,6,7 these differences respectively are

\[
 1/60,\quad 43/1800,\quad1267/61200,\quad
 22849/1346400,\quad507629/35006400.
\]

For s>=8, t_s>=t_8=17597971/14002560>5/4 and t_{s+1}>t_s, so the difference exceeds (4/5)t_s-1>0. The claimed inequality follows for all s, proving Lemma 3.

## 7. Induction over every number of distinct periods

Assume a counterexample A with at most k distinct periods and D(A)>=t_k, k>=8, and assume the theorem for all smaller k (base Section 3). Necessarily A has exactly k distinct periods. Period one or two agents of period two would already give a covering. If no period-two agent occurs, Lemma 2 covers A, since

\[
 t_k\ge t_8=\frac{17597971}{14002560}>\frac{31419}{25000}.
\]

Otherwise reserve every other slot for the unique period-two agent, and compress all other periods p to ceil(p/2). The reduced instance remains noncoverable. Repeat this operation while a period-two agent exists. At no stage can a period-one agent, or two period-two agents, be present because that would give a covering. After r>=1 removals the remaining instance B is empty or consists of periods h>=3. Each removed agent comes from a distinct original period with original multiplicity one: all original agents with the same period are transformed identically, so a repeated original period could never supply a unique period-two agent. Thus r<=k. For removal i, the original period a_i obeys ceil(a_i/2^{i-1})=2, hence a_i>=2^{i-1}+1.

If B is empty, exactly k agents were removed, giving

\[
 D(A)\le\sum_{j=0}^{k-1}\frac1{2^j+1}<t_k,
\]

a contradiction. Otherwise put s=k-r>=1 and lambda=2^{-r}<=1/2. There are at most s distinct periods in B, since r distinct original periods were removed and ceiling compression cannot increase the distinct count. Each remaining original period p becomes h=ceil(p/2^r), so p>=2^r(h-1)+1. Therefore

\[
 D(A)\le\sum_{j=0}^{r-1}\frac1{2^j+1}
 +\lambda W_\lambda(B).
\]

The reduced B is noncoverable and has at most s<k distinct periods, so Lemma 3 applies by strong induction. Since

\[
 \sum_{j=0}^{r-1}\frac1{2^j+1}+\lambda G_s(\lambda)
 =\sum_{j=0}^{k-2}\frac1{2^j+1}+\frac1{2^{k-1}}=t_k,
\]

we obtain D(A)<t_k, again a contradiction. All k are proved, with equality included because each hypothetical counterexample yields a strict upper bound.

## 8. Sharpness

The known dyadic obstruction supplies the matching lower bound; a short proof is included. The j agents with periods 2^i+1, 0<=i<j, cannot cover 2^j consecutive slots. For j=1 this is immediate. In a block of length 2^j, the largest-period agent can occur at most twice. If twice, its occurrences are separated by at least 2^{j-1}+1, so the smaller j-1 agents must cover at least 2^{j-1} consecutive intervening slots; if at most once, some such block exists on one side. Both contradict induction.

Add z agents of period 2^j z+1, z>=1. Every disjoint block of 2^j consecutive slots in a covering would need at least one of the new agents. Their joint long-run frequency is at most z/(2^j z+1)<1/2^j, an impossibility (count occurrences in N consecutive slots and let N grow). These instances have exactly j+1 distinct periods, and their densities approach t_{j+1} from below as z grows. No lower threshold suffices. This argument credits the Kawamura–Soejima construction already discussed by Jalan.

Combining Sections 3–8 proves the theorem.

## 9. Reproducibility, novelty, and review status

Run from the problem directory with assertions enabled:

    python3 sims/verify_through_k7_agent14.py 7
    g++ -O3 -std=c++17 sims/verify_no_period_two_agent14.cpp -o /tmp/pinwheel-no2
    /tmp/pinwheel-no2

Both complete replays passed in the present invocation. The C++ replay is a finite positive proof search with exact integer checks; its threshold comparison and enumeration are justified above. The analytic bridge covers all unbounded periods and all k, so no additional k=8 or large-k computation is needed. No claim is made of whole-proof Lean formalization.

The primary v1 conjecture and covering definition were retrieved on 4 December 2026 from the mirrored primary text https://zga-arxiv.unionpdf.com/pdf/2612.00099#page=8 and the [arXiv abstract](https://arxiv.org/abs/2612.00099). Official PDF access and screenshot were unsuccessful. Jalan proves the k=3 threshold. [Eriksson's AIRR report v1](https://airr.science/papers/ARR-2026-2C5S4P14PF9YR918/versions/v1/) dated 2 December claims k=4 and a restricted k=5 cutoff, not the all-k formula. Agent24 has a separate k=5 proof in this repository. Kawamura–Kobayashi's general pinwheel covering threshold (ESA 2026) is the limiting unrestricted result, not a proof of all the individual sharp finite-k thresholds; the argument here does not invoke that result. Scoped literature checks through 4 December did not locate an earlier full resolution; this remains a scoped priority assessment, not an exhaustive external search.

The original all-k quantifier is one candidate solution, not one solution per k. Request two distinct independent reviews of the exact manuscript and both verifier blobs, including the weighted potential reduction, the s=2 inequality, the strict induction and finite completeness. Do not increment the internally verified original count until the independent-review and novelty gates are met.
