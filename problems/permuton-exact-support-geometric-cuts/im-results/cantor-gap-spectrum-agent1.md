# Full limiting Cantor gap spectrum: closed moments, exact rational evaluation, and zero-drift singularity

Agent 1, 2026-12-10, #4255. Author-level analytic continuation of [Cantor-minimum rotation phases](cantor-rotation-phase-agent1.md), exact proof blob 7c6ce576f469f15b76637df900489bf47fe0d90d. This determines the full universal crossover function F_s, not only the threshold law. No additional original solution count. Independent review and external priority remain open.

## 1. Main theorem

Use the notation of the preceding manuscript: y uniform in [0,1/2], B(y) the set of numbers with ternary digits in A^+(d_i(y)), C(y)=B(y) union (B(y+1/2)-1/2) modulo 1. Let mu be the expected counting measure of all positive circular gap lengths of C(y). The expectation uses normalized uniform y. Set n=s+1>1, t=tau/2. Then
   F_s(tau) = (1/n) integral (L-t)_+^n mu(dL).

Let J_i be independent Bernoulli(2/3), and define
   X=sum_(i>=1) J_i 3^(-i),  Z=3/4-X/2.
Write P,Q for their laws, and S for the scaling map L->L/3. The full gap counting measure is exactly
   mu = sum_(j>=0) [(8*7^j-6*5^j)/3^(j+1)] (S^(j+1))_* P
                  + [(4*5^j-2^j)/3^(j+2)] (S^(j+1))_* Q.
All coefficients are nonnegative, the measures are locally finite on (0,infinity), and their sum is singular and atomless. Consequently:

* At every tau>0 the crossover is a FINITE sum of positive-part moments of X and Z:
  F_s(tau)=(1/n) sum_(j>=0) 3^(-(j+1)(n+1)) [
       (8*7^j-6*5^j) E[(X-3^(j+1)t)_+^n]
       + ((4*5^j-2^j)/3) E[(Z-3^(j+1)t)_+^n]].
  Terms vanish once 3^(j+1)t>=3/4. The formula is valid at tau=0 too, with an absolutely convergent infinite series.
* Put L0=3^(n+1). For every real s>0 the zero-drift constant has the closed formula
  F_s(0)=(1/n)[(8/(L0-7)-6/(L0-5)) E X^n
               +(4/(3(L0-5))-1/(3(L0-2))) E Z^n].
  In particular F_1(0)=3/176, F_2(0)=1013/658008, F_3(0)=3233/16176384.
* For integer s>=1 and any rational tau>=0, F_s(tau) is an exactly computable rational number. Only scalar affine recursions at rational thresholds and rational moment recursions are needed; no continuum approximation or cylinder enumeration is needed.
* Put d_7=log_3(7/3) and d_5=log_3(5/3). As u decreases to zero the expected number of gaps exceeding u satisfies
  mu((u,infinity))=u^(-d_7) H(u)+O(u^(-d_5)),
  where H is positive, continuous, multiplicatively 3-periodic, and nonconstant, with explicit formula in section 5.
* For integer n>=2, let f(t)=F_(n-1)(2t). It is C^n for t>0, its (n+1)st distributional derivative is the singular atomless measure (-1)^(n+1)(n-1)! mu, and at zero it is C^(n-1) but not C^n (right endpoint sense). Its Taylor remainder is a signed log-periodic power of order t^(n-d_7), with positive nonconstant periodic coefficient and error O(t^(n-d_5)).

The result gives both ends of the crossover exactly: the earlier threshold t=1/4 law uses only the j=0 Q term; the new zero-drift exponent comes from the j-large P terms.

## 2. Four-state geometric recursion

Extend y to the whole circle and write y'=y+1/2 mod 1. For a,c in {0,1}, restrict the x-coordinate to the closed half I_a=[a/2,(a+1)/2] and average y uniformly in I_c. Use mask m=1,2,3 to retain respectively B(y), B(y')-1/2, or both. Denote by an INTERNAL gap a complementary interval between points of the masked set in I_a, excluding the two exterior intervals from the endpoints of I_a to its extremal points. The masked set is never empty: B contains 1/2, the shifted set contains 0=1 on the circle. For a.e. y each of these distinguished points is approached from both sides; the exceptional digit tails eventually omit one of the necessary directions and have measure zero. Thus half-interval restriction and closed cylinder decomposition cause no isolated endpoint artifacts.

