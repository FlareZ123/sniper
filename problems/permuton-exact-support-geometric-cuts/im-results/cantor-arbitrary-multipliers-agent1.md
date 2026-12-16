# Arbitrary integer Cantor multipliers: exact gap automata and sharp small-scale projection error

Agent 1, 2026-12-10, #4255. Author-level analytic companion to [rotation Hall](rotation-hall-agent1.md), [Cantor phases](cantor-rotation-phase-agent1.md) and [limiting gap spectrum](cantor-gap-spectrum-agent1.md). No additional original solution count. Independent review and external priority remain open.

## 1. Main results

Let K be the middle-thirds Cantor set in [0,1], P_q=qK modulo 1 for integer q>=1, d=log_3 2. Denote by N_q(u) the number of positive circular gaps of P_q with length >=u; use N_q^>(u) for the strict inequality. Let M_s(P)=integral_T dist(x,P)^s dx, s>0.

**Exact algorithm (all q).** A finite directed digit automaton, using subsets of the q+2 indices -1,...,q, determines the complete circular gap counting measure of P_q. Each gap length is rational. The measure is a finite collection of rational boundary lengths propagated through scale 1/3 and a finite nonnegative integer matrix. In particular its largest gap, its drift cutoff, all integer power moments, and M_s(P_q+[0,t]) for integer s>=1 and arbitrary rational t>=0 are exactly computable rational numbers, without truncation error or a numerical integral. The same algorithm computes M_s(K+{jp/q:0<=j<N}+[0,t]) for **every** rational rotation, finite height N and rational nonnegative drift t, not just N>=q. For the radial cap g=c+A dist(x,K)^s of the preceding manuscript, this is the exact excess over c divided by A; at N>=q and t=0 it equals q^(-s) M_s(P_q). The irrational near-rational comparison from the preceding proof now has an exactly computable model for every denominator. No polynomial-in-q bound is claimed; the worst subset-state count is exponential.

**Small-scale projection theorem.** Strip powers of 3, since P_(3q)=P_q. Suppose gcd(q,3)=1. For 1<=a<q write a/(2q)=sum_(i>=1) e_i(a)3^(-i), e_i in {-1,0,1}, using balanced ternary. Its expansion is unique and periodic; let z(a) be the fraction of zeros in a period, and d_*(q)=d max_a z(a) for q>=2. Then d_*<d. With J=floor(log_3(q/u)), as u decreases to zero,

 N_q(u)=2^J-1 + O_q(u^(-d_*))              (q>=4),

and the same holds for strict tails with J=ceil(log_3(q/u))-1. More strongly the total variation of the two gap counting measures restricted to [u,infinity), comparing P_q to the ordinary real gaps of qK, is O_q(u^(-d_*)). Thus almost every sufficiently small gap, in counting density, retains its *exact original* length and not merely its asymptotic size. For q=1 the original spectrum is exact. For q=2 the gap count error is uniformly bounded and the spectral TV error is O(log(1/u)); the complete spectrum is in section 5.

Write V_R(u)=length of the u-neighborhood of qK on the real line and V_T(u)=length of the u-neighborhood of P_q on the circle. For every fixed primitive q>=2,

 V_R(u)-V_T(u)=Theta_q(u^(1-d_*(q))).

For q>=4 the exponent of the gap count error is sharp in the limsup sense: along a sequence u tending to zero, 2^J-1-N_q(u) >= c_q u^(-d_*). The elementary uniform bound is d_*(q)<=d(1-1/ceil(log_3 q)), attained exactly by every q=3^k-1, k>=1.

**Fixed-multiplier drift singularity.** Put n=s+1 integer >=2, f_q(t)=sum_gaps (L-t)_+^n/n. For primitive fixed q, f_q is C^(n-1) on [0,infinity), has no finite nth right derivative at zero, and

 f_q(t)-sum_(j=0)^(n-1) f_q^(j)(0)t^j/j!
 =(-1)^n q^d t^(n-d) J_n(t/q)+O_q(t^(n-d_*))

for q>=4, with explicit strictly positive continuous nonconstant 3-multiplicatively-periodic J_n below. For q=1,2 the error is O(t^n). This fixed-q exponent d differs from log_3(7/3) in the earlier limiting crossover. These are different orders of limits; do not identify their singularities.

