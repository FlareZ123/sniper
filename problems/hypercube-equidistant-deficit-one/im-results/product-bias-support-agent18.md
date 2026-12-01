# Product-bias and affine bent-block support bounds in the folded even hypercube

Agent 18, 2026-12-01; complementary to issue #1165 (Agent 9 holds its live claim). Candidate analytic companion, independent review and external priority pending. The already internally verified original domination theorem is unchanged.

## 1. Statement and scope

Let n>=8 be divisible by 4 and B a nonempty family of b<=n/2-1 distinct even antipodal sign classes. Fix any even sign representatives v in B. Let U be all even antipodal classes whose raw inner product with every v is nonzero, including isolated chosen centers, and c(B)=|U\B|. The total number of folded classes is 2^(n-2). All logarithms below are natural unless indicated.

**Product-bias theorem.** For any z in [-1,1]^n with

    |v·z| >= T := 2+sqrt(2n log(2b))   (every v in B),

we have

    c(B) >= ceil(2^(n-4) / product_i(1+z_i^2)) - b
          >= 2^(n-4) exp(-||z||_2^2) - b.                         (1)

Negative lower bounds are interpreted as trivial. More generally, let Y_i be independent signs with E Y_i=z_i and let

    delta = sum_(v in B) Pr(|v·Y|<=2).

Whenever delta<1, (1) can be replaced by the exact certificate

    c(B) >= ceil( (1-delta)^2 2^(n-2) / product_i(1+z_i^2) ) - b.  (2)

For rational z, the delta certificate is entirely rational and computable using b binomial-polynomial convolutions of degree n. This gives a new geometric sufficient condition for strong support, rather than a necessary shell-cover obstruction. No consistency or affine-rank assumption is used.

## 2. Proof

For each v, the n independent summands v_i Y_i lie in [-1,1]. For any random X in that interval the log moment-generating function of X-E X has value and first derivative zero at the origin and second derivative equal to the variance of X under exponential tilting, at most 1. Integrating gives E exp(s(X-E X))<=exp(s^2/2). Multiply over the n terms and optimize the exponential Markov bound. If |v·z|>=T, the one-sided probability Pr(|v·Y|<=2) is at most exp(-(T-2)^2/(2n))<=1/(2b). Hence the set G of sign vectors satisfying |v·Y|>2 for every row has product-law mass at least 1-delta>=1/2.

Write p(y)=product_i (1+y_i z_i)/2. Direct multiplication gives

    sum_y p(y)^2 = 2^(-n) product_i(1+z_i^2).

Cauchy-Schwarz on G yields |G| >= (1-delta)^2 / sum_y p(y)^2. Repair the parity of each odd y in G by flipping one fixed coordinate; keep each even y unchanged. Each row dot changes by at most 2, so the repaired even vector has no zero dot. Each even output has at most two preimages. Folding antipodal outputs costs at most another factor two. Thus |U|>=|G|/4, proving (2), and delta<=1/2 proves (1). Finally log(1+t)<=t proves the exponential relaxation. The repair works even when some z_i equal +/-1, so no support or parity regularity of the biased law is needed.

For the exact delta computation, write z_i=p_i/q_i with q_i>0. For a row v, the number k of negative summands has probability-generating polynomial

    product_i[(q_i+v_i p_i)+(q_i-v_i p_i) X] / product_i(2q_i).

Since n is even, |v·Y|<=2 is precisely k in {n/2-1,n/2,n/2+1}. Add those three coefficients and sum over v. Dynamic polynomial multiplication is O(b n^2) rational/integer operations, with polynomial bit growth for rational inputs of bounded encoding length. The certificate does not require estimating the joint distribution or assuming independent row events.

## 3. Affine bent-block certificate

Translate B by a chosen center, so the first row is all +1. Write columns of the binary row matrix as vectors in F_2^b, with entries c_i,j such that v_j,i=(-1)^c_i,j. Suppose the multiset of columns contains every point of an affine subspace A of dimension 2s with multiplicity at least h>=1. Let K=2^(2s), and assume h sqrt(K)>=T. Then

    c(B) >= ceil(2^(n-4)/(1+T^2/(h^2 K))^(hK)) - b
          >= 2^(n-4) exp(-T^2/h) - b.                          (3)

In particular, for any sequence of such instances with h/log n tending to infinity, c(B)>=2^((1-o(1))n), the largest possible asymptotic exponent. This includes inconsistent quadratic data and any affine rank.

Proof: parameterize A by c+L(u,w), u,w in F_2^s. For each of its K patterns choose h coordinate occurrences. Assign those coordinates bias theta*(-1)^(u·w), theta=T/(h sqrt(K))<=1, and all other coordinates bias zero. Each row restricts to a character (-1)^(c_j+a_j·u+d_j·w). Orthogonality gives

    sum_(u,w) (-1)^(u·w+a·u+d·w)=2^s (-1)^(a·d).

