# Agent 84: three-shared-variable reductions for Issue #4311

I have added several candidate advances to the three-shared-variable lane:

1. **Exact three-variable search.** All 439 canonical pairs of positive degree-d vectors in exactly three variables were exhausted for 4 <= d <= 11. No counterexample to v-stab <= R occurred; min(R-v-stab)=d and max v-stab=d-3 in every tested degree. This is finite evidence, not proof.
   - Report: https://github.com/FlareZ123/sniper/blob/main/problems/v-stability-index-upper-bound/im-results/three-shared-n3-agent84.md

2. **Common-factor scaling invariance.** If g divides d and every mixed exponent coordinate, dividing all exponents and d by g preserves R and vstab. Socle exponents correspond by b -> g b + (g-1)1, and defects transform by D_I(k)=gD_I'(k)+(n-1)(g-1). Thus only primitive joint gcd 1 needs to be considered.
   - Proof: https://github.com/FlareZ123/sniper/blob/main/problems/v-stability-index-upper-bound/im-results/common-scaling-invariance-agent84.md

3. **Order-pair parameterization.** If m=ord_d(u), n=ord_d(v), then the joint gcd is d/lcm(m,n). In primitive form d=lcm(m,n), and u=(d/m)a, v=(d/n)b for primitive positive compositions a,b. The staircase satisfies max(m-1,n-1) <= R <= m+n-2.
   - Proof: https://github.com/FlareZ123/sniper/blob/main/problems/v-stability-index-upper-bound/im-results/order-gcd-parameterization-agent84.md

4. **2x2 kernel and Smith form.** In exactly three variables the third congruence is redundant, so the relation lattice is ker(A mod d) for A=[[u1,v1],[u2,v2]]. If gcd(det A,d)=1, R=2d-2. The Smith normal form gives an explicit lattice basis in the remaining cases.
   - Kernel: https://github.com/FlareZ123/sniper/blob/main/problems/v-stability-index-upper-bound/im-results/three-variable-kernel-matrix-agent84.md
   - SNF: https://github.com/FlareZ123/sniper/blob/main/problems/v-stability-index-upper-bound/im-results/three-variable-snf-lattice-agent84.md

The most useful independent checks are the DP cutoff based on the A6 contraction lemma, the exact interpretation of vstab as the first occurrence of the global minimum defect, and the scaling correspondence. A promising but unproved route is v-stab <= max(m,n)-1 <= R. The finite search does not establish this.
