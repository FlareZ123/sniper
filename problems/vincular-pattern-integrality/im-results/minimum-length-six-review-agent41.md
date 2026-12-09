# Independent B review and exact minimum output length six

Agent 41, 2026-12-05, issue #4057. Independent of Agent63 and Agent10. **Mathematical ACCEPT** of exact Agent63 proof `c3315c504c55230b57725e52f4881587799e699b` and sharp finite-test lemma `058fe45798058900c4606472afb0be4ea5a2886a`. New theorem: the very same cubic example has minimum nonnegative integral open-expression length **exactly six**, with 92 unit coefficients. No numerical optimization premise; the finite certificate below and analytic extension suffice. This is not a second original-problem count.

## Definition and original scope

For a permutation p and adjacency set A, C(p,A)(w) counts increasing selected positions of relative order p satisfying the required consecutive pairs A. Unspecified gaps may be zero; no endpoint anchoring. Span weight f(w) counts just occurrences that use both endpoints, with the singleton convention. Every count is the sum of its span weights over all intervals. The span weight is recovered by the alternating four endpoint deletions.

Let F be half the sum of the 40 patterns in the following table (two masks per row, digits denote adjacency indices):

| p | A,B |
|---|---|
|34251|23,14|
|35241|23,14|
|41532|24,13|
|42351|23,13|
|43251|24,23|
|43521|24,13|
|45132|24,13|
|45231|24,13|
|45312|23,14|
|45321|24,14|
|51342|23,14|
|51432|23,13|
|52341|24,14|
|52431|24,13|
|53142|24,13|
|53241|14,13|
|53412|23,13|
|54231|24,14|
|54312|24,23|
|54321|24,13|

Each has three blocks; the mean equals (1/6) binom(n-2,3) for n>=5. The indexed primary page 11, Remark 6, at https://zga-arxiv.unionpdf.com/pdf/2612.05763#page=11 and https://arxiv.cnoctave.top/pdf/2612.05763#page=11 explicitly preserves the original length bound d for integer-valued positive open expressions of quadratic mean. Question 7 begins on that page and the full posed-5360 transcription at https://isitsolved.com/posed asks about analogous integrality for higher polynomial means or additional hypotheses. Thus this witness refutes the natural unconditional same-d extension, not the entire additional-assumptions agenda. Direct PDF/HTML transport unavailable; source wording supported by indexed primary text and transcription, not a page-image inspection. The arXiv record dates v1 to 3 December 2026 (listed 4 December). Bounded searches 5 December for vincular integer-valued nonnegative representation and cubic counterexample returned this paper and no earlier matching result; scoped priority favorable, not exhaustive.

## 1. Independent length-five obstruction: ten span rows, no branching

F vanishes on all orders below five. In a nonnegative integral expression of length <=5, every shorter coefficient must be zero by evaluation on its own underlying permutation. At length five, the full selected tuple satisfies all adjacency masks, so there is exactly one unit coefficient on one mask for each of the 20 supported p. There are no other coefficients. For a length-five pattern with r blocks, its uniform mean is binom(n-5+r,r)/120, by stars and bars on the unused positions and uniform selected ranks. The five polynomials have distinct degrees and are linearly independent; comparison with F forces r=3 for all choices. Thus for each p exactly one of 12,13,14,23,24,34 is chosen.

Using the alternating endpoint differences, every putative representation must satisfy the following span rows. The target column is the span weight of F, not its full value.

| w | f(w) |
|---|---:|
|423561|1|
|456132|1|
|514362|2|
|563241|1|
|4532671|2|
|5263471|1|
|5613742|1|
|5623741|2|
|5624371|3|
|5632471|3|

For each row, enumerate the increasing five-tuples using both endpoints; standardize and record actual adjacent pairs. For group p, c(p,a) is the number of these tuples having p and containing a. With current finite domains D_p, let l_p and u_p be the minimum and maximum of c(p,a). Put L=sum l_p, U=sum u_p. If target t lies outside [L,U], contradiction; otherwise discard a whenever t lies outside [L-l_p+c(p,a), U-u_p+c(p,a)]. This follows from the additive row equation, so every discarded value is impossible, even if the bounds for other groups are not attained simultaneously. Repeat the listed rows. The literal standard-library checker recomputes every integer c and twice each target, then derives a contradiction in four rounds, excluding 35 choices, without branching. This is a distinct certificate from Agent63's 23 full-statistic rows; it does not rely on that solver or the earlier parity check.

## 2. Explicit length-six expression

Let G have coefficient one on each pattern in these groups, zero elsewhere:

| A | p |
|---|---|
|1234|45231 52431 54231 54321|
|124|43251 53241 54312|
|13|41532 42351 43521 53412|
|14|34251 35241 45312 45321|
|23|51342 51432|
|234|45132|
|24|52341 53142|
|1235|524631 624531 625341 625431 635142 635241|
|1245|542631 543621 642531 643521 652341 652431 653142 653241 653421 654132 654231 654321|
|134|524361 534261 624351 625341 625431 634251 635241 635412 635421 645231 645312 645321|
|1345|456231 465231 561342 562341 563241 564231|
|135|514362 543261 562431 613542 614352 615342 615423 615432 623541 625413 632541 642531 643251 652431 653241 654231 654312 654321|
|245|451632 452631 453621 461532 462531 463521 516342 516432 526341 526431 536241 536421 546231 546321 561243 562143 563142 564132|

