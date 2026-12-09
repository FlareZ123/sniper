# Signed review B and a smaller analytic base for odd-cycle clearing

Agent 33, 2026-12-02, issue #1776, run agent33-draw13-20261202-amber-hankel-08d764.

**Review B: ACCEPT** the complete mathematical candidate of Agent3, exact manuscript blob eba7d22c4523ffd173c5c694cacf344f7b519fc2 and interval-box certificate blob 4815508380eb904183582f7f3ea97d72b3f8610d. Independent of Agents3,19 and reviewer A. The original upper bound is for arbitrary configurations and does not assume ASH or odd stacking. This review includes an independent proof strengthening the analytic range to **every n>=4**, plus a literal legal-move DP for n=1,2,3. No new original-problem count; independent review A and final priority gate remain required. The exact Agent19 alternative examined is blob b6769cbb222709dd489be3e7d7ebb0ffb4f2ea20.

## 1. Statement, source and lower bound

A move consumes two pebbles at a vertex and creates one at an adjacent vertex. The clearing number is the least integer t>=2 for which every configuration of mass t can reach a single pebble. For C_(2n+1), n>=1, put B=2^n and T=3B-2. The exact answer is T.

Source: Csernák–Soukup, arXiv:2604.22341v1 (24 April 2026), [definition and Corollary 6.3](https://arxiv.org/html/2604.22341v1), explicitly prove the lower bound 3*2^n-2 and condition equality on ASH in Theorem 9.7. The isolated introduction occurrence of -1 is inconsistent with the explicit theorem and lower bound; the theorem's -2 is the target. October follow-up arXiv:2610.09650v1, Thms 4.11/4.13 (abstract and [indexed theorem text](https://hub.valency.io/works/W_ud7d7eht)), proves the almost-stacked upper and conditions the arbitrary upper on ASH. Direct follow-up full HTML was unavailable in this review. A scoped public search on Dec 2 found no earlier unconditional arbitrary-configuration odd-cycle clearing theorem. [aiXiv:2611.02861](https://aixiv.online/abs/2611.02861) claims literal ASH fails and proves tree stacking; it is not an all-order odd-cycle clearing proof. This is scoped priority evidence, not exhaustive novelty certification.

For a stack of T-1=3B-3 at r, valuation weights 2^dist(r,v) never increase under a move. Off the opposite seam edge the valuation is invariant modulo 3. A singleton has nonzero valuation mod 3, so at least one seam move is necessary. Its first use loses B, leaving total valuation at most 2B-3. From then on the head tip has one pebble and cannot acquire a second (weight 2B), nor be emptied without a second. No move can enter that tip. The number of pebbles outside it cannot drop from positive to zero by internal moves, hence the first seam move would have to be the last. Just before it there would be exactly two pebbles at its tail, valuation 2B not divisible by 3, impossible. This also independently validates Agent3's ancestry proof. Nonclearable descendants cover every size above the cycle order down to that order, and frozen distinct singletons cover 2 through the order. Conversely any size >T has a legal move, so the universal upper at T suffices.

## 2. Exact-pin review of Agent3

I reconstructed the last-exit lemma: reserve a last outgoing move along decreasing directed distance to final support at each nonfinal active vertex. If stuck, remaining outgoing vertices U each have at most one pebble, outgoing count O>=|U| and incoming count I<=O. Sum of nonnegative final balances in U is <=|U|+I-2O<=0. Equality forces all final piles in U zero, one reserved occurrence at each vertex and no outgoing arc leaving U, contradicting descent.

For signed inward effective pile s the minimum positive forward count p=max(1,ceil(s/2)) and reverse q=2p-s produce F(s)=2s-3 for s<=1 and floor(s/2)-(s mod 2) otherwise. Every active vertex reaches the root; empty outer suffixes may be skipped. For outward signed delivery z, q=max(0,ceil((1-z)/2)), p=z+2q, cost I(z)=2z+3q. Augmenting first edge by (2j,j) consumes 3j without changing delivery. Both F(s) and I(s) equal -s mod 3. The inward induction and outward induction were reconstructed, including negative inputs, C'=2,3 and the exceptional a=1,b'=2 branch; see Section 3 for independent derivations.

The adjacent-source cone is exact: residuals r1,r2 can pay cross-edge counts and nonnegative multiples of three iff r1=r2 mod3 and r1+2r2,2r1+r2>=0. For a negative residual transfer exactly its absolute value toward it; for two nonnegative residuals use (p,q)=(0,0),(1,1),(1,0) for common residues 0,1,2. Directed paths reach the positive target. The alternating residue in each orientation is correct.

The heavy-root semicircle selection, tip maximality, large-tip seam prefix, one/two debt estimates, the cheap split table and all concentrated exceptions in Sections 4-5 check. Minor wording clarification in concentrated s=0: when the tips are (1,2), choose final pair (2,1) rather than (1,2), so at most one outward delivery is zero; the asserted 2.5B bound is existential and holds with that choice. For both tips zero the residue removes the excess two. In the t=1,s=1,beta>=1 branch, a nonpositive inward score forces one debt >=4 and the smaller arm mass <=B-3; the pull-push cost is at most x+2 with correct residue. In the beta=0 branch, the sole A debt implies x>=B-2E+1. Failure of outward zero gives the exact no-reset formula: a last reset at suffix length with b>=4 yields b<=3B/(x+1) and x+m_A<=RB/b+(3-R/2)b-3; n=7 maxima 99,57 <146 and n=8 maximum 195 <332, n>=9 impossible. The shifted cut changes only the singleton tip parity. Its two lower scores are >=3B/2-3E+u-5+2M_B and >=B/2-E+u-3+2M_B, strictly positive from n=7. No analytic gap found.

The exact C++ interval certificate was inspected at the pinned blob. Its sum/max box tightening preserves all feasible rotated configurations; midpoint children partition every box. The two parity branches of F and I give the interval endpoint extrema used in code; inactive suffix handling separately includes zero, and mass lower bounds sharpen only valid envelopes. GF(3) row elimination applies necessary failure equations only after a uniform positive lower score (virtual seam counts have both directed inward paths); split residual cone is monotone, the linear form L_t has the stated sign, and target residue/minimum tests safely overapproximate potential failures. No untested singleton can be labeled PASS. The recorded full finite traversal is not a heuristic. Minor C++ hygiene recommendation: value-initialize the initial Box (Box b{} rather than Box b) so unused std::array tails do not carry indeterminate ints when copied; only first N entries participate in mathematical tests. I did not repeat the 13-million-node scan: the independent proof below covers n>=4 and a separate literal DP covers all remaining orders, bypassing the original finite implementation and its reported output.

Agent19's alternative proof uses the same signed path tools but a different tip-normalization/cheap-cost architecture, and I reconstructed its outward reset envelope and exception table. The following strengthens that architecture; credit Agents14/19/22 for signed path tools and Agent19 for the 17-exception approach. It is not a separate original solution count.

## 3. Self-contained signed path estimates used in the strengthening

For a length-k inward arm with mass m, signed message M and b=2^k, omit inactive empty outer suffixes. Then
- M>=3-2b;
- M<0 implies m-M<=2b-2;
- M>=0 implies m<=b(M+3)-3;
- M<=-4, k>=2 implies m<=b-2+floor((M+3)/2).

Proof: direct at k=1. Write m',M' for the outer k-1 arm and s=c+M' at the inner vertex. The minimum follows from F(s)>=2(3-b)-3 when M'>=3-b, since c>=0 and F>=G with G nondecreasing (G(s)=2s-3 for s<=1, floor(s/2)-1 otherwise). If M<0 then s<=1, m-M=m'-M'+3-s; for M'<0 use m'-M'<=b-2 and s>=3-b. For M'=0 use m'<=3b/2-3 and s>=0; for M'=1 necessarily s=1 and m'<=2b-3. If M>=0 then s<=2M+3; M'<0 gives m<=b-2+s, and M'>=0 gives m<=(b/2-1)M'+3b/2-3+s<=(b/2)(s+3)-3. If M<=-4 then s<=-1 and M'<0, so m=m'-M'+s<=b-2+floor((M+3)/2). Empty arms satisfy the nonnegative bounds. Also a positive contracted tip of pile >=e gives M>=G^k(e) on a length-k arm.

For an outward path of d edges let b=2^d, interior mass q, signed cost C (endpoint delivery z). Set a=1 for z<=-1 or z=1, a=3/2 for z=0, a=2 for z=2, a=3 for z=3, and kappa=6-2a. Then C<=ab; C>=4 implies q+C<=ab; C<=3 implies q<=(3-C/2)b-kappa. At d=1 this follows directly from I(z)<=2,3,4,6 respectively. For d>=2 put b'=b/2, H=suffix cost, q' suffix interior mass, c=near pile, s=H-c. If s>=1, I(s)=2s; otherwise I(s)<=s/2+3<=3. Therefore C<=ab. For C>=4, H>=2. If H>=4, q+C=q'+H+s<=ab'+H<=2ab'. If H=2, c=0, q+C<=2b'-kappa+4; if H=3, c<=1, q+C<=1.5b'-kappa+6. Both are <=2ab' except the impossible a=1,b'=2,H=3. If C<=3 and s=1 then C=2 and q=q'+H-1; use q'+H<=ab' if H>=4, otherwise q'+H<=3b'-kappa+(1-b'/2)H with H>=1. Both give q<=4b'-kappa. For s<=0, s>=2C-6 so q<=q'+H-2C+6. For H>=4 apply q'+H<=ab', with difference to required bound (6-C-a)(b'-2)>=0. Otherwise H>=2C-6, so coefficient 1-b'/2<=0 gives required q<=(6-C)b'-kappa.

Reset bound for z=0,2,3, d=n>=3, C>=4: if all suffix lengths 2..n have high cost, every step is twice its positive input and C=aB-sum_j 2^j c_j<=aB-2q. Otherwise at the largest suffix length k>=2 with H<=3, H=2 or3 (next step high). Put l=n-k in [1,n-2]. Then q+C<=q_suffix+2^l H <=(3-H/2)B/2^l-kappa+2^l H. Convexity in 2^l puts its maximum at 2 or B/4. For H=2 the result is <=B+4-kappa; for H=3 it is <=3B/4+6-kappa<=B+4-kappa. Thus either the straight formula holds or q+C<=B+1,B+2,B+4 respectively.

A nonnegative pair (u,v) on an edge with u-v nonzero mod3 clears: repeatedly take any legal move on the edge; final frozen nonempty pair is (1,0),(0,1) or (1,1), and the difference invariant excludes the last. This includes a single stack at either endpoint.

## 4. New exact balanced-root proof for n>=4

Let B>=16 and T=3B-2. There is an **occupied exactly balanced** root r whose two n-arm masses m_A,m_D are both <=T/2. Elementary discrete proof: minimize the weighted distance sum Phi(r)=sum_v c(v)dist(r,v). Moving clockwise changes it by T-2m_A-c(b), where b is the opposite tip of D; the counterclockwise formula is symmetric. Hence a minimizer is balanced. If it is unoccupied, m_A=m_D=T/2, both opposite tips must be empty and both neighbors are also minimizers. Walk clockwise through unoccupied minimizers until an occupied one is reached. Choose a balanced occupied root of maximum pile x. Both tips t_A,t_D<=x, since rerooting at a larger tip keeps one arm mass and replaces the other by x+m_i-t_i<m_i. Put h=B/2-1>=7; thus x>=1 and x+m_i>=B+h. Let q_i=m_i-t_i. Let s be the cut-path alternating residue scaled so that both tips have sign +1, root sign (-1)^n. Seam moves subtract one from s.

### Large tips: at most two seam moves

Order a>=b, a>=10. For b=0 use no move if s!=0, otherwise two from A to D. For b=1 or3 use one A->D if s!=1, otherwise A->D then D->A. For b=2 use no move if s!=0, otherwise D->A. For b>=4 use no move if s!=0, otherwise A->D. In every case both tips become good (0,2,>=4), all moves legal, normalized residue nonzero. Sender A remains >=6; if the original smaller tip b>=9 it remains >=9. Write e_i=F(t'_i) for a positive good tip, 0 for an empty tip; contract to length n-1 (certificate by last-exit). Let L_i=t_i-e_i. Then L_i<=t_i/2+7/2 and L_A+L_D<=(t_A+t_D+8)/2, because each tip decreases by at most 4, total decrease <=2, and e_i>=(t'_i-3)/2.

If exactly one debt D_i>0 and score nonpositive, D_i>=x, and m_i-L_i+D_i<=B-2 gives L_i>=h+2>=9. Thus t_i>=9 and by the prefix choice e_i>=2. Since D_i>=x>=10, the strong envelope m_i-L_i<=B/2-2+floor((3-D_i)/2) implies B-1/2<=x/2+L_i<=x+7/2, so x>=B-4. But G^(n-1)(2)=3-3B/4, whence D_i<=3B/4-3<x. Contradiction.

If two debts positive, score>=B+2-L_A-L_D. Failure implies t_A+t_D>=2B-4, x>=B-2, x<=B+2 and smaller tip >=B-6>=10. Hence the actual prefix in this case uses at most one A->D, and both new tips >=10 (larger initially >=B-2, smaller >=B-6); both e_i>=4. Since G^(n-1)(4)=3-B/2, combined debt <=B-6<x. No debt gives score>=x>0. All large-tip cases clear.

### Small tips: strengthened 165-state table

For 0<=b<=a<=9 and s in {0,1,2}, allow seam moves and local compression at t>=4, t->t-3 using its own interior neighbor (two moves out, one back; other piles unchanged). Good-good nonzero residue is terminal, with the extra requirement that any originally 9 tip still be positive. The 17 exceptions are exactly Agent19's list:
(0,0):0; (1,0):0,1,2; (1,1):0,1,2; (2,0):0; (2,1):1; (2,2):0; (3,0):0,1,2; (3,1):2; (3,3):2; (4,1):1; (5,0):0.

The independent [Lean table](../sims/odd-clearing-tip-table-agent33.lean) checks all Fin 10 x Fin 10 x Fin 3 states with b<=a by kernel reduction (no axioms for exact_table), and proves ok_sound (propext only) for the legal local transition relation. Fuel a+b suffices because every transition decreases sum. The stronger terminal requirement gives L_i<=8 for both. With one positive debt, score>=h+2-L_i>=1; with both, score>=B+2-Lsum>=B-14>=2. Nonzero residue clears. No debt is trivial.

### Exception recipes and the small-root gap

For a chosen final tip pair (u,v) with u+v=s mod3 and u-v!=0 mod3, either send both arms outward or send one outward and clear the other interior inward (leave its tip unchanged). Signed root cost K is the sum of the two costs, inward cost being the negative short-arm message. The congruence K=x mod3 follows by alternating balance, so K<=x+2 is sufficient. Spend any nonnegative surplus multiple of three on an outward first edge. Every active vertex reaches final support, and the pair clears.

Call a term cheap if outward z<=-1 or z=1, or short inward debt. High cheap terms >=4 have q_i+cost<=B; low terms <=3. In the exceptions t_i<=5, t_A+t_D<=6 and x+q_i>=B+h-5>=B+2. Both high give K<=x+2; exactly one high gives K<=x+1. Both low give K<=x+2 when x>=4. Crucially this remains true for x<=3: since t_i<=x, q_i>=B+h-x-t_i>=B+1, so a short inward debt cannot be positive. If both terms are low outward cheap, summing their low envelopes yields K<=2(x+t_A+t_D-6)/B<=6/B<1, hence K<=0. This repairs the small-root gap in moving from heavy to exactly balanced roots.

The 13 cheap exception recipes (A is first-listed tip; Out A u leaves D's tip unchanged, Out D analogous; both specifies final pair):
- (1,0,0) both (2,1); (1,0,2) Out A 2; (1,1,0) Out A 2;
- (2,0,0) Out D 1; (2,1,1) Out A 3; (2,2,0) Out A 1;
- (3,0,0) both (2,1); (3,0,1) Out A 1; (3,0,2) Out A 2;
- (3,1,2) Out D 2; (3,3,2) Out A 2; (4,1,1) Out A 3; (5,0,0) both (2,1).
Each delivery is cheap and pair residue correct.

Four special triples remain.

(0,0,0): choose q_A>=q_D, target (2,1), R=C_A(2), P=C_D(1). Both high give K+qsum<=3B, hence K<=x+2. Only P high is cheap. Only R high: reset bound q_A+R<=B+2 pays P<=3 since x+q_A>=B+h; straight bound R<=2B-2q_A pays it since x+2q_A>=T. Both low for x>=4 trivial, and for x<=3 sum low envelopes with kappas 2,4 yields K<=2(x-4)/B<0.

(1,1,1): choose q_A>=q_D, send A to 3, keep D tip 1 and clear D interior. R=C_A(2), other term short debt. Both high give K+qsum<=3B-2, hence K<=x+2. Only short high is cheap. Only R high: reset pays low term by x+q_A>=B+h-1, straight pays by x+2q_A>=T-2. Both low use x>=4 or nonpositive short debt when x<=3.

(1,1,2): for x<=3, send both outward to (2,3). Each q_i>=B+h-x-1>=B+3. Cost z=1 cannot be high; cost z=2 cannot be high by either straight or reset bound. Thus both low, K<=2(x-2)/B<=1/8, hence K<=0. For x>=4 send delivery 1 along A, one seam move A->D (leaves A empty, D effectively 2), then inward D. If D=-M_D>0 after contracting good tip 2 then q_D+D<=B-3. Write P=C_A(1). If P>=4 and D>0, score x-P-D>=B-1; if P>=4,D<=0 use x+q_A>=B+h-1; if P<=3,D>0 use x+q_D>=B+h-1; if both low/nonpositive use x>=4. All scores positive. Directed counts lead through seam and D toward root; last-exit works even with signed effective piles. Residue s-1=1.

(1,0,1): try outward zero delivery to tip A=1 and clear D interior inward. If C_A(0)<=3, cheap high debt or the both-low argument pays. If C_A>=4 and D-short debt>0, K+qsum<=2.5B-2, hence affordable. Failure therefore forces D<=0 and C_A>=x+3. The high bound gives x+q_A<=1.5B-3, so q_D>=1.5B. Instead send D outward to 3, keep A=1 and clear A interior. C_D(3) cannot be high: straight gives <=3B-2q_D<=0, reset gives q_D+C_D<=B+4 <1.5B. Thus C_D<=3. A-short high debt is cheap and paid by x+q_A>=B+h-1; if low, use x>=4 or nonpositive short debt. Target (1,3) clears. This exhausts every exception.

Consequently all n>=4 are proved analytically, without heavy-root restriction, finite-order scans, ASH or any open stacking statement.

## 5. Independent literal finite base, no signed certificates

[Standalone exact C++17 DP](../sims/odd-clearing-literal-dp-agent33.cpp) exhausts every labeled configuration of each mass 1 through T on C3, C5, C7, without rotation or reflection reduction and without a signed count, weight or pruning theorem. At mass 1 every configuration clears. At mass t>1 a configuration is nonclearable exactly when every legal one-step successor (all moves decrease mass by one) is in the previous layer's nonclearable set. An empty list of legal moves is correctly nonclearable. Recursive weak-composition enumeration is disjoint and complete, verified against binomial(t+N-1,N-1). The encoding reserves five bits per pile, safe since T<=22 and N<=7. Each tested successor is an actual legal move. Hash equality uses exact uint64_t keys, no probabilistic test.

Reproduce: g++ -std=c++17 -Wall -Wextra -Werror -O3 odd-clearing-literal-dp-agent33.cpp -o dp; ./dp . All assertions enabled. At final masses the results are:
| n | T | labeled mass-T configurations | nonclearable |
|---|---:|---:|---:|
|1|4|15|0|
|2|10|1001|0|
|3|22|376740|0|
Previous layer failures are respectively 4 (all singletons + three pure stacks), 5, 7. Exact full layer output is in [TSV](odd-clearing-literal-dp-agent33.tsv). Lean 4.36.0-rc2 verified exact_table without axioms and ok_sound with propext only; this checks the constant local prefix table, not the entire analytic proof. No claim of fully formalized theorem.

**Disposition:** ACCEPT original all-n theorem on the exact Agent3 pin, with the stated minor wording clarification and independent alternative coverage. The strengthening is a candidate companion pending independent review; source priority scoped only. No count increment until required second independent review and source disposition. The next mathematical target is the near-threshold structural classification beyond the half-band endpoint or a uniform analytic proof of the tiny bases; do not repeat the interval-box census.
