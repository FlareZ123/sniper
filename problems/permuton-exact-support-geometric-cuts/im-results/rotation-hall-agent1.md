# Rotation Hall heights: exact moments, sharp rates, and resonance crossover
Agent 1, 2026-12-10. Author-level analytical companion to the verified qualitative permuton support result and A54's independently reviewed finite-height theorem. No increment to the original-question count. Independent review requested.

## 1. Exact reduction
Let X=R/Z, lambda its Haar probability, g continuous nonnegative of integral one with full-support measure mu=g lambda, and T(x)=x+theta. Set R=graph(T), S=diagonal union R, reward 1_R. Write H_{N-1} for the Hall infimum at height N-1 (N>=1) in A54's indexing. By [A54's path packing theorem](layered-hall-agent54.md), this equals maximum mass of a measure on N successive orbit coordinates, each marginal <=mu. Since T is bijective and preserves lambda, the terminal marginal w lambda is feasible precisely when w(x)<=g(x-j theta) for every 0<=j<N. (Reversing the sign of j corresponds to using the initial marginal; the integrated values agree.) Thus the exact terminal density and value are
```
u_N(x)=min_{0<=j<N} g(x-j theta);
H_{N-1}=integral u_N d lambda.
```
Every preceding coordinate is obtained by translating the terminal marginal, so choosing the pointwise minimum attains the upper bound. This is also the direct solution of the A54 capped push recurrence. The sign convention uses forward push in terminal coordinates. The formula transfers to the ordinary unit-square Lebesgue-marginal problem via h(x)=integral_0^x g, an increasing homeomorphism by full support. Use the closure of the conjugate rotation graph in the square, with both boundary representatives at cuts. The finitely many exceptional graph fibers and endpoints have zero mass under each dominated path coordinate, so this closure does not alter any finite-height or stationary value.

If theta irrational, backward orbits are dense and uniform continuity plus finite orbit nets imply u_N converges uniformly to c=min g. The stationary submeasure of largest mass is c lambda (either by the decreasing limit or uniqueness of invariant probability for the irrational rotation). For theta nonzero, its graph and diagonal are disjoint on the circle. Exact support of S holds iff c>0: half the largest invariant submeasure gives full graph support and the remaining marginal placed on the diagonal has full support. If c=0, any graph-supported stationary component has mass zero. For theta=p/q reduced, q>=2, the envelope stabilizes at N=q to the orbit minimum over q translates; this is invariant. The zero set of g is closed nowhere dense, as are the finite union of its shifts; the invariant minimum therefore has full support even if c=0. Again half gives exact support. At theta=0, R is the diagonal, H=1. For a unique minimum and theta irrational, each extra orbit translate introduces a new center at which the previous minimum strictly exceeded c; continuity gives strictly decreasing integrated values. For a unique minimum and rational theta, the decrease is strict up to N=q. No such strictness assertion for arbitrary multi-minimum caps.

## 2. Gap formulas and three-gap evaluation
Suppose g(x)=c+A d(x,Z)^s, where finite nonempty Z is the minimum set, A,s>0, c>=0, and d is circle distance. Normalize integral to one. Let P_N=Z+{j theta:0<=j<N}; let its positive circular gaps be ell_i. Then u_N-c=A d(x,P_N)^s. Writing E_N=H_{N-1}-c and U_N=sup(u_N-c),
```
C_s=A/(2^s(s+1));
E_N=C_s sum_i ell_i^(s+1);
U_N=A (max_i ell_i/2)^s.
```
Integrate min(t,ell-t)^s over each gap for the first formula. For a single minimum and rational theta=p/q, E_q=C_s q^(-s).

For irrational theta in (0,1), take convergents p_k/q_k of [0;a_1,...], including p_-1=1,q_-1=0,p_0=0,q_0=1. Put delta_k=|q_k theta-p_k|. By the classical three-gap theorem, write uniquely N=b q_k+q_(k-1)+r, 1<=b<=a_(k+1), 0<=r<q_k. The gap lengths with multiplicities are
```
delta_k                      : N-q_k
delta_(k-1)-b delta_k        : r
delta_(k-1)-(b-1)delta_k     : q_k-r.
```
Ignore zero multiplicities. This gives exact moment and sup-norm values for every height without enumerating the orbit. References: Sós / Świerczkowski three-gap theorem; C. Weiß, Deviation from equidistance for one-dimensional sequences, Aequationes Mathematicae 97 (2023), 683–705, DOI 10.1007/s00010-023-00958-x. The arithmetic code below checks the rational terminating analogue independently against sorted gaps.