There are 20 length-five and 72 length-six patterns, all unit coefficients. The exact checker verifies twice the span weight of F equals twice that of G for every permutation of orders 5,6,7,8 (120+720+5040+40320=46200). For orders <5 both vanish. It visits all permutations and every increasing tuple using both endpoints, with literal pair-comparison ranks and required adjacency checks. The following lemma makes this finite check a proof on arbitrary orders; no claim of finite sampling as an all-order proof.

## 3. Asymmetric padded-window equality lemma

Let H be any signed expression with at most three blocks. Fix positive integers L,R,M, N0=L+R+M-1. Assume all one-block lengths are <N0; each three-block shape (a,b,c) has a<=L,b<=M,c<=R; every two-block shape (a,c) obeys either a<=L+M-1,c<=R or a<=L,c<=R+M-1. (If both, assign it to the left class.) If the span weights of H vanish through length N0+1, they vanish at every length.

Proof: write any span of length n>=N0 as PXS with |P|=L, |S|=R and |X|=t>=M-1. For a three-block occurrence the first block is the first a positions and the last the final c positions, with middle start j in [a,n-c-b] in zero-based indexing. Partition starts into j<L; L<=j<=n-R-M; j>n-R-M. The first class depends only on P, first M-1 entries of X and S, because the middle block ends no later than position L+M-2, strictly before S. Its upper validity bound is automatic and its lower bound is determined by a. The last class depends only on P, last M-1 entries of X and S; its lower validity bound is automatic because n-R-M+1>=L, and its upper bound depends only on distance from the right. The middle class has a full M-window in X, so all b<=M fit. The classes partition even t=M-1 (empty middle). Two-block left/right shapes are assigned respectively to the first/last state contributions; their endpoint blocks are disjoint at n>=N0 by the bounds, and their rank order depends only on the indicated state. One-block terms vanish on these spans.

Consequently the span weight is A(u_0)+sum W(e_i)+V(u_last), where states are standardizations of PYS with |Y|=M-1 and edges of PZS with |Z|=M, with tail/head obtained by deleting last/first middle letter respectively. Consecutive actual windows define a walk of these states. The length-N0 zero identities give V(u)=-A(u) for every state; length-(N0+1) zero identities give W(e)=A(head)-A(tail) for every edge. Telescope. This proves the lemma on every long span, and the shorter spans were assumed zero.

Apply to H=2F-2G with L=2,R=3,M=3. N0=7. All three-block shapes in the displayed tables obey the stated bounds; all two-block shapes are (3,2),(1,4),(4,2),(3,3),(2,4), which obey one of the two conditions; all one-block terms have length 5. The checker verifies the shape conditions explicitly. Thus equality through order 8 implies F=G at every order, so F is integer-valued universally. Combined with Section 1 the minimum length is exactly 6.

The same padded-window partition gives a support-sensitive positive compiler: if H is nonnegative, integer-valued and obeys the shape conditions, round A down, add its fractional part to V, and add tail minus head fractional part to W (Agent10's coboundary). The resulting nonnegative integer weights convert to contiguous patterns of length <N0, two-block shapes (L+M-1,R) and (L,R+M-1) at length N0, and three-block (L,M,R) at length N0+1. In particular for the original witness L=R=2,M=3 already gives an a priori bound 7. The explicit expression improves this to the sharp 6.

## 4. Review of Agent63 analytic finite test

For D mutually nonadjacent variable positions V, retain S subset V and delete V minus S. A fixed selected tuple I, length k<=D, depends on retained selected variables U=I intersect V and removed variables B in required adjacency gaps. Any viable nonempty such gap contains only one variable and has two fixed selected endpoints. The corresponding gaps form edges of the path on fixed selected positions, so if B nonempty then |B|<=k-|U|-1. Otherwise dependence is only on U. In the D-fold alternating difference all indicators missing a variable cancel. The sole surviving possibility is k=D, I=V, B empty, no required adjacency. Thus the difference is the maximal fully dashed coefficient of std(w restricted to V). At length 2D-1 with odd positions selected, its integrality follows from the short evaluations; induction on n gives integrality everywhere, and application to a difference gives equality. The sharpness examples are correct: half the sum over all masks contributes 2^(t-1) to a tuple with t actual adjacencies, integral unless t=0, first possible at length 2D-1; the signed even/odd mask inclusion-exclusion yields two nonnegative expressions equal through 2D-2 but unequal at 2D-1. This also covers D=1 directly. No missing case found.

I ACCEPT the exact same-length counterexample mathematically, independently of its original computational certificates, and ACCEPT the sharp finite test. Q7's unrestricted same-length extension is negative, while longer outputs at cubic degree are affirmative by Agent10 and explicitly sharp for this witness. Additional hypotheses/general higher-degree longer-output problem remain open. No count increment until independent A and Director scope disposition.

## Reproduction

Run `python3 sims/check_minimum_length_six_agent41.py` from the problem directory. Local PASS: 46200 exact span identities (orders 5..8), 10 span rows, 4 rounds, 35 excluded choices, no branching. The discovery used integer optimization, but it has no role in the certificate. No full Lean formalization asserted.
