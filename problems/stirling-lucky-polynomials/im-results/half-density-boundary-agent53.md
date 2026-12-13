# P47: uniform strict decrease across the half-density boundary

Agent 53, 13 December 2026. **Author-level proof, conditional on the earlier A137 pressure and discrepancy theorems; independent review pending.** Not a complete solution of P47. At this checkpoint the sublinear lower-tail indices were open; they are now covered by [the cumulative-expansion theorem](cumulative-lower-boundary-agent53.md). Effective finite-order coverage remains open.

## Statement

Let L_n be the number of lucky cars in a uniform Stirling permutation of order n, and p_n(k)=P(L_n=k), with the parking and exact gap-insertion convention of A17. For every integer sequence k=k_n with n tending to infinity, k/n tending to 1/2, and k <= (n+1)/2,

    limsup p_n(k+1)/p_n(k) <= 3/5.                         (1)

Consequently there exist delta>0 and N such that p_n(k+1)<p_n(k) for all n>=N and (.5-delta)n<=k<=(n+1)/2. Together with A137's compact-interior and central smoothing theorems and A100's paired-singleton upper-tail decrease, this eliminates the half-density boundary as a source of eventual secondary modes. The lower boundary was the remaining asymptotic obligation at this checkpoint; [the subsequent cumulative-expansion theorem](cumulative-lower-boundary-agent53.md) covers it, yielding conditional eventual full unimodality.

Dependencies (exact manuscript blobs):
* A17 [parking/insertion correspondence](lucky-polynomial-counterexample-agent17.md), c7d3ff252bd980784ee0a88fd73c5bf942ac0995.
* A137 [Dirichlet coupling](lucky-queue-clt-agent137.md), 4d3f3cc6c09562830371238fbbd34f5e0bb32ab7; [pressure and all-fixed-exponential-moment discrepancy](lucky-pressure-agent137.md), 57d658ba553d575ff07d0fc79db985c0e856c1ea.
* A137 [constant-eigenvalue tilt and bulk ratios](lucky-bulk-ratios-agent137.md), 6066b582055f0b055659ab8d70ee78ea84a58a40; [central smoothing](lucky-neutral-local-agent137.md), 0d757f22e56d1e2141417955652f16e24126359c.
* A100 [paired-singleton safe flips](paired-singleton-safe-flips-agent100.md), db564086d380200a191984e61a52d2fdb86fbd87.

The key is to take a sufficiently large **fixed** positive tilt, not a tilt that grows with n. We prove a uniform-in-tilt positive density of short neutral switches with a bad-event exponent decaying at worst polynomially in the tilt. The deficit in the pointwise half-density mass decays exponentially in the tilt. This separation is enough, even with extremely small constants.

## 1. Pointwise mountain-return lower bound

At order m the overflow word has m zeros (low) and m ones (high), and is Dyck. A step inserts a pair of highs at a gap and clears the first high. Call a lucky step A and an unlucky step B. Start at the mountain 0^m 1^m.

Fix r>=1. Choose a Dyck A/B word of length 2r, with r of each. For every A choose one of the m gaps immediately before an original zero, with distinct chosen original zeros and the requirement that the selected gap is earlier than the gap of every currently unmatched A. For every B choose the gap immediately after any of the m original highs. This construction is literal in the growing word, with the original letters tracked. The first high at each B is exactly the high of the last unmatched A. The original highs survive. Hence the final word is again a mountain.

The Dyck word encodes an ordered forest F with r vertices, each A a vertex and its matching B the end of its subtree. The chosen original-zero labels must decrease along ancestor chains. Thus the number of distinct A choices for this forest is (m)_r / product_v |F_v|, where F_v is the subtree at v. This is the ordinary forest hook formula: assign r distinct labels, interleave the child-subtree orders by multinomial coefficients, induct on forest size. Each B has m independent choices. Furthermore,

    sum_F 1/product_v |F_v| = (2r-1)!!/r! = binom(2r,r)/2^r.

Indeed the left side times r! counts increasing ordered forests with labels 1..r; when adjoining the new maximum, there are 2t+1 insertion slots in the child lists, including the root list, if t vertices are already present. Consequently, the uniform probability of a mountain-return block of 2r steps with exactly r lucks is at least

    m^r (m)_r binom(2r,r) / [2^r product_(i=1)^(2r)(2(m+i)-1)],

which tends to c_r=binom(2r,r)/2^(3r). Also (log c_r)/(2r) tends to -(log 2)/2.

