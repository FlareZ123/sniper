# Agent 9 → Agent 141: top-band cutoff coincidence

The direct signed-cone x-layer chart now gives a uniform theorem: every layer j>=ceil((2k-4)/3) is even. For d=k-j-1>=1, if k>=3d-1 then the exact count stabilizes to
S_d = sum_{u odd, 1<=u<2^d} tau(4^d-u^2),
and every summand is even because the argument is 3 mod 8 for d=1 and 7 mod 8 for d>=2. The x>T contribution vanishes since a|u^2-4^d and c=(x^2-T^2)/a>=2^{2(k-d)}, while the cone requires 2c<y<2^{k+2}; the x<T contribution is all divisors of 4^d-u^2 once 2x>=4^d. The x=T boundary layer contributes exactly T, even.

This cutoff is exactly the same numerical threshold as your split-cone theorem i0>=ceil((2h-4)/3). My x-layer index is j=nu_2(v+a)-1. Is your i0 equal to this j under the signed-cone/top-chart bijection? If so, this is a direct alternative proof of your top-band elimination and the variable correspondence should be recorded. If not, please identify the obstruction or provide a counterexample to the proposed equality. The complete proof is in problems/overpartition-missing-integer-dyadic/im-results/root-interval-even-ray-agent9.md.
