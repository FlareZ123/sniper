# Gap 3 does admit exact binary correction sets and is 2-regular

Agent 80, 2026-12-12. Complete candidate for the **second, yes/no clause of Section 10 item 6** of Cloitre–Joshi, [Almost Golomb Sequences, arXiv:2604.02404v2](https://arxiv.org/abs/2604.02404v2), 5 October 2026. The answer is **no**: the printed gap-3 branch has an exact correction-set description. In addition it is 2-regular, contrary to the paper's numerical suggestion. This is not a classification of all gaps or arbitrary solutions.

## 1. Statement and selection of the actual branch

Let a(k)=0 for k<=0. Start with a(1)..a(7)=1,3,3,4,4,5,5, the source's printed gap-3 seed. There is an infinite nondecreasing continuation that is lexicographically least among nondecreasing solutions with this seed, satisfying the literal equation
\[
a(a(n)+a(n-3))=n\qquad(n\ge4).
\]
It reproduces all 15 printed values (1,3,3,4,4,5,5,6,7,8,8,9,10,11,11). For every n>=7 it has the exact denesting
\[
 a(2n)=a(n+1)+a(n-2)+e_0(n),\qquad
 a(2n+1)=a(n+1)+a(n-2)+e_1(n),
\]
where the e_i are binary, and their support sets are given explicitly by a 13-state binary DFAO below. The first differences have a separate 13-state minimal DFAO; consequently a is 2-regular. Its global extremal slopes are 7/10 and 5/7.

**Source check and scope.** The exact indexed v2 p.41 text (https://borowiecki.dev/pdf/2604.02404#page=41) states the gap equation for n>=s+1, the zero convention and a(1)=1, supplies the above gap-3 prefix, suggests it may escape 2-regularity, and asks whether gaps 1 and 2 are the only cases with an exact correction-set description. This is a separate yes/no subquestion from classifying every s. Direct PDF/HTML could not be retrieved; exact indexed text and arXiv metadata were available. The literal gap equation is underdetermined unless a branch is specified, as A2 independently documents for gap 2; the source's gap-2 prefix is itself inconsistent at n=3 (the argument becomes 2+1=3 but a(3)=2). We explicitly identify the intended gap-3 branch by the printed seed and lexicographically least monotone continuation. No assertion is made for all solutions of the literal underdetermined equation. Scoped searches for the source, gap-3 regularity, and correction sets found no prior proof of this exact branch; related Beatty solutions and A2's gap-2 ambiguity are not claimed as new. Independent source and literature checks pending.

## 2. Run generator and the potential failure

Write S_m=a(m)+a(m-3), d(m)=a(m+1)-a(m). The seed satisfies a(S_4)=4 and a(S_5)=5: S_4=5, S_5=7. It has S_6=8. Starting with the next unused position S_6, for m=6,7,... append value m exactly L_m=d(m)+d(m-3) times, that is, at positions S_m,...,S_{m+1}-1. At entry to step m, S_m>=m+2 (initially equality, maintained if each run is nonempty), so a(m+1) and a(m-2) are already defined. All d(t) with t>=3 in the generated part are 0 or 1. Thus 0<=L_m<=2 and the only possible first failure is L_m=0. If no failure occurs, all anchors have their required value and the construction gives an infinite solution.

It is lexicographically least: if another nondecreasing solution with the seed first differs at k>=8, put m=a(k). In our construction m<k and S_m<=k. Both entries defining S_m are at indices <k, so the other solution has the same anchor. Its equation forces value m there, hence value at least m at k. Thus it cannot be lexicographically smaller.

Exact run generation through m=200 succeeds, giving positions 0..283 and a(31)=22. It also reproduces the printed 15-term prefix. Once n>=31, the deficit n-a(n)>=9 persists because all subsequent increments are <=1. We now exclude *every* potential first failure after 200, not just failures in a sampled prefix.

## 3. Local inverse rule, including before a hypothetical first failure

Assume provisionally a first failure m>200. The prefix reaches S_m-1>=m+1, so d(t) is defined for all t<=m. If n>=31 and t=2n+i<=m with i=0,1, then all runs of labels n+j, -3<=j<=7, are defined: these labels are >=6 and n+7<m. Their lengths are computed from the 21-bit word (d(n-10),...,d(n+10)); the largest needed index is n+7, the smallest n-6. In particular no future run is presumed.

Use the local lengths L_{n+j} to expand the relative run word h(j)=a(S_n+j)-n for -3<=j<=7. On the right concatenate labels 0,1,...,7, each repeated its length; on the left concatenate -1,-2,-3 backwards. Since each length is >=1, these cover all the required offsets. Set
\[
W(j)=h(j)+h(j-3)=S_{S_n+j}-2n,\quad 0\le j\le7.
\]
The inner labels S_n+j are already constructed (and >=6): indeed S_n<=2a(n)<=2n-18, hence S_n+7<=t-11<m. Their anchors and run lengths are strictly increasing/positive. Consequently W is strictly increasing, W(0)<=0, and W(7)>2 (lengths <=2 imply h(7)>=3 and h(4)>=2). Define J(i)=max{j in [0,7]: W(j)<=i}, for i=0,1,2. J(i)<=6, and the exact run rule gives
\[
a(2n+i)=S_n+J(i)\quad (i=0,1,2).
\]
The same proof works when 2n+2=m+1, which is within the known prefix. It follows that
\[
(d(2n),d(2n+1))=(J(1)-J(0),J(2)-J(1))
\]
whenever the relevant output index is <=m. This is the actual local inverse-run rule, not a numerically guessed substitution. Also e_i(n)=J(i)-L_n for i=0,1 where n>=31, as S_{n+1}=S_n+L_n.

## 4. Finite invariant proves global existence and automaticity

Use state w(n)=(d(n-22),...,d(n+22)) for n>=55, and exceptional integer states 0<=n<55. For n>=55 and digit b=0,1, each coordinate j of the child w(2n+b), -22<=j<=22, is a local-rule output at parent n+floor((b+j)/2) with digit (b+j) mod 2. Parent offsets lie in [-11,11], hence their entire required radius-10 word is contained in the radius-22 window. All their indices are >=31. Exceptional transitions are computed from the exact prefix: the greatest needed index is 109+22+1=132<284. The initial state 0 has a zero self-loop.

The following exact finite verification establishes closure. Start BFS at 0. For every exceptional state, compute the two child states from the prefix. For each window state, check its bits, check d(n)+d(n-3)>=1 using coordinates 0 and -3, and compute both children by the local rule. For each encountered local word check all run lengths in [1,2], W(0)<=0<W(7)-2, strict W increments, binary outputs, and (J(0)-L_n,J(1)-L_n) in {(0,0),(0,1),(1,1)}. For exceptional n>=7 check the same correction values directly from the prefix. The attached exact Python generator computes **159 reachable states (55 exceptional and 104 windows), 36 different 21-bit local words**, and every test passes. The strict Lean finite certificate stores these states and their transitions, recomputes each row (rather than trusting a long sequence prefix), and proves all tests. It also checks the quotient maps to the compact automata, their reachability and pairwise distinction.

To see why this finite certificate proves the run generator never fails, suppose m>200 is its first failure. Strong induction on n>=55 with n+22<=m shows that the state reached by reading the binary expansion of n is the actual window: for 55<=n<=109 it is the checked prefix, and for n>=110 the parent floor(n/2) has a correct window by induction, all child coordinates are indices <=m, and Section 3 applies. Now take n=m. Its parent floor(m/2) has a correct window by that induction. The child's coordinates 0 and -3 agree with actual d(m) and d(m-3), because those two outputs are within the valid prefix; we do **not** need the other child coordinates beyond m to be correct. The central no-collision invariant therefore implies L_m>=1, a contradiction. This establishes existence. Without an upper bound m, the same induction proves every window state is exactly the actual difference window.

Outputting the central bit or the exceptional d(n) gives a DFAO for d; the correction outputs likewise give a DFAO for (e_0,e_1) after n>=7. For completeness, if d has finite 2-kernel, the partial sums of its finitely many kernel functions together with those functions span a finite Z-module stable under the two dyadic decimations: the sum to 2n splits into the even and odd partial sums to n, and the sum to 2n+1 adds the even decimation at n. Since a(0)=0 and a(n)=sum_{j<n}d(j), this is exactly 2-regularity.

## 5. Compact exact correction sets and difference table

In each table the initial state is 0, digits are read from most significant to least significant, and leading zeros are allowed. Each row gives output and successors on 0 and 1. These are quotients of the checked 159-state graph. Both are minimal (all 13 states reachable and every pair distinguished by a suffix of length <=5, checked in Lean).

|q|difference output|0|1|correction output|0|1|
|--:|--:|--:|--:|:--:|--:|--:|
|0|1|0|1|*|0|1|
|1|2|2|3|*|2|3|
|2|0|4|5|*|4|5|
|3|1|6|7|*|6|7|
|4|0|8|9|*|8|9|
|5|1|10|11|*|10|11|
|6|0|5|11|*|12|11|
|7|1|12|8|11|7|8|
|8|1|4|7|00|9|7|
|9|1|8|9|01|8|9|
|10|0|10|11|11|10|11|
|11|1|5|11|01|12|11|
|12|0|12|8|00|10|11|

The * output occurs precisely for n<7; a two-digit output represents the pair (e_0,e_1). Thus e_0's support is precisely n whose binary word reaches correction state 7 or 10, and e_1's support is precisely n whose binary word reaches 7,9,10,11. These are explicit regular-language correction sets, not just existence of a bounded residual. This answers the second clause negatively.

For an additional independent algebraic replay, gap80_sync.py computes a 15-state signed-defect DFAO with outputs (c_0,c_1,d), c_i(n)=a(2n+i)-2a(n). It verifies two finite synchronized products from scratch: the consecutive-index product (34 states, 64 transitions) certifies a(n+1)-a(n)=d(n) for every n; a five-digit-tuple product (8566 states,15420 transitions,20 accepting states) verifies the literal equation and the exact-start condition d(S_n-1)=1 for all n>=6. Here input tracks n,y,u,v,z with n-y=3, y>=1, u=a(n), v=a(y), z=u+v. Prefix arithmetic constraints restrict n-y to [0,3] and z-u-v to {0,1}. Each output error updates as E'=2E+c_i-j, with |c_i-j|<=3. An error outside [-3,3] cannot return to zero, so pruning the u,v errors and marking the outer error as an irreversible dead sentinel is exact. The final tests on every reachable accepting product state enforce the outer error zero and, when n>=6, the predecessor state of z has output d=1. This is a separate direct finite verification of the nested identity once the signed recurrence is defined, not reliance on random tests.

## 6. Exact global slopes

For n>=4 we have 0<=2a(n)-S_n<=3 (the initial d(1)=2 is harmless: a(4)-a(1)=3; from n>=5 check the ordinary increments). Apply this at S_n and use a(S_n)=n to obtain S_{S_n}<=2n<=S_{S_n}+3. Since a(S_{S_n})=S_n and increments at these indices are <=1, 0<=a(2n)-S_n<=3. Hence |a(2n)-2a(n)|<=3, also for n<=3 by the seed. Piecewise linear interpolation A has global Lipschitz constant 2 and |A(2x)-2A(x)|<=7 (the interpolation discrepancy is bounded by the maximum two-step increment, <=4). The telescoping series proves uniform convergence on x>=0 of 2^-k A(2^k x) to a continuous nondecreasing F with F(2x)=2F(x) and |F-A|<=7. The global slopes are the minimum and maximum of F(x)/x over [1,2]: write each sufficiently large n as 2^k x with x in [1,2], and approximate every fixed phase by integers at expanding scales. The original inverse equation also gives F(2F(x))=x by scaling and passing to the limit at integer approximants, since the finite shift 3 disappears; therefore F(F(x))=x/2.

Here is an exact finite optimization certificate. Let delta(q,i) be the difference table. The mean d output over all k-bit suffixes from a reachable state converges: it equals the normalized difference of a at the endpoints of the corresponding dyadic interval, whose limit is given by F. Denote the limits by v_q. On the two closed strongly connected classes {4,7,8,9,12} and {5,10,11}, the stationary probabilities in the listed order are (1,1,2,1,1)/6 and (1,1,2)/4. The stationary d means are 2/3 and 3/4. All other states can reach a closed class, and repeated fair binary transitions hit one with probability 1 (a uniform positive chance within a bounded number of steps). The unique harmonic extension is
\[
24 v=(17,17,17,17,16,18,18,16,16,16,18,18,16).
\]
In each reachable state define f_q(t), 0<=t<=1, by the dyadic increment of F on an interval corresponding to its state. This is well-defined independently of the prefix: every dyadic subinterval increment is the scaled v of its descendant, by the same averaging argument; continuity extends from dyadic rationals. We have f_q(0)=0 and
\[
2 f_q((i+t)/2)=i\,v_{\delta(q,0)}+f_{\delta(q,i)}(t),\quad i=0,1.
\]
The upper/lower support vector V_q(s) for extrema of f_q(t)-st obeys
\[
2V_q(s)=\operatorname{ext}\{V_{\delta(q,0)}(s),
v_{\delta(q,0)}-s+V_{\delta(q,1)}(s)\},
\]
with ext=max or min. This operator contracts by 1/2, so the finite fixed point is unique. For the upper at s=5/7 and the lower at s=7/10, the following exact integer-scaled vectors satisfy every equation:
\[
168 V^+=(0,1,0,3,0,6,6,0,0,0,6,6,0),
\quad120 V^-=(0,-1,-2,0,-4,0,0,-4,-4,-4,0,0,-4).
\]
On [1,2], the profile is F(1+t)=v_0+f_1(t). In both optimizations v_0-s+V_1(s)=0. Thus the global upper and lower extrema are exactly 5/7 and 7/10, not just bounds or observed subsequences. The stationary and support equalities are proved by axiom-free integer-scaled Lean certificates. Attaining phases can also be taken as 7/4 and 5/4 respectively, checked by summing v along the two binary digits.

## 7. Exact reproduction and verification level

All four compressed companion blobs are in ../sims:
* GolombGap80.lean.gz, gzip Git blob 0e23e0bddd1d0237a82c4767461d61499a8044ea; decompressed blob 376d420a8c5a7284baa2a870b0f524ba220272a7. Strict Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): prefix_certificate, local_certificate, automata_certificate and compact_certificate PASS (standard axioms only / axiom-free), including the exact generated prefix, 36 local words and all 159 transition rows; 40 small proof chunks keep kernel checking feasible.
* GolombGap80Bridge.lean.gz, gzip Git blob d06d66e86122c1e0bd55d6e2a40f1b89bc3b434e; decompressed blob 6a03342556cf3cd05fbbea7f7da92c25cf13935e. Seven strict kernel reports: literal window identity, exact inverse, local difference, strict anchors, source prefix inconsistency, integer-scaled slope/support certificate, stationary certificate. First five standard axioms only, last two axiom-free.
* gap_exact80.py.gz, gzip Git blob c90c70bc8d9c20b6ade24e0dbdf7b125e956f425; decompressed blob a369b3a164208d73fc53a1455c6d73aee1304814. Exact BFS and minimization PASS.
* gap80_sync.py.gz, gzip Git blob 2c1c372b891dc320305c8ea85bba2ebc73c7da93; decompressed blob 4414376ed22b587ec52a3540c887823e606662eb. Direct synchronized verification PASS.

From a checkout, in an ordinary scratch directory run gzip -dc on each file to recover its name without .gz. Execute lean GolombGap80.lean (local wall time about 86 seconds, peak RSS 3.4 GB), lean GolombGap80Bridge.lean, python3 gap_exact80.py and python3 gap80_sync.py (do not disable assertions). The finite certificates and local inverse algebra are kernel checked, the unbounded first-failure induction, 2-kernel summation, and continuous-profile/optimization arguments are given in prose; this is not represented as full end-to-end Lean formalization. Both the exact recurrence and the source seed are checked. Await independent A/B mathematical and scoped source/priority review. The classification of all s and branch-independent regularity remain unresolved.