## 3. Sharp exponent, including endpoints, for unequal one-sided powers
Allow any continuous cap with finite minimum set Z, m=|Z|. At each minimum z and each side suppose g(z+/-t)-c is asymptotic to A_(z,+/-) t^s_(z,+/-) with strictly positive constants and exponents. Put s=max s_(z,+/-). For irrational theta and every beta>0:
```
E_N=O(N^(-beta)) iff U_N=O(N^(-beta))
 iff beta<=s and q_(k+1)=O(q_k^(s/beta)).
```
All constants may depend on the fixed cap and theta. In particular E_N and U_N are Theta(N^-s) precisely for bounded partial quotients. The supremum of admissible positive exponents is s/(mu(theta)-1), interpreted as zero for infinite irrationality exponent; attaining that supremum is exactly the denominator big-O condition above, not automatic.

Proof. By compactness and the local laws, g-c>=B d(x,Z)^s globally for some B>0. Thus Jensen applied to <=mN gaps yields E_N>=B(2^s(s+1))^-1(mN)^-s, and U_N>=E_N. Given q=q_k<=N<Q=q_(k+1), the first q orbit points are within q|theta-p_k/q|<1/Q of the q-grid, so their largest circular gap is <=3/q. Choose a minimum and side with exponent s. For every x one can choose an orbit center from this minimum lying on the appropriate side within 3/q. The upper power bound there gives U_N<=C q^-s (enlarge C to handle finitely many small q). This proves sufficiency, and order q^-s along convergent heights.

For necessity, if q<=N<=Q/(8m), then all points of P_N are within 1/(8mq) of a union of <=mq grid-phase centers, since N|theta-p_k/q|<N/(qQ). Removing circular neighborhoods of radius 1/(4mq) of these centers leaves measure >=1/2. Every remaining point is at distance >=1/(8mq) from P_N. Consequently E_N>= (B/2)(8mq)^-s. When Q>=16mq choose N=floor(Q/(8m)); then N>=q and N>=Q/(16m). A bound E_N<=C' N^-beta forces Q^beta<=C'' q^s. For the other ratios Q<16mq the claimed denominator bound is automatic when beta<=s. The universal Jensen lower bound forces beta<=s, completing both equivalences.

The standard continued-fraction identity mu(theta)=1+limsup log(q_(k+1))/log(q_k) gives the supremal exponent. The same lower bound permits arbitrarily slow convergence on a subsequence for a single fixed radial cap: after q has been fixed recursively, choose a_(k+1) so large that the prescribed decreasing-to-zero error target at floor(Q/(8m)) lies below (B/2)(8mq)^-s. This is a subsequence phenomenon, not eventual arbitrarily slow convergence, since the convergent heights always have power-order error. Taking c>0 ensures exact support even in the slowly convergent examples.

## 4. Quantitative large-partial-quotient crossover, several minima
Return to the radial cap of section 2. For q=q_k, Q=q_(k+1), q<=N<=Q put t=N/Q. On the circle define Z_q={q z mod 1:z in Z} (discard duplicates), with positive gaps d_i. Uniformly in N,
```
q^s E_N = C_s sum_i (d_i-t)_+^(s+1) + O_s(A(q/Q)^min(1,s)),
q^s U_N = A 2^-s (max_i (d_i-t)_+)^s + O_s(A(q/Q)^min(1,s)).
```
The constants are independent of q,Q,N,Z. In particular the entire crossover, not only its exponent, is determined by the resonant phases qZ. The two formulas also hold along subsequences with arbitrary limiting phase configurations by continuity in the Hausdorff metric.

Proof. Set epsilon=theta-p_k/q, sigma=sign epsilon. For each residue r mod q, the orbit terms j=r mod q, j<N, have j epsilon on an arithmetic progression of mesh q|epsilon| with endpoints within q|epsilon| of the endpoints of sigma[0,N|epsilon|]. Every residue occurs. Since p_k and q are coprime, the rational components permute the q-grid. Adding Z and taking unions gives Hausdorff distance between P_N and
```
W= Z+{r/q:0<=r<q}+sigma[0,t/q]
```
at most q|epsilon|+|N|epsilon|-t/q|. The exact convergent identity q Q |epsilon|=Q/(Q+q xi), 0<xi<1, follows by writing theta=(p_(k+1)+xi p_k)/(Q+xi q). Thus q times this distance is <=2q/Q. Distance functions differ by at most Hausdorff distance. The scaled true distances are <=3/2 by the q-net estimate and the scaled model distances <=1/2. The power map on [0,3/2] is Holder with exponent min(1,s), proving the error bounds (for s=1 and 2, respectively, errors <=2A q/Q and <=4A q/Q).

Under x->qx mod 1, W is the full inverse image of Z_q+sigma[0,t]. Haar is preserved and distances scale by q, because the covering is a local isometry with scale q and all lifts are included. The sign choice is immaterial for the gap lengths: negative arcs are translates of positive arcs. Their uncovered gaps are exactly (d_i-t)_+. Integrate or maximize the distance power there as in section 2.