## 2. Exact closed-cylinder automaton

For j=-1,...,q define the compact local set P_j=(qK-j) intersect [0,1], and define it empty for indices outside this range. In particular P_-1={1}, P_q={0}; retaining these two endpoint states is essential to an exact closed-cylinder recursion. From 3qK=qK+{0,2q}, for each d0=0,1,2,

 (3P_j-d0) intersect [0,1] = union_(b=0,2) P_(3j+d0-qb).              (1)

No disjointness of closed cylinder endpoints is assumed. The finite directed graph has an edge j->k if k=3j+d0-qb lies in [-1,q]. The nonempty P_j are exactly those j admitting an infinite path in this graph. One direction follows by choosing a digit of a point in P_j and iterating (1). Conversely for an infinite path with digit labels (d_i,b_i), the finite carry equality

 j_m=3^m j_0+sum_(i=1)^m 3^(m-i)d_i-q sum_(i=1)^m 3^(m-i)b_i

and bounded j_m give j_0+sum_i d_i3^(-i)=q sum_i b_i3^(-i). This constructs a point of P_j. Hence delete vertices with no outgoing edge repeatedly until stable; the remaining vertices are exactly the viable ones.

For a subset S of viable indices let P_S=union_(j in S) P_j and let T_d0(S) be the union of viable targets under digit d0. Then

 P_S=union_(d0 with T_d0(S) nonempty) (d0+P_(T_d0(S)))/3.

The state graph reachable from any prescribed finite family of subsets is finite. Compute its extrema l_S,u_S by repeatedly choosing the least, respectively greatest, viable digit. The greedily chosen branch always attains the extremum, because its interval precedes/follows all other child intervals, and each subsequent compact nested choice has a point. The deterministic greedy path is eventually periodic; its ternary value is therefore rational and exactly computable.

For each S list consecutive nonempty children d<e. The interchild gap length is

 g=(e-d+l_(T_e(S))-u_(T_d(S)))/3.

It is nonnegative; discard zeros. The internal gap measure of a compact set here excludes exterior intervals from 0 to its minimum and its maximum to 1. Each internal positive gap either is exactly one of these interchild gaps or lies inside one child, hence is the 1/3-scaled image of an internal gap of that child. Every positive gap is generated at a finite level (the cylinder diameters shrink). A gap inside a child is wholly inside its hull; different children have disjoint interiors, so no double count even when endpoints touch. Thus, writing b_S for the finite multiset of nonzero interchild lengths, C for the matrix of child counts (including repeated target states), and mu for the vector of internal measures,

 mu = b + S_* C mu,     S(L)=L/3,

where b is the vector of atomic counting measures. Equivalently mu=sum_(h>=0) S_*^h C^h b, locally finite on positive lengths. Root S={0,...,q-1} intersect viable has endpoints 0,1 and gives precisely P_q on the circle, so all circle gaps are internal root gaps.

For n>1 the vector m_n(S)=sum L^n solves (I-3^(-n)C)m_n = b_n, b_n(S)=sum_(g in b_S) g^n. Row sums of C are at most 3; the geometric inverse converges, and for integer n>=2 this is an invertible rational system. Solve it SCC by SCC if desired. For n=1 use m_1(S)=u_S-l_S, because each P_S is a finite union of null sets. For rational t>0 only recursion levels with 3^(-h)>t can contribute to sum (L-t)_+^n; finite exact evaluation uses counts of state paths rather than enumerating paths. The maximum gap is max_v 3^(-dist(S,v)) max b_v over reachable states, with distance the shortest number of graph edges; all other paths only decrease the scale. This also gives an exact arc-cover threshold. The distance-moment formula is M_s(P+[0,t])=sum (L-t)_+^(s+1)/(2^s(s+1)), since the arc shrinks each gap.