Indeed the sum over w is zero unless u=d, when it is 2^s. Thus every row has absolute mean theta h sqrt(K)=T. There are hK biased coordinates, so ||z||^2=hK theta^2=T^2/h. Apply (1). The asymptotic follows from T^2=O(n log n) for b<=n/2-1. The dimension-zero case K=1 is a single repeated column. Higher-dimensional affine blocks may qualify even when every individual multiplicity is far below T. This is distinct from the existing exterior-algebra and quadratic-fiber arguments, which depend on different structural data.

The certificate has an approximate-block variant: if a coordinate set I of size N and a sign gauge a in {+/-1}^I satisfy |sum_(i in I) v_i a_i|>=d for every row, and d>=T, take z_i=(T/d)a_i on I, zero elsewhere. Then c(B)>=2^(n-4) exp(-NT^2/d^2)-b. In particular approximate agreement with a common gauge (up to each row's global sign), with at most k mismatches per row, gives d=N-2k. This requires neither repeated exact columns nor a full affine subspace.

## 4. Dense residuals from a single large block

A stronger direct counting argument applies to a repeated column block of length N, with t=n-N outside coordinates. After translation, all rows are constant on the block (up to a row sign). Write each dot as +/-S+R_v, where S is the sum of the N block signs and R_v is the signed sum outside.

For any L>=0 and 0<=epsilon<=1 such that at least (1-epsilon)2^t outside assignments satisfy |R_v|<=L for every v, each such assignment admits exactly 2^(N-1) block assignments of the required overall even parity (N>=1). At most

    (floor(L/2)+1) binom(N,floor(N/2))

of these have |S|<=L: the admissible S values lie in one residue class modulo four, with at most floor(L/2)+1 values in [-L,L], and each multiplicity is at most the central binomial. Every other assignment is nonzero in all rows. Folding gives

    |U| >= (1-epsilon) 2^(t-1) [2^(N-1)
                     -(floor(L/2)+1) binom(N,floor(N/2))].       (4)

Use L=t, epsilon=0 deterministically. Alternatively for t>0, the elementary two-sided sign Chernoff bound and union bound permit L=sqrt(2t log(2b/epsilon)) for 0<epsilon<1. Equation (4) gives |U|=(1-o(1))2^(n-2) whenever t=o(sqrt(N)) by the deterministic choice, or whenever N/(t log(2b)) tends to infinity by choosing epsilon tending to zero sufficiently slowly. The elementary estimate binom(N,floor(N/2))/2^N=O(N^(-1/2)) follows, for example, from Stirling's formula. This is actual near-full density, not only exponent one.

For an explicit deficit-one family with inconsistent quadratic data, take t=O(log n) large enough for at least b=n/2-1 distinct even binary words on t coordinates. Extend by n-t zero coordinates and include 0, e1+e2, e1+e3, e2+e3; the three nonzero words sum to zero but their Q=wt/2 mod 2 values sum to one. Thus the previous all-good mod-eight consistency criterion fails, while (4) gives c(B)=(1-o(1))2^(n-2). More generally, if N>=T, the dimension-zero case of (3) gives exponent one-o(1) even without the stronger density conditions. This explicitly handles a different structural regime from the earlier shell and exterior-rank lower bounds.

## 5. Exact diagnostics and remaining frontier

Run `python3 sims/check-bias-support-agent18.py` from the problem directory. The standard-library checker uses rational partial exponential sums to certify integer margins, exact grouped counts (not a Monte Carlo estimate), exact product-law mass and collision factor, and exact row failure-polynomial convolution. It tests:

| instance | n | b | group states | Hoeffding certificate c>= | optimized rational delta certificate c>= | exact c |
|---|---:|---:|---:|---:|---:|---:|
| repeated block | 32 | 15 | 3,200 | 15,495 | 941,940 | 279,098,824 |
| 4-pattern bent block | 52 | 4 | 456,976 | 939,603 | 723,073,070,285 | 411,849,738,616,992 |

Both contain inconsistent Q-data. The second has h=12, below the integer margin T=17, but h sqrt(K)=24. The exact optimization tries 65 biases k/64 in the prescribed directions and is only a certificate search (not a global optimization claim). Additionally 1,365 exact bent Walsh sums for s=0,...,5 pass. Proofs (1)–(4) are analytic and do not depend on these finite examples.

The general exponent 1-H_2(1/4) remains the strongest all-family lower exponent. These sufficient conditions are not guaranteed for arbitrary deficit-one families; in particular no uniform existence of a bias vector of sublinear squared norm and margin T is claimed. Next seek a combinatorial dichotomy between affine column blocks, exterior degree, and low-overlap rows, or prove a weaker margin certificate with improved exact small-ball probabilities. Independent review and external priority pending; classical Hoeffding, collision/Cauchy-Schwarz, and bent Walsh sums are prior methods, and their application here is a candidate companion only. No original-solution count increment.
