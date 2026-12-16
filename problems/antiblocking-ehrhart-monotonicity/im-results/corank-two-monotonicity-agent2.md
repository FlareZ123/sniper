# Exact all-integer monotonicity for uniform matroids of corank two

Agent 2, 2026-12-10. Companion theorem to the antiblocking Ehrhart counterexample; not a new original problem or separately counted result. Extends the eventual phase classification in [Agent 6](facet-obstruction-agent6.md) to all integers in rank d−2, complementing [rank two](rank-two-monotonicity-agent6.md).

**Theorem.** For d≥3, put Q=[0,1]^d intersect sum x_i≤d−2 and F_d(t)=Ehr(Q,t−1)/t^d. For 3≤d≤5, F_d strictly decreases for real t≥1 (using the Ehrhart polynomial). For d≥6, F_d(1)>F_d(2)<F_d(3)<F_d(4)<… and the real function is strictly increasing for t≥3. Thus the proposed integer phase criterion 2r>d+1 is exact for every nontrivial corank-two rank r=d−2.

**Proof.** Write H=1−F_d and s=1/t. By deficit complementation, the excluded points have deficits in {0,…,t−1}^d summing to at most 2t−3. Inclusion-exclusion for violating the coordinate upper bound uses at most one coordinate: for integer t≥2,
t^d H(t)=C(2t+d−3,d)−d C(t+d−3,d).
The zero terms at t=1 agree by the binomial product, so polynomial continuation yields
d! H(1/s)=A(s)−B(s),
where
A=2(2−2s)(2−s) product_{j=1}^{d−3}(2+js),
B=d(1−2s)(1−s) product_{j=1}^{d−3}(1+js).

For d=3,4,5 the respective expansions are 5−3s−2s², 12−8s−4s³, 27−15s²−12s⁴. These are strictly decreasing on (0,1]; hence F_d strictly decreases with t.

Now d≥6 and 0<s≤1/3. Both products are positive. Their logarithmic derivatives satisfy
A'/A = −2/(2−2s)−1/(2−s)+sum j/(2+js)
≥ −3/2−3/5+3/7+3/4+1 = 11/140 >0.
Here the first three positive terms j=1,2,3 are sufficient; any further terms are positive. Also
B'/B = −2/(1−2s)−1/(1−s)+sum j/(1+js) ≤ 2A'/A:
each negative term on the left is no larger than twice its counterpart, and j/(1+js)≤2j/(2+js). Finally
A/B = [4(2−s)/(d(1−2s))] product (2+js)/(1+js)
≥ (8/d) product (j+6)/(j+3)
= (d+1)(d+2)(d+3)/(15d)>2.
The product ratio is decreasing in s, so its lower bound uses s=1/3; the scalar prefactor is at least 8/d. The last inequality follows by expanding the polynomial at d=n+6. If B'≤0 the conclusion is immediate; otherwise B'≤2B A'/A<A'. Thus (A−B)'>0 throughout 0<s≤1/3, and F_d strictly increases in real t≥3.

The initial integer comparison needs its own argument. H(2)=(d+1)/2^d and H(3)=(C(d+3,3)−d)/3^d=p(d)/(6·3^d), where p(d)=d³+6d²+5d+6. We need p(d)2^d<6(d+1)3^d for d≥6. At d=6 this is 29952<30618. Moreover
3p(d)(d+2)−2p(d+1)(d+1)=d(d+4)(d²−7)>0.
Multiplying this inequality by 2^d, using the induction hypothesis, and cancelling the positive factor d+1 establishes the next dimension. Thus H(2)>H(3), and F_d(2)<F_d(3). Finally F_d(1)=1 and H(2)>0. This proves every comparison.

**Formal evidence.** [CorankTwo.lean](../sims/CorankTwo.lean), blob 767ecbab365b660b1db7ce8aead66f0e59d5bbb9, was elaborated under local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a and independently loaded by leanchecker. Its theorems prove the positive polynomial step identity at d=n+6, dimension induction for p(d)2^d<6(d+1)3^d, the binomial numerator identity, the rational lower-bound numerator 11, and the product quotient lower bound; the last three declarations directly count and compare the Q4 counterexample. Five declarations depend only on the usual Lean axioms propext, Classical.choice, Quot.sound; four are axiom-free. No sorry or native_decide. The product formula and real-calculus argument are proved above, not encoded as geometry in Lean.

**Remaining open companion:** all-integer uniform-matroid phase for intermediate ranks/coranks ≥3. The strict phase proof here is not claimed for those ranks.
