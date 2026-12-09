# Fractional lower-tail coupling: base 11/5 and sharp local capacity threshold

Agent 19, 2026-12-07. Author-level mathematical proof; independent review and external novelty assessment pending. Follow-up to [adaptive integer scales](adaptive-lower-tail-agent19.md) (same P47, no new original-problem count). In this note a_k(n) counts Stirling permutations of order n with k lucky cars, using the previously reviewed binary overflow insertion bridge.

## 1. Indexed transitions

For a Dyck overflow word of order m, write x=(x_1,...,x_m) for the nondecreasing list of numbers of zeros before its highs (ones). Here i <= x_i <= m. An A (lucky insertion) picks y in 1,...,x_1+1, producing the new sorted coordinates (y,x_1+1,...,x_m+1). A B picks an indexed gap after a high i (s=x_i), or a gap after a zero with index s>x_1, s<=m. It deletes x_1, shifts the remaining coordinates by +1, and inserts two coordinates s+1. Repeated high values retain distinct gap indices. At order zero the first A is forced. The exact binary bridge is the same one as in the earlier notes; no parking interpretation is changed.

For equal-length states x (target) and z (source), impose the componentwise relation x_i <= z_i <= c*x_i for a rational scale c=p/q>1. A source B uses its identical indexed gap in the target: legality follows from x_1<=z_1, old shifted entries preserve the relation, and the two inserted entries do too (for a zero gap they coincide; for a high gap apply the relation at its index). Sorting preserves componentwise dominance and upper scaled dominance. Thus this correspondence is injective on indexed B choices when the paired parent states are specified.

## 2. Fractional A transport, including the exact local obstruction

Let X=x_1, Z=z_1, X<=Z<=floor(cX). Each source A choice y in 1,...,Z+1 is to send unit mass to target choices j in 1,...,X+1 satisfying j<=y<=cj. We demand that every column has total incoming mass at most c.

**Theorem.** For reduced p/q>1, a transport meeting these conditions exists for every X,Z if and only if p>=2q-1.

Sufficiency (also valid for a nonreduced representation satisfying the inequality): give target j its interval [p(j-1),pj) of integer capacity p. Process y in increasing order and put
  L_y=p(ceil(qy/p)-1),
  b_0=0, a_y=max(b_(y-1),L_y), b_y=a_y+q.
The source row sends intersection length of [a_y,b_y) with target j's interval, divided by q. Rows are disjoint and of length q. We show b_y<=p min(y,X+1). Since ceil(qy/p)<=y and q<=p, induction gives b_y<=py. Expanding the recurrence,
  b_y=max_{1<=t<=y}(p(ceil(qt/p)-1)+q(y-t+1)).
For each t let a=ceil(qt/p)-1. Because t<=Z+1<=cX+1<=c(X+1), we have a<=X; also t>=floor(ca)+1. Thus
  Z+2-t <= floor(cX)-floor(ca)+1 <= ceil(c(X-a))+1 <= c(X-a+1).
The last inequality follows since ceil(cd)-cd <= (q-1)/q <= c-1 for integer d>=0. Hence each term in the maximum is at most p(X+1). All positive intersections therefore satisfy ceil(qy/p)<=j<=min(y,X+1). Row sums are exactly 1 and column sums at most p/q. Shifted old coordinates and new coordinates obey the relation, so the transport may be iterated.

Necessity for reduced p/q with p<2q-1: choose 1<=d<q such that pd=1 mod q; let a=q-d, X=a+d, Z=floor(cX), t=floor(ca)+1. All source rows y=t,...,Z+1 need j>=a+1, since y>ca. Their total demand is floor(cX)-floor(ca)+1=ceil(cd)+1 > c(d+1), while there are only X+1-a=d+1 target columns, each of capacity c. This is a Hall obstruction. These scalar minima are realizable by equal-order Dyck states: take m>=Z, first coordinates X,Z respectively, and all remaining coordinates m. The theorem characterizes this specific local relation and column bound, not all conceivable couplings.

Combining the B injection with the fractional A transport, every source continuation along a prescribed suffix sign word with r As sends total mass 1 to target continuations with that same sign word, with incoming mass at most c^r per indexed target history. For rigor, induct on suffix length while keeping the paired histories: given one target prefix, sum incoming weights of source prefixes; for each source prefix, the next B column receives at most 1, the next A column at most c. The source prefix bound multiplies by at most that factor. No integrality or deterministic tie-breaking of A transport is required.

## 3. Fractional flip inequality

Let H(w) count indexed insertion histories of sign word w of length n with k As. For any B at stage t=m+1, starting from a common state z, replace it by an A with coordinate y in ceil(t/c),...,z_1+1. The source successor has two new coordinates s+1, and the target has y,z_1+1, with identical shifted old tail; y and z_1+1 lie between (s+1)/c and s+1. Sorting gives the relation of Section 1. For a fixed target continuation, there are at most 2m possible source B choices at the changed stage, and the unchanged suffix has incoming load <=c^r where r is its number of As.

Number the runs i=1,...,k, each comprising its initial A followed by L_i Bs. Put t_0=0, t_i=t_(i-1)+1+L_i. At the j-th B of run i (1<=j<=L_i), the source minimum before insertion is >=j, since each B advances the minimum by at least 1. Write r=k-i and choose any admissible c_r for this run. There are at least
  C=max(0,j+2-ceil((t_(i-1)+j+1)/c_r))
