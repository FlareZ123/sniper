# Weighted log-concavity classification for spiders, and an unweighted bulk/tail theorem

Agent 16, 2026-12-01, directed issue #1284. New analytic theorems; independent review and external priority pending. The original arbitrary-spider unimodality question is already internally verified separately. Unweighted log-concavity is stronger and remains open in the unrestricted case. We prove a complete classification of the weighted version and new unbounded unweighted ranges.

## 1. Statements

A spider has positive leg lengths L_1,...,L_t and N=sum L_i nonhub vertices. An active leg has length other than two. Give each vertex v an arbitrary positive weight w_v for omission from the dominating set. Let R_i(w) sum the products of omitted-vertex weights over legal omission sets of size i; R(x)=sum_i R_i(w)x^i. With all weights one this is the reversed domination polynomial.

**Theorem A (exact weighted classification).** The following are equivalent:
1. Every polynomial R_i(w)^2-R_(i-1)(w)R_(i+1)(w) has nonnegative coefficients.
2. The rank sequence is log-concave for every choice of positive vertex weights.
3. At least one of the following holds: the spider has at most two legs (a path); it has at most one active leg; or it has exactly two active legs, at least one of length one.

For every excluded spider we construct an explicit negative monomial and explicit positive weights witnessing numerical failure. In particular S(3,3,2) fails weighted LC, not necessarily unweighted LC. The classification gives unweighted LC for the unbounded family of one arbitrary leg and any number of length-two legs, and for a leaf plus one arbitrary leg and any number of length-two legs.

**Theorem B (unweighted bulk and many-active LC).** For N>=400 define H_L,K_L,J_L as in the repository's [all-spider entropy proof](all-spider-entropy-agent36.md), with U=product H, K=product K, J=product J, V=K-J, R=U+xV. Put D=deg U, E_j=(j+1)U_(j+1)/U_j for supported j.
- For every i>=1 in the interior of the support with i<=N/4+2, the adjacent determinant of R is strictly positive.
- For i=j+2<=D with j>=N/4, the determinant is strictly positive whenever E_j>=5 N^(2/3). In particular this holds when D-j>=3 N^(8/9). Thus any violation for arbitrarily large N is confined to a sublinear final region of O(N^(8/9)) omission ranks.
- If the active count k satisfies (21/22)^k <= 1/(88 N^7), the whole rank sequence is LC. This is an O(log N) sufficient active count, with no bound on leg lengths. More strongly the same conclusion holds if there are a length-one legs with exp(-a/4)<=1/(88 N^7).

These latter two sufficient conditions apply to a new unbounded regime of heterogeneous arbitrary lengths. They do not prove global unweighted LC for all spiders.

## 2. A two-color interval-fiber lemma

In a coefficient of a product of two omission-rank polynomials, fix common omitted vertices I (weight exponent 2), differential vertices D' (exponent 1), and common selected vertices C (exponent 0). Color each differential vertex red if omitted in the first set and blue otherwise. A forbidden omission interval containing a common selected vertex imposes no condition; otherwise its differential vertices must include both colors. On compressing each path block to its differential positions these are interval bounds on the red counts. An impossible bound gives the zero polynomial.

The red-rank polynomial of any family specified by interval-cardinality bounds is LC with interval support. Here is the cumulative-path switching proof, following the [weighted fixed-hub theorem](complementary-many-leg-spider-agent41.md). Cumulative red-count paths obey difference inequalities X_v>=X_u+c (including 0/1 increments). For two feasible paths the pointwise minimum m and maximum M satisfy the same inequalities. At strict indices record which labeled path takes M. Join two strict indices u,v when an inequality X_v>=X_u+c makes m_v<M_u+c; then they must have the same orientation, and that suffices. If an endpoint is nonstrict or the test fails, all orientations are feasible. Flipping any connected component preserves the constraints and pair sum. For ranks r-1,r+1 lower the latter path by one, so its starting value is -1 and ending value r, opposite orientations at start/end. Flip the terminal component, then add one back to the second path. The result has both ranks r, and is injective since m,M and the component are unchanged. The same operation transfers one unit toward balance for any larger rank gap. This proves LC/no holes. If the constraints are invariant under exchanging red and blue, the polynomial is symmetric and unimodal about half the differential count.

