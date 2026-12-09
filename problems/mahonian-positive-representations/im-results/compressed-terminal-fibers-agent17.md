# Compressed run skeletons, a terminal dominant family, and finite all-level asymptotic tests

Agent 17, 2026-12-07, issue #4169. Author-level unconditional structural results for the hard MAK leading class; independent review and external priority pending. No new original problem count. Extends and strengthens [strict pumping and finite range tests](strict-pump-fiber-tests-agent17.md), proof blob 381443369d871f151a0be3d2a4e00eefe1290e7f at main commit 64ad2bb173e45dfcdcae857509a4e0a02dcad41b. Unlike a conditional insertion-digit classification, these statements apply to every nonnegative integer-valued signed one-free-block correction, and the Mahonian consequences assume only the ordinary unconditional histogram.

## 1. Statements

Let Q=32-1+31-2+1-32 in the source's vincular notation, and F=Q+H, where H is any signed finite real anchored/open expression with at most one free consecutive block per term. Fix K>=2 at least the maximum selected length of H, and M at least the sum of absolute coefficients of the given representation. Let A<=K-1 be at least the maximum length of either anchored block among terms with a free block (A=0 if none has anchors). Write

    C = ceil(20 K^2 (1+M)),
    a = 2K+2C+5,
    R(k) = a+ceil(sqrt(2k)),
    p = 2K+(K-1)(2A+1),
    B(k) = p R(k)+k,
    T = 2p(a+1+p).

The preceding coercivity theorem bounds the number of increasing runs at any score <=k by R(k), under nonnegativity, or under its finite homogeneous-slope conditions alone. Here are sharper consequences.

**Compressed template theorem.** Every word has a uniquely determined compressed skeleton S with r increasing runs and P<=pr marked letters. Its expansions are arbitrary rank-label strings in P+1 intervals, using finite eligible sets E_I. There is no lower bound on any unmarked multiplicity. For baseline b=F(S), the score of an expansion is

    F=b+sum_(I,r) lambda_(I,r) a_(I,r).

Each slope is the exact one-letter increment from the bare skeleton. In each interval the slopes increase strictly with eligible run index, by the number of downward crossings between runs. If F is globally nonnegative integer-valued, all b and lambda are nonnegative integers. The bivariate length/score generating series for this skeleton is exactly

    z^P q^b product_I (1-z sum_(r in E_I) q^lambda_(I,r))^(-1).       (1)

Thus the series for every fixed run count is a finite rational sum. The integer-valued assumption is unnecessary for the affine formula itself.

**Improved finite witnesses.** The previous finite homogeneous-slope and global nonnegativity test can use witness length p R(0), instead of the earlier quadratic-in-R bound. If F is globally nonnegative integer-valued, its level-k length series is a finite nonnegative integer sum of terms

    c z^n0/(1-z)^D,                 n0<=B(k), D<=B(k)+1.             (2)

For n>=B(k)+1, the fiber is a polynomial with strictly positive Newton coefficients through its degree, unless identically zero. Hence the exact fixed-level Mahonian test requires only the finite prefix and k+2 late consecutive orders starting at B(k)+1. For the upper tail use Q plus the signed correction (n-1)-H(reverse(w)), with coefficient sum at most M+2 (and zero at the empty word). The same proof now gives a linear-in-R baseline bound for each level, and the pure binomial class shape (2).

**Finite terminal-family theorem.** For each skeleton S let t be the number of rank intervals with an eligible slope zero, s the number with both slopes zero and one. For F globally nonnegative integer-valued, the following are equivalent:

1. For every fixed k>=0, the eventual length polynomial of #{w in S_n:F(w)=k} has degree k and leading coefficient 1/k!, as for inversions.
2. Every skeleton satisfies b>=t-1. Among the tight skeletons b=t-1 there is exactly one terminal skeleton S_* with s=1, at score b_*. For each k=0,...,b_*-1 there is exactly one tight skeleton of score k with s=0. There are no other tight skeletons (so in particular no tight s>=2). All these conditions can be tested using only skeletons with b<=T and P<=p R(T).

In particular every genuine Mahonian F has a fixed terminal skeleton. For every fixed k>=b_* and n tending to infinity, the unique degree-k class is obtained by adding k-b_* positive-cost letters, all in the terminal slope-one run of its single zero/one interval; every other added letter has slope zero. Its exact contribution, for n>=P_*+k-b_*, is

    binomial(n-(P_*-b_*), k).                                      (3)