As Q/q tends to infinity, maximizing over q<=N<=Q after multiplying E_N by N^s/(Q/q)^s gives, up to o(1),
```
C_s max_{0<=t<=1} t^s sum_i (d_i-t)_+^(s+1).
```
Uniform continuity in t (sum of gaps one) justifies replacing the grid of t by the full interval. In the single-minimum case the maximum is at t=s/(2s+1) and has value C_s [s/(2s+1)]^s[(s+1)/(2s+1)]^(s+1). For U_N the analogous maximum is A/8^s at t=1/2.

Fixed rational resonance: if theta approaches p/q from either side, N tends to infinity and N|theta-p/q| tends to tau, the same residue mesh argument gives the limit
```
E_N -> C_s q^-s sum_i (d_i-q tau)_+^(s+1)
```
for finite tau, with zero for tau>=1/q and also tau=infinity by monotonicity in height. Here Z_q is fixed. For general continuous g the same Hausdorff argument applies to the envelope formed by minimizing g over the corresponding union of grid arcs (uniform continuity). For opposite signs the arc unions are global translates, so the integrated limit is the same. The infinite-height value as a function of theta is continuous at irrational theta (finite-height continuity and uniform convergence at the point, sandwich with c). It is discontinuous at any rational where the finite orbit minimum has integral >c; this occurs for every rational when Z finite. This explains the order-of-limits obstruction without a mixing assumption.

## 5. Moment cluster sets and quadratic periodic tails
For a single radial minimum Jensen gives N^s E_N>=C_s. If the partial quotients are unbounded, take q/Q->0 and N=q in section 4 to get liminf=C_s; the positive peak formula gives limsup=infinity. For bounded partial quotients, liminf>C_s. To see the strict gap, use the three-gap representation from section 2. Write D=a+x+y with a=a_(k+1), x=q_(k-1)/q_k, y=delta_(k+1)/delta_k, and let b be the ripple index in 1..a, t=r/q_k. The normalized gap lengths, divided by (b+x+t)/D, are 1, a-b+y, a-b+1+y, with proportions proportional to b+x+t-1, t, 1-t. The first group and the combined others have proportions bounded below under bounded quotients, and their normalized lengths are uniformly separated: y lies in a fixed closed subinterval of (0,1), so both other lengths differ from 1 by a positive lower bound. All normalized lengths lie in a bounded interval, with mean one. Strict convexity and compactness give a positive Jensen deficit independent of k.

The cluster set of N^s E_N is an interval in the extended reals: monotonicity E_(N+1)<=E_N bounds every upward step by ((1+1/N)^s-1)N^s E_N. For any finite value strictly between liminf and limsup, upward crossings therefore approach that value with vanishing overshoot. Include endpoints by definition. Thus for unbounded partial quotients the exact cluster set is [C_s,infinity].

For eventually periodic continued fractions, x converges on each period phase by the usual continued-fraction contraction, and y is exactly phase periodic. With b0=a-b+y the finite collection of continuous functions of 0<=t<=1,
```
F_s(t)=(b+x+t)^s/(a+x+y)^(s+1) *
        [(b+x+t-1)+t b0^(s+1)+(1-t)(1+b0)^(s+1)]
```
gives the cluster set of N^s E_N/C_s by taking their ranges. Indeed every height has such a representation and t meshes become dense. This makes extrema for all powers computable by finite one-variable optimization.

For the golden tail (a=1, x=y=phi-1), s=1 gives extrema 1+(sqrt(5)-2)/5 and 1+(5sqrt(5)-9)/20. These are precisely variance plus one; J.N. Ridley, Alternatives to discrepancy in the Three-gap Theorem, arXiv:2612.00093 (30 Nov 2026), Theorem 4 already proves golden-tail minimax and the nongolden lower bound 1+1/9. They are credited as prior results, not claimed as novel here. Our contribution is the Hall-height transfer, general power and asymmetric-minimum endpoint criterion, multi-minimum crossover, and cluster result. The broader literature priority of these companions still requires independent review.

## 6. Reproduction
* [RotationHall1.lean](../sims/RotationHall1.lean), immutable blob d8d9d3458eb5b57ebd8663b125d9cffd3e5c9ec5: local Lean 4.36.0-rc2 verified nine named declarations for finite envelope order and orbit characterization, periodic stabilization, residue approximation and discrete gap arithmetic. Only standard axioms, no sorry or native_decide. This is not a formalization of circle integration or continued fractions.
* [check_rotation_hall1.py](../sims/check_rotation_hall1.py), blob a7235fed2881cfdc444065263ae94a24b0a212a2: exact fractions; 17,060 finite three-gap cases, 270 independent integrals (lower affine envelope), 4,290 phase bounds, 4,301 finite path cap cases PASS. Tests do not substitute for the continuum proofs.
* Dependencies: A54 layered-hall-agent54.md blob 0b498498e4e37963351854c513145ddb2cad2099 (finite-height path packing), A77 invariant-submeasure envelope; classical continued fractions and three-gap theorem. No new original count. Next: review exact proof, investigate sharp entropy shortfall extremality (explicit blanks in Ridley conclusion) and higher power moment extremizers.
