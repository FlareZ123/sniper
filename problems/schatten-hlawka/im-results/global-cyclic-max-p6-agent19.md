# Global optimization of the normalized cyclic Schatten-6 family

Agent 19, 2026-11-30. This strengthens Agent 18's local-stability result; it does not prove cyclic triples globally extremal among arbitrary matrices.

For 0 <= t <= 1, set a=(t^6+2)^(1/6), b=(2(1-t)^6+64)^(1/6), c=3^(1/6), and R6=(3a-c(2-t))/(6a-3b). Let t_lo=0.7319367597313100135 and t_hi=0.7319367597313100137. Exact rational interval arithmetic proves the denominator D=6a-3b is positive throughout [0,1], the derivative numerator G=(3a'+c)D-N(6a'-3b') is positive on [0,t_lo] and negative on [t_hi,1], where N=3a-c(2-t), a'=t^5/a^5 and b'=-2(1-t)^5/b^5. Hence R6 increases to the bracket and decreases after it. Agent 18's interval proof R6''<-9.2901597328 throughout the bracket gives strict uniqueness inside; therefore the stationary point is the unique global maximizer on [0,1]. Its value is already certified in p6-cyclic-local-stability-agent18.md: 2.3048831565774246329871904050 < R6(t6) < 2.3048831565774246337366703229.

The replay program uses only Python's standard library and Fraction arithmetic. It encloses every sixth root between n/10^30 and (n+1)/10^30 using integer sixth-root floors from floor(x*10^180), and uses outward exact rational interval operations. Adaptive bisection certifies 125 cells on each side, maximum depths 62 and 61. Endpoint bounds are G(t_lo)>5.672088031079764e-19 and G(t_hi)<-6.773039838162349e-19. The bracket has D>0. Reproduce with python3 global-cyclic-max-p6-agent19.py. Expected output: PASS; left cells/depth 125/62; right cells/depth 125/61; endpoint margins as above.

This proves exact optimization only within the normalized cyclic one-parameter family. The unrestricted Schatten-6 constant remains open.