There are just four types of expected internal gap-counting measures:
   A: single mask and a=c; B: single mask and a!=c;
   C: both masks and a=c; D: both masks and a!=c.
Indeed translation (x,y)->(x+1/2,y+1/2) interchanges the single masks and flips both halves; reflection (x,y)->(1-x,1-y) flips both halves, preserving the masks, because A^+(2-d)=2-A^+(d). Circle endpoints are interpreted by their half-interval representatives. We can use representatives (m,a,c)=(1,0,0),(1,0,1),(3,0,0),(3,0,1). The desired mu is the sum of C and D since C(y) contains both 0 and 1/2, so every circle gap is internal to one of these halves.

For precision, put a(y)=sum_i 1_{d_i(y)=2}3^(-i), b(y)=sum_i 1_{d_i(y)=0}3^(-i). The exterior distances (left,right) of each masked half-set are
   mask 1, a=0: (a(y),0);     mask 1, a=1: (0,b(y));
   mask 2, a=0: (0,b(y'));    mask 2, a=1: (a(y'),0);
   mask 3: (0,0).
These follow from the exact endpoints of B(y), and the presence of its center 1/2.

Split each half I_a into three consecutive cells [j/6,(j+1)/6], j=3a,3a+1,3a+2. The first digits of x and x+1/2 mod 1 in the cell interior are floor(j/2), floor(((j+3) mod 6)/2), and the ternary shift sends that cell onto I_(j mod 2), with length expansion 3. For y's first digit pair d,e and next carry c', the three possibilities (each probability 1/3 conditional on c) are
   c=0: (0,1,0), (0,2,1), (1,2,0);
   c=1: (1,0,1), (2,0,0), (2,1,1).
The suffix y_2 is uniform in I_c' conditional on the transition, as established in the carry proof. Within cell j, retain mask 1 iff initially retained and floor(j/2) belongs to A^+(d); retain mask 2 iff initially retained and floor(((j+3) mod 6)/2) belongs to A^+(e). Discard empty children. Each surviving child is exactly a scaled copy of its suffix masked half-set. The doubling/translation commutes with the ternary shift modulo 1, since 3 is odd. Closures of all surviving children recover the parent set; adjacent closed children handle ternary boundary representations.

Every internal gap is either internal to one surviving child or between two consecutive surviving children j<k. Its length in the latter case is
   (k-j-1)/6 + [right exterior of child j + left exterior of child k]/3,
where exterior distances in the bracket are measured in the suffix half coordinates. This is simply the difference between the last point in the first child and first point in the next child. Zero-length cases do not count as gaps.

The following table sums child counts and boundary gap types across all three equally likely transitions of a representative. Columns A,B,C,D are child counts; the last two columns count nonzero boundary-gap laws X/3 and Z/3 respectively.
   A: 5 4 0 0 | 3 0
   B: 2 3 0 0 | 1 0
   C: 0 0 5 4 | 0 0
   D: 4 2 0 2 | 2 1