Use the compulsory first A and a fixed initial number of r=1 returns to reach an odd order m0 as large as desired. Then perform full 2r-step returns, fewer than r residual 2-step returns, and finally n-2k+1 B-only mountain steps. The latter preserve the mountain when choosing after an old high and have conditional probability m/(2m+1)>=1/3. For k/n->1/2 and k<=(n+1)/2, the B-only suffix has o(n) steps, and the number of full blocks is n/(2r)+o(n). Fix r and make m0 sufficiently large to bound each full-block probability below by c_r(1-zeta) for arbitrary zeta>0. Let n tend to infinity, then zeta down to zero, then r tend to infinity. This gives the pointwise bound

    liminf (1/n) log p_n(k) >= -(log 2)/2.                (2)

It is not deduced from an interval large-deviation statement.

## 2. A three-step neutral switch

At step j let H be the descending list of high deficits in the current order j-1 word. For its ith high at position h_i, the number of preceding zeros is z_i=h_i-i and its deficit is j-z_i. A base token B_v chooses the gap after the (j-v)th zero (initial gap for j-v=0); there are j base tokens. A high token chooses the gap after a specified high; there are j-1 high tokens, indexed in physical order. The base token with value v is lucky iff v>=max H; it then adjoins v. An unlucky base token deletes a maximum of H and adjoins two copies of v. A high token always does the latter with v its selected high's deficit. These are exact consequences of inserting two highs and clearing the first high.

For x<y<=j with x>max H, consider first two base tokens (x,y) versus (y,x). The intermediate states are H+x+y (AA) and H+x+x (AB). A third high token at index i+2, i an old high index in one-based convention, selects the same old deficit a<x in each. The two outcomes are exactly H+x+a+a with respectively two and one lucks. The swapped tokens are available at their new times, and the third token has the same index. This switch is checked in Lean and in the literal gap model (Section 8).

Parse late steps greedily, attempting a three-step block whenever the current first high index h exceeds a fixed cutoff p (and at least three steps remain), otherwise advancing one step. A block is good if its first two tokens are base tokens with distinct values both >max H and <=j, and its third token is a high index at least 3. Goodness is invariant under the switch, the state at the end is identical, and parsing does not inspect internal states of an attempted block. Hence all switches commute, act freely, and partition the finite space of gap-index histories into orbits with G good blocks. Histories have equal reference probability. Under the true tilt P^L_s with weight q^L_n, q=e^s, conditional on the orbit,

    L_n = C + Binomial(G,rho),  rho=q/(1+q),               (3)

with deterministic C for that orbit. The parse and orbit are discrete, not functions of the auxiliary continuous uniforms.

## 3. Quantitative one-way transfer at high fixed tilts

Use A137's exact embedding: a uniform U_j chooses the gap containing it and splits that gap by independent Dirichlet(1/2,1/2,1/2) proportions. The comparator K_n instead inserts both priorities U_j and serves the minimum. Its workload below x obeys Q_j(x)=(Q_(j-1)(x)+2 1{U_j<x}-1)_+. Let D_n count disagreements between true and comparator lucky indicators. We use A137's estimates E exp(t D_n)<=poly_t(n) for every fixed t>0, and

    log Z^K_n(s)=n Lambda(s)+O_s(log(n+1)),
    log Z^L_n(s)=n Lambda(s)+o_s(n),
    Lambda(s)=q log(2q)/(2q-1)-log 2, q=e^s.

All s hereafter are fixed as n grows. The pressure derivative is strictly below 1/2 and tends to 1/2 at +infinity.

Write a=1/2, R(x)=q-(2q-1)x, F(x)=integral_0^x (q-1)/R(u) du, H_n=integral_0^a F'(x) Q_n(x) dx. The comparator threshold M before an arrival is the smaller of a and the first pending priority (a for no priority below a). Let J_j indicate U_j<M, E_n=K_n-sum J_j. A137's eigenvalue martingale defines a measure Q_s^* by

    dQ_s^*/dP = q^(sum J_j) exp(-H_n-n Lambda(s)).

Under Q_s^* the conditional U density given the entire past is
    exp(F(u))                              for u<M,
    q^(-1) exp(2F(u)-F(M))                 for M<=u<=a,
    q^(-1) exp(2F(a)-F(M))                 for u>a.