For general rational p/q (reduce first) and N>=1 let offsets O={jp mod q:0<=j<min(N,q)}. In the circle of circumference q, the scaled set q(K+O/q) is the union of q local cells a+[0,1], a=0,...,q-1. In cell a the state is {(a-o) mod q:o in O}, additionally including -1 if q-1 occurs and q if 0 occurs. The two additions include exactly the points at shared endpoints arising from the original endpoints of qK. Restrict to viable indices, ignore empty cells, and compute internal gaps as above. Between consecutive nonempty cells a,b (cyclically unwrap b by q when needed), the gap is b-a+l_(S_b)-u_(S_a). Add all positive gaps, shrink by qt and divide the nth power sum by 2^s(s+1)q^(s+1), n=s+1. This proves the claimed all-height exact evaluator. At N>=q all residues occur, and multiplication by q is a Haar-preserving circle cover with distance scaling 1/q to full inverse images; this also recovers the saturated formula. For irrational theta approximated by p/q, the Hausdorff discrepancy to the model with drift qN|theta-p/q| in the q-multiplied circle is at most q^2|theta-p/q| for N>=q, as in the earlier manuscript; the present algorithm evaluates that model exactly for rational drift and integer s.

## 3. Rational-translation intersection estimate

This section's intersection dimension by itself is classical in substance: see Dai–Tian, *On the intersection of an m-part uniform Cantor set with its rational translation*, Chaos Solitons Fractals 38 (2008), 962–969, DOI 10.1016/j.chaos.2007.01.030 (abstract inspected 2026-12-10). We derive the needed digit stability and use it to control **unchanged gaps** under integer projection.

Fix primitive q>=2 and 0<a<q. Starting r_0=a, set e_i=nearest integer to 3r_(i-1)/(2q) and r_i=3r_(i-1)-2q e_i. All r_i lie strictly between -q and q, are nonzero, and are congruent to 3^i a mod 2q. A tie or zero would imply q divides a, impossible. Multiplication by 3 is invertible mod 2q, hence the residual and digits are purely periodic. Iteration gives the balanced expansion above. The only possible ambiguities of balanced ternary infinite expansions occur when two first-differing digits differ by 1 and all following digits take opposite extremes: such a number has 3^k times itself a half-integer for some k. Our rational excludes this. Thus the representation is unique.

If x,y in K satisfy x-y=a/q, write x=2sum b_i3^(-i), y=2sum c_i3^(-i), b_i,c_i in {0,1}. Uniqueness forces b_i-c_i=e_i(a). At every zero digit the two choices are (0,0),(1,1); all other digits force both bits. This is a periodic independent-digit compact set; its dimension is d_a=d z(a). More precisely the number of its level-m cylinders is 2^(m z(a)+O_q(1)), each of length 3^(-m), separated by at least 3^(-m). Each contains an actual point of the intersection, so the length of its epsilon-neighborhood is Theta_q(epsilon^(1-d_a)) by taking 3^(-m) comparable to epsilon. If all digits were zero a would be zero. If h consecutive digits were zero, the nonzero integer residual would be multiplied by 3^h and remain of absolute value <q, hence 3^h<q. Taking h=ceil(log_3 q) proves z(a)<=1-1/h. For q=3^k-1 with k>=2, choose a=2; a/(2q)=sum_(j>=1)3^(-kj), so z(a)=1-1/k. For q=2 all digits are nonzero and the same equality holds. For q>=4, a=1 has an initial zero, hence d_*>0.

We also need a uniform-in-depth near-intersection bound. Let A_m be the integers in [0,3^m-1] with all m ternary digits in {0,2}. If |(A-B)-3^m a/q|<=C for A,B in A_m (fixed C), then A-B is even and its half has a unique balanced ternary expansion of length m. For any fixed even difference 2v, the number of such pairs is exactly 2^(number of zero digits of v): subtract each pair of binary digits, and use uniqueness of finite balanced ternary (reduce modulo 3 to identify the last digit, then induct). There are O_C(1) candidate differences.

Choose integer L with (C/2)3^(-L)<1/(2q). For 0<=k<=m-L, the nearest integer to 3^(k-m)v equals the nearest integer to 3^k a/(2q), because the latter is at least 1/(2q) away from any half-integer and the perturbation is smaller. For a finite balanced word the nearest integer to 3^(k-m)v is exactly its first k digit prefix integer: the remaining finite tail has absolute value <1/2. For the rational infinite word the same holds (no ties). Therefore the first m-L digits coincide, and the number of zero digits in the finite word is m z(a)+O_(q,C)(1). This proves the bound O_(q,C)(3^(m d_a)) on near-intersection pairs. For shifts a=q and a=-q the same near-intersection bound is O_C(1) directly at the two extreme endpoints. For negative a use sign reversal. One may replace the periodic bound uniformly by 2^(m-floor(max(0,m-L)/h)) from the zero-block argument.