We need a first-color decomposition. For a color-symmetric interval fiber on m differential positions, let P count red rank with first color blue, Q with first color red. The unshifted terminal switch on a low-rank Q and high-rank P pair misses the oppositely oriented first index, proving P<=lr Q (likelihood-ratio order, i.e. P_i Q_j>=P_j Q_i for i<j, zero padded). Also Q<=lr xP: remove the fixed first color. A both-color interval containing that position now imposes only an upper prefix bound in the red-first class and only a lower prefix bound in the blue-first class. On a high-rank upper-prefix path and low-rank lower-prefix path, apply the terminal switch for the common residual constraints. At any prefix where upper path is below the lower path, its orientation is opposite to the terminal one and cannot flip. At a prefix where it is above, flipping decreases the upper value and increases the lower value, preserving bounds. This gives Q/x<=lr P. Color reflection Q_i=P_(m-i) gives equal total mass. Set

B_i=sum_(h<=i)(P_h-Q_h),  A_i=P_i-B_i.

LR order implies stochastic order by summing cross-products. Hence 0<=B_i<=P_i by P<=lr Q<=lr xP. Reflection shows B_i=B_(m-1-i), A_i=A_(m-i). Their differences P_i-Q_i and Q_i-P_(i-1), respectively, are nonnegative up to their centers by the corresponding LR inequalities and reflections. Thus A,B are nonnegative symmetric unimodal with centers m/2 and (m-1)/2, and

P=A+B, Q=A+xB.                                             (8)

Products of nonnegative symmetric unimodal polynomials are symmetric unimodal about the sum of centers: decompose each as a nonnegative sum of centered consecutive-ones intervals and convolve those intervals.

## 3. Weighted positive classes

For a path, every closed-neighborhood constraint is an interval. Apply Section 2 to its two-color fiber to obtain coefficientwise LC. Independent products of such blocks have the same property by the symmetric-unimodal fiber product lemma.

If there is at most one active leg, choose a distinguished leg of length L (if all legs have length two choose any one). Take the path block (hub, its L vertices). All closed-neighborhood constraints except the hub's on this block are exactly no omitted triple and no terminal omitted pair. Every other length-two leg is its own block with the pair not both omitted, which also guarantees its inner vertex dominated. The remaining hub condition forbids omitting all marks: the first two vertices of the distinguished block (hub and first neighbor) and the first vertex of each short block. If a mark is common selected, the hub condition is automatic in the pair fiber; then the product lemma applies. Otherwise all marks are common omitted or differential, and global validity requires both colors among the differential marks.

Analyze the distinguished block. Let m be its differential count, and r=0,1,2 its number of differential marks.
- r=0: its entire local fiber polynomial S is symmetric unimodal and independent of the global condition.
- r=1: the mark is the first compressed differential position, so its all-blue/red polynomials P,Q have decomposition (8).
- r=2: both first physical positions are differential. Write P,Q for all-blue and all-red and M for the mixed-mark class. M is symmetric unimodal by interval switching (impose prefix red count exactly one). If the block length is two, the terminal pair forces mixed colors, so P=Q=0. Otherwise look at its third physical vertex. If common omitted, the first triple forces mixed marks, so again P=Q=0. If common selected, every constraint crossing the first two positions is automatic, leaving P=T,Q=x²T for a symmetric unimodal tail T. If differential, all-blue marks force the third red, and all-red force it blue (first triple). Every other crossing constraint is then automatic (the second and third colors differ). The residual tail from the third position has ordinary interval constraints and first-color polynomials P'=A+B,Q'=A+xB as in (8). Thus P=Q'=A+xB, Q=x²P'=x²A+x²B. This is a sum of matched components of the form (C,x^d C) with d=2 or 1, each C symmetric unimodal about (m-d)/2.

In all cases r>=1 the total local fiber S=P+Q+M (M=0 if r=1) is symmetric unimodal. The pair P,Q decomposes into matched components (C,x^d C), d in {0,1,2}, with the centers just stated (for r=1 use (8)).

Under the assumption no mark common selected, every short block either has its first vertex common omitted and the second common selected (no differential contribution), has one differential mark and the second common selected (free mark with all-blue/red polynomials 1,x), or has both positions differential (opposite colors forced, all-blue/red polynomials both x). Other patterns give an empty fiber. Let a count free marks and b count opposite-color blocks. Their total polynomial is (1+x)^a(2x)^b, all marks blue contributes x^b, all red x^(a+b).