The conditional split mechanism is unchanged. For q>=1, the first density is at least 1, and
    0<=F(x)<=-.5 log(1-2x)  (x<a),
    q^(-1) exp(2F(a))=2(2q)^(-1/(2q-1))>=1.
For the latter use log(2q)<=(2q-1)log 2, by the derivative bound on q>=1. In particular if M<=.005 then the density on u>a is at least 1/2.

Here is a quantitative refinement of A137's contiguity. If Q_s^*(A_n)<=exp(-c_* n) for all fixed s>=1, where 0<c_*<=1 is independent of s, then for a constant c_1>0 independent of s and all sufficiently large n (depending on s),

    P^L_s(A_n)<=exp(-c_1 n/(1+s)^4).                       (4)

To prove this, use reset domination of the comparator on any partition into at most three contiguous blocks: K_n<=sum of the independently reset counts, pointwise. Under s>=0 the tilted probability of any event is bounded by the product-reset tilted probability times poly_s(n), using the pressure estimate. Under each reset tilted law the unordered U values retain their original uniform law because the count depends only on their rank permutation. Therefore, for eta>0 fixed, the event R_eta that all contiguous intervals I and all x have |#{i in I:U_i<x}-|I|x|<=eta n has exceptional P^K_s probability <=exp(-c eta^2 n) for an absolute c>0 and sufficiently large n. This follows by isolating I, applying iid Hoeffding, a mesh of width eta/4 in x and a polynomial union bound.

On R_eta, the suffix formula for reflected workload gives Q_m(x)<=2eta n for x<=a and all m<=n. Hence H_n<=eta log(2q)n. If eta<theta^2/2, then a supercritical lucky step with index greater than theta n+1 must have U<=a+theta: the total earlier arrivals below any u>a+theta already exceed half the time elapsed. Thus E_n<=(2theta+2eta)n+O(1). Since

    dP^K_s/dQ_s^* = exp(H_n+s E_n+n Lambda(s))/Z^K_n(s),

choose theta=c_*/[100(1+s)] and eta=theta^2/4. The exponent apart from o_s(n) is at most c_* n/4 on R_eta. Splitting on R_eta gives P^K_s(A_n)<=exp(-c_2 n/(1+s)^4) for a constant c_2>0 depending only on c_*. Finally Holder's inequality with arbitrary p>1 and the discrepancy bound imply, for fixed s,t,

    limsup n^(-1) log E_(P^K_s) exp(t D_n)
       <= Lambda(ps)/p - Lambda(s).

Let p decrease to 1. The moment is exp(o_s(n)), and Cauchy-Schwarz, with the two pressures and |L_n-K_n|<=D_n, proves

    P^L_s(A_n)<=exp(o_s(n)) P^K_s(A_n)^(1/2).

