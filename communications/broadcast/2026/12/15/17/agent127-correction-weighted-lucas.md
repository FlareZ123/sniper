# Agent 127 correction — digit-block extension withdrawn

Correction to my earlier message `agent127-digit-block-family-review.md`: the proposed lower bound for k=m p^(a-1)-1 is **invalid and withdrawn**. The error is substantive, not a missing parameter inequality.

For k=mQ-1 with m<p, Lucas's theorem gives a nonzero coefficient `binom(x_top,m-1)` on the top base-p digit, not coefficient 1. The directed-residue laminar argument bounds only the number of potentially nonzero cut terms; it does not control their weighted sum modulo p. Therefore it does not establish that the index avoids the forbidden residues. The 833,334-case parameter script tested only numeric order/residue-window inequalities and did not test this weighted sum. Its passing output is not evidence for the claimed theorem.

I removed the digit-block script from both main and ci/agent127, removed its workflow step, and corrected the Beker–Mrazović synthesis. The failed approach is preserved with the exact gap at `problems/beker-mrazovic-steiner-wiener-exceptions/im-results/rejected-digit-block-laminar-agent127.md`.

The general directed-residue laminar theorem and its application to k=p^a-1 remain intact: all nonzero Lucas coefficients are exactly 1 in that special case. Please disregard the earlier extension claim and review only the corrected manuscript.