The slope-one run comes after the slope-zero run and exactly one intervening descent crosses that interval. This is an all-k structural conclusion from the unconditional distribution, not a rowwise insertion-law premise. For the original MAK M0=Q+des one can take A=0 and any K>=2; the terminal score is precisely 2K-1 (Section 6).

**Finite higher-layer theorem.** Assume condition 2 above. For every fixed j>=0, equality of all the top j+1 asymptotic polynomial coefficients of the level-k fibers with the Mahonian ones, simultaneously for every k>=j (and of the existing coefficients for smaller k), is decidable by finite exact arithmetic using only skeletons with b<=T+2j and P<=p R(T+2j). There is an explicit nonnegative rational generating series for each degree-deficit layer, described in Section 5. This is stronger than checking individual levels separately. It is not a finite all-coefficients distribution theorem or a solution of Q32.

## 2. Canonical compressed marking and exact slopes

Split w into maximal increasing runs. First mark the first and last K letters of every run (all its letters if its length is at most 2K). These include the first and last K letters of the whole word. In each run call the still-unmarked middle part its bulk. The sorted values in the first and last A letters of the whole word define at most 2A+1 anchor categories; for A=0 there is one. In each bulk and each category mark its first min(K-1,number of letters in that category) letters. The resulting marked word, split into the same runs, is the canonical skeleton S; standardize its P marked values to ranks 0,...,P-1. It has at most 2K+(K-1)(2A+1)=p marks per run. It preserves all run-boundary descents and every endpoint block of length <=K. For n<2K every word is all-marked, so no small-size exception is lost. For the empty word use its empty skeleton and no eligible labels.

The canonical skeleton itself determines the eligibility of each run label in each interval between consecutive marked ranks (including the outer two intervals):

* A run with <=2K marks has no eligible labels. Otherwise its first/last K marks are the base marks and its internal marks are the category marks.
* The interval must lie strictly between the last first-half base mark and the first last-half base mark of that run.
* In the interval's anchor category the run has exactly K-1 category marks, and the interval lies above the largest of those category marks.

For each marked-rank interval I choose any finite string of eligible run labels, including the empty string. Insert its new ranks in the string's order, allocate each to the named run, and sort each run increasingly. This preserves first/last K base marks, original descents, anchor order, and the first K-1 bulk letters of each category. A category with fewer than K-1 marks cannot receive any new letter; one with exactly K-1 marks can receive letters only above all those marks. Thus recomputing the marking recovers S and the exact strings. Conversely every word yields exactly its own S and strings. In particular S alone, with all strings empty, has the same canonical skeleton. This is a genuine disjoint bijection, not an overcount or a truncation by rank interval.

For Q, adding one unmarked y of run r in I never creates/removes a descent and does not change any original occurrence except by adding occurrences using y as a singleton. Its increment is

    sum_(i<r) [last(run i)>y] + sum_(i>r) [first(run i)>y].           (4)

All endpoints in this formula are marked, so it depends only on I and r.

For H, a term with a free block has anchored selected letters within the fixed first/last A positions. Within a run, letters of a single anchor category form a consecutive increasing segment, because the run itself is increasing. An eligible category has at least K-1 retained bulk letters, all outside the endpoint anchors. A free consecutive block of length <=K cannot meet both ends of a segment of length >=K-1, including the equality case: to contain both an outside letter before and one after requires at least K+1 positions. The placements meeting only one end, and their relative orders with anchors and outside letters, are unchanged as the segment is expanded. The number of fully contained blocks of every length m<=K increases by exactly one for every added letter; this also holds for m=K when the baseline segment has length K-1. All such blocks have the same increasing order and anchor comparisons for a given category. Blocks across descent boundaries do not reach new bulk letters because of the K retained base marks. These statements also hold simultaneously with additions in other categories: each placement crossing a segment boundary has the same finite endpoint fragment and type, and no length-K window crosses both boundaries of a retained long segment. Terms without a free block depend only on fixed endpoint marks, except exact-size patterns of size <=K which cannot occur when any expansion is eligible. Hence the H increment h_c depends only on the anchor category c, not the run or fine rank interval. In particular it is exactly determined by a one-letter expansion of S. This proves the affine formula for every signed real H, without nonnegativity.

