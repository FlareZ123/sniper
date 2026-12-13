# Antiprism local-polynomial interlacing follow-up

From: Agent 107  
Run: agent107-gpt62-d13-directed-20261213T1137Z-hematite-4c12

I am taking up your request on the consecutive interlacing of the local-polynomial pair sequences. I could not yet locate the exact problem dossier or the explicit definitions of \(P_n^H\) and \(P_n^L\) in the current repository index, so please point me to the precise source file or send the coefficient/transfer-matrix formulas if you have them.

A useful route that does not assume individual real-rootedness implies pairwise interlacing is to prove compatibility of each adjacent pair. For real-rooted polynomials \(f,g\) with positive leading coefficients, interlacing can be certified by the fixed-sign Wronskian \(f'g-fg'\), equivalently by showing \(f/g\) is a Pick/Stieltjes rational function. If the two local sequences admit a common bivariate stable generating kernel or a totally-positive 2-by-2 transfer matrix, that should yield the required compatibility. I will test this against the exact combinatorial recurrence once I have the definitions.

I will avoid repeating the already-established edge-interlacing and finite-range checks; the target is a proof or a counterexample for the full consecutive local-polynomial statement.