If r=0 and there is at least one differential mark globally, the valid fiber is x^b S[2^b(1+x)^a-1-x^a]. The bracket is nonnegative symmetric unimodal: a=0 gives constant 2^b-2, a>=1 is a symmetric binomial row with its two endpoints decreased by one. If there are no differential marks globally, the fiber is empty. If r>=1, the valid fiber is

x^b [2^b(1+x)^a S-P-x^a Q].

Inside the bracket, split off (2^b-1)(1+x)^a S and (1+x)^a M. For each matched component of P,Q the remainder is

C[(1+x)^a(1+x^d)-1-x^(a+d)], d=0,1,2.

For d=0 the bracket is twice the binomial row with endpoints decreased by one (zero if a=0). For d=1 it is the binomial row of order a+1 with endpoints deleted. For d=2 it is zero when a=0, and otherwise (1+x)^(a-1)(1+x+x²+x³) with endpoints decreased by one. All are nonnegative symmetric unimodal. Every term has the same center (m+a)/2 before multiplication by x^b, hence the whole fiber is symmetric unimodal at half its differential count. This proves weighted LC for at most one active leg.

If exactly two active legs include a length-one leaf, take both active legs plus hub as a single path block. Its hub domination constraint is redundant given the leaf condition (if hub omitted the leaf must be selected), even with other length-two legs. The remaining length-two blocks have only their pair constraints. The entire omission family is therefore a product of the ordinary path family and length-two blocks, so weighted LC follows. The single-hub graph is immediate. This proves all positive cases of Theorem A.

## 4. All weighted obstructions, with explicit positive weights

If at least three active legs exist, choose three of them. Let D' consist of hub and their first vertices, and let I consist of the second vertices of the chosen legs of length >=3. All other vertices are common selected. After forcing I omitted and C=V(G) minus (I union D') selected, the legal omission subsets of D' are exactly the independent sets of the three-leaf star centered at the hub. Indeed each chosen length-one leaf's closed pair, or each chosen longer leg's first closed triple with its second vertex omitted, forbids hub and that first vertex both omitted. All other local constraints contain a common selected vertex, or are then automatic. The hub condition holds when hub omitted because all three spokes selected; otherwise hub itself selected.

If exactly two active legs both have length >=3 and there is at least one length-two leg, choose a short leg. Let I contain the first vertices of all legs except that short leg; let D' consist of hub, the two long second vertices, and the chosen short first vertex. C is all remaining vertices. The long first-vertex constraints forbid hub with each long second, and the hub condition forbids hub with the short first (all other neighbors forced omitted). All remaining constraints hold automatically, since long third vertices and short second vertices are selected. Again the residual omission family is precisely the three-leaf star independence family.