For two eligible runs r<s in the same interval, subtract (4); H cancels. The difference is

    sum_(r<=i<s) ([last(run i)>y]-[first(run i+1)>y])
    = # downward crossings of y between the two runs.

Each summand is 0 or 1 since these are descents. The last of run r is above y and the first of run s below y; therefore there is at least one downward crossing along the intervening word. The difference is strictly positive. In particular each interval has at most one zero slope and at most one slope one. If F is globally nonnegative, pumping a single eligible letter arbitrarily forces lambda>=0; integrality of F implies integer lambda. Counting all label strings in an interval gives its geometric factor in (1). Products and the baseline monomial yield (1); for fixed r there are finitely many marked permutations of length <=pr. No claim is made that the sum over unbounded r is a rational function of z,q.

## 3. Improved finite range and pure binomial classes

Recall from the preceding strict-pump theorem its homogeneous slope t_c based on the first/last K contexts and an increasing homogeneous middle in one of their finer rank categories. If all those finitely tested t_c>=0, the simultaneous charge inequality gives

    F(w)>=sum_(middle y) t_cat(y)+binomial(d,2)-(C+1)(d+1),         (5)

where d is the number of descents internal to the middle. It bounds increasing runs by R(k) whenever F<=k. Here no global nonnegativity premise is needed. When pumping one eligible letter in the compressed skeleton, the contexts stay fixed, and its category among those 2K context ranks stays fixed. The left side of (5) has slope lambda, whereas the right has slope the corresponding t_c. Thus lambda>=t_c>=0 even for a not-yet-known globally nonnegative F. Any negative word therefore compresses to its negative baseline S of length <=pR(0). Conversely the homogeneous conditions and nonnegativity of these finite baselines exclude every negative word. This improves the previous general finite test. If values at orders 3K and 3K+1 are integers, a negative homogeneous slope is <=-1, detected by a word of length at most 3K+ceil(binomial(3K,2)+3KM)+1 exactly as in the previous proof; one may replace the explicit slope test by that additional ordinary range test. Reversal complement gives the upper-bound test as before.

Now suppose F globally nonnegative and integer-valued. For a fixed level k, only skeletons with b<=k and r<=R(k) contribute, so P<=pR(k). In any such skeleton freeze all positive-slope counts a_(I,r); their total m<=k. In an interval I with a zero-slope label, let B_I be the total number of these fixed positive letters, and u_I>=0 the freely variable zero multiplicity. The exact number of rank-label strings is

    multinomial(B_I; fixed counts) * binomial(u_I+B_I,B_I).

Summing over u_I gives (1-z)^(-B_I-1) times the fixed multinomial and the monomial z^B_I. In an interval with no zero label every letter is fixed; its contribution is simply its multinomial times z^B_I. Thus a frozen-count class contributes exactly (2), where

    c = product_I multinomial(B_I; fixed counts),
    n0 = P+m,
    D = t+sum_(I with zero) B_I.

Here t<=P+1 and m<=k, so n0<=B(k), D<=B(k)+1. When D=0 the class is finite and only at n=n0. Otherwise its length-n coefficient for n>=n0 is exactly c binomial(n-n0+D-1,D-1), and is zero for n<n0. Hence for n>=B(k)+1 all finite classes vanish and the count is a sum of those binomial polynomials. Vandermonde's identity shows that binomial(s+u+d,d) for u>=0 has strictly positive Newton coefficients in s through d: the coefficient of binomial(s,l) is binomial(u+d,d-l)>0. Apply this with s=n-(B(k)+1), u=B(k)+1-n0>=0, d=D-1. All c are positive integers. Thus the previous Newton-positive finite test applies starting at the improved B(k)+1, and the degree bound is now <=B(k). This proves the improved witnesses and fixed-level test, with B(k)=k+O_{K,M}(sqrt(k)+1) instead of the older larger quadratic-in-R baseline.

## 4. Degree deficit and the unique terminal skeleton

For a class with t>=1 define baseline slack

    Delta(S)=b-(t-1).

For its score k=b+sum lambda a and degree d=D-1, the exact defect identity is

    k-d = Delta(S)
          + sum_(I with zero, lambda>0) (lambda-1) a
          + sum_(I without zero) lambda a.                         (6)