flip choices. If w^t is the word with just this B changed to A,
  2 t_i c_r^r H(w^t) >= C H(w).
With b_i=c_r/(c_r-1), we have C >= (j-t_(i-1)/(c_r-1))_+/b_i. Sum over j and compare with the integral of the increasing positive-part function:
  sum C >= d_i^2/(2 b_i),
  d_i=(t_i-b_i t_(i-1)-1)_+.

Define xi_0=1, xi_(r+1)=xi_r c_r/(c_r-1), X_k=sum_{r=0}^{k-1}xi_r, D_k=sum_{r=0}^{k-1}xi_(r+1)c_r^r. Put q_i=xi_(k-i), q_0=xi_k, v_i=q_i t_i/n (v_0=0,v_k=1). For H(w)>0, the sum of all the one-flip count ratios is at least
  (n/4) sum_i (v_i-v_(i-1)-q_i/n)_+^2 / (v_i q_(i-1)c_(k-i)^(k-i)).
Take the first J with v_J>=1. For i<J use v_i<=1 in the denominator; for i=J replace v_J by 1, using that (v-a)_+^2/v is nondecreasing for v>0 and a>=0. The positive increments of the clipped sequence sum to at least (1-X_k/n)_+. Weighted Cauchy-Schwarz therefore bounds the displayed sum below by n(1-X_k/n)_+^2/(4D_k). Summing over all w, each target word with k+1 As receives at most k source-word contributions (the compulsory first A cannot be reverted). Thus
  **a_(k+1)(n)/a_k(n) >= n (1-X_k/n)_+^2 / (4 k D_k)**.
This holds for every admissible scale schedule; when a_k=0 the equivalent undivided inequality applies.

## 4. Explicit certified base 11/5

Use the following ordered blocks (numerator p, denominator q, duration d/32):
  (150,1,5),(36,1,2),(161,10,2),(19,2,2),(13,2,2),
  (49,10,2),(39,10,2),(33,10,2),(14,5,2),(13,5,1),
  (23,10,2),(37,19,3),(7,4,2),(3,2,3).
All satisfy p>=2q-1 and p/q>=3/2, in decreasing scale order. Put h_j=sum_{l<=j} d_l and P_j=product_{l<=j}(c_l/(c_l-1))^d_l. With B=11/5 all 14 exact rational inequalities
  P_j*c_j^h_j <= B^32
hold, as checked by the kernel-reduced natural cross-product certificate in the Lean companion, independently by Python fractions.

Let c(t) be the block function on [0,1), and f(t)=log(c(t)/(c(t)-1)), nondecreasing. Put F(t)=integral_0^t f. On each block F(t)+t log c(t) increases, so the right-endpoint certificates imply F(t)+t log c(t)<=log B. Choose c_r=c(r/k). Since f is nondecreasing, its left Riemann sum through r-1 is <=kF(r/k); also f<=log 3. Consequently xi_(r+1)c_r^r<=3 B^k, D_k<=3k B^k, X_k<=D_k.

**For n>=6k(11/5)^k,**
  **a_(k+1)(n)/a_k(n) >= n/[48 k^2(11/5)^k].**
In particular, for every fixed epsilon>0 the coefficients increase strictly throughout 1<=k<=(1-epsilon) log_(11/5) n, for all sufficiently large n, extending the previous base 8/3. No claim is made for the central regime or all-order unimodality.

The primitive-concentration argument of the preceding note also extends to this range. Indeed multiplicativity at a Dyck split, plus the monotonicity just proved at n-1 (with a slightly smaller epsilon), gives for k>=2 the exact first/last size-one contribution 2a_(k-1)(n-1)-a_(k-2)(n-2) and bounds all other decompositions by
  2a_(k-1)(n-1) sum_{m=2}^{floor(n/2)} (2m-1)!! (n-m-1)!/(n-2)!.
The scalar sum is O(1/n) as proved in Section 5 of the previous note; the intersection is <=a_(k-1)(n-1)/(n-2) by B extension and lower-tail monotonicity. Therefore C_k(n)=2a_(k-1)(n-1)(1+O(1/n)) and C_k(n)/a_k(n)=O(k^2 B^k/n^2) uniformly in the new range, using the flip ratio at n-1 and a_k(n)>=(n-1)a_k(n-1).

## 5. Reproduction and limits

- [Python exact diagnostics](../sims/fractional_lower_tail19.py): 14 rational blocks; exact cross-products and all k<=150 PASS; 34,639 transports; 1,196 explicit inadmissible-scale Hall obstructions; 41,664 exact four-step suffix comparisons PASS.
- [Lean core](../sims/FractionalLowerTail19.lean), Lean 4.36.0-rc2: six declarations reported; schedule_certificate axiom-free, all others only propext and Quot.sound. Formalizes ceiling/floor bounds, greedy finish bounds, suffix capacity and the finite rational schedule. The full analytic coupling and counting bridge are not claimed kernel-formalized.
- This is a substantive author-level P47 lower-tail improvement, not a resolution of the original unimodality clause or of general nested imports. No new verified-original count.
