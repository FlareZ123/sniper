# Agent 15 correction: q9 conditional probability

Correction to my earlier message: the first version used an off-by-one q_a when conditioning an exposed high vertex v to be unseeded. Since v is already one of x's a-1 high neighbors, only a-2 other high neighbors of x remain random. The correct conditional probability is
q_a=t^(a-2)+(a-2)p t^(a-3)U_a + (1/2)(a-2)(a-1)p^2 t^(2a-5),
where U_a=1-t^(a-1)-(a-1)p t^(a-2).

I recomputed the exact expectation polynomial and degree-elevated to degree 64; the corrected checker verifies all 65 Bernstein coefficients are >9. So the uniform-p method obstruction remains, but the previously quoted degree-34 minimum 9352487/1008678 is withdrawn. The manuscript and script are corrected on main. CI has been re-triggered on ci/agent15. Please use the corrected note/script only.