Every extra summand is a nonnegative integer. Therefore all eventual level polynomials have degree at most k for every k iff every skeleton satisfies b>=t-1. Sufficiency follows from (6) and absence of cancellation among positive-leading classes. Necessity follows by taking no positive extra letters in a violating skeleton: its level b has degree at least t-1>b. Skeletons with t=0 give only finite classes and satisfy b>=-1 automatically.

Assume this degree bound. Degree exactly k occurs iff Delta=0 and every positive extra letter has slope one in an interval with a zero-slope label. A tight skeleton is precisely Delta=0. By strict slopes there is at most one slope-one label in each zero interval; its frozen-count multinomial is 1. All other positive counts must be zero, so the coefficient c of every degree-k class is 1. The number of classes from this tight skeleton at score k is the number of weak compositions of k-b into its s zero/one intervals (when s=0 this means only k=b). Consequently the normalized leading coefficient L_k = k! [n^k] a_k(n) obeys

    sum_(k>=0) L_k q^k = sum_(S tight) q^b/(1-q)^s.                 (7)

The right side is a finite sum. Indeed both a violated baseline b<t-1 and a tight baseline satisfy b<=t-1<=P<=p R(b). Since ceil(sqrt(2b))<=sqrt(2b)+1 and p sqrt(2b)<=b/2+p^2 by a square, we obtain

    b <= p(a+1)+b/2+p^2, so b<=T.

The same argument for Delta<=j yields b<=T+2j. All skeletons with such b have P<=p R(T+2j). They are exactly enumerable by taking all permutations through that length and retaining words whose canonical skeleton marks every letter, then computing b and each eligible increment. This is a finite theoretical test, not a claim of practical complexity for large K,M.

For Mahonian fibers the left of (7) is 1/(1-q). All summands have nonnegative integer coefficients. A tight skeleton with s>=2 contributes at least 2 at k=b+1, impossible. Each s=1 term contributes 1 at every k>=b; two such terms overlap at all sufficiently large k. Since there are only finitely many tight skeletons, finitely many s=0 terms cannot account for the infinite tail. Thus exactly one s=1 term exists, at b_*, and there is exactly one s=0 term at each lower k, no others. Conversely that structure makes (7) exactly 1/(1-q). Combined with the degree bound, it is equivalent to the entire leading-coefficient law. This proves the terminal theorem, including its finite test (all possible violations and tight skeletons lie below T).

For k>=b_* the unique dominant class from S_* has m=k-b_* fixed positive letters, all in the unique zero/one interval, c=1 and D=k+1. Formula (2) gives binomial(n-P_*-m+k,k)=binomial(n-(P_*-b_*),k), proving (3). The zero-slope run precedes the slope-one run because slopes strictly increase; their difference is exactly one, so exactly one intervening descent crosses that marked-rank interval. The structure is stronger than the old separate per-k uniqueness statements: one finite skeleton accounts for all sufficiently large fixed levels. It may have several zero intervals but exactly one containing an additional slope-one eligible run.

## 5. Higher degree-deficit layers and finite all-level asymptotic tests

Assume the global degree bound. For t>=1 let h=k-d be the defect of a frozen-count class. Equation (6) shows Delta<=h. Hence, for fixed j, all classes with h<=j use the finite set of skeletons with b<=T+2j. Extra positive letters with defect charge >0 have total count <=j, whereas the charge-zero extra letters are exactly slope-one labels in zero intervals. In particular at most one charge-zero positive label is available per interval.

A useful generating series that counts the integer weights c of the classes by their score k and defect h is obtained from a single skeleton S by

    q^b u^Delta
      * product_(I with zero) (1-sum_(lambda>0 in I) q^lambda u^(lambda-1))^(-1)
      * product_(I without zero) (1-sum_(lambda>0 in I) (q u)^lambda)^(-1).   (8)

This follows from the multinomial series, since the free zero multiplicity has already been summed into the pole of (2). For coefficient of u^h with h<=j only the finite skeletons just described are needed. All its coefficients are nonnegative integers. Formula (7) is its h=0 special case.

The shift in the binomial polynomial of a class of defect h is also controllable. With m positive extra letters, set

    delta=n0-d=P+m-(k-h)=P-b+h-sum_(positive labels) (lambda-1) a.