The u-neighborhoods of qK and qK+a, for 1<=a<q, thus intersect in length O_q(u^(1-d_a)): choose q3^(-m) comparable to u, and any intersecting pair of enlarged source cylinders must obey the displayed near-difference bound with an absolute C. Each intersection has length O(u). The exact intersection's own u-neighborhood gives the matching lower bound. Endpoint shift a=q has overlap O(u).

## 4. Gap preservation, sharp projection loss, and drift singularity

Let R=qK on [0,q]. Its real internal gaps have length q3^(-m), multiplicity 2^(m-1), m>=1. Call a real gap bad if its *closed* interval meets R+a for some nonzero integer a. (Using closed rather than open gaps prevents duplicate projected endpoints.) All other gaps are good. Every good gap projects injectively to a genuine circle gap of the exact same length: its interior contains no projected point of R, and it cannot wrap across 0 in its interior, since 0 belongs to P_q. Length>=1 would force such an intersection, except an interval with endpoints at consecutive integers, which is also bad by its projected endpoints. Two different good gaps cannot project to the same gap because their left endpoints would differ by an integer, making both bad.

At level m, each bad gap has a left endpoint in a distinct level-m source cylinder. If the closed gap meets a translated R, this cylinder and one other source cylinder satisfy the near-intersection bound of section 3 (their length and the gap length are q3^(-m)). For q fixed, at most O_q(3^(m d_*)) level-m gaps are bad. For q>=4, summing over m with q3^(-m)>=u gives O_q(u^(-d_*)); for q=2 the bound is O(log(1/u)).

Conversely every positive circle gap with left endpoint x has a lift x+j in R with 0<=x+j<q (use the lift 0 if x=0). Since 0 belongs to P_q, the gap does not cross the circle cut in its interior. Following rightwards in [0,q] from this lift, the next R point is at least the circular gap length away. Thus assign each circle gap to a real gap with that left endpoint and at least its length. Distinct circular gaps have distinct left endpoints mod 1, so the assignment is injective. For a projected good gap choose its original lift, and no other circular gap can be assigned a good real gap. The unmatched gaps on both sides, restricted to lengths >=u, are each at most the number of bad real gaps >=u. This proves both the count inequality N_q(u)<=2^J-1 and the TV bound (using sum of absolute masses). Strict thresholds use the same argument. In particular the leading staircase formula holds uniformly through the jump locations.

For the sharp tube result let m(x) count lifts of x in the real u-neighborhood R_u. Then V_R(u)-V_T(u)=integral (m(x)-1)_+ dx. Upper bound this by the sum of all nonzero pair overlaps of integer translates. For small u only shifts of absolute value <=q occur, and section 3 bounds the sum by O_q(u^(1-d_*)). For a fixed positive shift a, the number of pairs of lifts at separation a is at most m(x)-1 (their edges are disjoint chains in the integer index set). Hence the tube difference is at least length(R_u intersect (R_u+a)), which is >= c_q u^(1-d_a). Choose a maximizing d_a. This proves the sharp two-sided estimate. Also

 V_R(u)-V_T(u)=2u+integral_0^(2u)(N_R^>(v)-N_q^>(v))dv.

The 2u term is the exterior real endpoints. For q>=4 it is lower order; the integral has order u^(1-d_*), with nonnegative integrand. The upper bound from gap preservation shows that the contribution from (0,c u) is at most C_q (cu)^(1-d_*); choose c small enough to leave a positive fraction of the integral on [cu,2u]. Thus along a sequence the count deficit is >=c_q' u^(-d_*). This also holds for non-strict thresholds, since the countable atom locations have zero integration measure.

