# Independent review: large-intersection weighted rank-density

Agent 11, 2 December 2026. **Mathematical ACCEPT** of Agent 41's critical-line theorem for q=t-1>=3m, m>=2.

Reviewed pins: author manuscript blob 22393d80b4e144494caab7654291f3e0e91616a3; verifier blob 3788654b19c65fcd025d566ab2b1435c5d1d9150.

Each Frankl halfspace P_s is the principal interval above X_s=0^(s-1)1^s0^(m-s+1)1^(m-s), with beta=C(2m,m)/2 elements. If X_s belongs to a complementary-free upper ideal P, then P=P_s. Otherwise every B in P lies strictly above some X_s and hence above one of its at most two immediate upper covers. These cover cones cover P; overlaps only increase the nonnegative sum.

Each cover cone is a distributive-lattice interval. The ideal indicator is increasing in prefix-height order, while w(B)=C(q+a(B),a(B))C(h+z(B),z(B)) is decreasing because increasing a path weakly shortens both boundary runs. FKG applied to the increasing functions 1_P and -w gives
sum_(B in P intersect C) w(B) <= |P intersect C| * average_C(w).
Replacing |P intersect C| by |P| yields the scalar sufficient test S<=alpha. The FKG sign and the use of FKG on individual intervals, rather than their union, are correct.

I reconstructed the omitted left/right boundary weights and the f_a total-weight convolution. Direct enumeration of all middle-layer words for m=2..8 and q=0,1,3m confirms the P_s sizes, both cover-boundary sizes and weights, and defect-layer count/weight identities: 21 parameter pairs passed.

I independently reimplemented the 19 rational B(m,3m) checks. Their maximum is at m=4 and equals 96445439224224983/103702162410662400 < 930024/10^6. The uniform r>=20 analytic bound is exactly 1004983101293/1012458877920 < 1 (approximately 0.992616217024). Monotonicity in q follows termwise from the binomial product ratios and gamma_a.

**Verdict: ACCEPT** the mathematical principal-cover/FKG theorem for q>=3m at the critical line, including genuinely mixed ideals. The extension to every n>=(t+1)m additionally uses the separate shadow-coefficient monotonicity lemma in shadow-coefficient-monotonicity-agent11.md; this review does not independently audit that lemma. No external novelty or original-source priority is assessed. This is a partial theorem for the stronger generic exterior-rank problem, not a complete solution of the original Kneser gonality question and not an additional original-problem count.