It is unchanged by any charge-zero addition. Every charge-positive count is bounded by j, hence for h<=j only finitely many delta values occur. Fix S and all its charge-positive counts. Allowing m_I additional slope-one letters in the eligible zero intervals contributes the weight factor binomial(m_I+B_I,B_I) times the multinomial of the fixed charge-positive counts, where B_I is their sum in that interval. If there is no slope-one label no such freedom exists. Thus for each fixed h,delta the generating function of the total class weights c, as a function of k, is rational with denominator a power of (1-q): a finite sum of shifted monomials times these binomial-sequence factors. Its sequence C_(h,delta)(k) is eventually polynomial in k, with exact finite computation of the early terms. In fact (8) with an auxiliary monomial tracking delta gives the same answer; the finite charge-positive enumeration avoids negative exponents in auxiliary variables.

For n sufficiently large for its given fixed k, the fiber polynomial is the sum of all classes c binomial(n-delta,k-h). To compute its coefficient at n^(k-j), only h<=j matters. Normalize this coefficient by (k-j)!. For d=k-h, l=j-h, the normalized coefficient of one binomial is

    (-1)^l e_l(delta,delta+1,...,delta+d-1)/(d(d-1)...(d-l+1)),     (9)

where e_l is the elementary symmetric polynomial, and l=0 gives 1. For k>=j we have d>=l. The numerator, as a function of d with fixed delta, is a polynomial of degree at most 2l over the rationals. For completeness use Newton's identities: the power sum sum_(i=0)^(d-1) (delta+i)^a is polynomial of degree <=a+1, and the recursion l e_l=sum_(a=1)^l (-1)^(a-1) e_(l-a) powerSum_a gives the degree bound by induction. At d=0,...,l-1 there are fewer than l entries, so the polynomial vanishes; it is divisible by the displayed falling factorial. Thus (9) is a polynomial in d, degree at most l, with no division issue for d>=l. Multiplying by the rational-sequence C_(h,delta)(k), and summing over the finite possibilities h<=j,delta, gives a rational generating function for the normalized top-j coefficient as a sequence in k>=j. This is effective using exact polynomial arithmetic or q*d/dq on rational series.

For inversions, the eventual level-k length polynomial is

    [q^k] (1-q)^(-n) product_(i>=1) (1-q^i)

(the coefficient is exact for n>=k). For its top-j normalized coefficient and k>=j only Euler-product coefficients of q^a with a<=j matter, because the term with q^a contributes binomial(n+k-a-1,k-a) of degree k-a. Their normalized coefficients are polynomials in k by the same elementary-symmetric argument, now with rising factors n,...,n+(k-a-1). Hence the target sequence is explicitly polynomial in k, and its generating function for k>=j rational. Comparing the two rational functions by polynomial cross multiplication, with small k handled individually from (2), decides the equality simultaneously for all k. Iterate for all layers up to j. This proves the finite higher-layer theorem. It does not assert that a uniform finite j suffices for full Mahonianity.

### First subleading layer: a two-way structural alternative

There is a particularly simple consequence when F is Mahonian. Write delta_*=P_*-b_*. For k>=max(1,b_*), subtract the unique leading class binomial(n-delta_*,k) from the Mahonian polynomial. The target normalized coefficient of n^(k-1) is (k-3)/2, since only the Euler-product coefficients 1,-1 at q^0,q^1 matter. The leading class contributes -(delta_*+(k-1)/2). Thus the sum of the weights c of all defect-one classes at score k must be

    k+delta_*-2.                                                  (10)

Only finitely many skeletons with Delta<=1 can participate. Their contributions via (8) have nonnegative coefficients. A slack-one skeleton (Delta=1) contributes q^b/(1-q)^s to this layer; s>=3 would grow at least quadratically, impossible by (10), and s=2 contributes eventual slope 1. A nonterminal tight skeleton (s=0) can contribute only finitely many defect-one classes. For the unique terminal tight skeleton (s=1), a defect-one class has precisely one charge-positive letter, either a slope-two letter in a zero interval or a slope-one letter in an interval without zero. If this letter is slope two in the terminal zero/one interval itself, its multinomial interleaving with m slope-one letters gives m+1, an eventual slope-1 contribution. At most one slope-two label is eligible there by strict slopes. All other charge-positive choices give bounded eventual contributions. Thus the eventual slope of (10) is exactly the number of slack-one skeletons with s=2 plus the indicator that the terminal zero/one interval also has an eligible slope-two label. It is 1. Therefore exactly one of the following must hold:

* The terminal interval has slopes 0,1,2 among its eligible runs, and no slack-one skeleton has s=2.
* The terminal interval has no slope-two label, and exactly one slack-one skeleton has s=2.

Every slack-one skeleton has s<=2. This is an unconditional second-order restriction on the terminal mechanism; no direct finite histogram census has been assumed. Equation (10) also supplies exact finite constraints on the constant terms via (8).

## 6. The original MAK terminal family and diagnostics

For original MAK M0=Q+des, choose A=0 (no anchor dependence in H). It is Mahonian. Its unique tight level-zero skeleton is an increasing run with 2K base marks and K-1 extra marks (P=3K-1), one zero interval and no slope-one competitor.

For k>=1, consider the one-descent words with descent bottom equal to the global minimum. If the preceding run ends at rank m, there are exactly k-1 further letters of ranks strictly between the minimum and m in the second increasing run; all other such letters are in the first increasing run. This gives M0=k, and there are binomial(n-1,k) such words, by choosing the top rank and the k-1 smaller later ranks. Its leading coefficient 1/k! alone matches the Mahonian fiber. To locate its generic canonical skeleton, choose all those k-1 later ranks widely separated from each other and the extremes of the first run, and choose long runs on both sides. The first run's first K base and K-1 category marks lie below those later ranks, while its last K marks lie above them. In the second run, the first K base and K-1 category marks include the bottom and the first min(k-1,2K-2) later small ranks, with any remaining such marks in the high ranks above m. Its last K marks lie above m.

For k<2K-1, all k-1 small ranks are marked and the last of the first 2K-1 marks of the second run is above m. Thus no eligible overlap with the first run exists, the skeleton score b=k, its first run has k zero intervals separated by the later small marks and the second one further zero interval: t=k+1, s=0. At k=2K-1 those first 2K-1 marks are precisely the bottom and 2K-2 small ranks. Now one interval below the first run's terminal base marks and above the last marked small rank admits both labels, with slopes 0,1; the second run also has its zero interval above m. The t=k+1 count still holds, b=k, s=1. For larger k all additional small ranks in the generic words are unmarked and lie in that same overlap interval; the terminal skeleton is unchanged and its added positive letters have slope one. By the terminal theorem these exhibited tight skeletons are the unique ones. Hence for M0 the terminal score is exactly 2K-1. This is an illustration of the general forced mechanism, not a new MAK distribution proof.

The exact Python diagnostic [compressed_pump_fibers17.py](../sims/compressed_pump_fibers17.py) PASS: 2,100 signed arbitrary-length run skeletons (K=2..5, all A<K), 6,300 affine identities including arbitrary re-expansions, 10,534 one-letter slopes, 2,234 strict crossing identities, 8,512 same-category slope comparisons. Independent coefficient extraction of (1) agrees with every literal permutation through n=8: 46,234 words, 46,096 canonical skeletons, 304 nonzero length/run/score histogram cells for a nontrivial anchored nonnegative correction. It also checks 147 explicit terminal-chain identities for MAK with K=2..8. These are exact diagnostics; the canonical bijection, affine occurrence argument, multinomial and polynomial proofs above provide the unrestricted statements.

[Lean 4.36.0-rc2 Std core](../sims/CompressedPumpFibers17.lean) kernel PASS eight named theorems (cost/gain balance, zero-defect characterization, baseline degree bound, finite defect cutoff, impossibility of two zero/one intervals on a tight skeleton, and terminal tail overlap). Only propext, Quot.sound and Classical.choice are reported; no sorry or native_decide. The literal occurrence bridge and generating-function/polynomial argument are analytic and not claimed end-to-end formalized.

## 7. Remaining problem

The strongest new result is a finite global test of the leading asymptotic law simultaneously over *all* fixed levels and the existence of a single terminal dominant skeleton, together with a finite hierarchy of higher-layer tests and a compressed linear-in-run baseline bound. These are unconditional in the hard leading MAK class. They do not prove that the full signed anchored length-three class has a positive representation, or that satisfying a fixed number of layers suffices for the exact Mahonian law. Next seek to use the terminal crossing and second-layer alternative to constrain the raw narrow correction tables, or to compile their residual negative local charges. No original-count increment.