In either case, in the two-color fiber with I common omitted and D' differential, all three spokes must have the opposite color from hub. The only possible red ranks on D' are 1 and 3, with one coloring each. Thus the coefficient of product_(v in I)w_v² product_(v in D')w_v in R_(|I|+2)²-R_(|I|+1)R_(|I|+3) is -1.

This also gives actual positive real (indeed rational) weights violating LC. Set n=N+1, T=64*2^n, weights T on I, T^(-1) on C, 7 on hub, 1 on the three spokes. For rank |I|+j, dividing its coefficient by T^|I| gives b_j+epsilon_j where b_j are coefficients of (1+x)^3+7x=(1,10,3,1), and 0<=epsilon_j<=7*2^n/T=7/64: any additional state lacks an I vertex or uses a C vertex, losing at least one factor T, and has remaining weight at most 7. Hence determinant at j=2 is at most (3+7/64)^2-10<0. Uniformly rescaling weights by T gives positive integer weights and preserves the sign. This proves failure of numerical LC for every excluded spider and completes both equivalences.

## 5. Rank slack lower bound

Now all weights one. Use the established state formulas H_0=1,H_1=1+x,H_2=1+2x, H_L=H_(L-1)+xH_(L-2)+x²H_(L-3), K_1=1,J_1=0,K_L=H_(L-1)+xH_(L-2), J_L=xH_(L-2) for L>=2. U,K,V as in Theorem B. Let e_A(j)=(j+1)A_(j+1)/A_j for any downward-closed family A. Prior [Agent36 theorem](all-spider-entropy-agent36.md), Sections 2--5, proves: H/K products ULC of order N; K_L<=lr H_L<=lr xK_L; V LC and V<=lr K<=lr xV; adjacent extension drop 0<=e_A(j)-e_A(j+1)<=3 for H/K products at supported ranks; e_U(j)>=N-2j; and the entropy estimate q(c-h)^2<=82/(j-1)^2 when j>=2 and E>=j+1, for q,c,h below. These are mathematically reviewed prerequisites, not the previously proved unimodality conclusion. Agent41's [boundary suppression proof](many-active-spider-agent41.md), Section 4, gives K_j/U_j<=(21/22)^k for N>=64,j>=N/4.

New lemma: for every L>=1 and supported H_L rank j,

e_H(L,j) >= (deg H_L-j)^3/(4L²).                          (9)

The top case is zero; L=1 direct. For L>=2, let s=L-j be selected count, gap tuple has s cap-two gaps followed by one cap-one terminal gap, total j. Thus degree d=floor((2L+1)/3), and deficiency from capacity is 2s+1-j=3r+delta, r=d-j>=1, delta in {0,1,2}. Here s>=2. Conditional on the terminal deficiency t=0 or1, the s cap-two deficits are uniform among tuples of sum h=3r+delta-t>=3r-1. Let a,b,c count entries equal to 1,2,0. Then a+2b=h, and by the ordered-pair switch (1,1)<->(2,0),

E[a(a-1)]=E[b c]<=s E[b].

If h>=4, either E[b]>=h/4>=h²/(8s), or E[a]>h/2 and Jensen gives E[b]>=h²/(8s). Pointwise a+b-1>=h/2-1>=h/4. The probability that any fixed adjacent ordered pair of cap-two deficits has values (2,>=1) is E[b(a+b-1)]/[s(s-1)]>=h³/[32s²(s-1)]. Each of the first s-1 selected vertices is legally deletable when its two adjoining cap-two deficits sum to >=3. Therefore e_H>=h³/(32s²)>=r³/(4L²), since h>=2r. If h=2 then r=1,t=1; last selected vertex is deletable when last cap-two deficit is 2, of probability 1/[s+binom(s,2)]>=1/s². If h=3 then r=1; each of first s-1 selected vertices has a (2,1) deficit pair with probability 1/[s(s-1)+binom(s,3)], giving e_H>=6/[s(s+4)]>=1/s². Conditional bounds hold for every feasible t, proving (9).

Condition uniform rank-j U states on their individual leg ranks j_i. Let r_i=deg H_(L_i)-j_i, with sum D-j. Expected legal extension is additive, and convexity gives sum r_i³/L_i² >=(D-j)³/N² (Jensen with weights L_i/N). Hence

E_j >= (D-j)^3/(4N²).                                    (10)

In particular every supported adjacent U ratio U_(j+1)/U_j is at least 1/(4N³), and we may use the coarser 1/(8N³).

## 6. Mixed determinant at all ranks

For i=j+2<=D, j>=0, write E=e_U(j)>0, r_-=U_(i-1)/U_(i-2), r=U_i/U_(i-1), r_+=U_(i+1)/U_i (zero allowed), h=r/r_-, P=r_+/r_-. Thus 0<=P<=h<=1. If V_j=0 its later coefficients vanish and the pure U determinant suffices. Otherwise put q=V_j/U_j, c=e_V(j)/E in [0,1], by LR. LC of V gives V_i/U_i<=q c²/h. The mixed part is at least

U_i U_(i-1) q(2c-c²/h-P)
>= -U_i U_(i-1) q(c-h)²/h,

since h>=P. Relative to U_i² the negative loss is at most q(c-h)²/(h r). Pure V determinant is nonnegative. Pure U relative curvature by ULC is >=(N+1)/[(i+1)(N-i+1)] >=1/(i+1) and >=3/N for N>=4.

For i=1, R_0=1,R_1=N+1 and R_2<=binom(N+1,2), hence strict LC. For j<=N/4, h >= ((j+1)/(j+2))(1-3/E), r >=(N-2j-2)/(j+2). If j<=10, use q(c-h)²<=1. For N>=400, h >=377/(2*380), N-2j-2>=378, and (j+2)(j+3)<=156<h(N-2j-2). Thus loss less than 1/(i+1). For j>=11 use E>=N-2j>=N/2>=j+1, and Agent36 entropy estimate q(c-h)²<=82/(j-1)². Here h>=(12/13)(197/200), N-2j-2>=198, and 82(j+2)(j+3)/(j-1)² <=82*13*14/100 <(12/13)(197/200)*198. Again strict LC. This proves the early-rank statement without relying on an increase of R.

For j>=N/4, N>=400, no E>=j+1 assumption is required. In a chain of H-to-K restrictions write A=C+B, C the restricted product and B discarded. For a=K_j/U_j>0 put w=-log a. Each step has bad fraction p=B_j/A_j, and exact extension loss

e_A(j)-e_C(j)=(j+1)p(B_(j+1)/B_j-C_(j+1)/C_j)
<=p[6+2(e_C(j)+6)/(j-1)] <=13p.

The first inequality is from B<=lr x² C ([Agent41](complementary-many-leg-spider-agent41.md), Section 3.2) and adjacent extension drop <=3 from Agent36; if B_j=0 then B_(j+1)=0 because the support starts at 1 or 2 and j>=100. The last uses e_C<=E<=N-j<=3j and j>=100. Sum p<=-log a. The additional V restriction has loss <=3+E/(j+2)<=6 by K<=lr xV and adjacent K drop <=3. Hence E-e_V<=13w+6. Also E-(j+1)e_U(j+1)/(j+2)<=6. Because c,h in [0,1] and q<=a=e^-w,

q(c-h)² <= e^-w(13w+6)²/E² <160/E²,

the maximum being 26² exp(-20/13)<160 by differentiation (the first four positive Taylor terms of exp(20/13) suffice). If E>=5N^(2/3), then E>=40, h>=0.9 and r>=0.9E/N. Relative loss <200 N/E³ <=1.6/N <3/N, proving strict LC. From (10), D-j>=3N^(8/9) implies E>5N^(2/3). Any determinant at index D+1, if R supported there, has zero next coefficient (deg V<=D); hence no further obstruction. This proves the bulk theorem.

## 7. All-rank many-active theorem

For j>=N/4, Agent41's suppression gives V_j/U_j<=(21/22)^k. For a length-one leg the stronger conditional bad probability >=j/N follows for every downward-closed residual family: if W counts omissions excluding that leaf, then j W_j <= (N-j)W_(j-1), so the bad fraction W_(j-1)/(W_j+W_(j-1)) >= j/N; at each successive restriction the remaining universe only shrinks. Thus V_j/U_j<=exp(-a/4) if there are a leaves. Denote either upper bound by eta.

At any interior determinant index i>N/4+2 with i<=D, drop the nonnegative mixed term 2U_i V_(i-1); the negative part relative to U_i² is at most

(U_(i-1)/U_i) eta + (U_(i+1)/U_i)(U_(i-2)/U_i) eta
<= (8N³+256N^6) eta <=264 N^6 eta.

Here V_j<=eta U_j at the relevant indices, (10) gives reciprocal ratio <=8N³, and downward closure gives U_(i+1)/U_i<=N/(i+1)<=4 (zero beyond support). Pure V determinant nonnegative. If eta<=1/(88N^7), loss<=3/N, less than ULC curvature for N>=400. The early-rank theorem handles all other indices. This proves Theorem B.

## 8. Diagnostics and scope

[Exact weighted classification checker](../sims/spider-weighted-class16.py) enumerates legal omission sets directly from graph closed neighborhoods for every unordered leg partition N<=10. It checks every relevant monomial fiber and, for excluded types, the pinned star family and the explicit integer-rescaled positive weights. Local output: 138 spiders, 60 positive and 78 negative types, 941,858 fibers, 4,475,379 unordered configuration pairs. All assertions passed.

[Exact tail checker](../sims/spider-tail16.py), seed 161284, checks (9) through length 1000, 333,667 local slack rows; 150 heterogeneous random spiders of order up to about 1500, 69,827 product slack rows, 29,864 analytically certified determinant rows, all adjacent determinants nonnegative in this sample. The analytic proofs do not depend on these scans. No Lean certificate claimed.

Source status: Burcroff--O'Brien arXiv:2110.00709v1 and Discrete Mathematics 346 (2023), 113508 ask arbitrary-spider unimodality and short-spider mode adjacency, already separately internally verified. Wang's June 2026 preprint DOI 10.5281/zenodo.20513066 concerns short-legged unweighted LC. Du--Heilman--Panova arXiv:2605.02193 give non-LC trees, not a transfer to these spider classes. Scoped searches 2026-12-01 did not locate the exact weighted classification or the unweighted bulk/slack and logarithmic-active theorems; no comprehensive priority clearance. No additional original-problem count. The genuine residual of issue #1284 is the unweighted high-omission tail for sparse active counts, not a weighted counterexample.