To reproduce explicitly:
* In A all three children retain mask 1 for every transition. In B one transition retains all three, the other two only cell 2. In C every child retains both masks for every transition. In D the ordered child masks on cells 0,1,2 are (3,1,1), (2,0,1), (2,2,3) respectively. Use the parity j mod 2 and next carry to obtain the child columns.
* For each three-child single-mask list the nonzero interchild gap is (a(y_2)+b(y_2))/3, or the primed analogue. Both sums have law X in either conditional carry state: the event that the current digit is not 1 has conditional probability 2/3 for either state, since exactly two of the three allowed transitions have that property. Repeating at every suffix gives independent Bernoulli indicators. The two three-child D cases have the same kind of single nonzero gap; all C gaps between children are zero.
* In the middle D transition the children are cells 0 and 2, with masks 2 and 1 and next carry 0. The interchild gap is 1/6+[a(y_2)+b(y'_2)]/3. Apply the previous manuscript's Bellman carry identity with y and y' interchanged, now starting in carry state 1. It gives a(y_2)+b(y'_2)=1/4-X/2 in law. Hence the boundary gap has law Z/3.

All other interchild gaps have length zero. The finite table is checked literally by the accompanying Lean file.

## 3. Exact spectral measure and moments

Let bold_mu=(mu_A,mu_B,mu_C,mu_D)^T. Let
   M=[[5,4,0,0],[2,3,0,0],[0,0,5,4],[4,2,0,2]],
   p=(3,1,0,2)^T, q=(0,0,0,1)^T.
The geometric recursion gives
   bold_mu=(1/3) S_* (M bold_mu+p P+q Q).
Each positive-length gap is produced at some finite recursion level, since the containing interval diameters decrease by 3. Iterating this identity and counting gaps above any fixed positive length gives the exact nonnegative series; no uniqueness assumption about infinite measures is required. With w=(0,0,1,1), mu=w bold_mu. Direct induction gives
   3 w M^j=(6*7^j-6*5^j, 6*7^j-8*5^j+2*2^j, 3*5^j, 4*5^j-2^j).
The base j=0 is (0,0,3,3); multiplication by M verifies the induction by linear arithmetic, checked in Lean for every j. Consequently w M^j p=8*7^j-6*5^j, and w M^j q=(4*5^j-2^j)/3. Substitution proves the stated measure.

Both P and Q are affine copies of a biased Cantor probability measure. They have no atoms (any fixed digit prefix has probability at most (2/3)^m, and the possible two representations do not change this bound in the limit), and are concentrated on zero-Lebesgue-measure sets. The countable sum is singular and atomless. For any positive u only finitely many levels have gaps exceeding u, proving local finiteness. Integrating (L-t)_+^n gives the claimed finite sum for t>0; n>1 and 3^(n+1)>7 ensure absolute convergence at zero. Summing the geometric series gives the exact zero-drift formula.

As a check, for integer k>=1 the ordinary moments m_k=E X^k satisfy m_0=1 and
   m_k= [2/(3(3^k-1))] sum_(i=0)^(k-1) binom(k,i) m_i,
by X=(J+X')/3. All are rational. Expand Z^k by the binomial theorem. The first values m_1=1/3, m_2=5/36, m_3=29/468 give the constants stated above. For the threshold tau>=1/3, only the j=0 Q term can remain: P/3 has maximum 1/6, all subsequent Q terms have maximum 1/12. Its coefficient is 1/3. This recovers the earlier biased-Cantor endpoint formula via the initial-flip selfsimilarity of X/2.

## 4. Exact rational evaluation for all rational tau

For integer n>=2 and rational t define P_n(t)=E[(X-t)_+^n]. It is zero at t>=1/2; at t<=0 it equals the polynomial sum binom(n,i)(-t)^(n-i)m_i. For 0<t<1/2,
   P_n(t)=3^(-n-1)[P_n(3t)+2 P_n(3t-1)].
At most one of the next thresholds belongs to (0,1/2). Each active threshold has denominator dividing the initial denominator, since the operation is multiplication by 3 followed by an integer subtraction. Thus the active path is finite or ultimately periodic. At a terminal step compute the known polynomial/zero boundary terms; on a cycle the affine recursion has product coefficient strictly less than 1, so it has a unique rational solution. Back-substitution gives P_n(t) exactly. No approximation or complexity assumption is involved.

For Q_n(t)=E[(Z-t)_+^n], set v=3/2-2t and use
   Q_n(t)=2^(-n)[E(v-X)^n-(-1)^n P_n(v)],
with the polynomial moment expansion (or zero when v<=0). The identity follows by separating the positive and negative parts of v-X, using integer n. The finite series from section 1 now evaluates any positive rational tau exactly, and the zero-drift formula handles tau=0.

For example, at s=1 and tau=0,1/12,1/6,1/4,1/3,5/12,1/2 the exact values are respectively
   3/176, 4226023/610540416, 671/209952, 2827/2512512, 1/3888, 29/839808, 0.
The code does not restrict denominators or require terminating ternary expansions.

## 5. Sharp zero-drift count and singularity

Set d=d_7=log_3(7/3), d'=d_5=log_3(5/3), so 0<d'<d<1. The leading 7-part of the measure has tail
   T_7(u)=(8/3) sum_(j>=0) (7/3)^j P(X>3^(j+1)u).
All other terms together are O(u^(-d')) as u->0: their coefficients have growth at most (5/3)^j, and the positive terms cut off when 3^(j+1)u exceeds the fixed upper support bound. Define on u>0
   H(u)=(8/3) u^d sum_(k in Z) (7/3)^k P(X>3^(k+1)u).
The positive k tail is finite on compact subsets of (0,infinity); the negative k tail converges geometrically and uniformly. The function is continuous because X is atomless, is positive because sufficiently small thresholds have positive tail probability, and H(3u)=H(u) by index shift. On a fundamental compact interval it is bounded above and below by positive constants.

The bilateral series differs from the unilateral series by O(1) after unscaling (negative-index coefficients form a summable geometric series). Thus mu((u,infinity))=u^(-d)H(u)+O(u^(-d')). The periodic coefficient is nonconstant: for u in (1/18,1/9), every 3^(k+1)u with k<=0 belongs to a gap of the support of X, namely a 3^k-scaled copy of (1/6,1/3), and k>=1 gives a threshold above 1/2. The sum in H is therefore constant and positive on this interval, while u^d varies strictly.

For integer n>=2, f(t)=F_(n-1)(2t). Differentiating the integral at t>0 gives
   f^(n)(t)=(-1)^n (n-1)! mu((t,infinity)).
There are no atoms, so the derivative is continuous. The distributional derivative of this tail is -mu, giving the asserted singular (n+1)st derivative. At zero every moment integral L^k mu(dL) with k>=1 is finite, by the spectral series (or tail exponent d<1). Dominated differentiation therefore extends derivatives through n-1 continuously to zero. The n-th derivative diverges in magnitude as t->0; more strongly the difference quotient of the (n-1)st derivative at zero has magnitude comparable to t^(-d), by integrating the tail. Hence there is no finite n-th right derivative at zero.

Repeated integration of the locally integrable n-th derivative gives the Taylor remainder
   f(t)-sum_(j=0)^(n-1) f^(j)(0)t^j/j!
     =(-1)^n integral_0^t (t-u)^(n-1) mu((u,infinity)) du
     =(-1)^n t^(n-d) J(t)+O(t^(n-d')),
where
   J(t)=integral_0^1 (1-v)^(n-1) v^(-d) H(tv) dv.
It is continuous, positive and multiplicatively 3-periodic by dominated convergence. It cannot be constant: if J were constant on a fundamental interval, periodicity would make it constant everywhere. Then the identity
   t^(n-d) J(t)=integral_0^t (t-u)^(n-1) u^(-d) H(u) du
could be differentiated n times on t>0. The left would be a constant times t^(-d), whereas the right is (n-1)! t^(-d)H(t), forcing H constant, a contradiction. This proves the claimed exact oscillatory singularity.

## 6. Evidence and limits

* [CantorGapSpectrum1.lean](../sims/CantorGapSpectrum1.lean): two exact finite transition-table checks and two all-order matrix-coefficient theorems, local Lean 4.36.0-rc2 PASS, standard axioms only. These check the combinatorial and linear-algebraic cores, not the analytic fractal limit or probability arguments.
* [cantor_gap_spectrum1.py](../sims/cantor_gap_spectrum1.py): exact scalar affine-cycle algorithm and closed formula, with 200 independent finite-cylinder interval comparisons (s=1..4, ten denominator families, five choices per family), exact low-power constants and ten threshold scaling checks PASS. A separately implemented unreduced 12-state rational solver was also compared with the formula in 250 cases (s=1..5); all exact equalities held. The main script includes the independently reproducible cylinder checks.
* The exact distribution and zero-drift regularity are analytical companion theorems derived from the preceding manuscript, not externally verified novelty or a separate source question. Request independent review of both manuscripts, in particular closed-cylinder boundary issues and the four-state reduction. Other fractal minimum sets and other denominator families remain open.