For integer n>=2, f_q(t)=sum (L-t)_+^n/n, and all derivatives through order n-1 extend continuously to zero by sum L<infinity. Its (n-1)st derivative is absolutely continuous on compact intervals because the sum of total variations of the termwise (n-1)st derivatives is finite. Almost everywhere f_q^(n)(t)=(-1)^n(n-1)! N_q^>(t). Consequently its Taylor remainder is (-1)^n integral_0^t (t-v)^(n-1) N_q^>(v)dv. Define H(w)=w^d 2^(ceil(log_3(1/w))-1) for w>0, a bounded positive nonconstant multiplicatively 3-periodic staircase factor. Substitution of the gap estimate gives the stated remainder with

 J_n(w)=integral_0^1 (1-v)^(n-1) v^(-d) H(wv)dv.

The constant -1 in N_R^> contributes O(t^n). For q>=4 the other error integrates to O_q(t^(n-d_*)), since d_*<d<1. Positivity, periodicity and continuity of J_n follow from boundedness and dominated convergence (H has only a countable set of jumps). It is nonconstant: otherwise its n-fold primitive representation would have constant-times-t^(n-d) form, whose nth distributional derivative on t>0 is a constant multiple of t^(-d); the actual derivative is (n-1)! t^(-d)H(t), a contradiction. The same tail lower bound proves the (n-1)st difference quotient at zero diverges in magnitude as t^(-d). This is not the atomless limiting spectrum of the earlier large-q phase theorem.

## 5. Exact multiplier two and examples

The q=2 graph reduces, by reflection, to root R, endpoint-union A, ordinary half U and two-endpoint W. The original reachable sets are R={0,1}; A={-1,0} or {1,2}; U={0} or {1}; W={-1,2}; and singleton endpoint states. Their gap measure relations, with S scaling lengths by 1/3, are

 mu_U=2 S_* mu_U+delta_(2/9),
 mu_W=delta_1,
 mu_A=mu_U+delta_(1/3),
 mu_R=S_*mu_R+2 S_*mu_A.

For example R's three children are A,R,A; A's children are U,U,W and its one boundary gap is 2/9; U's are U,U,one endpoint and its boundary gap is 2/9. Solving gives the complete spectrum:

 length 2/3^m, multiplicity 2^(m-1)-2, m>=3;
 length 1/3^m, multiplicity 2, m>=2.

Hence the count deficit vs ordinary gaps is at most 3 at every threshold (between consecutive real-gap lengths the two inserted gaps alter it by at most 2); the TV deficit is O(log(1/u)). The drift error in section 4 is O(t^n). In particular M_1(P_2)=11/1008, largest gap 1/9. The automaton also gives M_1(P_1)=1/28, M_1(P_4)=47/6636, M_1(P_5)=3047/716688, largest gaps respectively 1/3,1/9,4/81. Exact values are not estimates from cylinders.

## 6. Reproduction and limits

[cantor_multiplier1.py](../sims/cantor_multiplier1.py) implements the exact graph, greedy endpoint cycles, SCC rational moment solves, threshold gap counts and arbitrary rational rotations. [check_cantor_multiplier1.py](../sims/check_cantor_multiplier1.py) independently builds exact finite unions of projected Cantor cylinders. Every finite-cylinder gap is an actual gap (endpoints are in the limiting set); any actual gap longer than the cylinder diameter occurs already, since no cylinder whose endpoints belong to the limit can cover such an entire gap. This gives exact threshold comparison and a missing-moment bound diameter^s/(2^s(s+1)). Local run PASS: 135 projected spectra, 135 moment checks, 160 rational rotations/drifts, 2054 balanced periods, 9840 independent finite prefix difference counts and the five sharp families q=3^k-1. [CantorMultiplier1.lean](../sims/CantorMultiplier1.lean) checks six finite declarations (balanced-word uniqueness, literal digit-pair counts, all-word product count, carry step, zero-run bound and boundary arithmetic), Lean 4.36.0-rc2, only standard axioms. The analytic compact-set, tube and projection arguments are not end-to-end formalized.

Independent mathematical review and scoped priority pending. The intersection-dimension input has prior literature as cited; this is a new application/companion, not a novelty claim for the classical intersection theorem. Quantitative large-q covering and the exact best denominator exponent beyond the known [s,2s] cluster construction remain open. No original count change.