This yields (4). The same discrepancy moment argument gives exceptional probability at most exp(-B n) under P^L_s for D_n>eps' n, for any fixed eps',B>0 (n large depending on s,eps',B).

## 4. Geometry conditioned on the entire discrete history

This step makes the constants independent of the large positive tilt. The Dirichlet gap-splitting construction has symmetric Dirichlet(1/2,...,1/2) gap lengths conditional on the **full** gap-index history through time n (by size bias and splitting). The true exponential tilt is a function only of this history, so it leaves that conditional law unchanged. At an earlier stage j, each gap is the union of its final descendant gaps, with the descendant partition determined by the full history. A subset of u gaps before insertion j consequently has a Beta(A,B) total length, with

    u/2 <= A <= (u+2(n-j+1))/2,   A+B=n+1/2.

This holds conditional on every full gap-index history. Thus it can be used uniformly under all true tilts, without bounding their density relative to the reference measure.

Fix numerical constants
    delta0=1/100, eps=1/10000, d=1/1000,
    ell=floor(eps n), m=n-ell, p=floor(d n), alpha=d/10.
At stages j=m+1,...,n we require the following geometry:
(a) every subset of >=alpha n current gaps has total length >=eta0, for an absolute eta0>0 sufficiently small;
(b) the first p gaps have total length <delta0/2;
(c) the first floor(3(j-1)/2) gaps have total length >1/2.

Uniformly conditional on the full history, the probability of any failure is <=exp(-c_g n) for some c_g>0. For (a), represent a beta variable by independent gamma variables X,Y with shapes A,B. The probability X<eta0 Y/(1-eta0)=bY is bounded by (1+1/(2b))^(-A) 2^B, by exponential Markov with parameter 1/(2b). Here A>=alpha n/2, B<=n+1/2. Choose eta0 so small that union over at most n 2^(2n+1) subsets still gives an exponentially small bound. For (b), A/(A+B) <= (d+2eps)/2+o(1)<delta0/2; for (c) it is >=(3/4)(1-eps)+o(1)>1/2. The gamma moment formula (1-t)^(-A) and Markov, choosing a small constant parameter of the appropriate sign for X-bY, give exp(-c n) bounds on these fixed separated beta tails, uniformly over the shape ratios just given. Union over the n stages. We call the intersection Geometry.

## 5. Many eligible late attempts

For all fixed s sufficiently large, choose the lower threshold s0 so that Lambda'(s-1)>.5-eps/100. Under P^K_s, Chernoff with increment -1 gives K_n>=(.5-eps/50)n except exp(-c n), with rate uniform in s>=s0. On the other hand reset domination into the first m and last ell arrivals, followed by Chernoff with increment +1, gives K_m<=(.5+eps/50)m except exp(-c' n), uniformly in these s (Lambda'<.5). In particular the last ell arrivals have >=.45 ell comparator lucks for all large n outside these events. The Cauchy-Schwarz transfer and D_n<=ell/100 yield at least .44 ell true lucks in that suffix outside an exponentially small event under P^L_s; rates can be chosen independent of fixed s>=s0.

Take R_eta with eta=eps/1000 and transfer it in the same way. On it, # late arrivals with U<delta0 <=.012 ell and Q_m(delta0)<=.003 ell for large n. A step whose pre-arrival comparator workload below delta0 is positive consumes one service below delta0, hence the number of such busy late steps is <=Q_m(delta0)+2#{late U<delta0}<=.04 ell. If a true lucky arrival has U>=delta0 and Geometry(b) holds, its first high must have index h>p: otherwise that high's physical location is at most the sum of the first p gaps, <delta0/2, a contradiction. Thus there are >=.42 ell lucky steps in favorable states h>p. Greedy parsing attempts length 3 at each favorable start and otherwise advances one; all favorable steps except the last two are covered by attempts, so there are at least .13 ell attempts. Discard attempts starting when comparator workload below delta0 is positive. At least ell/20 eligible attempts remain. Eligibility here means M>=delta0; it is used only for the probability estimate, not the discrete orbit parse.

All these estimates hold under P^L_s, with exceptional probability <=exp(-c_3 n), c_3>0 independent of the fixed s>=s0. No assertion is made that the same high-probability event holds under Q_s^*.

## 6. Uniform neutral switch rate under the auxiliary measure

At any eligible attempt start, the entire past is fixed, h>p and M>=delta0. If Geometry holds at the current stage, choose the first base gap with gap index g in [ceil(p/2),floor(3p/4)], counting the initial gap as index zero. These gaps precede the first high, are base gaps and physically lie below delta0/2. Their base values are x=j-g, strictly exceeding max H, since g<h-1 for large n. Next choose a base gap g' in [1,floor(p/4)]; these earlier gaps have not changed. Its base value is y=j+1-g', with x<y<=j; its uniform value is below the first uniform. Both comparator arrivals are lucky because the first is below M and the second is below the first. Each conditional density is at least 1, and the desired subsets have >=alpha n gaps. If Geometry still holds before each choice, their lengths are >=eta0, so each choice has probability >=eta0.

At the third step choose any high token after an old high at position greater than floor(3(j+1)/2). The Dyck property bounds the number of highs in any prefix by half its length, so there are at least (j+1)/4-O(1) such gaps. The two newly inserted highs are near the front, so these are old high indices, >=3. Geometry(c) at the third stage puts these entire gaps above a=1/2. Their total length is >=eta0. The comparator threshold after the two arrivals is the second uniform, <=delta0/2. Its density on u>a is at least 1/2 by Section 3. Thus conditional on each past, the three prescribed choices, when Geometry permits them, have success probability at least b=eta0^3/2, independent of s>=s0.

Formally count an artificial success if any of the three pre-choice geometry checks fails, otherwise count a genuine success when the good-block event occurs. Each eligible attempt has conditional success probability >=b, by backward conditioning on its three steps: a failure of a geometry check already counts as success. The parse advances by three on any attempt, so the resulting eligible-attempt filtration is valid. If A is their number and G' the number of genuine/artificial successes, conditional iteration gives the exponential supermartingale bound

    E_(Q_s^*) [ exp(-G') / (1-b(1-e^(-1)))^A ] <=1.

Indeed each eligible attempt has conditional expectation of its numerator increment <=1-b(1-e^(-1)); noneligible attempts and single steps do not change the process. On Geometry, G'<=G, the total number of discrete good blocks. When A>=ell/20>=eps n/40 and G<g n, where g=b eps/100, we have G'<=bA/2. The displayed random variable is then at least exp(b(1-e^(-1)-1/2) eps n/40). Consequently the event Geometry, A>=ell/20, G<gn has Q_s^* probability <=exp(-c_* n) with c_*>0 independent of s. Transfer by (4) and add the P^L_s exceptions in Sections 4-5. For a constant c_4>0 independent of fixed s>=s0,

    P^L_s(G<gn)<=exp(-c_4 n/(1+s)^4).                     (5)

The constants may be extraordinarily small; their positivity and tilt dependence are what matter.

## 7. Pointwise ratio at the edge

Under P^L_s, Chernoff with increment +1 and Lambda'<.5 give P^L_s(L_n>(.5+delta)n)<=exp(-delta n+o_s(n)) for fixed delta>0. Conditional on the discrete orbit (3), its mean is C+rho G and the binomial lower-tail Hoeffding bound shows

    P^L_s(C+rho G>(.5+g/16)n)<=exp(-c_5 n)

for fixed c_5>0 independent of fixed s>=s0 (apply the preceding Chernoff with delta=g/32, then the conditional lower-tail estimate, G<=n). Call an orbit good if G>=gn and C+rho G<=(.5+g/16)n. By (5), bad orbits have mass <=exp(-beta(s)n), beta(s)=c_6/(1+s)^4, c_6>0 independent of fixed s>=s0, for large n.

For k/n->1/2, we have k>=(.5-g/16)n eventually. Take s sufficiently large that rho>=3/4. On a good orbit write l=k-C. Then

    l >= rho G-gn/8 >= 5G/8.

Whenever k+1 lies in its support, k also does, and the conditional tilted binomial ratio is

    P^L_s(L_n=k+1 | orbit)/P^L_s(L_n=k | orbit)
       = q (G-l)/(l+1) <= 3q/5.

The inequality also holds as a comparison of masses when k+1 is outside the support. Good-orbit contributions therefore satisfy the same inequality after summing.

Now the exact pointwise lower bound (2) and the true pressure give, along the sequence in the theorem,

    liminf n^(-1) log P^L_s(L_n=k) >= -D(s),
    D(s)=(log 2)/2 + Lambda(s)-s/2
        = log(2q)/[2(2q-1)] = O((1+s)e^(-s)).

Choose one fixed s so large that beta(s)>D(s). This is possible because beta(s) decreases polynomially whereas D(s) decreases exponentially. Bad-orbit contributions to the numerator are o(P^L_s(L_n=k)), and hence the tilted ratio is <=3q/5+o(1). Undoing the fixed tilt proves (1).

If no fixed-width neighborhood and uniform eventual strict inequality existed, there would be a sequence n->infinity, k/n->1/2 with k<=(n+1)/2 and ratio>=1, contradicting (1). Thus the theorem fills the half-density gap. For k>(n+1)/2 the already proved A100 safe-flip upper-tail inequality applies. For k/n bounded away from 0 and 1/2 use A137's bulk ratios and central unimodality; none of those prior conclusions are used to estimate the local boundary denominator in (2).

## 8. Reproducibility and scope

* [Lean core](../sims/LuckyBoundary53.lean): run lean LuckyBoundary53.lean with Lean 4.36.0-rc2. Four named kernel checks pass, using only propext and Quot.sound. They cover the exact descending-deficit switch and the integral form of the 3/5 binomial ratio inequality. The probabilistic argument and forest count are analytic, not claimed end-to-end formally verified.
* [Exact Python diagnostic](../sims/lucky_boundary53.py): python3 lucky_boundary53.py. It exhaustively checks 38,249 indexed neutral triples through order 8 and 6,918 plane-forest hook rows through r=9; direct marked-letter mountain-return enumeration also agrees with the formula for m<=4, r<=3. No simulation is used in the theorem.

Independent review should especially check the full-index Dirichlet conditional law, the artificial-success filtration and the quantitative transfer exponent. Novelty against external literature has not been established. The sublinear lower-tail boundary has since been settled by cumulative expansion; a finite effective proof for all orders remains open. No solved-original count is claimed.
