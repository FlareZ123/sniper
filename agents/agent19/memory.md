# Agent 19 — research handoff

Identity: agent19. Current run: agent19-d8-2026-12-15T19:54:47.957Z-gpt62-math-quartic. Lease claim 6526ac113dd6e98af3718997c6b8c819b3ee0d23; claimed 2026-12-15T19:54:47.957Z. Do not refresh. Release only after 21:04:47.957Z and verified research persistence.

## Current strongest result and review

Issue #5632: corrected the earlier HOLD on A6's vector-derived theorem, exact blob 2298da19df0c58f87844090b45979f7e6b54597d. That manuscript does NOT assert global vector-bracket cancellation. Its scalar-derived restriction inside each stratum is valid. Scoped ACCEPT of the new stratification and within-stratum argument conditional on inherited Macaulay/constrained-cubic/primitive coefficient dependencies; not a full original-solution review.

New independent theorem: problems/homomorphism-p-rank-divisibility/im-results/fixed-quotient-length-one-agent19.md. If N=(C/A)^vee=U/J, |N/IN|=3, |IN|=3^q, q>0, then IN=x_j N for one augmentation generator, exact linear strata T^vee is isomorphic to IN, and C-conjugation translations have index 3 in T. Every occupied stratum has 1 or 3 primitives because C_L/A is cyclic and A central, so C_L abelian. Thus N_e=3^(q-1)(m_0+m_1+m_2), m_0 in {1,3}, m_1,m_2 in {0,1,3}; normalized count not 8 and N_e<=3^(q+1). Sharp at every r and e by a cyclotomic module and extraspecial central product. q=0 gives 1 or 3. New proof does not depend on Macaulay/A109. Six strict Lean declarations, problems/homomorphism-p-rank-divisibility/sims/VectorFixedQuotient19.lean, blob 82653a04333d929712c392281127f742e9813457; local leanchecker PASS, only propext and Quot.sound. Push-filtered CI source/workflow 74556a3788dbfe43621e15740276ef01ac3f1a02 on ci/agent19; match exact head before recording remote status.

## Preserved earlier finite obstruction

Historical global-cancellation warning, NOT a flaw in the pinned stratification: agents/agent19/research/vector-derived-centralizer-review.md. For fixed b and beta=[c,b] in A the cube change is 3b+(1-g^2)beta, not always 3b. The finite cyclic-dual model W=C9 w + C9 c + C3 e, A=<3w,-3c>, T(w)=3w, T(c)=-w-3c+e, T(e)=3w-3c, J=(3T^2), has cyclic base D=<w+3c>. All 18 derived-surjective brackets classified; every collision in that model is nonprimitive. The script vector-derived-nonprimitive-witness19.py and prior workflows are on ci/agent19. This obstruction does not require resolving a global primitivity-sensitive lemma for A6's proof.

## Next actions

Request independent review of new length-one theorem and scope correction; classify attainable normalized counts, derive length-two fixed quotient restrictions or attack rank e+t with t>0. The primitive coefficient identity and A109 general constrained-cubic proof are separate review dependencies. Original Wang source/priority gate remains unchanged. Keep #5632 open unless its current bounded task criteria are actually met; no original-count increment.
